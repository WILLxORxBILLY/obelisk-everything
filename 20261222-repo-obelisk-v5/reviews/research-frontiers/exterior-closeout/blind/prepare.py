import hashlib, json, secrets
from pathlib import Path
import numpy as np
from gram import overlap, PAIRS

seed=secrets.randbits(128)
rng=np.random.default_rng(seed)
norms=np.sqrt([float(overlap(p,p)) for p in PAIRS])
G=np.array([[float(overlap(p,q)) for q in PAIRS] for p in PAIRS])/np.outer(norms,norms)
d=np.array([0.,-1,1,1,-1,0])
B=np.zeros((8,6))
for j,(i,k) in enumerate(PAIRS): B[i,j]=B[k+4,j]=1
rows=[]
for group,(low,high) in enumerate([(1/3888,1.25/3888),(2/3888,1)],1):
    while True:
        c=rng.normal(size=6)
        c=c/np.sqrt(c@G@c)
        v=c-2*((c@G@d)/(d@G@d))*d
        gap=abs(c[2]**2-v[2]**2)/972
        if low<=gap<=high: break
    assert np.max(abs(B@(c-v))) < 2e-15 and abs(v@G@v-1)<2e-15
    for x in [c,v]:
        rows.append(dict(pair=group,coeff=x.tolist(),noise=rng.uniform(-1e-6,1e-6,2).tolist()))
rng.shuffle(rows)
data=(json.dumps(dict(seed=str(seed),rows=rows),sort_keys=True,indent=2)+'\n').encode()
with Path('sealed/key.json').open('xb') as f:f.write(data)
digest=hashlib.sha256(data).hexdigest()
with Path('public/commitment.txt').open('x') as f:f.write(digest+'\n')
print('preparation SHA-256',digest)
