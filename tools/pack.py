from pathlib import Path
import hashlib, json, os, shutil, subprocess, sys, tempfile, tomllib, zipfile

ROOT = Path(__file__).resolve().parents[1]
os.chdir(ROOT)
PACK = Path('minecraft')
MODS = PACK/'mods'
STORE = MODS/'submods'
DIST = Path('dist')

DIRS = ('config','resources','resourcepacks','scripts','fixResource')
IGNORE = {'config/appliedenergistics2/items.csv','config/jei/worldsettings.cfg',
          'config/customloadingscreen_timings.nbt','config/thaumicjei_itemstack_aspects.json',
          'config/codechicken/supporters.marker','config/openeye.json'}
CLIENT = ('!custom loading','[经典状态条]','[耐久显示]','[皮肤]','[forge-1.12.2]allmusic',
          '主界面资源加载','自定义菜单','appleskin','controlling','fpsreducer','hecharacters',
          'inventorytweaks','itlt-','jecharacters','loadedmodsexporter','morphoverlay',
          'mousetweaks','smoothfont','thaumicjei','wailaharvestability','openeye-')
UI = ('customloadingscreen','custommainmenu','fpsreducer','itlt','loadingscreens','smoothfont',
      'appleskin','classicbar','durabilityshow','invtweaks','morphoverlay','thaumicjei','wailaharvestability')

def digest(p, algo='sha256'):
    with p.open('rb') as f:
        return hashlib.file_digest(f, algo).hexdigest()

def files(base):
    for d in DIRS:
        for p in sorted((base/d).rglob('*')):
            k = p.relative_to(base).as_posix()
            if not p.is_file() or k.lower() in IGNORE or p.suffix.lower() in {'.errored','.log','.bak','.tmp','.marker','.exe','.dll','.jar','.cmd','.bat','.ps1'} or p.name.lower() in {'desktop.ini','thumbs.db','.ds_store'}:
                continue
            if not p.resolve().is_relative_to(base.resolve()):
                raise ValueError(k)
            yield k,p

def jars(base):
    for p in sorted((base/'mods').glob('*.jar')):
        if not zipfile.is_zipfile(p):
            if p.name=='Fix4Log4J-Forge1.12.2-BukkitAny-1.2.3.jar' and p.open('rb').read(9)==b'<!DOCTYPE':
                print('Skipped HTML:',p.name)
                continue
            raise ValueError(p)
        yield p

