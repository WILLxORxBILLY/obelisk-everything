"""One terminal scalar for equality to a nonempty named alternating table."""
import math,json
from pathlib import Path
from itertools import combinations,product
from collections import Counter
from functools import cache
assert __debug__
def write(name,x):
    Path('data/'+name+'.json').write_text(json.dumps(x,separators=(',',':'))+'\n')
@cache
def pairs(n):return list(combinations(range(n),2))
def bit(M,i,j):return M[i]>>j&1
def B(M,x,y):
    t=0
    while x:
        a=x&-x;x-=a;t^=M[a.bit_length()-1]
    return (t&y).bit_count()%2
def gram(M,V):return tuple(sum(B(M,x,y)<<i for i,y in enumerate(V))for x in V)
def wedge(n,x,y):
    return sum((((x>>i&1)&(y>>j&1))^((x>>j&1)&(y>>i&1)))<<a for a,(i,j)in enumerate(pairs(n)))
def pack(M):return sum(bit(M,i,j)<<q for q,(i,j) in enumerate(pairs(len(M))))
def graph(n,E):
    a=[0]*n
    for i,j in E:a[i]|=1<<j;a[j]|=1<<i
    return tuple(a)
def unpack(n,r):return graph(n,[e for k,e in enumerate(pairs(n))if r>>k&1])
def comps(M):
    free=set(range(len(M)));C=[]
    while free:
        t=min(free);free.remove(t);q=[t]
        for j in q:
            for v in sorted(free):
                if bit(M,j,v):q.append(v);free.remove(v)
        C.append(q)
    return sorted(C,key=len,reverse=True)
def pivot(d,x):
    while x:
        i=x.bit_length()
        if i not in d:d[i]=x;return True
        x^=d[i]
    return False
def rank(R):
    d={}
    for x in R:pivot(d,x)
    return len(d)
def witnesses(M):
    """Compile from the EXPECTED table. Never consult the input being tested."""
    n=len(M);m=len(pairs(n));assert any(M)
    basis=[1<<i for i in range(n)]
    C=comps(M);anchor=C[0][0];prep=[]
    for c in C[1:]:
        i=c[0];prep.append([i,anchor]);basis[i]^=1<<anchor
    K=gram(M,basis);order,=comps(K)
    W=list(basis);old=[];gates=[];rows=[]
    for t,u in enumerate(order):
        if not t:old.append(u);continue
        running=u;pool=old.copy();d={}
        for s in range(t):
            def ok(i):
                if not B(M,W[running],W[i]):return False
                if t>1 and s==0 and not B(M,W[i],W[pool[-1]]):return False
                return pivot(d,W[i])
            # Feed the previous root to the new block no later than step 2.
            if t>1 and s==0 and B(M,W[running],W[pool[-1]]):
                j=pool[-1];assert pivot(d,W[j])
            elif t>1 and s==1 and gates[-1][1]!=pool[-1]:
                j=pool[-1];assert ok(j)
            else:j=next(i for i in pool if ok(i))
            gates.append([running,j,t])
            x=W[running];y=W[j]
            assert B(M,x,y)
            rows.append(wedge(n,x,y))
            W.append(x^y);running=len(W)-1
        assert len(d)==t
        old.extend([u]+list(range(len(W)-t,len(W))))
    assert len(rows)==rank(rows)==m
    assert rank([v|(wedge_square(n,v)<<n) for v in W])==m+n
    need={len(W)-1}
    for k in reversed(range(m)):
        assert k+n in need
        need.update(gates[k][:2])
    assert len(need)==m+n
    return dict(n=n,start=M,prep=prep,order=order,nodes=W,gates=gates,rows=rows)
def wedge_square(n,v):return sum(((v>>i&1)&(v>>j&1))<<a for a,(i,j) in enumerate(pairs(n)))
def run(c,H):
    V=c['nodes'][:len(H)];log=[]
    for i,j,_ in c['gates']:
        hit=B(H,V[i],V[j]);log.append(hit)
        V.append((V[i]^V[j])if hit else 0)
    return log
def banks():
    a=json.loads(Path('inputs.json').read_text())
    return {x:tuple(d['turn']['start'])for x,d in a.items()}
def program_cases():
    D=banks()
    D.update(Pair=(2,1),Fork=graph(3,[(0,1),(1,2)]),Triangle=(6,5,3),
             Dimer=graph(5,[(0,2),(1,3)]))
    return D
def proofs():
    out={}
    for key,G in program_cases().items():
        c=witnesses(G);n=len(G);m=len(c['rows']);p=pack(G);faults=[]
        for s in range(m):
            H=unpack(n,p^(1<<s));v=run(c,H)
            assert v[-1]==0 and v.index(0)==next(i for i,r in enumerate(c['rows'])if r>>s&1)
            faults.append(v)
        c.update(faults=faults);out[key]=c
        print(key,'roles',n,'prep',len(c['prep']),'tests',m,'triangular rank',rank(c['rows']),'all single faults rejected',len(faults))
    write('programs',out)
    for n in range(2,7):
        m=len(pairs(n));allG=[unpack(n,r)for r in range(1<<m)]
        for G in allG[1:]:
            c=witnesses(G)
            if n<=5:
                for H in allG:assert run(c,H)[-1]==(G==H)
        print(n,'all nonzero target certificates',len(allG)-1,'direct pairs',len(allG)*(len(allG)-1) if n<=5 else 0)
if __name__=='__main__':proofs()
