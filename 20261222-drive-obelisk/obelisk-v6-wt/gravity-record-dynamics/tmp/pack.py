from pathlib import Path
from zipfile import ZipFile,ZIP_DEFLATED
import hashlib, re
root=Path.cwd()
dest=root.parent/(root.name+'.zip')
def chosen(p):
    return p.is_file() and not p.name.startswith('.') and not set(p.relative_to(root).parts)&{'tmp','__pycache__'} and p.name!='SHA256SUMS.txt'
paths=sorted(p for p in root.rglob('*') if chosen(p))
for a in re.findall(r'\]\(([^)]+)\)',Path('README.md').read_text()):
    if a.startswith('https:') or a.startswith('#'):continue
    assert (root/a).is_file(), a
assert (root/'output/pdf/charge.pdf').is_file()
m=root/'SHA256SUMS.txt'
m.write_text(''.join(hashlib.sha256(p.read_bytes()).hexdigest()+'  '+str(p.relative_to(root))+'\n' for p in paths))
with ZipFile(dest,'w',compression=ZIP_DEFLATED,compresslevel=9) as z:
    for p in paths+[m]:
        z.write(p,str(p.relative_to(root.parent)))
with ZipFile(dest) as z:
    assert z.testzip() is None
    for p in paths+[m]:
        assert z.read(str(p.relative_to(root.parent)))==p.read_bytes()
print(len(paths),'hashed files in',dest.name,dest.stat().st_size,'bytes')
