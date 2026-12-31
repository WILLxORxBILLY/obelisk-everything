"""All deadline-four left bases, all legal Q5 pairs, calibrated binary information."""
from itertools import combinations,combinations_with_replacement as mult
from collections import defaultdict
import json,sys,math
from pathlib import Path
import sympy as sp
import numpy as np
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'08'))
from finite import run,rows
from pairfold import trace
assert __debug__
schedule=[(t,i)for t in range(1,5)for i in range(3)]
pool=rows(5,schedule)
bases=[z for z in combinations(range(12),10) if sp.Matrix([pool[i] for i in z]).det()]
state=list(mult(range(6),2))
def unit(i,j):
    w=[[0]*6 for _ in range(6)]
    w[i][j]=1
    h=trace(w,4)
    return [int(h[t][l]*256) for t,l in schedule]
u=np.array([unit(i,j) for i,j in state])
fib=defaultdict(list)
for w in mult(range(21),5):
    fib[tuple(state[i][0]for i in w),tuple(sorted(state[i][1]for i in w))].append(w)
pairs=[p for f in fib.values() for p in combinations(f,2)]
A,B=np.moveaxis(u[np.array(pairs)].sum(axis=2),1,0)
L,H=np.minimum(A,B),np.maximum(A,B)
D=H-L
gap=[int(D[:,z].max(axis=1).min())for z in bases]
exact=run(5,5)
assert json.dumps(exact,default=str)==Path('six.json').read_text().strip()
assert max(gap)==4
out=dict(bases=bases,gap=gap,schedule=schedule,pairs=len(pairs),rows=[])
# H^2 = 2-2*(sqrt(a)+sqrt(b))/den. Integer sqrt gives rigorous enclosures.
for bits in [8,9,10,11,12,16,None]:
    den=1280*2**(bits or 0)
    def score(l,h):
        i,j=int(l)*den//1280,int(h)*den//1280
        if bits:i+=1280;j-=1280
        if i>=j:return 0,0
        v,w=i*j,(den-i)*(den-j)
        s=math.isqrt(v*10**40)+math.isqrt(w*10**40)
        # Return integers in 10^-17 units, outward rounded.
        return (2*(den*10**20-s-2)//(den*1000),-(-2*(den*10**20-s)//(den*1000)))
    keys,inv=np.unique(L*1281+H,return_inverse=True)
    scores=np.array([score(*divmod(int(k),1281))for k in keys],dtype='int64')[inv.reshape(L.shape)]
    bounds=[scores[:,z,:].max(axis=1).min(axis=0).tolist() for z in bases]
    lo=max(x for x,y in bounds)
    winners=[i for i,(x,y)in enumerate(bounds)if y>=lo]
    assert all(bounds[i][0]==lo for i in winners)
    # Independently check exact equality among possible winners by the two radicands.
    if lo:
        def radicals(l,h):
            i,j=int(l)*den//1280,int(h)*den//1280
            if bits:i+=1280;j-=1280
            return tuple(sorted((i*j,(den-i)*(den-j))))
        possible=np.where((scores[:,:,0]<=max(v[1] for v in bounds))&(scores[:,:,1]>=lo))
        R=set(radicals(l,h) for l,h in zip(L[possible],H[possible]))
        assert len(R)==1,R
    out['rows'].append(dict(bits=bits,bounds=bounds,winners=winners,radicals=sorted(R) if lo else [],den=den))
    print(bits,len(pairs),len(bases),lo,winners,file=sys.stderr)
print(json.dumps(out,separators=(',',':')))
