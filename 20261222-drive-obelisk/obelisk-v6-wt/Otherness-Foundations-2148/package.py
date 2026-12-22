"""Bundle the four local books, keeping each earlier manifest byte-for-byte."""
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
import hashlib, os, re, csv, sys
if not __debug__:raise RuntimeError("Use assertions")
here=Path(__file__).resolve().parent; os.chdir(here.parent)
vols=[Path(s) for s in ('Obeliskal-Theory','Otherness-Discoveries-2006','Otherness-Foundations-2036',here.name)]
base=vols[-1]
def sha(b):return hashlib.sha256(b).hexdigest()
def put(z,p,b):
    z.writestr(str(p),b)
    saved[str(p)]=sha(b)
    return saved[str(p)]
def resolve(folder,name):
    x=folder/name
    assert folder.resolve() in x.resolve().parents and x.is_file() and not x.is_symlink()
    return x
assert len(list((base/'plates').glob('*.png')))==8
assert (base/'records/reconcile.log').read_text().endswith('PASS\n')
assert (base/'records/build.log').read_text().count('PASS ')==20
assert not any(b'error:' in f.read_bytes() or b'sorryAx' in f.read_bytes() for f in (base/'logs').rglob('*.log'))
files=[f for f in sorted(base.rglob('*')) if f.is_file() and f!=base/'SHA256SUMS' and f.name!='.DS_Store' and '__pycache__' not in f.parts]
(base/'SHA256SUMS').write_text(''.join(sha(p.read_bytes())+'  '+str(p.relative_to(base))+'\n' for p in files))
dst=Path('Obelisk-Otherness-Collected-2148.zip')
saved={}
front=(base/'Library.html').read_text()
def fix(m):
    path=m[2]
    return m[1]+'"'+(path[3:] if path.startswith('../') else str(base)+'/'+path)+'"'
front=re.sub(r'(href=|src=)"([^"]+)"',fix,front)
with ZipFile(dst.with_suffix('.tmp'),'w',compression=ZIP_DEFLATED,compresslevel=5) as z:
    put(z,'Start.html',front.encode())
    for folder in vols:
        manifest=folder/'SHA256SUMS'
        put(z,manifest,manifest.read_bytes())
        for row in manifest.read_text().splitlines():
            h,name=row.split('  ',1);p=resolve(folder,name)
            assert str(p) not in saved
            assert put(z,p,p.read_bytes())==h,p
        print(folder,len(manifest.read_text().splitlines()),'hashes')
with ZipFile(dst.with_suffix('.tmp')) as z:
    assert set(z.namelist())==set(saved)
    for f,h in saved.items():assert sha(z.read(f))==h
    for _,name in re.findall(r'(href=|src=)"([^"]+)"',front):assert any(p.startswith(name) for p in saved),name
os.replace(dst.with_suffix('.tmp'),dst)
print('PASS four source manifests, all archive paths, Start links, CRCs and content hashes')
print(len(saved),'members',dst.stat().st_size,'bytes',sha(dst.read_bytes()))
