from pathlib import Path
import hashlib,zipfile
root=Path.cwd().parent
files=[p for p in Path.cwd().iterdir() if p.is_file() and p.suffix!='.zip']
files.extend((root/'device/pilot').glob('*'))
files.extend((root/'laboratory'/p for p in ['portable_Z.qasm','portable_X.qasm','Parity.obl']))
with zipfile.ZipFile('hz256.zip','w') as z:
    digest=[]
    for p in sorted(files):
        name=str(p.relative_to(root))
        data=p.read_bytes()
        digest.append(hashlib.sha256(data).hexdigest()+'  '+name)
        z.writestr(zipfile.ZipInfo(name),data,compress_type=zipfile.ZIP_DEFLATED)
    z.writestr(zipfile.ZipInfo('SHA256SUMS'),'\n'.join(digest)+'\n')
print(hashlib.sha256(Path('hz256.zip').read_bytes()).hexdigest())
