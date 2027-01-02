"""Optimal prescribed clean F18 words. Rows are little-endian integers."""
from zero import dot,pack,rank,split,solve,ones,indices,total,edge,combinations
from itertools import product
import json

def eye(n):return tuple(1<<i for i in range(n))
def row(x,A):return total(A[i] for i in indices(x))
def col(A,x):return pack(dot(a,x) for a in A)
def outer(v,d,t):return tuple(d*(v>>j&1) for j in range(t))
def plus(A,B):return tuple(x^y for x,y in zip(A,B))

def span(B,x):
    """Canonical reduced basis for B + <x>."""
    for b in B:
        if x>>(b.bit_length()-1)&1:x^=b
    if not x:return B
    return tuple(sorted([b^(x*(b>>(x.bit_length()-1)&1)) for b in B]+[x],reverse=True))

def factor(F,G):
    """Return elementary prepared transvections, then expand each into two turns."""
    ops=[]
    D=plus(F,G)
    price=rank(D)
    while any(D):
        j=next(indices(next(x for x in D if x)))
        y,z=col(F,1<<j),col(G,1<<j)
        # ell in rowspace D hits e_j and F^{-1} G e_j
        w=solve(F,[(z>>i)&1 for i in range(len(F))])
        coeff=solve([col(D,1<<j),col(D,w)],[1,1])
        ell=row(coeff,D)
        u=solve([col(F,i) for i in eye(len(F))],[(ell>>i)&1 for i in range(len(F))])
        assert dot(u,y)==dot(u,z)==1
        ops.append((u,y^z))
        F=plus(F,outer(y^z,ell,len(F)))
        D=plus(F,G)
    assert len(ops)==price
    return ops

def normalize(b,requests):
    S=[b]
    for a in requests:
        if a!=S[-1]:S.append(a)
    if len(S)>1 and S[-1]==b:S.pop()
    return S

def fallback(n,S):
    """A polynomial schedule within 2 bit_length(h) turns of 2k."""
    I,R=split(S)
    P=[ones([S[i] for i in I])]
    miss=[a for a in S if not dot(a,P[0])]
    while miss:
        p=0
        for j in range(n):
            group=[a for a in miss if a.bit_length()==j+1]
            if 2*sum(dot(a,p) for a in group)<len(group):p|=1<<j
        P.append(p)
        miss=[a for a in miss if not dot(a,p)]
    F=eye(n)
    targets=[F]
    for a,d in zip(S,edge(S)):
        p=next(x for x in P if dot(a,x))
        if dot(d,p):
            y=next(x for x in P if dot(a^d,x))
            p=y if dot(a,y) else p^y
        F=plus(F,outer(col(F,p),d,n))
        targets.append(F)
    targets[-1]=eye(n)
    return targets

def quotient(K,k,q):
    """Independent edge coefficient rows starting with all ones."""
    Z=[(1<<k)-1]
    for x in K:
        if rank(Z+[x])>len(Z):Z.append(x)
    # Enumerate subspace bases in the quotient by <ones>.
    for L in combinations(range(1,1<<(len(Z)-1)),q-1):
        if rank(L)==q-1:yield [Z[0]]+[row(l,Z[1:]) for l in L]

def kernel_search(n,S,budget,stats):
    k=len(S)
    D=edge(S)
    I,R=split(S)
    K=split(D)[1]
    for t in range(1,min(n,len(K)+budget)+1):
        for g in range(max(0,t-len(K)),min(budget,t-1)+1):
            q=t-g
            for C in quotient(K,k,q):
                out=walk(n,S,I,R,D,t,g,C,budget,stats)
                if out is not None:return out
    return None

def walk(n,S,I,R,D,t,g,C,budget,stats):
    k=len(S)
    q=t-g
    unit=eye(t)
    # State: restricted prefix, relation checks, span of projections,
    # span of invisible columns, number of paid extra summands.
    init=(unit,tuple(r&1 for r in R),(1,),(),0)
    states={init:None}
    layers=[]
    stats['systems']+=1
    extra=[(w<<q,l) for w in range(1,1<<g) for l in range(1<<t)]
    for i in range(k):
        layers.append(states)
        nxt={}
        base=pack(r>>i&1 for r in C)
        for key in states:
            F,sy,Z,W,c=key
            stats['states']+=1
            for z in ([1] if i==k-1 else range(1,1<<t)):
                H=sy if i==k-1 else tuple(x^(z*((r>>(i+1))&1)) for x,r in zip(sy,R))
                if i==k-1 and any(H):continue
                L=span(Z,z)
                for top in range(1<<g):
                    v=base|(top<<q)
                    G=plus(F,outer(v,F[0]^z,t))
                    for cost in range(budget-c+1 if g else 1):
                        for E in product(extra,repeat=cost):
                            B,T=G,W
                            for w,l in E:
                                B=plus(B,outer(w,l,t))
                                T=span(T,w)
                            if len(T)+budget-c-cost<g or rank(B)<t:continue
                            if i==k-1 and (B!=unit or len(T)!=g or len(L)+n-len(I)<t):continue
                            nxt.setdefault((B,H,L,T,c+cost),(key,v,E))
        states=nxt
        stats['peak']=max(stats['peak'],len(nxt))
        if not states:return None
    key=next(iter(states))
    Z=key[2]
    chain=[]
    for prev in reversed(layers):
        key,v,E=states[key]
        chain.append((key[0][0],v,E))
        states=prev
    chain.reverse()
    return realize(n,S,D,I,t,q,Z,chain)

