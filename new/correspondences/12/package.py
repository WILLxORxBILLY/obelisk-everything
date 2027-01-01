"""Deterministic local packaging. Run only on a clean, reviewed source directory."""
import hashlib,zipfile,sys
from pathlib import Path
root=Path(__file__).resolve().parent
dst=Path(sys.argv[1]).resolve()
assert dst.parent!=root
files=sorted(f for f in root.iterdir() if f.is_file() and f.name!='SHA256SUMS')
manifest=root/'SHA256SUMS'
manifest.write_text(''.join(hashlib.sha256(f.read_bytes()).hexdigest()+'  '+f.name+'\n' for f in files))
with zipfile.ZipFile(dst,'w') as z:
    for f in files+[manifest]:
        z.writestr(zipfile.ZipInfo('Obelisk-12/'+f.name,(2027,1,1,0,0,0)),f.read_bytes(),compress_type=zipfile.ZIP_DEFLATED)
print(len(files)+1,hashlib.sha256(dst.read_bytes()).hexdigest())
