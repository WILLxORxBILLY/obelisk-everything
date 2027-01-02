"""Temporal compression in the public binary sensor game. Row matrices, low bit first."""
from dimension import eye,rank,dot,row,col,split,solve,plus,outer,plan,inverse,mul,peel,outside
from penalty import basis_ker,add_independent,total

def prices(t):
    assert t>=2
    k=2*t+1
    c=7*k+t+7
    return dict(t=t,k=k,r=2*k+1,wide=3*k+1,observations=c-1,
                narrow=2*c,wide_min=2*(c+t//2),wide_max=2*(c+k))

def loop(R):
    return list(R)+[total(R)]

def interpolate(F,G,b,D):
    """Meet in the middle by choosing columns independent on both sides."""
    n=len(F)
    a=row(b,F)
    assert a==row(b,G) and rank(D+[a])==len(D)+1
    left,right=[F],[G]
    for i,d in enumerate(D):
        x=solve(D+[a],[int(i==j) for j in range(len(D))]+[0])
        f,g=row(d,inverse(F)),row(d,inverse(G))
        new=solve([b,f,g],[0,1,1])
        assert new is not None
        F=plus(F,outer(col(F,x)^new,d,n))
        G=plus(G,outer(col(G,x)^new,d,n))
        assert rank(F)==rank(G)==n
        left.append(F)
        right.append(G)
    assert F==G
    return left+right[-2::-1]

def compile_path(b,U,Y,Q,z,R,*,surplus=0):
    """Q and z are actual rows in span(Y). R is the basis of final edge rows."""
    p,k=len(U),len(Y)
    assert surplus>=0
    n=p+k+1+surplus
    assert Q and p>=k>=2 and rank([b]+U+Y)==p+k+1 and all(0<x<1<<n for x in [b]+U+Y)
    assert rank(Q+[z])==len(Q)+1 and rank(Y+Q+[z]+R)==k==len(R)==rank(R)
    assert total(R)==z
    F=eye(n)
    frames=[F]
    def move(v,d):
        nonlocal F
        assert dot(b,v) and d
        F=plus(F,outer(v,d,n))
        assert rank(F)==n
        frames.append(F)
    # Only U known.
    Z=basis_ker([b]+U,n)[:k]+[0]*(p-k)
    w=solve([b]+U,[1]+[0]*p)
    for u,v in zip(U,Z):move(w^v,u)
    move(w,total(U))
    # Now the entire second loop is disclosed. Pay only for missing pivots.
    projected=[col(Y,v) for v in Z[:k]]
    pivots=split(projected)[0]
    missing=k-len(pivots)
    replacements=iter(add_independent([projected[i] for i in pivots],eye(k),missing))
    for i in range(k):
        if i in pivots:continue
        a=next(replacements)
        v=solve([b]+U+Y,[0]*(p+1)+[dot(a,x) for x in eye(k)])
        F=plus(F,outer(v^Z[i],U[i],n))
        assert rank(F)==n and row(b,F)==b
        frames.append(F)
    assert missing<=surplus
    store=F
    # Y itself is presented by a closed walk of edge differences.
    YF=list(mul(Y,F))
    w=solve([b]+YF,[1]+[0]*k)
    for d in loop(Y):move(w,d)
    assert F==store
    prev=b
    for a in Q+[b^z]:
        w=solve(YF+[prev,a],[0]*k+[1,1])
        assert w is not None
        move(col(F,w),prev^a)
        assert list(mul(Y,F))==YF
        prev=a
    # Preserve the action on ker[b;U] and clear all other coefficients.
    chart=inverse(tuple([b]+U+Y+add_independent([b]+U+Y,eye(n),surplus)))
    H=tuple(row(r,chart)>>(p+1) for r in plus(F,eye(n)))
    G=plus(eye(n),mul(H,Y))
    assert rank(G)==n and row(b,G)==prev and not any(mul(Y,H))
    D=[b]+U
    for d,J in zip(D+D[::-1],interpolate(F,G,b,D)[1:]):
        x=solve([d],[1])
        v=col(plus(F,J),x)
        w=solve([b,row(d,inverse(F))],[1,0])
        move(w,d)
        move(w^v,d)
        assert F==J
    # Only here use the return basis.
    for i,d in enumerate(R):
        x=solve(R,[int(i==j) for j in range(k)])
        move(col(H,col(Y,x)),d)
    assert F==eye(n)
    reads=[i for i in range(1,len(frames)-1) if not p+1<i<=p+1+missing]
    out=plan(n,b,frames,list(range(len(frames))),reads)
    assert out['turns']==2*(5*p+2*k+len(Q)+7+missing)
    return out

def trap(A,z,g):
    """Split rows of a k-dimensional return space. A acts on columns."""
    k=len(A)
    assert rank(A)>=2*g and rank(plus(A,eye(k)))>=2*g+1 and k>=2*g+2 and z
    L=[z]
    X=[]
    # Require independent x, Ax modulo previous pairs and the protected sum,
    # in the dual convention below. z is a row, so work on A^T.
    T=tuple(col(A,e) for e in eye(k))
    for _ in range(g):
        N=basis_ker(L,k)
        def find():
            for f in N:
                for h in N:
                    for j in N:
                        x=solve([f,row(h,T),j^row(j,T)],[1]*3)
                        if x is not None:return x
        x=find()
        assert x
        X.append(x)
        L.extend([x,col(T,x)])
        assert rank(L)==len(L)
    spare=add_independent(L,eye(k),k-len(L))
    # P^T x = x, P^T A^T x = x. Thus (I+P^T A^T)x=0.
    keep=X+[spare[0]]
    clear=[x^col(T,x) for x in X]+spare[1:]+[z^spare[0]]
    def summed(B,s):
        return B[:-1]+[s^total(B[:-1])]
    # Choose the spare vector as the distinguished member on each side.
    R=summed(clear,z^spare[0])+summed(keep,spare[0])
    assert rank(R)==len(R)==k and total(R)==z
    # Return rows are cleared first. P = R^-1 diag(0,1) R.
    P=mul(inverse(R),tuple([0]*len(clear)+R[len(clear):]))
    assert rank(plus(eye(k),mul(A,P)))<=k-g
    return R,len(clear),P

def challenge(t,respond,*,exact=False,surplus=None):
    """Give respond(history, old_frame) a full tuple of (read, batch) events.
    Announce the last return by giving all its observed masks, omitting home.
    Normalize the proposed moves and bill the true frames separately.
    """
    params=prices(t)
    k,n=params['k'],params['wide']
    s=k if surplus is None else surplus
    assert 1<=s<=k and (exact or surplus is None)
    n=params['r']+s
    goal=min(t,(s+1)//2)
    b=1
    U=list(eye(n)[1:k+1])
    F=old=eye(n)
    history=[]
    paid=0
    def visit(labels):
        nonlocal old,F,paid
        for i,a in enumerate(labels):
            history.append((a,tuple(labels) if not i else ()))
            J=tuple(respond(tuple(history),old))
            assert len(J)==n and all(0<=x<1<<n for x in J)
            assert rank(J)==n and row(b,J)==a
            paid+=rank(plus(J,old))
            F,_=peel(F,mul(mul(F,inverse(old)),J),b)
            old=J
            assert paid>=len(history)+rank(plus(F,old))
    def walk(a,edges):
        out=[]
        for d in edges:
            a^=d
            out.append(a)
        return out
    visit(walk(b,loop(U)))
    S=plus(F,eye(n))
    Y=add_independent([b]+U,basis_ker([col(S,e) for e in eye(n)],n),s)
    assert not any(mul(Y,S))
    Y+=add_independent([b]+U+Y,eye(n),k-s)
    visit(walk(b,loop(Y)))
    allrows=[b]+U+Y
    B=tuple(allrows+add_independent(allrows,eye(n),n-len(allrows)))
    Binv=inverse(B)
    def table():
        D=mul(plus(F,eye(n)),Binv)
        assert all(d<1<<len(allrows) for d in D)
        H=tuple(d>>(k+1) for d in D)
        return H,mul(Y,H)
    A0=table()[1]
    L=[A0[i] for i in split(A0)[0]]
    a=len(L)
    acc=[col(A0,e) for e in eye(k)]
    Q=[]
    for j in range(t+1):
        if a>t or j==t or (exact and a>=goal):
            x=add_independent(L+Q,eye(k),1)[0] if rank(L+Q)<k else add_independent(Q,eye(k),1)[0]
        else:
            # Evaluate all accumulated projected image columns, including A0.
            if rank(acc)<(goal if exact else t):
                x=outside(k,L+Q,acc+list(eye(k)[s:]))
            else:x=add_independent(L+Q,eye(k),1)[0]
        Q.append(x)
        before=F
        visit([row(x,Y)^(b if j==t else 0)])
        v=next(col(plus(F,before),e) for e in eye(n) if col(plus(F,before),e))
        acc.append(col(Y,v))
    z=Q[-1]
    D=[b]+U
    for d in D+D[::-1]:visit([b^row(z,Y)^d,b^row(z,Y)])
    H,A=table()
    assert rank(A)>=goal
    E=plus(plus(F,eye(n)),mul(H,Y))
    g=goal if exact else t//2
    if exact:
        from flags import force_basis,optimal_return
        K=[col(mul(Y,E),x) for x in eye(n)]
        R,cut=force_basis(A,z,K,g,rank(E))
        info=optimal_return(F,b,list(mul(R,Y)))
        nullity=info["defects"][cut]
        assert nullity+rank(E)>=g
    elif rank(E)<g:
        R,cut,P=trap(A,z,g)
        nullity=n-rank(plus(eye(n),mul(mul(H,P),Y)))
        assert nullity>=g
    else:
        R=add_independent([z],eye(k),k-1)
        R.append(z^total(R))
        cut=nullity=None
    labels=walk(row(b,F),mul(R,Y))
    assert labels[-1]==b
    visit(labels[:-1])
    paid+=rank(plus(eye(n),old))
    rest=rank(plus(eye(n),F))
    assert paid>=len(history)+rest and rest>=1+g and len(history)==params['observations']
    return dict(t=t,initial=a,projected=rank(A),outside=rank(E),cut=cut,nullity=nullity,
                actual=2*paid,normalized=2*(len(history)+rest),minimum=params['narrow']+2*g,
                choices=Q,return_basis=R,table=A)

def greedy(history,F):
    b=1
    d=history[-1][0]^row(b,F)
    v=solve([b,row(d,inverse(F))],[1,0])
    return plus(F,outer(v,d,len(F)))

if __name__=='__main__':
    import sys,json
    t=int(sys.argv[1])
    print(json.dumps([prices(t),challenge(t,greedy)],indent=2))
