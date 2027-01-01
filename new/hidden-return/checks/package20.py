"""Build a portable source bundle from the tracked study and hash-pinned dependencies."""
from pathlib import Path
import subprocess
import sys
import hashlib
import zipfile

base='d92abba426b55635cc47e15e88d22c280556e9bf'
bp='47b952b34bb8bb76587f680889c86c455485909c'
here=Path.cwd()
root=here.parent.parent
def git(*args):
    return subprocess.check_output(['git',*args],cwd=root)
def digest(data):
    return hashlib.sha256(data).hexdigest()
def add(d,n,data,h=None):
    assert (h is None or digest(data)==h) and n not in d
    d[n]=data
def collect():
    d={}
    for row in Path('checks/engine.sha256').read_text().splitlines():
        h,src=row.split()
        add(d,'inputs/'+src,git('show',base+':'+src),h)
    for row in Path('checks/modules.txt').read_text().splitlines():
        _,src,h=row.split()
        add(d,'inputs/'+src,git('show',base+':'+src),h)
    for folder,name in [('blueprint-dec21','Joint'),('blueprint-width','Checkpoint')]:
        add(d,'inputs/'+name+'.lean',git('show',f'{bp}:new/{folder}/lean/{name}.lean'))
    return d
if __name__=='__main__':
    files=collect()
    sub=str(here.relative_to(root))+'/'
    for path in git('ls-files','--',sub).decode().splitlines():
        if not path.startswith(sub): raise ValueError(path)
        full=root/path
        add(files,path[len(sub):],full.read_bytes())
    add(files,'PUBLICATION.txt',git('rev-parse','HEAD'))
    add(files,'BUNDLE.sha256',''.join(f'{digest(files[f])}  {f}\n' for f in sorted(files)).encode())
    dest=Path(sys.argv[1])
    with zipfile.ZipFile(dest,'w') as z:
        for name in sorted(files):
            info=zipfile.ZipInfo('Obelisk-20/'+name,date_time=(2026,12,30,0,0,0))
            info.external_attr=(0o100755 if name.endswith('replay.sh') else 0o100644)<<16
            z.writestr(info,files[name],compress_type=zipfile.ZIP_DEFLATED,compresslevel=9)
    with zipfile.ZipFile(dest) as z:
        assert z.testzip() is None
        for f,b in files.items(): assert b==z.read('Obelisk-20/'+f)
    print(dest.name,len(files),dest.stat().st_size,digest(dest.read_bytes()))
