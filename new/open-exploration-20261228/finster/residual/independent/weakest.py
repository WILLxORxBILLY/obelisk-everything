"""Locate all leaves sharing the weakest dyadic bucket for the selected pairs."""
from pathlib import Path
from select_cases import paths
from io import BytesIO,StringIO
import csv,sys,struct
import zstandard as zs
p=Path(sys.argv[1])
def expand(name):
    return zs.ZstdDecompressor().decompress((p/(name+'.zst')).read_bytes())
rows=list(csv.DictReader(StringIO(expand('summary.csv').decode())))
assert len(rows)==269745
for r in rows:
    assert int(r['id'])<269745
rank=sorted((float.fromhex(r['margin']),int(r['id'])) for r in rows)
targets=set(j for x,j in rank[:8])
for k in range(3):
    targets.add(next(i for x,i in rank if int(rows[i]['mode'])==k))
f=BytesIO(expand('trees.bin'))
while targets:
    i,n=struct.unpack('<II',f.read(8))
    blob=f.read(n)
    if i not in targets:continue
    targets.remove(i)
    r=rows[i]
    tag=16-int(r['margin'].split('p')[1])
    cases=[path for t,path in paths(blob) if t==tag]
    assert cases and int(r['id'])==i
    print(i,r['left'],r['right'],r['margin'],*cases,r['mode'])
