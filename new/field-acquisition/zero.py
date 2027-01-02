"""Uniform optimum for freely ordered clean reads, with no extra axes."""
from collections import deque
from itertools import combinations
from functools import reduce
from operator import xor
from carry import assignment
from bridge import dot, pack, OLD

def total(xs):return reduce(xor,xs,0)

def indices(x):
    while x:
        yield (x&-x).bit_length()-1
        x&=x-1

def split(rows):
    """Independent indices and a basis for relations on the list."""
    piv={}
    deps=[]
    independent=[]
    for j,r in enumerate(rows):
        m=1<<j
        while r:
            t=r.bit_length()
            if t not in piv:
                piv[t]=(r,m)
                independent.append(j)
                break
            a,b=piv[t]
            r,m=r^a,m^b
        if not r:deps.append(m)
    return independent,deps

def rank(rows):return len(split(rows)[0])
def solve(A,b):return assignment(zip(A,b))
def ones(A):return solve(A,[1]*len(A))
def edge(S):return [a^b for a,b in zip(S,S[1:]+S[:1])]

def partition(S):
    """Two independent sets, or a set too large for its doubled rank."""
    parts=[[],[]]
    for item in range(len(S)):
        seen={item:None}
        Q=deque([item])
        end=None
        while Q and end is None:
            i=Q.popleft()
            for c,L in enumerate(parts):
                if i in L:continue
                _,dep=split([S[j] for j in L]+[S[i]])
                if not dep:
                    end=(i,c)
                    break
                for t in indices(dep[0]^(1<<len(L))):
                    j=L[t]
                    if j not in seen:
                        seen[j]=(i,c)
                        Q.append(j)
        if end is None:
            T=[S[j] for j in seen]
            assert len(T)>2*rank(T)
            return None,T
        i,c=end
        parts[c].append(i)
        while seen[i] is not None:
            j,h=seen[i]
            parts[h].remove(i)
            parts[h].append(j)
            i=j
        assert all(rank([S[t] for t in L])==len(L) for L in parts)
    return [ones([S[t] for t in L]) for L in parts],None

def narrow(S,r):
    """Find a cut with at least r+2 points left, r>=5, size >=2r+1."""
    I=split(S)[0]
    T=[S[i] for i in (I+[j for j in range(len(S)) if j not in I])[:2*r+1]]
    # The r dual basis vectors give all functionals on the sample.
    F=[solve(T[:r],[i==j for j in range(r)]) for i in range(r)]
    cols=[pack(dot(a,f) for a in T) for f in F]
    # Choose nonzero sum of weight <= r by averaging over nonzero suffixes.
    def score(x,U):
        loose=reduce(int.__or__,U,0)
        return 2*(x&~loose).bit_count()+loose.bit_count()
    x=p=0
    for j,(v,f) in enumerate(zip(cols,F)):
        rest=cols[j+1:]
        # When x=0 the excluded zero term contributes nothing to the sum.
        a=score(x,rest)
        b=score(x^v,rest)
        if b*((1<<len(rest))-int(not x))<=a*(1<<len(rest)):
            x^=v
            p^=f
    assert p and x.bit_count()<=r
    if x.bit_count()<r:return p
    H=[a for a in T if not dot(a,p)]
    if rank(H)<r-1:
        W=[a for a in T if dot(a,p)]
        for a,b in combinations(W,2):
            q=solve(H+[a,b],[0]*len(H)+[1,0])
            if q:return min([q,q^p],key=lambda w:sum(dot(w,t) for t in T))
        raise AssertionError("kernel must separate two positions")
    for size in (1,2):
        for J in combinations(range(len(H)),size):
            for a in T[:r]:
                q=solve(H+[a],[int(i in J) for i in range(len(H))]+[1])
                if q and q!=p:
                    return min([q,q^p],key=lambda w:sum(dot(w,t) for t in T))
    raise AssertionError("missing residual word")

def forward(S,P):
    # Prefix M_i represented by the physical directions v and edge rows D.
    V=[]
    D=edge(S)
    for i,p in enumerate(P):
        assert dot(p,S[i]) and dot(p,S[(i+1)%len(S)])
        V.append(p^total(v for v,d in zip(V,D) if dot(p,d)))
    assert all(total(v for v,d in zip(V,D) if d>>j&1)==0 for j in range(max(S).bit_length()))
    assert rank(V)==rank(P)
    return V

def insert(S,P,A):
    groups=[[] for _ in S]
    for a in A:
        j=next(i for i,p in enumerate(P) if dot(a,p))
        groups[j].append(a)
    return ([x for a,L in zip(S,groups) for x in [a]+L],
            [p for p,L in zip(P,groups) for _ in range(len(L)+1)])