def realize(n,S,D,I,t,q,Z,chain):
    # Extend the row-to-projection map onto the missing dimensions.
    A=[S[i] for i in I]
    projected=[chain[i][0] for i in I]
    for j in eye(n):
        if rank(A+[j])>len(A):
            x=next((e for e in eye(t) if len(span(Z,e))>len(Z)),0)
            Z=span(Z,x)
            A.append(j)
            projected.append(x)
    P=[solve(A,[(x>>j)&1 for x in projected]) for j in range(t)]
    assert rank(P)==t
    assert all(col(P,a)==x for a,(x,v,E) in zip(S,chain))
    # P lists physical columns. Extend the extra rows on a complement
    # so their total cancels the main edge updates.
    B=P[:]
    for j in eye(n):
        if rank(B+[j])>len(B):B.append(j)
    extras=[(w,l) for _,_,E in chain for w,l in E]
    vals=[[(l>>j)&1 for j in range(t)] for w,l in extras]
    for x in B[t:]:
        rhs=total(v for d,(_,v,_) in zip(D,chain) if dot(x,d))
        assert rhs%(1<<q)==0
        vec=solve([pack(w>>j&1 for w,l in extras) for j in range(q,t)],[(rhs>>j)&1 for j in range(q,t)])
        for j,a in enumerate(vals):a.append((vec>>j)&1)
    e=iter([solve(B,a) for a in vals])
    M=eye(n)
    targets=[M]
    for a,d,(_,v,E) in zip(S,D,chain):
        assert row(S[0],M)==a and rank(M)==n
        M=plus(M,outer(row(v,P),d,n))
        for w,l in E:M=plus(M,outer(row(w,P),next(e),n))
        targets.append(M)
    assert M==eye(n)
    return targets

def frames(n,b,a):
    # Express input covectors in a basis starting with b. Its image starts
    # with a and the other rows must complete it to an ordered basis.
    v=b&-b
    def grow(B):
        if len(B)==n:
            it=iter(B[1:])
            F=[0 if x==v else next(it) for x in eye(n)]
            F[v.bit_length()-1]=a^row(b,F)
            yield tuple(F)
            return
        for x in range(1,1<<n):
            if rank(B+[x])>len(B):yield from grow(B+[x])
    yield from grow([a])

def bellman(n,S,stats):
    stages=[{eye(n):(0,None)}]
    for i,a in enumerate(S[1:]+S[:1]):
        prev=stages[-1]
        dest={}
        for G in ([eye(n)] if i==len(S)-1 else frames(n,S[0],a)):
            dest[G]=min((c+rank(plus(F,G)),F) for F,(c,_) in prev.items())
        stats['peak']=max(stats['peak'],len(dest))
        stats['states']+=len(dest)
        stages.append(dest)
    path=[eye(n)]
    for stage in stages[:0:-1]:path.append(stage[path[-1]][1])
    return path[::-1]

def compile_order(n,b,requests):
    S=normalize(b,requests)
    if not all(0<x<1<<n for x in S):raise ValueError('nonzero n-bit masks required')
    k=len(S)
    stats=dict(systems=0,states=0,peak=0)
    if k==1:best=[eye(n)]
    else:
        best=fallback(n,S)
        cap=sum(rank(plus(F,G)) for F,G in zip(best,best[1:]))-k
        assert 0<=cap<=(k-rank(S)).bit_length()
        if cap and rank(S)==2:
            # The induced action on the two-dimensional question span
            # is a product of k transpositions fixing the first question.
            assert cap==1 and k%2
            stats["rank_two"]=True
            cap=0
        if cap and k-rank(S)>n:
            stats["bellman"]=True
            best=bellman(n,S,stats)
            cap=0
        for excess in range(cap):
            out=kernel_search(n,S,excess,stats)
            if out is not None:
                best=out
                break
    blocks=[factor(F,G) for F,G in zip(best,best[1:])]
    assert [row(b,F) for F in best]==S+([b] if blocks else [])
    return dict(n=n,sensor=b,masks=S+([b] if blocks else []),blocks=blocks,
                turns=2*sum(map(len,blocks)),nullity=k-rank(S),search=stats)

if __name__=='__main__':
    import argparse
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('n',type=int)
    parser.add_argument('sensor',type=int)
    parser.add_argument('requests',type=int,nargs='*')
    a=parser.parse_args()
    print(json.dumps(compile_order(a.n,a.sensor,a.requests),indent=2))
