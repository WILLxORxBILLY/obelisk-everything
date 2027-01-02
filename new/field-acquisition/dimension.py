"""Clean frame normalization, visible checkpoints and reordered returns."""
from ordered import eye,plus,outer,col,row,rank,dot,solve,ones,factor,split
from causal import outside
from return_paths import legal,windows

def inverse(F):
    n=len(F)
    columns=[col(F,x) for x in eye(n)]
    G=tuple(solve(columns,[int(i==j) for i in range(n)]) for j in range(n))
    assert all(v is not None for v in G)
    return G

def mul(G,F):return tuple(row(g,F) for g in G)

def peel(F,G,b):
    """Choose a rank-one first leg which already presents the target mask."""
    n=len(F)
    d=row(b,plus(F,G))
    if not d:raise ValueError('equal boundary masks')
    J=inverse(F)
    u=row(d,J)
    A=plus(F,G)
    z=solve([row(b,A),row(u,A)],[1,0])
    v=col(A,z)
    N=plus(F,outer(v,d,n))
    assert dot(b,v) and not dot(u,v) and rank(N)==n
    assert rank(plus(G,N))+1==rank(A)
    return N,v

def challenge(n,b,release,respond):
    """Extract legal cuts from a black-box clean frame controller.
    The callback receives a 1-based slot, partial public tuple and its own frame.
    """
    windows(release)
    p=len(release)
    if n<=p or not 0<b<1<<n:raise ValueError('need independent labels')
    K=[b]
    public=[None]*p
    F=old=eye(n)
    selected=[]
    H=[]
    prev=None
    history=[]
    paid=0
    states=[F]
    raw=[old]
    for i in range(1,p+1):
        inv=inverse(F)
        kill=[col(inv,v) for v in ([prev]+selected)] if prev is not None else []
        for j,r in enumerate(release):
            if r==i:
                a=outside(n,K,kill)
                public[j]=a
                K.append(a)
        next_old=tuple(respond(i,tuple(public),old))
        if (len(next_old)!=n or any(not 0<=x<1<<n for x in next_old)
                or rank(next_old)!=n or row(b,next_old)!=public[i-1]):
            raise ValueError('invalid controller frame')
        G=mul(mul(F,inverse(old)),next_old)
        paid+=rank(plus(old,next_old))
        F,v=peel(F,G,b)
        if prev is not None:
            candidate=v^prev
            if rank([col(K,w) for w in selected+[candidate]])>len(selected):
                H.append(i-1)
                selected.append(candidate)
        assert rank([col(K,w) for w in selected+[v]])==len(selected)+1
        old,prev=next_old,v
        states.append(F)
        raw.append(old)
        debt=rank(plus(F,old))
        assert i+debt<=paid
        history.append(dict(slot=i,known=K[:],direction=v,paid=paid,debt=debt,cuts=H[:]))
    assert legal(release,H) and rank(selected)==len(H)
    return dict(requests=public,cuts=H,steps=history,frames=states,original=raw)

def plan(n,b,frames,positions,reads):
    blocks=[factor(F,G) for F,G in zip(frames,frames[1:])]
    masks=[row(b,F) for F in frames]
    return dict(n=n,sensor=b,positions=positions,masks=masks,reads=reads,
                requests=[masks[i] for i in reads],blocks=blocks,turns=2*sum(map(len,blocks)))

