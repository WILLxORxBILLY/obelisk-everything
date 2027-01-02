"""Build a deterministic source ZIP from the pinned archive and this lane."""
from pathlib import Path
from hashlib import sha256
import subprocess
import tempfile
import zipfile

root=Path(__file__).resolve().parent
base='d92abba426b55635cc47e15e88d22c280556e9bf'
lang='1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust'
core='obl-20261223/obl/obelisk-core-stand-in'
engine='6-older/20261222-repo-obelisk-v3/engine/coherent_bridge/'
parts='__init__ bridge code_interface constitutive_memory conditional_relationship_protocol apex_reference apex_resolved apex_engine roughness smooth_profiles obelisk_system l3_mpc'.split()
def git(*args):
    return subprocess.check_output(['git',*args],cwd=root)
# Only release paths. No local run folders or measurement records.
files={p.name:p.read_bytes() for p in root.iterdir()
       if p.is_file() and (p.suffix in {'.cir','.lean','.obl','.json','.py','.md','.in','.html','.log','.tsv','.sh','.pdf','.png','.txt','.kicad_pro','.kicad_pcb','.kicad_sch','.kicad_sym'}
       or p.name in {'BOM.csv','logic.csv','parts.csv','pins.csv','sym-lib-table','fp-lib-table','VI-fab.zip','route.cpp','net.xml'})
       and p.name!='review.png'}
for folder in ['Obelisk.pretty','fab']:
    for p in (root/folder).iterdir():
        files[p.relative_to(root).as_posix()]=p.read_bytes()
assert {'BOM.csv','pins.csv','VI-fab.zip','Schematic.pdf','BUILD.md','logic.csv','parts.csv','atlas.html'}<=files.keys()
with tempfile.TemporaryDirectory(dir=root) as tmp:
    tmp=Path(tmp).resolve()
    for path in git('ls-tree','--full-tree','-r','--name-only',base,'--',':/'+lang,':/'+core,
                    *[':/'+engine+p+'.py' for p in parts]).decode().splitlines():
        data = git('show',base+':'+path)
        files['support/'+path]=data
        if path.startswith(lang) or path.startswith(core):
            target = tmp/('a/b/rust'+path[len(lang):] if path.startswith(lang)
                          else 'obelisk-v8/rust/crates/obelisk-core'+path[len(core):])
            target.parent.mkdir(parents=True,exist_ok=True)
            target.write_bytes(data)
    assert all('support/'+engine+p+'.py' in files for p in parts)
    subprocess.run(['cargo','vendor','--locked','--manifest-path','a/b/rust/Cargo.toml','vendor'],
                   cwd=tmp,check=True,stdout=subprocess.DEVNULL)
    for p in (tmp/'vendor').rglob('*'):
        if p.is_file():
            files['support/'+p.relative_to(tmp).as_posix()]=p.read_bytes()
files['SHA256SUMS']=''.join(sha256(data).hexdigest()+'  '+name+'\n'
                            for name,data in sorted(files.items())).encode()
name='Obelisk-Scale-VI'
with zipfile.ZipFile(root/(name+'.zip'),'w') as z:
    for path,data in sorted(files.items()):
        item=zipfile.ZipInfo(name+'/'+path,(2027,1,1,0,0,0))
        item.external_attr=0o100644<<16
        z.writestr(item,data,compress_type=zipfile.ZIP_DEFLATED,compresslevel=9)
print(len(files),'entries')
