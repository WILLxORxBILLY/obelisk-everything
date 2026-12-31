"""Site-token experiment. Test fixed panels against every unknown numbering."""
from model import *
import numpy as np
from pathlib import Path
from functools import lru_cache
def observations():
    P=np.array(list(permutations(range(8))))
    I,J=np.array(pairs).T
    ds=[]
    for E in examples:
        D=np.array(length(E),dtype=np.uint8)
        ds.append(np.unique(D[P[:,I],P[:,J]],axis=0))
    return ds
M=(1<<28)-1
def conflicts(m):
 C=set()
 for i,j in combinations(list(ones(m)),2):
  a,b=pairs[i];c,d=pairs[j]
  if len({a,b,c,d})==4:
   for e in [[(a,c),(b,d)],[(a,d),(b,c)]]:
    val=mask(e)&~m
    if not val:return None
    C.add(val)
 return C
def clash(ds,m,l,full):
    # Base-eight packed distances and one-bit comparisons, up to 63 bits in first pass.
    I=list(ones(M^m^l))
    J=list(ones(l))
    C=[(D==1).astype('uint8') for D in ds]
    if len(I)+3*len(J)<=63:
        alt=2**np.arange(len(I),dtype='uint64')
        w=2**np.arange(len(I),len(I)+3*len(J),3,dtype='uint64')
        H=[A[:,I]@alt+D[:,J]@w for A,D in zip(C,ds)]
    else:
        H=[np.concatenate((A[:,I],D[:,J]),axis=1) for A,D in zip(C,ds)]
        H=[np.ascontiguousarray(x).view('V'+str(x.shape[1])).ravel() for x in H]
    def bad(i,j,a,b):
        x,y=ds[i][a],ds[j][b]
        return sum(1<<k for k in I if x[k]!=y[k])
    for i,j in combinations(range(3),2):
        r,U,V=np.intersect1d(H[i],H[j],return_indices=True)
        if len(r):return bad(i,j,U[0],V[0])
    if full:
        for i,s in enumerate(H):
            ix=s.argsort();z=s[ix]
            hits=np.where(z[:-1]==z[1:])[0]
            if hits.size:
                t=hits[0]
                return bad(i,i,ix[t],ix[t+1])
    return None

def minhit(C):
    # Throw out supersets, then branch on one actual uncovered pair.
    if 0 in C:return None
    small=[]
    for h in sorted(C,key=lambda h:(h.bit_count(),h)):
        if not any(h&g==g for g in small):small.append(h)
    @lru_cache(None)
    def search(U):
        if not U:return 0
        choices=(1<<i for i in ones(U[0]))
        return min((b|search(tuple(t for t in U if not t&b)) for b in choices),
                   key=lambda x:(x.bit_count(),x))
    return search(tuple(small))
def price(m,full,D,kind,adj,weights):
    # Sort by all surviving contact tests. Each pair of distinct goals
    # still tied must be separated by some additional distance test.
    s=adj & (M^m)
    ix=s.argsort()
    y=s[ix]
    cut=np.where(np.diff(y)!=0)[0]+1
    start=np.r_[0,cut];end=np.r_[cut,len(s)]
    constraints=set()
    for j in np.where(end-start>1)[0]:
        for a,b in combinations(ix[start[j]:end[j]],2):
            if not full and kind[a]==kind[b]:continue
            h=int((D[a]!=D[b])@weights)&~m
            if not h:return None
            constraints.add(h)
    return minhit(constraints)
def solve():
    ds=observations()
    D=np.concatenate(ds)
    kind=np.repeat(np.arange(3),list(map(len,ds)))
    weights=2**np.arange(28,dtype='uint32')
    adj=(D==1)@weights
    assert len(np.unique(adj))==51240
    print('Distinct token tables',list(map(len,ds)))
    allm=list(map(int,Path('evidence/graphs.txt').read_text().split()))
    assert max(m.bit_count() for m in allm if conflicts(m)!=None)==11
    result=[]
    for full,K in [(False,range(7,12)),(True,range(1,5))]:
        for k in K:
            res=(29,0,0)
            for m in allm:
                if m.bit_count()!=k or conflicts(m)==None:continue
                if full and max(x.bit_count() for x in rows(edges(m)))>1:continue
                guess=minhit(conflicts(m))
                if guess.bit_count()>=res[0]:continue
                val=price(m,full,D,kind,adj,weights)
                if val is not None:res=min(res,(val.bit_count(),val,m))
                if res[0]==0:break
            if res[0]<29:
                assert clash(ds,res[2],res[1],full) is None
                result.append([int(full),28-k,*res])
            print('layout' if full else 'shape',28-k,res if res[0]<29 else 'impossible',flush=True)
    return result
if __name__=='__main__':
    import json
    assert __debug__
    Path('evidence/panels.json').write_text(json.dumps(solve(),indent=2)+'\n')
