from pathlib import Path
from hashlib import sha256
import zipfile
base=Path.cwd().parent
files=[f for f in Path.cwd().glob('*') if f.is_file() and f.suffix!='.zip']
files.extend(base/f for f in ('hz256/plan.json','hz256/HANDOFF.md','laboratory/portable_X.qasm','laboratory/portable_Z.qasm','laboratory/Parity.obl'))
with zipfile.ZipFile('verification.zip','w') as z:
    digest=[]
    for f in sorted(files):
        p=str(f.relative_to(base))
        data=f.read_bytes()
        digest.append(sha256(data).hexdigest()+'  '+p)
        z.writestr(zipfile.ZipInfo(p),data,compress_type=zipfile.ZIP_DEFLATED)
    z.writestr(zipfile.ZipInfo('SHA256SUMS'),'\n'.join(digest)+'\n')
print(sha256(Path('verification.zip').read_bytes()).hexdigest())
