"""Deterministic distribution from the preserved Atlas and four sequels."""
from pathlib import Path
import hashlib,zipfile
root=Path(__file__).resolve().parent
archive=root/'Observable-Act-Complete.zip'
files=[root/f for f in ('README.md','release.py','ORIGINAL.sha256','Obelisk-Atlas.zip')]
files+=sorted(p for s in ['Atlas','joint','boundary','primitive','regeneration'] for p in (root/s).rglob('*') if p.is_file() and '__pycache__' not in p.parts and p.suffix!='.pyc')
def digest(bs):return hashlib.sha256(bs).hexdigest()
def line(p):return digest(p.read_bytes())+'  '+p.relative_to(root).as_posix()+'\n'
inside=root/'CONTENTS.sha256';inside.write_text(''.join(map(line,files)))
files.append(inside)
with zipfile.ZipFile(archive,'w') as z:
 for f in files:
  a=zipfile.ZipInfo('observable-act/'+f.relative_to(root).as_posix(),(2027,1,1,0,0,0))
  a.create_system=3;a.external_attr=0o100644<<16
  z.writestr(a,f.read_bytes(),compress_type=zipfile.ZIP_DEFLATED,compresslevel=8)
with zipfile.ZipFile(archive) as z:
 assert z.testzip()==None
 for f in files:assert z.read('observable-act/'+f.relative_to(root).as_posix())==f.read_bytes()
(root/'SHA256SUMS').write_text(''.join(map(line,files+[archive])))
print(len(files),'archive members, SHA256',digest(archive.read_bytes()))
