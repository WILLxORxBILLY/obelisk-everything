"""Build the offline explorer including one rejected input after deleting each certificate entry."""
from walk import *
from certificates import read,entries,permute
from itertools import chain
db=json.loads(Path('evidence/atlas.json').read_text())
db.update(edge=json.loads(Path('evidence/edge.json').read_text()),banks=BANKS,rows=BASE,R=data,edges=entries)
db['pairs']={}
db['witness']={}
lines=Path('evidence/certificates.log').read_text().splitlines()[1:]
bad=set(chain.from_iterable(permute(tuple(r['gram']))for r in db['states']))
for (n,w),line in zip(W.items(),lines,strict=True):
    i,j=w[0];M=gram(opening(n));p=(i,j)+tuple(k for k in R if k not in(i,j))
    cut=read(M,p)
    ids=[entries.index(z) for z in parse(line.split("'")[1])]
    assert len(ids)==(10 if n=='E' else 13)
    H=sum(1<<x for x in ids)
    # Every selected bit has a concrete refusal that agrees on all the others.
    rivals={}
    for q in sorted(bad):
        d=(q^cut)&H
        if d.bit_count()==1:rivals.setdefault(d.bit_length()-1,q)
    assert rivals.keys()==set(ids)
    db['witness'][n]=dict(order=p,cut=cut,ids=ids,rivals=rivals)
    db['pairs'][n]=sorted({str(q[i])+str(q[j])for q in maps(M,M)
         if q[j]not in(i,j) and q[q[i]]==i and q[q[j]]==j})
db['native']=json.loads(Path('evidence/native.json').read_text())
html=Path('lab.html').read_text().replace('__DATA__',json.dumps(db,separators=(',',':'))).replace('__CODE__',Path('lab.js').read_text())
out=Path('index.html')
if '--record'in sys.argv:out.write_text(html)
assert out.read_text()==html
