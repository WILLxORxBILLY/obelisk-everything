"""Verify the package against all files of this study and each archive entry."""
from pathlib import Path
from hashlib import sha256
from zipfile import ZipFile
D=Path(__file__).resolve().parent
S=D.parent
def digest(data):return sha256(data).hexdigest()
def manifest(text):
    for line in text.splitlines():
        h,name=line.split('  ',1)
        assert len(h)==64 and not name.startswith('/') and '..' not in Path(name).parts
        yield h,name
def check():
    for h,name in manifest((D/'SHA256SUMS').read_text()):assert h==digest((D/name).read_bytes())
    with ZipFile(D/'Obelisk-Incidence-28.zip') as z:
        names=set(z.namelist())
        assert len(names)==len(z.namelist()) and z.testzip() is None
        prefix='Obelisk-Incidence-28/'
        study=prefix+'new/blueprint-incidence/'
        checked={prefix+'SHA256SUMS'}
        for h,k in manifest(z.read(prefix+'SHA256SUMS').decode()):
            assert prefix+k not in checked and digest(z.read(prefix+k))==h
            checked.add(prefix+k)
        assert checked==names
        files={p.relative_to(S).as_posix() for p in S.rglob('*') if p.is_file() and D not in p.parents and '__pycache__' not in p.parts}
        assert files=={n[len(study):] for n in names if n.startswith(study)}
        for k in files:assert (S/k).read_bytes()==z.read(study+k)
        print(len(files),'published source files,',len(names),'manifest-checked ZIP entries')
if __name__=='__main__':check()