def pw(cwd,*args):
    exe = ROOT/'packwiz.exe' if os.name=='nt' and (ROOT/'packwiz.exe').exists() else 'packwiz'
    result = subprocess.run([exe,*args,'-y'],cwd=cwd,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    if result.returncode:
        raise RuntimeError(result.stdout.decode('utf8','replace')[-2000:])


def metadata(path):
    return tomllib.loads(path.read_text('utf8'))


def validate_index():
    idx=PACK/'index.toml'
    if digest(idx)!=metadata(PACK/'pack.toml')['index']['hash']:
        raise ValueError('Packwiz index hash mismatch; run packwiz refresh')
    indexed={entry['file']:entry['hash'] for entry in metadata(idx)['files']}
    actual={k:digest(p) for k,p in files(PACK)}
    actual.update({p.relative_to(PACK).as_posix():digest(p) for p in MODS.glob('*.pw.toml')})
    if indexed!=actual:
        diff=[k for k in indexed.keys()|actual.keys() if indexed.get(k)!=actual.get(k)]
        raise ValueError('Run packwiz refresh; index differs: '+str(diff[:5]))


def local_paths(p):
    if p.suffix=='.jar': return [p]
    parts=sorted(q for q in p.parent.iterdir() if q.name.startswith(p.stem+'.part'))
    if not parts or any(q.name!=f'{p.stem}.part{i:03}' for i,q in enumerate(parts)):
        raise ValueError('Invalid split mod: '+str(p))
    return parts


def entries():
    result=[]
    for p in sorted(MODS.glob('*.pw.toml')):
        t=metadata(p)
        algo=t['download']['hash-format']
        if algo not in ('sha1','sha256','sha512'): raise ValueError(p)
        result.append((dict(name=t['filename'],side=t.get('side','both'),curseforge=t['update']['curseforge'],**{algo:t['download']['hash']}),p))
    seen=set()
    for folder,side in [('client','client'),('common','both'),('server','server')]:
        for p in sorted((STORE/folder).glob("*")):
            if p.suffix=='.jar':
                name,h=p.name,digest(p)
            elif p.name.endswith('.jar.sha256'):
                name,h=p.stem,p.read_text('ascii').strip()
                seen.update(local_paths(p))
            elif p.name=='.gitkeep' or '.jar.part' in p.name: continue
            else: raise ValueError(p)
            result.append((dict(name=name,side=side,sha256=h),p))
    if set(STORE.rglob('*.jar.part*'))!=seen: raise ValueError('Orphan mod parts')
    names=set()
    for m,p in result:
        n=m['name']
        if any(c in n for c in '/\\:') or not n.endswith('.jar') or n.lower() in names or m['side'] not in ('client','server','both'):
            raise ValueError(p)
        names.add(n.lower())
    return sorted(result,key=lambda item:item[0]['name'])


def read():
    return [m for m,_ in entries()]


def algorithm(m):
    return next(a for a in ('sha256','sha1','sha512') if a in m)


def fingerprint(m):
    return m[algorithm(m)]


def write_meta(p,dest,jar,side):
    import re
    text=p.read_text('utf8')
    for key,value in [('filename',jar.name),('side',side),('hash-format','sha256'),('hash',digest(jar))]:
        text=re.sub('^'+key+' = .*$',lambda _:key+' = '+json.dumps(value,ensure_ascii=False),text,flags=re.M)
    dest.write_text(text,encoding='utf8',newline='\n')


def bundle(jar,side):
    folder=STORE/('common' if side=='both' else side)
    folder.mkdir(parents=True,exist_ok=True)
    if jar.stat().st_size<=100*1024**2:
        shutil.copyfile(jar,folder/jar.name)
        return
    with jar.open('rb') as f:
        i=0
        while data:=f.read(45*1024**2):
            (folder/f'{jar.name}.part{i:03}').write_bytes(data)
            i+=1
    (folder/(jar.name+'.sha256')).write_text(digest(jar)+'\n',encoding='ascii',newline='\n')


def ingest(game):
    if not all((game/d).is_dir() for d in (*DIRS,'mods')): raise ValueError('Incomplete game directory')
    oldmods={m['name']:(m,p) for m,p in entries() if m['side']!='server'}
    incoming={p.name:p for p in jars(game)}
    if not incoming: raise ValueError('Empty mods folder')
    keep={n for n,(m,p) in oldmods.items() if n in incoming and digest(incoming[n],algorithm(m))==fingerprint(m)}
    new=[p for n,p in incoming.items() if n not in keep]
    with tempfile.TemporaryDirectory() as tmp:
        base=Path(tmp); found={}
        if new:
            (base/'mods').mkdir()
            shutil.copyfile(PACK/'pack.toml',base/'pack.toml')
            (base/'index.toml').touch()
            for jar in new: shutil.copyfile(jar,base/'mods'/jar.name)
            pw(base,'curseforge','detect')
            for p in (base/'mods').glob('*.pw.toml'):
                d=metadata(p)['download'];found[d['hash']]=p
        plan=[]
        for jar in new:
            side=oldmods[jar.name][0]['side'] if jar.name in oldmods else ('client' if jar.name.lower().startswith(CLIENT) else 'both')
            meta=found.get(digest(jar,'sha1')) or found.get(digest(jar))
            if not meta and os.environ.get('STL_ALLOW_BUNDLE')!='1': raise ValueError('Review redistribution before bundling: '+jar.name)
            plan.append((jar,side,meta))
        for n,(m,p) in oldmods.items():
            if n in keep: continue
            if p.suffix=='.sha256':
                for part in local_paths(p): part.unlink()
            p.unlink()
        for jar,side,meta in plan:
            if meta:
                dest=MODS/meta.name
                if dest.exists(): raise ValueError('Duplicate project: '+str(dest))
                write_meta(meta,dest,jar,side)
            else: bundle(jar,side)
    src,old=dict(files(game)),dict(files(PACK))
    for k,p in src.items():
        q=PACK/k
        q.parent.mkdir(exist_ok=True,parents=True)
        if not q.exists() or digest(p)!=digest(q): shutil.copyfile(p,q)
    for k in old.keys()-src.keys(): old[k].unlink()
    pw(PACK,'refresh')


def materialize(mods,dest,game=None):
    dest.mkdir(parents=True,exist_ok=True)
    paths={m['name']:p for m,p in entries()}
    sources={}
    if game:
        for a in {algorithm(m) for m in mods if 'curseforge' in m}:
            sources.update({digest(p,a):p for p in jars(game)})
    for m in mods:
        h=fingerprint(m);out=dest/m['name']
        if 'curseforge' in m:
            if not game: continue
            if h not in sources: raise ValueError('Missing exact source: '+m['name'])
            shutil.copyfile(sources[h],out)
        else:
            with out.open('wb') as f:
                for part in local_paths(paths[m['name']]):
                    with part.open('rb') as s: shutil.copyfileobj(s,f)
        if digest(out,algorithm(m))!=h or not zipfile.is_zipfile(out): raise ValueError(out)


def stage_metadata(base,side):
    # Only export selected metadata. Local JARs and side-specific resources are added below.
    staging=base/'packwiz'
    (staging/'mods').mkdir(parents=True)
    shutil.copyfile(PACK/'pack.toml',staging/'pack.toml')
    (staging/'index.toml').touch()
    for m,p in entries():
        if 'curseforge' in m and m['side'] in ('both',side): shutil.copyfile(p,staging/'mods'/p.name)
    return staging


def export(base,side,out,refs):
    staging=stage_metadata(base,side)
    pw(staging,'curseforge','export','--side',side,'-o',str(out.resolve()))
    with zipfile.ZipFile(out) as z:
        manifest=json.loads(z.read('manifest.json'))
        pairs=lambda items: sorted((x['projectID'],x['fileID']) for x in items)
        if pairs(manifest['files'])!=pairs(refs): raise ValueError('Packwiz export differs from metadata')

def server_launcher(z,base,mods,slim):
    classes=base/'classes'
    classes.mkdir()
    javac=shutil.which('javac')
    if not javac: raise RuntimeError('A JDK is required to build the server (players need only Java 8)')
    version=subprocess.check_output([javac,'-version'],stderr=subprocess.STDOUT,text=True)
    target=[] if 'javac 1.8.' in version else ['--release','8']
    subprocess.run([javac,*target,'-encoding','UTF-8','-d',str(classes),'tools/STLServer.java'],check=True)
    for p in classes.glob('*.class'): z.write(p,'server-tools/'+p.name)
    for name in ('StartServer.cmd','StartServer.sh'): z.write('tools/'+name,name)
    z.write('tools/forge-libraries.tsv','server-tools/forge-libraries.tsv')
    z.writestr('server-tools/mods.tsv',''.join(fingerprint(m)+'\t'+m['name']+'\t'+('cf' if 'curseforge' in m else 'local')+'\n' for m in mods))
    if slim:
        stage=stage_metadata(base,'server')
        pw(stage,'refresh')
        for p in sorted(stage.rglob('*')):
            if p.is_file(): z.write(p,'server-tools/pack/'+p.relative_to(stage).as_posix())


def include(k,side):
    return side=='client' or not k.lower().startswith(('resourcepacks/','resources/mainmenu/','resources/image/',*('config/'+i for i in UI)))

def build(side,game=None):
    if side not in ('client','server'): raise ValueError(side)
    mods=[m for m in read() if m['side'] in ('both',side)]
    refs=[dict(projectID=c['project-id'],fileID=c['file-id'],required=True) for m in mods if (c:=m.get('curseforge'))]
    if len(set(r['projectID'] for r in refs))!=len(refs): raise ValueError('Duplicate CurseForge project')
    validate_index()
    VERSION=metadata(PACK/'pack.toml')['versions']['minecraft']
    DIST.mkdir(exist_ok=True)
    if side=='server' and (VERSION,metadata(PACK/'pack.toml')['versions']['forge'])!=('1.12.2','14.23.5.2864'):
        raise ValueError('Review pinned launcher before changing Minecraft/Forge versions')
    kind='full' if game else ('installer' if side=='server' else 'curseforge')
    out=DIST/f'STL-{VERSION}-{side}-{kind}.zip'
    cf=kind=='curseforge'
    prefix='overrides/' if cf else ''
    with tempfile.TemporaryDirectory() as tmp:
        base=Path(tmp)
        materialize(mods,base/'mods',game)
        if side=='server':
            if __package__: from . import server_fixes
            else: import server_fixes
            server_fixes.apply(base/'mods',mods)
        if cf: export(base,side,out,refs)
        with zipfile.ZipFile(out,'a' if cf else 'w',zipfile.ZIP_DEFLATED,compresslevel=5) as z:
            for k,p in files(PACK):
                if include(k,side): z.write(p,prefix+k)
            for p in sorted((base/'mods').glob('*.jar')): z.write(p,prefix+'mods/'+p.name,zipfile.ZIP_STORED)
            z.write('LICENSE.md',prefix+'STL-LICENSE.md')
            z.writestr(prefix+'STL-mods.json',json.dumps(mods,ensure_ascii=False,indent=2))
            if side=='server':
                server_launcher(z,base,mods,not game)
            else: z.writestr(prefix+'options.txt','lang:zh_cn\nresourcePacks:["MBD汉化材质丨部分物品重命名"]\n')
    with zipfile.ZipFile(out) as z:
        if z.testzip() or len(z.namelist())!=len(set(z.namelist())): raise ValueError(out)
        count=sum(n.startswith(prefix+'mods/') and n.endswith('.jar') for n in z.namelist())
        if count+(0 if game else len(refs))!=len(mods): raise ValueError('Mod count')
    out.with_suffix('.zip.sha256').write_text(digest(out)+'  '+out.name+'\n',encoding='ascii',newline='\n')
    print(out,len(mods),'mods,',count,'embedded')

if __name__=='__main__':
    if sys.argv[1]=='build': build(sys.argv[2],Path(sys.argv[3]).resolve() if len(sys.argv)>3 else None)
    else: raise SystemExit('pack.py build client|server [game-directory]')
