"""Create a portable offline record with the previous pilot dependencies."""
from pathlib import Path
import zipfile,hashlib
base=Path('..').resolve()
root=Path.cwd()
files=sorted([f for f in root.rglob('*') if f.is_file() and f.suffix not in ['.zip','.pyc']]+
             [base/'device'/'PairSign.obl',*list((base/'device'/'pilot').glob('*'))])
with zipfile.ZipFile('laboratory.zip','w') as z:
    lines=[]
    for f in files:
        p=str(f.resolve().relative_to(base))
        b=f.read_bytes()
        z.writestr(zipfile.ZipInfo(p),b,compress_type=zipfile.ZIP_DEFLATED,compresslevel=9)
        lines.append(hashlib.sha256(b).hexdigest()+'  '+p)
    z.writestr(zipfile.ZipInfo('SHA256SUMS'),'\n'.join(lines)+'\n')
print(len(files),hashlib.sha256(Path('laboratory.zip').read_bytes()).hexdigest())
