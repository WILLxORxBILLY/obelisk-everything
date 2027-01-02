"""Make a deterministic cumulative archive. Embed the two earlier releases unpacked."""
import hashlib,sys,zipfile
from pathlib import Path
here=Path(__file__).resolve().parent
out=Path(sys.argv[1]).resolve()
dest=Path(sys.argv[2]).resolve()
base=here.parent/'closure'/'nine-commands.zip'
with zipfile.ZipFile(base) as z:
    assert z.testzip() is None
    items={p.split('/',1)[1]:z.read(p) for p in z.namelist()}
assert items['gates.json']==(out/'gates.json').read_bytes()
for p in here.iterdir():
    if p.is_file() and p.suffix in {'.md','.py','.sh','.lean','.tsv','.log','.html'}:
        items['physical/'+p.name]=p.read_bytes()
for name in ['physical.svg','physical.png','budget.json','cube.json','words.json','midpoint.json','pulses.json']:
    items['physical/'+name]=(out/name).read_bytes()
for p in (out/'native').glob('*.obl'):
    items['physical/'+p.name]=p.read_bytes()
items.pop('SHA256SUMS')
items['SHA256SUMS']=''.join(f'{hashlib.sha256(v).hexdigest()}  {k}\n' for k,v in sorted(items.items())).encode()
with zipfile.ZipFile(dest,'w') as z:
    for name,v in sorted(items.items()):
        info=zipfile.ZipInfo('protected-realization/'+name,date_time=(2027,1,2,0,0,0))
        info.external_attr=0o100644<<16
        z.writestr(info,v,compress_type=zipfile.ZIP_DEFLATED,compresslevel=9)
with zipfile.ZipFile(dest) as z:assert z.testzip() is None
print(len(items),'files',hashlib.sha256(dest.read_bytes()).hexdigest(),dest.name)
