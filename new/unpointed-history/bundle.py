from pathlib import Path
import hashlib,zipfile
root=Path(__file__).resolve().parent
base=root.parent/'observable-act'/'Atlas'/'src'
archive=root/'Obelisk-Unpointed-History.zip'
inside=root/'CONTENTS.sha256'
outside=root/'SHA256SUMS'
def name(p):return p.relative_to(root.parent).as_posix()
def line(p):return hashlib.sha256(p.read_bytes()).hexdigest()+'  '+(p.relative_to(root).as_posix() if root in p.parents else '../'+name(p))+'\n'
files=sorted([p for t in (root,base/'engine',base/'core') for p in t.rglob('*') if p.is_file() and p not in (archive,inside,outside) and '__pycache__' not in p.parts],key=name)
files += [root.parent/'physical-bridge'/n for n in ('source.py',)]
files += [root.parent/"intrinsic-order"/"swap.py"]
files += [root.parent/"last-global-bit"/n for n in ("acquire.py","layers.py")]
inside.write_text(''.join(map(line,files)))
files.append(inside)
with zipfile.ZipFile(archive,'w') as z:
 for p in files:
  t=zipfile.ZipInfo(name(p),(2027,1,2,0,0,0));t.external_attr=0o100644<<16;t.create_system=3
  z.writestr(t,p.read_bytes(),compress_type=zipfile.ZIP_DEFLATED,compresslevel=8)
with zipfile.ZipFile(archive) as z:
 assert z.testzip()==None
 for p in files:assert z.read(name(p))==p.read_bytes()
outside.write_text(''.join(map(line,files+[archive])))
print(len(files),line(archive))
