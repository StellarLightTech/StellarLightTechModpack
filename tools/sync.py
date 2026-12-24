from pack import ROOT, PACK, algorithm, fingerprint, files, jars, digest, read, ingest, build, materialize, DIRS
from pathlib import Path
import os, subprocess, sys, tempfile, shutil, zipfile, datetime


def git(*args):
    return subprocess.check_output(['git', *args],text=True,encoding='utf8').strip()


def snapshot(game,algos=None):
    if algos is None: algos={m['name']:algorithm(m) for m in read()}
    return {**{k:digest(p) for k,p in files(game)},**{'mods/'+p.name:digest(p,algos.get(p.name,'sha256')) for p in jars(game)}}


def expected():
    return {**{k:digest(p) for k,p in files(PACK)},**{'mods/'+m['name']:fingerprint(m) for m in read() if m['side']!='server'}}


def sync(mode,game):
    if mode not in ('pull','push') or not (game/'mods').is_dir() or ROOT.is_relative_to(game) or game.is_relative_to(ROOT):
        raise SystemExit('Use pull|push with a separate, installed .minecraft folder')
    if git('branch','--show-current')!='main' or git('status','--porcelain'):
        raise SystemExit('Use a clean main checkout')
    git('fetch','origin','main')
    head=git('rev-parse','HEAD')
    upstream=git('rev-parse','origin/main')
    initial={m['name']:algorithm(m) for m in read()}
    current=snapshot(game,initial)
    base=expected()
    if current!=base and (mode=='pull' or head!=upstream):
        for k in sorted(set(current)|set(base)):
            if current.get(k)!=base.get(k): print('Local difference:',k)
        raise SystemExit('Local changes: stopped without overwriting. Back up and reconcile before retrying.')
    if mode=='push':
        if head!=upstream: raise SystemExit('Pull first; upstream differs.')
        if current==base: return print('Already synchronized')
        ingest(game)
        if expected()!=current: raise SystemExit('Unexpected import difference')
        build('client'); build('server')
        git('add','-A','--',str(PACK))
        subprocess.run(['git','diff','--cached','--stat','--stat-count=15'],check=True)
        if input('Review staged files. Type PUSH to publish: ')!='PUSH': raise SystemExit('Staged only')
        git('commit','-m','Sync StellarLightTech instance')
        git('push','origin','main')
        return
    if head==upstream: return print('Already synchronized')
    git('merge-base','--is-ancestor',head,upstream)
    # Prepare the new tree away from the instance; never execute fetched code here.
    with tempfile.TemporaryDirectory(dir=ROOT.parent) as tmp:
        new=Path(tmp)/'new'
        git('worktree','add','--detach',str(new),upstream)
        try:
            os.chdir(new)
            target=expected()
            stage=Path(tmp)/'stage'
            materialize([m for m in read() if m['side']!='server'],stage/'mods',game)
            changed={k for k in set(current)|set(target) if current.get(k)!=target.get(k)}
            if snapshot(game,initial)!=current: raise SystemExit('Game changed during sync')
            backup=game.parent/('STL-backup-'+datetime.datetime.now().strftime('%Y%m%d-%H%M%S')+'.zip')
            with zipfile.ZipFile(backup,'x') as z:
                for k in changed:
                    p=game/k
                    if not p.resolve().is_relative_to(game) or (p.exists() and k not in current): raise ValueError(k)
                    if k in current: z.write(p,k)
            print('Backup:',backup)
            for k in changed:
                p=game/k
                if k not in target: p.unlink()
                else:
                    p.parent.mkdir(exist_ok=True,parents=True)
                    shutil.copyfile((stage if k.startswith('mods/') else PACK)/k,p)
            if snapshot(game)!=target: raise ValueError('Game verification failed')
        finally:
            os.chdir(ROOT)
            git('worktree','remove',str(new))
    git('merge','--ff-only',upstream)

if __name__=='__main__':
    sync(sys.argv[1],Path(sys.argv[2]).resolve())