def triangle(S,F):
    # An even dependence gives an Euler walk on the three nonzero directions.
    p,q=F
    E=split([(a<<1)|1 for a in S])[1][0]
    V=[p,q,p^q]
    bins={w:[] for w in V}
    for j in indices(E):
        a=S[j]
        z=next(w for w in V if not dot(w,a))
        bins[z].append(a)
    used=[z for z in V if bins[z]]
    # For one or two edge types, start at a common endpoint.
    start=next((w for w in V if w not in used),p)
    walk=[]
    # Iterative Hierholzer for arbitrary panel lengths.
    stack=[(None,start)]
    while stack:
        a,w=stack[-1]
        z=next((z for z in V if z!=w and bins[z]),None)
        if z is not None:stack.append((bins[z].pop(),w^z))
        else:walk.append(stack.pop())
    walk.reverse()
    assert walk[0][1]==walk[-1][1] and len(walk)==E.bit_count()+1
    C,P=map(list,zip(*walk[1:]))
    return insert(C,P,[a for j,a in enumerate(S) if not E>>j&1])

def synth(S,log):
    """S consists of distinct nonzero vectors. Excludes nullity-one odd case."""
    I,R=split(S)
    r,h=len(I),len(R)
    w=ones(S)
    if w:
        log.append(['affine',len(S),r])
        return S,[w]*len(S)
    assert h>=2
    F,T=partition(S)
    if F:
        log.append(['two independent sets',len(S),r])
        return triangle(S,F)
    union=reduce(int.__or__,R,0)
    if union!=(1<<len(S))-1:
        j=next(i for i in range(len(S)) if not union>>i&1)
        a=S[j]
        B=S[:j]+S[j+1:]
        log.append(['coloop',len(S),r])
        C,P=synth(B,log)
        if not dot(a,P[0]):
            q=solve(B+[a],[0]*len(B)+[1])
            e=P[0]&-P[0]
            P=[p^q if p&e else p for p in P]
        return insert(C,P,[a])
    if rank(T)<r:
        p=next(q for a in S if (q:=solve(T+[a],[0]*len(T)+[1])))
    elif r>=5:
        p=narrow(S,r)
    else:
        gen=[solve([S[i] for i in I],[int(i==j) for i in I]) for j in I]
        G=[total(gen[i] for i in indices(x)) for x in range(1,1<<r)]
        if r==3:
            log.append(['Fano',len(S),r])
            return ([total(S[I[i]] for i in indices(x)) for x in range(1,8)],
                    [G[i-1] for i in [3,2,5,4,4,2,7]])
        assert r==4
        for a,b in combinations(G,2):
            if all(dot(a,t) or dot(b,t) for t in S):
                log.append(['small cover',len(S),r])
                return triangle(S,[a,b])
        p=min(G,key=lambda p:sum(dot(p,a) for a in S))
    B=[a for a in S if not dot(p,a)]
    A=[a for a in S if dot(p,a)]
    h0=len(B)-rank(B)
    assert 3<=h0<h
    log.append(['cut',len(S),r,h0])
    C,P=synth(B,log)
    V=forward(C,P)
    assert rank(P)<h0
    if rank(P+[p])>rank(P):
        D=edge(C)
        cols=[pack(v>>j&1 for v in V) for j in range(max(V).bit_length())]
        lam=next(x for x in split(D)[1] if rank(cols+[x])>rank(cols))
        # M'_i = M_i + p l_i^T. Since M_i p=p and l_i p=0,
        # the new right direction is P_i + p (lambda_i + l_i P_i).
        l=0
        for i,d in enumerate(D):
            bit=(lam>>i)&1
            P[i]^=p*(bit^dot(l,P[i]))
            l^=d*bit
        assert l==0
    assert rank(P+[p])==rank(P)<h
    return insert(C,P,A)

def compile_tour(n,b,questions):
    questions=list(questions)
    assert n>0 and all(0<a<1<<n for a in [b]+questions)
    S=list(dict.fromkeys([b]+list(questions)))
    _,R=split(S)
    log=[]
    if len(S)==1:C,P=S,[]
    elif len(R)==1 and R[0].bit_count()%2:
        a=S[next(i for i in indices(R[0]) if i)]
        B=[x for x in S if x!=a]
        C=B+[b,a]
        P=[ones(B)]*len(B)+[ones([b,a])]*2
        log.append(['odd penalty',len(S),len(S)-1])
    else:
        C,P=synth(S,log)
        t=C.index(b)
        C,P=C[t:]+C[:t],P[t:]+P[:t]
        if len(R)>=3:assert rank(P)<len(R)
    ops=[]
    V=forward(C,P)
    # rows of M^{-1}, updated by left multiplication by I+p d^T
    inv=[1<<j for j in range(n)]
    for d,p,v in zip(edge(C),P,V):
        u=total(inv[j] for j in indices(d))
        assert dot(u,v)==0
        ops.append((u,v))
        for j in indices(p):inv[j]^=u
    assert inv==[1<<j for j in range(n)]
    return dict(n=n,sensor=b,questions=list(questions),masks=C+([b] if ops else []),
                right=P,ops=ops,turns=2*len(ops),nullity=len(R),construction=log)

if __name__=='__main__':
    import argparse,json
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('n',type=int)
    parser.add_argument('sensor',type=int)
    parser.add_argument('masks',type=int,nargs='*')
    args=parser.parse_args()
    print(json.dumps(compile_tour(args.n,args.sensor,args.masks),indent=2))
