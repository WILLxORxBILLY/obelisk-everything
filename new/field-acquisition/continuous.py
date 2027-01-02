"""Optimal fully disclosed continuous F18 repair with an external sensor."""
from flags import (eye,rank,split,row,col,total,solve,dot,plus,outer,inverse,mul,
                   basis_ker,add_independent,basis,intersect)
from ordered import factor

def profile(F,b,D):
    n=len(F)
    assert rank(F)==n and row(b,F)==b^total(D)
    assert all(D)
    A=[basis_ker(D[:i],n) for i in range(len(D)+1)]
    B=[basis_ker(D[i:],n) for i in range(len(D)+1)]
    J=A[-1]
    E=basis([x^col(F,x) for x in J])
    base=basis(J+E)
    P=[basis(base+X) for X in B]
    S=[basis(base+[col(F,x) for x in X]) for X in A]
    misses=[n-rank(p+s) for p,s in zip(P,S)]
    slack=[n-rank(a+c) for a,c in zip(A,B)]
    h=max(m-t for m,t in zip(misses,slack))
    return dict(A=A,B=B,J=J,E=E,base=base,P=P,S=S,misses=misses,slack=slack,
                h=h,extra=len(E)+h)

def adapted(P,S):
    # Increasing and decreasing flags having the same common bottom.
    joint=list(P[0])
    assert len(S[0])==len(P[-1])
    slots=[]
    for i in range(1,len(P)):
        if len(P[i])==len(P[i-1]):continue
        for j in range(len(S)-1,-1,-1):
            part=intersect(P[i],S[j])
            while rank(joint+part)>len(joint):
                v=add_independent(joint,part,1)[0]
                joint.append(v)
                if j+1<i:slots.append((j+1,i-1,v))
        assert len(joint)==len(P[i])
    assert len(joint)==len(P[-1])
    return joint,sorted(slots)

def codes(slots,h):
    if not h:return []
    live=[]
    sums=[0]*h
    for start,end,v in slots:
        live=[x for x in live if x[0]>=start]
        keep=[x for r,x in live[:h-1]]
        code=add_independent(keep,eye(h),1)[0]
        for j in range(h):
            if code>>j&1:sums[j]^=v
        live.append((end,code))
        live.sort(key=lambda x:-x[0])
        assert rank([x for r,x in live[:h]])==min(h,len(live))
    return sums

def mat(X,Y):
    transpose=mul(inverse(X),Y)
    return tuple(col(transpose,e) for e in eye(len(X)))

def endpoint(F,b,D,z):
    n=len(F)
    hit=next(x for x in z['J'] if dot(b,x))
    joint,slots=adapted(z['P'],z['S'])
    W=z['E']+[v^(hit if dot(b,v) else 0) for v in codes(slots,z['h'])]
    assert len(W)==rank(W)==z['extra'] and all(not dot(b,v) for v in W)
    X=list(z['J'])
    Y=[col(F,x) for x in X]
    for a,c in zip(z['A'],z['B']):
        if len(c)==len(X):continue
        x=add_independent(X,c,1)[0]
        M=basis([col(F,t) for t in a]+Y)
        v=next(x^u for u in [0]+W if rank(M+[x^u])>len(M))
        X.append(x);Y.append(v)
    G=mat(X,Y)
    assert rank(G)==n and row(b,G)==b and rank(plus(G,eye(n)))==len(W)
    return G,slots,W

def joins(F,G,D):
    n=len(F)
    for i in range(len(D)+1):
        A=basis_ker(D[:i],n)
        B=basis_ker(D[i:],n)
        if rank([col(F,x) for x in A]+[col(G,x) for x in B])!=rank(A+B):return False
    return True

def route(F,G,b,D):
    """Interpolation for cut-compatible endpoints."""
    n=len(F)
    seq=[F]
    assert row(b,F)^row(b,G)==total(D)
    assert all(col(F,x)==col(G,x) for x in basis_ker(D,n))
    assert joins(F,G,D)
    hit=next(col(G,x) for x in basis_ker(D,n) if dot(row(b,G),x))
    for step,d in enumerate(D):
        tail=D[step+1:]
        if rank(tail+[d])>rank(tail):
            x=solve([d]+tail,[1]+[0]*len(tail))
            v=col(plus(F,G),x)
        else:
            r=next(i for i in range(1,len(tail)+1)
                   if rank(tail[:i]+[d])==rank(tail[:i]))
            x=solve([d]+tail[:r-1],[1]+[0]*(r-1))
            # Every cut before d enters the span of intervening edges.
            P=[[]];S=[list(eye(n))]
            for i in range(r):
                P.append([col(G,t) for t in basis_ker(tail[i:],n)])
                S.append([col(F,t) for t in basis_ker([d]+tail[:i],n)])
            P.append(list(eye(n)));S.append([])
            joint,_=adapted(P,S)
            v=total(joint)^col(F,x)
            if not dot(b,v):v^=hit
        assert dot(b,v) and not dot(row(d,inverse(F)),v)
        F=plus(F,outer(v,d,n))
        seq.append(F)
        assert joins(F,G,tail)
    assert F==G
    return seq

def optimal(F,b,D):
    assert rank([b]+D)>rank(D)
    z=profile(F,b,D)
    G,intervals,W=endpoint(F,b,D,z)
    frames=route(F,G,b,D)
    ops=[]
    for a,c,d in zip(frames,frames[1:],D):
        x=solve([d],[1])
        ops.append([(row(d,inverse(a)),col(plus(a,c),x))])
    cleanup=factor(G,eye(len(F)))
    assert len(cleanup)==z['extra']
    return dict(n=len(F),sensor=b,initial=F,edges=D,masks=[row(b,M) for M in frames],
        blocks=ops,cleanup=cleanup,turns=2*(len(D)+len(cleanup)),extra=len(cleanup),
        slack=z['slack'],missing=z['misses'],fixed=len(z['E']),intervals=intervals,space=W)