def permute(n,b,Q,release,H,order):
    """Online outward prefix, then distinct return positions in specified order."""
    p=len(Q)
    a=[b]+list(Q)
    H=set(H)
    R=set(order)
    if not (p==len(release) and legal(release,H) and len(R)==len(order)
            and H|R<=set(range(1,p)) and rank(a)==p+1 and all(0<x<1<<n for x in a)):
        raise ValueError('invalid calendar, requests, cuts or return order')
    c=[u^b for u in a]
    V=[0]
    frames=[eye(n)]
    l=0
    for h in sorted(H)+[p]:
        assert all(release[j-1]<=l+1 for j in range(l+1,h+1))
        v=ones(a[:h+1])
        for i in range(l+1,h+1):
            V.append(v)
            frames.append(plus(frames[-1],outer(v,a[i-1]^a[i],n)))
            assert rank(frames[-1])==n and row(b,frames[-1])==a[i]
        l=h
    # Insert each unsensed checkpoint before the first smaller return.
    seq=list(order)
    for j in sorted(H-R,reverse=True):
        k=next((k for k,x in enumerate(seq) if x<j),len(seq))
        seq.insert(k,j)
    K=eye(n)
    delta=0
    eq=[b]
    rhs=[1]
    reverse=[]
    for j in seq[::-1]+[p]:
        t=row(c[j],inverse(K))
        eq.append(t)
        rhs.append(dot(t,delta))
        reverse.append((K,j,delta))
        if j!=p:
            w=V[j]^V[j+1]
            K=plus(K,outer(w,c[j],n))
            delta^=w
    assert rank(eq)==len(eq)
    # Prefer the existing summit when it is feasible.
    z=V[1] if all(dot(V[1],x)==r for x,r in zip(eq,rhs)) else solve(eq,rhs)
    back=[plus(T,outer(z^y,c[j],n)) for T,j,y in reversed(reverse)]
    extra=int(z!=V[1])
    assert rank(plus(frames[-1],back[0]))==extra
    if extra:assert list(order)!=sorted(order,reverse=True)
    positions=list(range(p+1))+[p]*extra+seq+[0]
    frames+=back[1-extra:]+[eye(n)]
    assert [row(b,F) for F in frames]==[a[j] for j in positions]
    assert all(rank(F)==n for F in frames)
    assert all(rank(plus(F,G))==1 for F,G in zip(frames,frames[1:]))
    reads=list(range(1,p+1))+[k for k in range(p+1,len(positions)) if positions[k] in R]
    out=plan(n,b,frames,positions,reads)
    out.update(cuts=sorted(H),repair=extra,first=V[1],replacement=z,
               obligations=list(zip(eq,rhs)),release=list(release))
    return out

def fork(n,b,x,y):
    """Online policy for x,b,y,x,b+y. Only b and x enter the first two moves."""
    if n<3 or rank([b,x,y])!=3 or not all(0<a<1<<n for a in [b,x,y]):
        raise ValueError("independent labels required")
    F=eye(n)
    frames=[F]
    u=ones([b,x])
    store=outside(n,[],[b,x]) if n==3 else 0
    def step(v,d):
        nonlocal F
        F=plus(F,outer(v,d,n))
        assert rank(F)==n
        frames.append(F)
    step(u,b^x)
    step(u^store,b^x)
    # y has now been disclosed.
    z=solve([b,x,y],[0,0,1])
    if n==3:assert z==store
    v=solve([b,x,y],[1,1,0])
    step(v^z,b^y)
    step(v^z,x^y)
    step(v,b^x^y)
    frames.append(eye(n))
    ans=plan(n,b,frames,[0,1,0,2,1,3,0],list(range(1,6)))
    assert ans['turns']==(12 if n==3 else 14)
    assert ans['requests']==[x,b,y,x,b^y]
    ans.update(stored=store,after_reveal=z)
    return ans

def sharp(n,U,y):
    """Rank k+1 game stabilizing exactly at n=2k+1. U disclosed first, y later."""
    k=len(U)
    if k<2 or rank(list(U)+[y])!=k+1 or not all(0<x<1<<n for x in list(U)+[y]):
        raise ValueError('need k>=2 and independent U,y')
    b=row((1<<k)-1,U)
    hidden=split([col(U,x) for x in eye(n)])[1]
    assert len(hidden)==n-k
    Z=(hidden+[0]*k)[:k] if n<=2*k else [0]*k
    frames=[eye(n)]
    reads=[]
    def step(v,d,observe=True):
        F=plus(frames[-1],outer(v,d,n))
        assert rank(F)==n
        if observe:reads.append(len(frames))
        frames.append(F)
    for u,z in zip(U,Z):
        w=solve([b,u],[1,0])
        step(w,u)
        step(w^z,u)
    # The policy has not used y to choose any actor so far.
    if n>2*k:
        Z[0]=solve(list(U)+[y],[0]*k+[1])
        step(Z[0],U[0],False)
    j=next(i for i,z in enumerate(Z) if dot(y,z))
    h=solve(list(U)+[y],[int(i==j) for i in range(k)]+[1])
    step(h,y)
    for u,z in zip(U,Z):step(h^z,u)
    step(h,y^b,False)
    assert frames[-1]==eye(n)
    ans=plan(n,b,frames,list(range(len(frames))),reads)
    assert ans['turns']==2*(3*k+2+int(n>2*k))
    ans.update(basis=U,late=y,index=j,columns=Z)
    return ans

def sharp_instance(k):
    """Abstract word and zero-based release slots for solve_menu and hidden.price."""
    U=eye(k)
    b=(1<<k)-1
    y=1<<k
    a=b^y
    W=[b]+[x for u in U for x in (b^u,b)]+[a]
    for u in U:
        a^=u
        W.append(a)
    return [W],[0]*(2*k)+[2*k]*(k+1)
