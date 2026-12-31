"""Construct the signed-chain tree, cotree pairing and two certified wirings."""
from collections import Counter
from pathlib import Path
from itertools import product, combinations
import json,sys
def parent(x):
    assert x>0
    if x>=13 and x+3==1<<x.bit_length():
        return x-1
    j=(x & ~(x<<1)).bit_length()-1
    return x^(1<<j)^((1<<j)>>1)
def edge(u,v):
    return (u,v) if u<v else (v,u)
def neighbors(x,n):
    yield x^1
    for i in range(n-1):
        if (x>>i)&3 in (1,2):
            yield x^(3<<i)
def edges(n):
    return [(x,y) for x in range(1<<n) for y in neighbors(x,n) if x<y]
def physical(w,n):
    a=[0]
    for i in reversed(range(n)):
        a.append((a[-1]+(1 if w>>i&1 else -1))%3)
    return a
def arm(u,v,n):
    return n-(u^v).bit_length()
def check_physical(w,n):
    s=physical(w,n)
    actual={}
    for j in range(n):
        t=s[:]
        t[j+1]=3-t[j]-t[j+1]  # third color
        if all(a!=b for a,b in zip(t,t[1:])):
            actual[j]=t
    assert actual=={arm(w,v,n):physical(v,n) for v in neighbors(w,n)}
def tree(n):
    return [(parent(x),x) for x in range(1,1<<n)]
def paired(N,C):
    """Pair edges inside each component, bottom up on a search tree."""
    adj=[[] for _ in range(N)]
    for a,b in C:adj[a].append(b);adj[b].append(a)
    seen=set()
    taken=set()
    singles=[]
    sizes=[]
    pairs=[]
    for root in range(N):
        if not adj[root] or root in seen:continue
        Q=[root]
        seen.add(root)
        par={root:None}
        for a in Q:
            for b in adj[a]:
                if b not in seen:
                    Q.append(b);seen.add(b);par[b]=a
        sizes.append(sum(len(adj[a]) for a in Q)//2)
        for v in reversed(Q):
            p=par[v]
            L=[b for b in adj[v] if b!=p and edge(v,b) not in taken]
            if len(L)%2 and p is not None:L.append(p)
            for b in L:
                assert edge(v,b) not in taken
                taken.add(edge(v,b))
            if len(L)%2:singles.append(edge(v,L.pop()))
            pairs.extend((v,a,b) for a,b in zip(L[::2],L[1::2]))
    assert taken==set(C)
    return pairs,singles,Counter(sizes)

def expected(n):
    # Positive-size cotree components after the changes.
    c=Counter()
    if n>=3:c[1]+=1
    if n>=4:c[4]+=n-3
    for j in range(3,n-1):
        c[(j+1)*2**(j-2)]+=n-j-1
    return c
def cycles(P):
    assert set(P)==set(P.values())
    seen=set()
    out=[]
    for a in sorted(P):
        if a in seen: continue
        q=[];b=a
        while b not in seen:
            q.append(b);seen.add(b);b=P[b]
        assert b==a
        out.append(q)
    return out
def service(R):
    return {(a,v):(v,b) for (v,a),b in R.items()}
def local(R):
    return {(v,a):(v,b) for (v,a),b in R.items()}
def wiring(n,pairs,singles):
    """Service S(a,v)=(v,R_v(a)). Insert adjacent pairs into one tour.
    Trace only at compile time to pick the second corner."""
    N=1<<n
    V=[[] for _ in range(N)]
    for v,a in tree(n):
        V[v].append(a);V[a].append(v)
    R={(v,a):b for v,r in enumerate(V) for a,b in zip(r,r[1:]+r[:1])}
    def add(v,a,b): # insert b immediately after a
        assert (v,b) not in R
        R[v,b]=R[v,a]
        R[v,a]=b
    for v,a,b in pairs:
        c=V[v][0]
        d=V[b][0]
        add(v,c,a); add(a,V[a][0],v)
        # The first insertion splits the tour. Which incoming corner
        # at v is on the cycle of the chosen corner at b?
        i,j=d,b
        for _ in range(len(R)):
            if j==v and i in (a,c):break
            i,j=j,R[j,i]
        else:raise AssertionError
        add(v,c if i==a else a,b)
        add(b,d,v)
    assert len(cycles(service(R)))==1
    swap=None
    if singles:
        [(v,a)]=singles
        c=V[v][0]
        add(v,c,a)
        add(a,V[a][0],v)
        swap=(v,c,a)
    return R,swap
def repair(R,swap):
    R=R.copy()
    if swap:
        v,c,a=swap
        R[v,c],R[v,a]=R[v,a],R[v,c]
    return R
def make(n):
    N=1<<n
    E=edges(n)
    T=set(tree(n))
    assert len(E)==(n+1)*N//4 and len(T)==N-1 and T<=set(E)
    assert all(x<y for x,y in T)
    C=[e for e in E if e not in T]
    P,S,count=paired(N,C)
    assert count==expected(n) and S==([(4,5)] if n>=3 else [])
    R,swap=wiring(n,P,S)
    H=repair(R,swap)
    assert set(R)=={t for a,b in E for t in ((a,b),(b,a))}
    before=cycles(service(R));after=cycles(service(H))
    assert len(before)==1+len(S) and len(after)==1
    assert len(cycles(local(R)))==N and len(cycles(local(H)))==N+len(S)
    if swap:
        assert H[4,5]==5
    return dict(n=n,edges=E,tree=sorted(T),pairs=P,extra=S,swap=swap,
                local=[[v,a,b] for (v,a),b in sorted(R.items())],
                faces=[len(x) for x in before],period=len(after[0]))
def board(n):
    R=make(n)
    return repair({(v,a):b for v,a,b in R['local']},R['swap'])
def simple(n):
    R={}
    for v in range(1<<n):
        adj=sorted(neighbors(v,n))
        for a,b in zip(adj,adj[1:]+adj[:1]):R[v,a]=b
    return [len(t) for t in cycles(service(R))]
def main():
    data=[]
    print('n | V E beta | pairs | orbits before | local swap (vertex, two inputs) | period | naive F')
    for n in range(1,13):
        for w in range(1<<n):check_physical(w,n)
        a=make(n)
        if n<=8:data.append(a)
        N=1<<n;M=len(a['edges'])
        print(n,'|',N,M,M-N+1,'|',len(a['pairs']),'|',a['faces'],'|',a['swap'],'|',a['period'],'|',len(simple(n)))
    p=Path('boards.json')
    body=json.dumps(data,separators=(',',':'))+'\n'
    if '--write' in sys.argv:p.write_text(body)
    assert p.read_text()==body
    for n in [13,14,15,16]:
        N=1<<n
        C=[(x,y) for x in range(N) for y in neighbors(x,n) if x<y and parent(y)!=x]
        P,S,count=paired(N,C)
        assert count==expected(n) and S==[(4,5)]
        print(n,'tree only | pairs',len(P),'odd',S)
if __name__=='__main__':main()
