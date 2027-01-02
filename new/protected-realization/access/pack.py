from pathlib import Path
import hashlib,zipfile
files=[f for f in Path.cwd().glob('*') if f.is_file() and f.suffix!='.zip']
files.extend(Path('../device/pilot').glob('*'))
files.extend(Path('../laboratory')/n for n in ('pilot.py','portable_X.qasm','portable_Z.qasm'))
with zipfile.ZipFile('guest.zip','w') as z:
    digest=[]
    for p in sorted(files,key=lambda f:str(f.resolve())):
        name=str(p.resolve().relative_to(Path.cwd().parent))
        data=p.read_bytes()
        digest.append(hashlib.sha256(data).hexdigest()+'  '+name)
        z.writestr(zipfile.ZipInfo(name),data,compress_type=zipfile.ZIP_DEFLATED)
    z.writestr(zipfile.ZipInfo('SHA256SUMS'),'\n'.join(digest)+'\n')
print(hashlib.sha256(Path('guest.zip').read_bytes()).hexdigest())
