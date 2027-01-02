from pathlib import Path
import hashlib,zipfile
root=Path(__file__).resolve().parent
base=root.parent/'observable-act'
archive=root/'Obelisk-Custody.zip'
inside=root/'CONTENTS.sha256'
outside=root/'SHA256SUMS'
files=[p for p in root.iterdir() if p.is_file() and p not in (archive,inside,outside)]
files+=list((root/'data').glob('*'))
files+=[base/'joint/derive.py',base/'boundary/receipt.py']
files+=list((base/'Atlas').rglob('*'))
files+=[root.parent/'observable-loop'/s for s in ['base.py','gate.py','WINDOWS.md','GATE.md','METER.md','SIGNAL.md','CONTRAST.md']]
files+=[root.parent/'paid-return'/s for s in ['Paid.lean','repair.py','Selector.md']]
files=sorted(p for p in files if p.is_file() and '__pycache__' not in p.parts and p.suffix!='.pyc')
def name(p):return p.relative_to(root.parent).as_posix()
def line(p):return hashlib.sha256(p.read_bytes()).hexdigest()+'  '+(p.relative_to(root).as_posix() if root in p.parents else '../'+name(p))+'\n'
inside.write_text(''.join(map(line,files)))
files.append(inside)
with zipfile.ZipFile(archive,'w') as z:
 for p in files:
  t=zipfile.ZipInfo(name(p),(2027,1,2,0,48,0));t.external_attr=0o100644<<16;t.create_system=3
  z.writestr(t,p.read_bytes(),compress_type=zipfile.ZIP_DEFLATED,compresslevel=8)
with zipfile.ZipFile(archive) as z:
 assert z.testzip()==None
 for p in files:assert z.read(name(p))==p.read_bytes()
outside.write_text(''.join(map(line,files+[archive])))
print(len(files),line(archive))
