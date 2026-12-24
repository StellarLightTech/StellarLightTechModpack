"""Fill a fresh server directory from an installed STL client, without running Minecraft."""
from pathlib import Path
import hashlib,json,shutil,sys

root=Path(__file__).resolve().parent

def sha(p):
    with p.open('rb') as f: return hashlib.file_digest(f,'sha256').hexdigest()

mods=json.loads((root/'STL-mods.json').read_text('utf8'))
path=root/'mods'
path.mkdir(exist_ok=True)
found={sha(p) for p in path.glob('*.jar')}
source={sha(p):p for p in (Path(sys.argv[1])/'mods').glob('*.jar')} if len(sys.argv)>1 else {}
missing=[]
for m in mods:
    h=m['sha256']
    if h in found: continue
    p=path/m['name']
    if p.parent!=path or p.exists() or h not in source:
        missing.append(m['name'])
        continue
    with p.open('xb') as out,source[h].open('rb') as src: shutil.copyfileobj(src,out)
    if sha(p)!=h: raise ValueError(p)
if missing: raise SystemExit('Missing or conflicting mods:\n'+'\n'.join(missing))
print('Verified',len(mods),'server mods')
