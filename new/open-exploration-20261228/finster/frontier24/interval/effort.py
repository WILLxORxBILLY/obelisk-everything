"""Reconstruct the cost of building the published trees including aborted prefixes."""
import io,csv,sys
from pathlib import Path
import zstandard as z
assert __debug__
data=Path(sys.argv[1])
trials=list(csv.DictReader(open(data/'runs.csv')))
if len(sys.argv)>2:
    with open(data/'retry.csv','w') as fd:
        print('mode,id,nodes,slab_calls,translations,depth,certified',file=fd)
        for t in trials:
            raw=[line.split() for line in open(Path(sys.argv[2],t['batch']+'.log'))]
            for v in sorted(raw,key=lambda v:int(v[0])):
                if v[3]=='0':print(t['mode'],v[0],*v[4:9],file=fd,sep=',')
def rows():
    yield from csv.DictReader(io.StringIO(z.ZstdDecompressor().decompress((data/'summary.csv.zst').read_bytes()).decode()))
    yield from csv.DictReader(open(data/'retry.csv'))
s={t['mode']:{} for t in trials}
for i,r in enumerate(rows()):
    q=s[r['mode']];j=int(r['id'])
    assert j not in q
    q[j]=[int(i<269745)]+[int(r[c]) for c in ('nodes','slab_calls','translations','certified')]
pending=set(range(269745))
print('mode,tried,complete,nodes,slab_calls,translations,accepted_including_prefixes')
for t in trials:
    m=t['mode'];v=s[m]
    assert set(v)==pending and len(v)==int(t['tried'])
    pending={a for a,h in v.items() if not h[0]}
    assert len(pending)==int(t['retry'])
    print(m,len(v),*map(sum,zip(*v.values())),sep=',')
assert not pending
