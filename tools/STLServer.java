import java.io.*;
import java.net.*;
import java.nio.channels.*;
import java.nio.file.*;
import java.security.MessageDigest;
import java.util.*;
import static java.nio.file.Files.*;
import static java.nio.charset.StandardCharsets.UTF_8;

/** Compiled for Java 8 when packaging. Consumers need only the Java runtime. */
public final class STLServer {
    static final Path TOOLS = Paths.get("server-tools"), MODS = Paths.get("mods");
    static final Path FORGE = Paths.get("forge-1.12.2-14.23.5.2864.jar");
    static final String FORGE_HASH = "d0ab8e116da0e50c6e6099791f97772a08469626";
    static final String JAVA = Paths.get(System.getProperty("java.home"),"bin","java").toString();
    static final String MC = "fe1f9274e6dad9191bf6e6e8e36ee6ebc737f373603df0946aafcded0d53167e";
    static final String CLIENT = System.getenv().getOrDefault("STL_CLIENT_MODS", "../.minecraft/mods");
    static String hash(Path p, String alg) throws Exception {
        MessageDigest md = MessageDigest.getInstance(alg);
        try (InputStream in = newInputStream(p)) {
            byte[] b = new byte[65536]; int n;
            while ((n=in.read(b))!=-1) md.update(b,0,n);
        }
        StringBuilder s = new StringBuilder();
        for (byte b:md.digest()) s.append(Integer.toHexString(256+(b&255)).substring(1));
        return s.toString();
    }
    static boolean valid(Path p, String h) throws Exception {
        return isRegularFile(p) && hash(p,h.length()==40?"SHA-1":h.length()==128?"SHA-512":"SHA-256").equalsIgnoreCase(h);
    }
    static void download(Path p, String url, String h) throws Exception {
        if (valid(p,h)) return;
        System.out.println("Downloading "+p.getFileName());
        Path tmp=createTempFile(TOOLS,"download-",".tmp");
        try {
            boolean ok=false;
            try {
                ok=new ProcessBuilder("curl","-fLsS","--proto","=https","--proto-redir","=https","--connect-timeout","15","--max-time","180","--retry","2","-o",tmp.toString(),url).inheritIO().start().waitFor()==0;
            } catch(IOException noCurl) { System.out.println("Using Java HTTPS"); }
            if (!ok) {
                URLConnection c=new URL(url).openConnection(); c.setConnectTimeout(20000); c.setReadTimeout(90000);
                try (InputStream in=c.getInputStream()) { copy(in,tmp,StandardCopyOption.REPLACE_EXISTING); }
            }
            if (!valid(tmp,h)) throw new IOException("Hash mismatch: "+url);
            move(tmp,p,StandardCopyOption.REPLACE_EXISTING);
        } finally { deleteIfExists(tmp); }
    }
    static int java(String... args) throws Exception {
        List<String> cmd=new ArrayList<>(Arrays.asList(JAVA,"-Djava.net.useSystemProxies=true"));
        String proxy=System.getenv("HTTPS_PROXY");
        if (proxy!=null && !proxy.isEmpty()) {
            URI u=URI.create(proxy);
            if(u.getHost()!=null && u.getPort()>0) for(String proto:Arrays.asList("http","https")) {
                cmd.add("-D"+proto+".proxyHost="+u.getHost());cmd.add("-D"+proto+".proxyPort="+u.getPort());
            }
        }
        Collections.addAll(cmd,args);
        return new ProcessBuilder(cmd).inheritIO().start().waitFor();
    }
    static void installForge() throws Exception {
        System.out.println("[1/3] Checking Minecraft 1.12.2 and Forge 14.23.5.2864");
        Path vanilla=Paths.get("minecraft_server.1.12.2.jar");
        download(vanilla,"https://piston-data.mojang.com/v1/objects/886945bfb2b978778c3a0288fd7fab09d315b25f/server.jar",MC);
        Path libs=Paths.get(CLIENT).toAbsolutePath().resolveSibling("libraries");
        boolean install=!valid(FORGE,FORGE_HASH) || !exists(TOOLS.resolve("forge-2864.ok"));
        for(String row:readAllLines(TOOLS.resolve("forge-libraries.tsv"),UTF_8)) {
            String[] f=row.split("\t"); Path dst=Paths.get("libraries",f[1]);
            if(valid(dst,f[0])) continue;
            install=true; createDirectories(dst.getParent()); Path src=libs.resolve(f[1]);
            if(valid(src,f[0])) copy(src,dst,StandardCopyOption.REPLACE_EXISTING);
            else download(dst,f[2],f[0]);
        }
        if(!install) return;
        Path installer=TOOLS.resolve("forge-installer.jar");
        download(installer,"https://maven.minecraftforge.net/net/minecraftforge/forge/1.12.2-14.23.5.2864/forge-1.12.2-14.23.5.2864-installer.jar","2c0065938de6df6f3deb4a08a3018940a1cc86111adb34a3be55d657857a11cc");
        if(java("-jar",installer.toString(),"--installServer")!=0 || !valid(FORGE,FORGE_HASH)) throw new IOException("Forge installation failed");
        write(TOOLS.resolve("forge-2864.ok"),Arrays.asList(FORGE_HASH),UTF_8);
    }
    static void mods() throws Exception {
        System.out.println("[2/3] Checking server mods"); createDirectories(MODS);
        List<String> rows=readAllLines(TOOLS.resolve("mods.tsv"),UTF_8);
        Path client=Paths.get(CLIENT); Map<String,Path> cache=new HashMap<>();
        boolean need=false; int copied=0;
        for(String row:rows) {
            String[] f=row.split("\t"); Path dst=MODS.resolve(f[1]);
            if(!MODS.equals(dst.getParent()) || !f[1].endsWith(".jar")) throw new IOException("Bad mod name");
            if(valid(dst,f[0])) continue;
            if(exists(dst)) throw new IOException("Mod differs; back up and move it before retrying: "+dst);
            Path src=client.resolve(f[1]);
            if(!valid(src,f[0]) && isDirectory(client)) {
                String alg=f[0].length()==40?"SHA-1":f[0].length()==128?"SHA-512":"SHA-256";
                if(!cache.containsKey(alg)) {
                    try(DirectoryStream<Path> list=newDirectoryStream(client,"*.jar")) {
                        for(Path p:list) if(isRegularFile(p)) cache.put(hash(p,alg),p);
                    }
                    cache.put(alg,client);
                }
                src=cache.get(f[0]);
            }
            if(src!=null && valid(src,f[0])) { copy(src,dst); copied++; }
            else if(f[2].equals("cf")) need=true;
            else throw new IOException("Missing bundled mod; extract the whole archive: "+dst);
        }
        System.out.println("Reused "+copied+" mods from client.");
        if(need) {
            if(!exists(TOOLS.resolve("pack/pack.toml"))) throw new IOException("Incomplete full archive; extract again");
            Path installer=TOOLS.resolve("packwiz-installer.jar"), bootstrap=TOOLS.resolve("packwiz-installer-bootstrap.jar");
            download(installer,"https://github.com/packwiz/packwiz-installer/releases/download/v0.5.14/packwiz-installer.jar","c9f646908d340d84773948a9a7d98bc1dae250d35e1016dc6e2b8459760b5598");
            download(bootstrap,"https://github.com/packwiz/packwiz-installer-bootstrap/releases/download/v0.0.3/packwiz-installer-bootstrap.jar","a8fbb24dc604278e97f4688e82d3d91a318b98efc08d5dbfcbcbcab6443d116c");
            if(java("-Djava.awt.headless=true","-jar",bootstrap.toString(),"--bootstrap-main-jar",installer.toString(),"--bootstrap-no-update","--no-gui","--side","server","--meta-file","server-tools/packwiz.json","./server-tools/pack/pack.toml")!=0)
                throw new IOException("Packwiz failed. Set STL_CLIENT_MODS to the matching client mods folder or follow its download instructions.");
        }
        for(String row:rows) {
            String[] f=row.split("\t"); if(!valid(MODS.resolve(f[1]),f[0])) throw new IOException("Missing or invalid: "+f[1]);
        }
        System.out.println("Verified "+rows.size()+" server mods.");
    }
    static boolean accepted() throws Exception {
        Path file=Paths.get("eula.txt"); if(!exists(file)) return false;
        Properties props=new Properties();try(InputStream in=newInputStream(file)){props.load(in);}
        return Boolean.parseBoolean(props.getProperty("eula","false").trim());
    }
    static void run(String[] args) throws Exception {
        if(!"1.8".equals(System.getProperty("java.specification.version")) || !"64".equals(System.getProperty("sun.arch.data.model"))) throw new IOException("Set JAVA8_HOME to a 64-bit Java 8 installation.");
        if(args.length>1 || (args.length==1 && !args[0].equals("--install-only"))) throw new IOException("Usage: StartServer [--install-only]");
        try(FileChannel channel=FileChannel.open(TOOLS.resolve("start.lock"),StandardOpenOption.CREATE,StandardOpenOption.WRITE); FileLock lock=channel.tryLock()) {
            if(lock==null) throw new IOException("Another server instance is running");
            installForge(); mods(); if(args.length>0) return;
            boolean first=!exists(Paths.get("eula.txt"));
            if(first || accepted()) {
                System.out.println(first?"[3/3] Starting vanilla server to generate eula.txt":"[3/3] Starting StellarLightTech");
                int rc=java("-Xms"+System.getenv().getOrDefault("JAVA_MIN_HEAP","1G"),"-Xmx"+System.getenv().getOrDefault("JAVA_MAX_HEAP","6G"),"-Dlog4j2.formatMsgNoLookups=true","-jar",first?"minecraft_server.1.12.2.jar":FORGE.toString(),"nogui");
                if(rc!=0 || !exists(Paths.get("eula.txt"))) throw new IOException("Server stopped (exit "+rc+"). Check logs/latest.log and crash-reports.");
            }
            if(!accepted()) System.out.println("Read https://aka.ms/MinecraftEULA. If you agree, change eula=false to eula=true in eula.txt and run StartServer again.");
        }
    }
    public static void main(String[] args) {
        try { run(args); } catch(Exception e) { e.printStackTrace();System.exit(1); }
    }
}
