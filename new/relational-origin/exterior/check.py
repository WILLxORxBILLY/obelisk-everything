"""Check independent raw output, depth witnesses and export the exact UI dataset."""
import json
from pathlib import Path
from collections import Counter
from fractions import Fraction
from links import bank,partial,update
from fibres import counts
P=Path('evidence')
rows=json.loads((P/'fibres.json').read_text())
typ={r['y']:r for r in rows if r['n']==4}
for r in typ.values():
    r.update(mod={'in':[],'joint':[]},witness={},raw=[])
def replay(w):
    K=bank(4)
    idx=[0]+list(range(15))
    H=tuple(tuple(K[i][j] for j in idx) for i in idx)
    for a in w:
        assert H[a][0]%2==1
        H=update(H,a,0)
    return [r[0] for r in H[1:]],list(H[0][1:])
for line in (P/'fibres-direct.txt').read_text().splitlines():
    tag,*rest=line.split()
    if tag=='paths':assert int(rest[0])==8**8;continue
    y=int(rest[0])
    if tag=='end':
        assert int(rest[1])==typ[1 if y==1 else 2 if y&2 else 4]['count']
    elif tag=='class':typ[y]['raw'].append(list(map(int,rest[1:])))
    elif tag=='mod':
        a=typ[y]['mod'][rest[1]]
        assert len(a)==int(rest[2])-1
        a.append(int(rest[3]))
    else:
        assert tag=='witness'
        key,b=rest[1],int(rest[2])
        w,v=([int(a,16) for a in s] for s in rest[3:])
        assert w!=v and partial(4,w)==partial(4,v)==(y,)+(0,)*14
        H,J=replay(w),replay(v)
        def same(k):return all((a-c)%(2**k)==0 for i in range(1 if key=='in' else 2)
                                   for a,c in zip(H[i],J[i]))
        assert same(b) and not same(b+1)
        assert len(typ[y]['mod'][key])==b+1
        typ[y]['witness'][key]=[w,v]
for r in typ.values():
    assert r.pop('raw')==r['histogram']
    for a in r['mod'].values():assert a==sorted(a) and a[-2]<a[-1]==r['count']
    print(r['type'],'direct histogram agrees, per-link threshold', {k:len(v) for k,v in r['mod'].items()})
for r in rows:
    total=r['count']
    residual=sum(Fraction(4*(b-1)*f,total) for b,f in r['histogram'])
    assert residual==Fraction(4*(total-r['strict']),total)
    r['sum_defect']=str(residual)
    assert sum(k for d,s,k,c in r['detail'] if d==8)==r['unique'] or r['n']==2
(P/'outside.json').write_text(json.dumps(rows,indent=1)+'\n')
print('All witness products, residue thresholds and contrast sums pass.')
# Independent small-plane check of every available length, including odd parity.
from itertools import product
from links import reduced
for l in range(1,11):
    obs={i:Counter() for i in (1,2)}
    for w in product((1,2,3),repeat=l):
        y,z,u=partial(2,w)
        if y in obs and not (z or u):obs[y][reduced(w)]+=1
    for r in counts(2,l):
        assert sorted(Counter(obs[r['y']].values()).items())==r['histogram']
print('Plane lengths 1..10 exact.')
