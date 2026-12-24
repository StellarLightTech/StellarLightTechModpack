"""Dedicated-server fixes for the exact STL build. Never edits the source instance."""
from pathlib import Path
from zipfile import ZipFile, ZIP_STORED
import hashlib,struct

FINAL='[STL]finalastra-0.0.1.jar'
ORIGINAL='0851fa4ce6892b64104be0abf34293681fb7a070bee3b730c444e4c88ea18786'
TARGET='com/littlepea/finalastra/mixin/MixinItemKnowledgeShare.class'


def strip_client_methods(data):
    # Parse class members without rewriting any gameplay instructions or constant-pool indices.
    u2=lambda i:struct.unpack_from('>H',data,i)[0]
    names={}; pos=10; idx=1
    while idx<u2(8):
        tag=data[pos]; pos+=1
        if tag==1:
            size=u2(pos);pos+=2;names[idx]=data[pos:pos+size];pos+=size
        else:
            pos+={3:4,4:4,5:8,6:8,7:2,8:2,9:4,10:4,11:4,12:4,15:3,16:2,18:4}[tag]
            if tag in (5,6): idx+=1
        idx+=1
    pos+=8+2*u2(pos+6)
    def after_member(start):
        end=start+8
        for _ in range(u2(start+6)):
            end+=6+struct.unpack_from('>I',data,end+2)[0]
        return end
    count=u2(pos);pos+=2
    for _ in range(count): pos=after_member(pos)
    header=data[:pos];count=u2(pos);pos+=2;keep=[]
    # Tooltip and creative-tab enumeration are client-only; keep the knowledge-sharing redirect.
    remove={b'func_77624_a',b'addFullUnlockScroll'}
    for _ in range(count):
        name=names[u2(pos+2)];end=after_member(pos)
        if name in remove: remove.remove(name)
        else: keep.append(data[pos:end])
        pos=end
    if remove: raise ValueError('Unexpected FinalAstra methods')
    return header+struct.pack('>H',len(keep))+b''.join(keep)+data[pos:]


def apply(folder,mods):
    for m in mods:
        if m['name']!=FINAL: continue
        jar=folder/FINAL
        if hashlib.sha256(jar.read_bytes()).hexdigest()!=ORIGINAL: raise ValueError('Review FinalAstra server fix for this version')
        tmp=jar.with_suffix('.server')
        with ZipFile(jar) as src,ZipFile(tmp,'w',ZIP_STORED) as dst:
            if TARGET not in src.namelist(): raise ValueError(TARGET)
            for info in src.infolist():
                data=src.read(info)
                if info.filename==TARGET: data=strip_client_methods(data)
                dst.writestr(info,data,compress_type=ZIP_STORED)
        tmp.replace(jar)
        m['sha256']=hashlib.sha256(jar.read_bytes()).hexdigest()
