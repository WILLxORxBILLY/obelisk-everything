"""Make a deterministic cumulative archive. Include the previous release and experimental files."""
import hashlib,sys,zipfile
from pathlib import Path
here=Path(__file__).resolve().parent
out=Path(sys.argv[1]).resolve()
dest=Path(sys.argv[2]).resolve()
base=here.parent/'physical'/'physical.zip'
with zipfile.ZipFile(base) as z:
    assert z.testzip() is None
    items={p.split('/',1)[1]:z.read(p) for p in z.namelist()}
for p in here.iterdir():
    if p.is_file() and p.suffix in {'.md','.py','.sh','.lean','.tsv','.log','.in','.txt','.obl'}:
        items['device/'+p.name]=p.read_bytes()
for p in sorted(out.rglob('*')):
    if p.is_file() and p.suffix in {'.qasm','.bc','.json','.obl','.csv','.html','.png','.svg'}:
        items['device/'+str(p.relative_to(out))]=p.read_bytes()
assert len(list((out/'qir').glob('*.bc')))==292
assert len(list((out/'qasm').glob('*.qasm')))==303
assert len(list((out/'extra').glob('*.qasm')))==18
items['device/pilot/README.md']=(here/'pilot'/'README.md').read_bytes()
for axis in 'XZ':
    key='S4_'+axis+'.qasm'
    assert (here/'pilot'/key).read_bytes()==(out/'qasm'/key).read_bytes()
    items['device/pilot/'+key]=(out/'qasm'/key).read_bytes()
items.pop('SHA256SUMS')
items['SHA256SUMS']=''.join(f'{hashlib.sha256(v).hexdigest()}  {k}\n' for k,v in sorted(items.items())).encode()
with zipfile.ZipFile(dest,'w') as z:
    for name,v in sorted(items.items()):
        info=zipfile.ZipInfo('protected-realization/'+name,date_time=(2027,1,2,0,0,0))
        info.external_attr=0o100644<<16
        z.writestr(info,v,compress_type=zipfile.ZIP_DEFLATED,compresslevel=9)
with zipfile.ZipFile(dest) as z:assert z.testzip() is None
print(len(items),'files',hashlib.sha256(dest.read_bytes()).hexdigest(),dest.name)
