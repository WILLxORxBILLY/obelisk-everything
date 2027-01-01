"""Extra audit of the sensitivity test and the conditional information minima."""
import os,tempfile,time
start=time.perf_counter()
os.environ['OUT']=tempfile.mkdtemp()
from recover import *
c=Core()
H,K,V,T,meta=inputs(c)
res=[]
stress=json.loads(Path('evidence/stress.json').read_text())
for seed in (0,2,9):
    rng=random.Random(seed)
    o=list(range(len(K)));rng.shuffle(o)
    order=list(range(1,len(V)));rng.shuffle(order)
    def perm(x):return pack(x>>i&1 for i in o)
    A=[V[0]]+[perm(V[i])^(V[0] if rng.getrandbits(1) else 0) for i in order]
    B=[perm(x) for x in T];rng.shuffle(B)
    b=(H,[K[i] for i in o],A,B,meta)
    f=find(b,c)
    assert f==find(b,None)
    assert [seed,f['paid'],len(f['events'])]==stress[seed]
    res.append(dict(seed=seed,changes=f['paid'],trace=f['events']))
c.close()
# Independent subspace test via counting all possible displacements and XOR closure.
for z in json.loads(Path('evidence/meta.json').read_text()):
    if 'chosen' not in z:continue
    d=z['d'];ok=set(z['passed']);s=z['chosen']
    sub=[i^s for i in ok];best=0
    for m in range(1,1<<len(sub)):
        flat={x for i,x in enumerate(sub) if m>>i&1}
        if 0 in flat and all(a^b in flat for a in flat for b in flat):best=max(best,len(flat))
    tests=z['affine']['tests']
    assert 1<<(d-len(tests))==best
    assert all(x in ok or any(((x^s)&v).bit_count()%2 for v in tests) for x in range(1<<d))
Path('validation.json').write_text(json.dumps(dict(seconds=time.perf_counter()-start,trials=res),indent=2)+'\n')
print('Native and mirrored runs agree. Secondary minima checked.')
