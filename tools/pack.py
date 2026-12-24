from pathlib import Path
import hashlib, json, os, shutil, subprocess, sys, tempfile, tomllib, zipfile

ROOT = Path(__file__).resolve().parents[1]
os.chdir(ROOT)
PACK = Path('minecraft')
LOCK = Path('mods.lock.json')
STORE = Path('bundled')
DIST = Path('dist')
VERSION = '1.12.2'
FORGE = '14.23.5.2864'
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

def read():
    mods = json.loads(LOCK.read_text('utf8'))
    if len({m['name'].lower() for m in mods}) != len(mods):
        raise ValueError('Duplicate mod name')
    for m in mods:
        if any(c in m['name'] for c in '/\\:') or not m['name'].endswith('.jar') or len(m['sha256'])!=64 or not all(c in '0123456789abcdef' for c in m['sha256']) or m['side'] not in ('client','both','server'):
            raise ValueError(m['name'])
    return mods

def ingest(game, metadata=None):
    if not all((game/d).is_dir() for d in (*DIRS,'mods')):
        raise ValueError('Incomplete game directory')
    known = {m['sha256']:m for m in read()} if LOCK.exists() else {}
    cf = {}
    if metadata:
        for p in metadata.glob('*.pw.toml'):
            t = tomllib.loads(p.read_text('utf8'))
            if t['download']['hash-format']=='sha1':
                cf[t['download']['hash']] = t['update']['curseforge']
    mods, used = [],set()
    for p in jars(game):
        h = digest(p)
        if h in known:
            m = dict(known[h],name=p.name)
        else:
            m = dict(name=p.name,sha256=h,side='client' if p.name.lower().startswith(CLIENT) else 'both')
            info = cf.get(digest(p,'sha1'))
            if info:
                m['curseforge']=info
            else:
                if not metadata and os.environ.get('STL_ALLOW_BUNDLE')!='1':
                    raise ValueError('Review redistribution and side before adding: '+p.name)
                STORE.mkdir(exist_ok=True)
                with p.open('rb') as f:
                    i=0
                    while chunk:=f.read(45*1024*1024):
                        (STORE/f'{h}.{i:03}').write_bytes(chunk)
                        i+=1
        mods.append(m)
        used.add(h)
    if not mods or len(used)!=len(mods):
        raise ValueError('Empty or duplicate mods')
    src, old = dict(files(game)), dict(files(PACK))
    for k,p in src.items():
        q=PACK/k
        q.parent.mkdir(exist_ok=True,parents=True)
        if not q.exists() or digest(p)!=digest(q): shutil.copyfile(p,q)
    for k in old.keys()-src.keys(): old[k].unlink()
    for p in STORE.glob('*.*'):
        if p.stem not in used and p.stem in known: p.unlink()
    LOCK.write_text(json.dumps(mods,ensure_ascii=False,indent=2)+'\n',encoding='utf8',newline='\n')

def materialize(mods,dest,game=None):
    dest.mkdir(parents=True,exist_ok=True)
    sources = {digest(p):p for p in jars(game)} if game else {}
    for m in mods:
        h=m['sha256']
        out=dest/m['name']
        if 'curseforge' in m:
            if not game: continue
            if h not in sources: raise ValueError('Missing exact source: '+m['name'])
            shutil.copyfile(sources[h],out)
        else:
            with out.open('wb') as f:
                for part in sorted(STORE.glob(h+'.*')):
                    with part.open('rb') as s: shutil.copyfileobj(s,f)
        if digest(out)!=h or not zipfile.is_zipfile(out): raise ValueError(out)

def include(k,side):
    return side=='client' or not k.lower().startswith(('resourcepacks/','resources/mainmenu/','resources/image/',*('config/'+i for i in UI)))

def build(side,game=None):
    if side not in ('client','server'): raise ValueError(side)
    mods=[m for m in read() if m['side'] in ('both',side)]
    refs=[dict(projectID=c['project-id'],fileID=c['file-id'],required=True) for m in mods if (c:=m.get('curseforge'))]
    if len(set(r['projectID'] for r in refs))!=len(refs): raise ValueError('Duplicate CurseForge project')
    manifest=dict(minecraft=dict(version=VERSION,modLoaders=[dict(id='forge-'+FORGE,primary=True)]),manifestType='minecraftModpack',manifestVersion=1,name='StellarLightTech '+side,author='StellarLightTech',version=os.getenv('GITHUB_SHA','local')[:10],files=refs,overrides='overrides')
    DIST.mkdir(exist_ok=True)
    out=DIST/f'STL-{VERSION}-{side}-{"full" if game else "curseforge"}.zip'
    prefix='' if game else 'overrides/'
    with tempfile.TemporaryDirectory() as tmp:
        base=Path(tmp)
        materialize(mods,base/'mods',game)
        with zipfile.ZipFile(out,'w',zipfile.ZIP_DEFLATED,compresslevel=5) as z:
            if not game: z.writestr('manifest.json',json.dumps(manifest,indent=2))
            for k,p in files(PACK):
                if include(k,side): z.write(p,prefix+k)
            for p in sorted((base/'mods').glob('*.jar')): z.write(p,prefix+'mods/'+p.name,zipfile.ZIP_STORED)
            z.write('LICENSE.md',prefix+'STL-LICENSE.md')
            z.writestr(prefix+'STL-mods.json',json.dumps(mods,ensure_ascii=False,indent=2))
            if side=='server':
                for f in ('StartServer.cmd','StartServer.sh','ServerSetup.py'): z.write('tools/'+f,prefix+f)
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
