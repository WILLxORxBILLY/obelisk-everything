"""All unrestricted futures by partition refinement, independent of the recovery proof."""
from relation import *
import numpy as np
def census(n):
    E=list(combinations(range(n),2));size=1<<len(E)
    index={p:k for k,p in enumerate(E)}
    def addr(i,j):return index[tuple(sorted((i,j)))]
    A=np.arange(size,dtype=np.int32)
    def trans(i,j):
        t=A.copy()
        for k in set(range(n))-{i,j}:
            t^=((A>>addr(i,j))&(A>>addr(i,k))&1)<<addr(j,k)
        assert np.all(t[t]==A)
        return t
    acts=list(permutations(range(n),2))
    T=[trans(*a) for a in acts]
    M=[masked(n,x) for x in range(size)]
    idx={v:j for j,v in enumerate(M)}
    p=[0,1,*range(2,n)]; path=idx[chain(n,p)];cut=idx[chain(n,p[:-1])]
    C=A&1; sizes=[2]; witness=[C[path]==C[cut]]
    while True:
        z=np.stack([C]+[C[t] for t in T],axis=1)
        unique,labels=np.unique(z.view('V'+str(z.strides[0])),return_inverse=True)
        if len(unique)==sizes[-1]:break
        C=labels.reshape(-1);sizes.append(len(unique));witness.append(C[path]==C[cut])
    count=tally(n)
    assert len(set(C[1::2]))==count['hot']
    assert len(set((visible(m),int(c)) for m,c in zip(M,C)))==sizes[-1]==count['classes']
    if n>=3:assert witness==[True]*(n-1)+[False]
    print('depth classes',n,sizes,'hot classes',count['hot'])
    return dict(**count,depth=sizes)
def cold(k):
    # Given the ordered list of removed internal vertices, enumerate every possible
    # target that survives at each stage. Exhaust target schedules for k <= 5.
    V=tuple(range(2,k+2));ends=(0,1)
    def expand(targets):
        paths={(0,1)}
        for i,t in reversed(list(zip(V,targets))):
            out=set()
            for p in paths:
                h=p.index(t)
                for j in [h,h+1]:
                    if 0<j<len(p):out.add(p[:j]+(i,)+p[j:])
            paths=out
        return paths
    best=0
    P=[(0,*p,1) for p in permutations(V)]
    graphs={p:chain(k+2,p) for p in P}
    for targets in product(*(ends+V[i+1:] for i in range(k))):
        w=list(zip(V,targets))
        pred=expand(targets)
        actual={p for p,M in graphs.items() if tap(cross(M,w))}
        assert pred==actual
        best=max(best,len(pred))
    assert best==2**(k-1)
    print('cold',k,'internal roles, largest cover',best,'of',len(P))
    return best
def coldCover(k):
    # Realizable disjoint cover by subtrees that each admit both orders
    # of two adjacent blocks when the pivot is between them.
    # Here use a single maximal insertion family and all label permutations.
    P=list(permutations(range(k)))
    idx={p:j for j,p in enumerate(P)}
    patterns=[]
    for p in P:
        groups=[(p[-1],)]
        for u,v in zip(p[-2::-1],p[:0:-1]):
            groups=[a[:j]+(u,)+a[j:] for a in groups for j in [a.index(v),a.index(v)+1]]
        patterns.append(sum(1<<idx[g] for g in groups))
    rem=(1<<len(P))-1;sel=[]
    while rem:
        i=max(range(len(P)),key=lambda a:(patterns[a]&rem).bit_count())
        sel.append(P[i]);rem&=~patterns[i]
    return sel
def main():
    counts=[census(n)for n in range(2,7)]+[tally(n)for n in (7,8)]
    for k in range(1,6):cold(k)
    colddata=[]
    for k in range(1,8):
        sel=coldCover(k)
        print('explicit cold cover',k,len(sel))
        colddata.append(dict(k=k,orders=sel))
    write('census',dict(counts=counts,cold=colddata))
if __name__=='__main__':main()
