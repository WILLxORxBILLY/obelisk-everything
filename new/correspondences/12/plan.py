import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from models import *
def setup(V,i,h,limit=5):
    loc=[k for k,r in enumerate(V) if k!=i and r not in h]
    s=tuple(V[k] for k in loc)
    x=V[i];u=h[0]^h[2];v=h[1]^h[3];p=x^h[0]^h[1]
    flag=[b(a,u)*b(a,v)*(1+b(a,p)) for a in range(256)]
    Q=deque([(s,[])])
    seen={s}
    while Q:
        L,w=Q.popleft()
        for j,k in combinations(range(3),2):
            r,m=L[j],L[k]
            if flag[r] and flag[r]==flag[m] and not b(r,m):
                return w,[loc[j],loc[k]],L
        if len(w)>=limit:continue
        for a,y in enumerate(V):
            if a in loc:y=L[loc.index(a)]
            for k,z in enumerate(L):
                if b(y,z):
                    N=L[:k]+(y^z,)+L[k+1:]
                    if N not in seen:
                        seen.add(N);Q.append((N,w+[(a,loc[k])]))
if __name__=='__main__':
 for row in [banks[2],banks[7]]:print(setup(row['final'],7,H))
 ctr=Counter()
 for tag,p,i,prep,V,h in fixtures():
    z=setup(V,i,h)
    if z:ctr[len(z[0])]+=1
    else:ctr[99]+=1
 print(ctr)
