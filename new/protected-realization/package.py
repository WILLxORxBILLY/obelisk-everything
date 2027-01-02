"""Deterministic archive. Include source, proof, programs, native inputs and plots."""
import hashlib,sys,zipfile
from pathlib import Path
here=Path(__file__).resolve().parent
out=Path(sys.argv[1]).resolve()
dest=Path(sys.argv[2]).resolve()
items={p.name:p.read_bytes() for p in here.iterdir() if p.is_file() and p.suffix in
       {'.md','.py','.sh','.in','.lean','.tsv','.log','.obl','.html','.svg','.png'}}
for name in ['support.svg','resources.svg','support.png','resources.png','atlas.html']:
    items[name]=(out/name).read_bytes()
for p in [*out.glob('*.json'),*(out/'native').glob('*.obl')]:
    if p.name in ('gates.json','cost.json','orbit.json') or p.suffix=='.obl':
        items[str(p.relative_to(out))]=p.read_bytes()
items['SHA256SUMS']=''.join(f'{hashlib.sha256(v).hexdigest()}  {k}\n' for k,v in sorted(items.items())).encode()
with zipfile.ZipFile(dest,'w') as z:
    for name,v in sorted(items.items()):
        info=zipfile.ZipInfo('protected-realization/'+name,date_time=(2027,1,2,0,0,0))
        info.external_attr=0o100644<<16
        z.writestr(info,v,compress_type=zipfile.ZIP_DEFLATED,compresslevel=9)
with zipfile.ZipFile(dest) as z: assert z.testzip() is None
print(len(items),'files',hashlib.sha256(dest.read_bytes()).hexdigest(),dest.name)
