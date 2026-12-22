from pathlib import Path
from zipfile import ZipFile,ZIP_DEFLATED
import hashlib
root=Path(__file__).resolve().parent
zip_path=root.parent/'Obelisk-Theorem-Audit-2026-12-12.zip'
def digest(p): return hashlib.sha256(p.read_bytes()).hexdigest()
files=sorted(p for p in root.iterdir() if p.is_file() and not p.name.startswith('.') and p.name!='SHA256SUMS')
manifest=root/'SHA256SUMS'
manifest.write_text(''.join(digest(p)+'  '+p.name+'\n' for p in files))
with ZipFile(zip_path,'w',compression=ZIP_DEFLATED,compresslevel=8) as out:
 for p in files+[manifest]:out.write(p,root.name+'/'+p.name)
with ZipFile(zip_path) as inp:
 assert inp.testzip() is None
 for p in files+[manifest]:
  assert inp.read(root.name+'/'+p.name)==p.read_bytes()
 print('Verified',len(inp.namelist()),'files,',zip_path.stat().st_size,'bytes',digest(zip_path))
