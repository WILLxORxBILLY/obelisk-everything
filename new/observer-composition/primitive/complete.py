"""Two independent finite completions. Only requested old comparisons
are fixed. The second method appends a row and an actual reciprocal column."""
import json
from itertools import combinations
from collections import Counter
from pathlib import Path

def from_edges(n,edges):
    D=[0]*n
    for i,j in edges:
        D[i]|=1<<j
        D[j]|=1<<i
    return D
def restricted(D):
    # One representative expression per restriction to old probes.
    reps={d:1<<i for i,d in enumerate(D)}
    m=list(reps)
    for i,x in enumerate(m):
        for j in range(i):
            y=m[j]
            if (x&reps[y]).bit_count()%2 and x^y not in reps:
                reps[x^y]=reps[x]^reps[y]
                m.append(x^y)
    return reps
def add(D,i,j):
    B=D.copy()
    u=D[i]^D[j]
    for k in range(len(D)): B[k]|=(u>>k&1)<<len(D)
    B.append(u)
    return B
def grow(D):
    # New rows are chosen by the actual disagreements. No quotienting
    # of initial item names, including names with identical rows.
    B=D.copy()
    for i in range(1,1<<len(D)):
        if i>=len(B):break
        for j in range(i):
            if B[i]>>j&1 and B[i]^B[j] not in B:B=add(B,i,j)
    return B
def certify(D,B):
    n,m=len(D),len(B)
    mask=(1<<n)-1
    assert [r&mask for r in B[:n]]==D
    assert len(set(x&mask for x in B))==len(set(B))
    assert len(B)-n==len(set(B))-len(set(D))
    # For each primitive label get its set of separated probe pairs.
    # Checking every row as a candidate is independent of the construction.
    sep=[sum(1<<k for k,(i,j) in enumerate(combinations(range(m),2)) if (r>>i&1)!=(r>>j&1)) for r in B]
    for i,x in enumerate(B):
        assert not (x>>i&1)
        for j,y in enumerate(B[:i]):
            assert (x>>j&1)==(y>>i&1)
            if not x>>j&1:continue
            A,C=sep[i],sep[j]
            valid={B[t] for t,H in enumerate(sep) if not H&~(A|C) and H&~A and H&~C}
            assert valid=={x^y}
def test(D):
    rep=restricted(D)
    E=grow(D)
    certify(D,E)
    mask=(1<<len(D))-1
    assert set(rep)=={x&mask for x in E}
    for i,x in enumerate(E):
        w=rep[x&mask]
        assert all((y&w).bit_count()%2==(x>>j&1) for j,y in enumerate(E))
    return E
def spoiler(B):
    # Add one probe for each old label plus a probe that misses every old label.
    n=len(B)
    C=B.copy()+[0]*(n+1)
    for i in range(n):
        C[i]|=1<<(n+i)
        C[n+i]|=1<<i
    for i,j in combinations(range(n),2):
        if B[i]>>j&1:
            for k in range(n):
                if k not in (i,j):
                    assert C[i]>>(n+k)&1==C[j]>>(n+k)&1==C[i]>>(2*n)&1==C[j]>>(2*n)&1==0
                    assert (C[k]>>(n+k)&1) and not (C[k]>>(2*n)&1)
    return C
def run():
    data={}
    for n in range(2,6):
        E=list(combinations(range(n),2))
        sizes=Counter()
        for word in range(1,1<<len(E)):
            D=from_edges(n,[e for i,e in enumerate(E) if word>>i&1])
            sizes[len(test(D))-n]+=1
        data[n]=dict(sorted(sizes.items()))
        print(n,'old items, number added -> number of tables',data[n],flush=True)
    samples={}
    for key,n,E in [('Edge',2,[(0,1)]),('Triangle',3,[(0,1),(0,2),(1,2)]),
       ('Triangle and tail',4,[(0,1),(1,2),(0,2),(2,3)]),
       ('Path',4,[(0,1),(1,2),(2,3)]),('Cycle',5,[(i,(i+1)%5) for i in range(5)])]:
        D=from_edges(n,E)
        B=test(D)
        print(key,n,'->',len(B))
        samples[key]=dict(rows=D,completion=B)
    B=samples['Triangle']['completion']
    C=spoiler(B)
    F=test(C)
    L=spoiler(F)
    print('Closed -> spoil -> closed -> spoil',*[len(T) for T in [B,C,F,L]])
    Path('evidence/completions.json').write_text(json.dumps(dict(histograms=data,samples=samples,stages=[B,C,F,L]),indent=1)+'\n')
if __name__=='__main__':run()
