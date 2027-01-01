"""Finite eliminations independent of number of roles. Reuse the verified CP12 tables."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path.cwd()))
from signed import *
prev=Path('../12')
c=json.loads((prev/'wide.json').read_text())
H=tuple(c['H']);Z=(25,18,20,9,23)
V=[tuple(x) for x in c['pairs']]
U=[tuple(x) for x in c['unit']]
P=[v&63 for v in five]
p=tab(P)
t=[sum(B(x,a)<<i for i,a in enumerate(P)) for x in range(64)]
def matrix(C,n):
    G=[[H if i==j else None for j in range(n)] for i in range(n)]
    for (i,j),v in zip(combinations(range(n),2),C,strict=True):
        G[i][j]=v;G[j][i]=transpose(v)
    return [sum(G[i][j][l]<<(5*i) for i in range(n)) for j in range(n) for l in range(5)]
def first(C,n,cut=6):
    g=matrix(C,n)
    M=[tab(g[i:i+5]) for i in range(0,5*n,5)]
    seen=set();queue=[(x,0,x,[]) for x in range(64)]
    for x,z,start,w in queue:
        if len(w)==cut:break
        for i,m in enumerate(M):
            v=t[x]^((z>>(i*5))&31)
            y=x^p[v];a=z^m[v]
            if Q(y)!=Q(x):return [start,w+[i]]
            if (y,a) not in seen:seen.add((y,a));queue.append((y,a,start,w+[i]))
def direct(C,n,x,w):
    G=matrix(C,n);L=sum(sections(G),[])
    assert gram([L])==G
    W=[[a+(b<<6) for a,b in zip(P,L[j:j+5])] for j in range(0,5*n,5)]
    for s in W:
        assert all(not B(a,b) for a,b in combinations(s,2))
        assert all(walk(s,i)%64==d[i] for i in range(64))
    path=[x]
    for i in w:path.append(walk(W[i],path[-1]))
    assert Q(path[0])!=Q(path[-1]%64)
    return dict(rank=rank(G),actors=W,word=w,path=path,labels=[Q(x%64) for x in path])
def main():
    assert [x^y for x,y in zip(H,Z)]==base(5)
    assert len(U)==4 and len(V)==12
    out=[]
    for u in U[2:]:
        M=[x^y for x,y in zip(H,u)]
        assert M==transpose(M) and rank(M)==2 and not any(lin(M,x) for x in M)
        # three possible masks. The fourth has real failures.
        fail=[sum(Q(x)!=Q(x^a*p[t[x]]^b*p[lin(M,t[x])]) for x in range(64)) for a,b in product(range(2),repeat=2)]
        assert fail==[0,0,0,16]
        log=[]
        for v in V:
            w=first([u,Z,Z,Z,Z,v],4)
            assert (w is None)==(v in (H,u,Z))
            log.append(w)
        C=[u]+[Z]*7+[H,H]
        w=first(C,5)
        assert len(w[1])==6
        out.append(dict(block=u,L=M,fail=fail,quad=log,bad=direct(C,5,*w)))
    print(json.dumps(out,indent=1))
if __name__=='__main__':main()
