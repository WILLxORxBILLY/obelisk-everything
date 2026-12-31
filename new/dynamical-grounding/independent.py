"""Independent transfer and extra-reading check, direct propagation only."""
import numpy as np
import json
from fractions import Fraction as F
from itertools import combinations,permutations
from pathlib import Path
assert __debug__
def run():
    masks=[int(s.split()[0]) for s in Path('source/pins.tsv').read_text().splitlines()[1:]]
    j=masks.index(59647201)
    G=np.zeros((len(masks),8,8),np.uint8)
    for i,(a,b) in enumerate(combinations(range(8),2)):
        G[:,a,b]=G[:,b,a]=np.array([(v>>i)&1 for v in masks])
    V=G[:,:,:5].copy()
    blocks=[]
    for _ in range(16):
        V=(G@V)&1
        blocks.append(V[:,:5].copy())
    keys=np.stack(blocks,axis=1)
    assert len({z.tobytes() for z in keys})==7252
    differences=keys^keys[j]
    for t in [1,2,16]:
        inputs=np.array([[(i>>k)&1 for i in range(1,32)]for k in range(5)],dtype=np.uint8)
        ties=np.logical_not(np.any((differences[:,:t]@inputs)&1,axis=(1,2)))
        count=ties.astype('int32').T@ties.astype('int32')
        assert np.diag(count).min()=={1:128,2:36,16:32}[t]
        assert np.count_nonzero(count==1)=={1:0,2:180,16:324}[t]
    # Mark every subset of every rival's agreement word by downward closure.
    bits=np.concatenate([differences[:,:2,:,i].reshape(-1,10) for i in [0,3]],axis=1)
    agreement=(1-bits)@(1<<np.arange(20))
    marked=np.zeros(1<<20,dtype=bool);marked[np.delete(agreement,j)]=True
    for i in range(20):
        t=marked.reshape(-1,2,1<<i)
        t[:,0]|=t[:,1]
    success=np.flatnonzero(~marked)
    counts=np.bincount(np.bitwise_count(success))
    assert not any(counts[:10]) and counts[10]==43
    print('Direct binary matrix recurrence and all 1048576 tap subsets verified.')
def solve(a,y):
    z=[list(map(F,u))+[b]for u,b in zip(a,y)]
    for k in range(len(a)):
        if all(r[k]==0 for r in z[k:]):return None
        j=next(i for i in range(k,len(a)) if z[i][k])
        z[j],z[k]=z[k],z[j]
        for i in range(k+1,len(a)):
            s=z[i][k]/z[k][k]
            z[i]=[x-s*y for x,y in zip(z[i],z[k])]
    x=[]
    for i in reversed(range(len(z))):
        x.insert(0,(z[i][-1]-sum(a*b for a,b in zip(z[i][i+1:-1],x)))/z[i][i])
    return x
def direct():
    d=json.load(open('source/peer/six.json'))
    D=json.load(open('data/placements.json'))
    # Raw positive controls are independent of the calculated prefix recurrence.
    w=d['six_bin_controls']
    trial=lambda i,t:[2*F(x['gap'][t][i]) for x in w]
    b=[trial(i,t)[1] for t,i in d['row_ti']]
    values=[]
    for p in permutations(range(5),3):
        z=solve([trial(p[i],t) for t,i in d['row_ti']],b)
        if z:values.append([''.join(map(str,p)),str(sum(x*y for x,y in zip(z,trial(p[2],4))))])
    assert D==values
    f=[abs(F(y)-F('15/256')) for p,y in D if p not in ['012','432']]
    print('Positive half-pair records recover all 32 predictions. Smallest nonzero separation',min(f))
if __name__=='__main__':run();direct()
