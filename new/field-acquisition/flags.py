"""Optimal offline independent returns and a deterministic simultaneous-cut adversary."""
from temporal import (eye,rank,split,row,col,total,solve,dot,plus,outer,inverse,mul,
                      basis_ker,add_independent,plan,loop)

def basis(rows):
    return [rows[i] for i in split(rows)[0]]

def intersect(P,Q):
    return basis([row(v&((1<<len(P))-1),P) for v in split(P+Q)[1]])

def optimal_return(F,b,D):
    """Input a frame just before a basis return. The final edge is included."""
    n,k=len(F),len(D)
    assert rank([b]+D)==k+1 and rank(F)==n and row(b,F)==b^total(D)
    J=basis_ker(D,n)
    E=basis([x^col(F,x) for x in J])
    fixed=basis(J+E)
    hit=next(x for x in J if dot(b,x))
    X=[solve(D+[b],[int(i==j) for i in range(k)]+[0]) for j in range(k)]
    S=[col(F,x) for x in X]
    def prefix(i):return basis(fixed+X[:i])
    def suffix(i):return basis(fixed+S[i:])
    defects=[n-rank(prefix(i)+suffix(i)) for i in range(k+1)]
    # A common basis for a growing and a shrinking flag modulo fixed.
    joint=list(fixed)
    intervals=[]
    for i in range(1,k+1):
        P=prefix(i)
        if rank(P)==rank(prefix(i-1)):continue
        for j in range(k-1,-1,-1):
            candidates=intersect(P,suffix(j))
            if rank(joint+candidates)>len(joint):
                v=add_independent(joint,candidates,1)[0]
                joint.append(v)
                # v missing exactly at cuts j+1 through i-1.
                if j+1<i:intervals.append((j+1,i-1,v))
                break
        else:raise AssertionError('missing flag vector')
    assert len(joint)==n
    slots=[]
    ends=[]
    for l,r,v in sorted(intervals):
        j=next((i for i,x in enumerate(ends) if x<l),len(slots))
        if j==len(slots):slots.append(0);ends.append(-1)
        slots[j]^=v
        ends[j]=r
    assert len(slots)==max(defects)
    space=E+[x^(hit if dot(b,x) else 0) for x in slots]
    assert rank(space)==len(space) and all(not dot(b,x) for x in space)
    frames=[F]
    for i,d in enumerate(D):
        test=row(d,inverse(frames[-1]))
        correction=0 if dot(test,X[i]) else next(v for v in space if dot(test,v))
        direction=col(frames[-1],X[i])^X[i]^correction
        assert dot(b,direction)
        frames.append(plus(frames[-1],outer(direction,d,n)))
        assert rank(frames[-1])==n
    e=rank(plus(frames[-1],eye(n)))
    assert e==len(space)
    return dict(fixed_rank=len(E),defects=defects,intervals=intervals,
                space=space,frames=frames,extra=e,turns=2*(k+e))

def conditional(B,C,M,z,graph):
    """Conditional union bound times 2^(2u), u remaining graph bits per input.
    Count nonzero bad pairs and two singleton events over a binary graph.
    """
    h=len(B)+len(C)
    l=len(B)
    k=len(M)
    J=B+C
    T=inverse(J+add_independent(J,eye(k),k-h))
    # Unknown x is a row in the ambient coordinates. Collect functionals
    # on x testing membership in N and the graph bits already set.
    func=[col(T,e) for e in eye(k)]
    required=func[h:]+[func[l+j]^row(y,func[:l]) for j,y in enumerate(graph)]
    transformed=[col(M,f) for f in func]
    dual=[col(M,f) for f in required]
    core=required+dual
    def count(forms):return 1<<(k-rank(forms))
    a,b=func[:l],transformed[:l]
    # Independent projections iff a, b and a+b are all nonzero.
    pairs=(count(core)-count(core+a)-count(core+b)-count(core+list(plus(a,b)))
           +2*count(core+a+b))
    u=len(C)-len(graph)
    first=int(not col(required,z) and bool(col(a,z)))
    y=solve(required+[col(M,e) for e in eye(k)],
            [0]*len(required)+[dot(e,z) for e in eye(k)])
    second=int(y is not None and bool(col(a,y)))
    return pairs+((first+second)<<u)

def split_rows(N,M,z,l):
    """Find L ≤ N of dimension l disjoint from LM with z in neither."""
    k=len(M)
    h=len(N)
    assert z and l>0 and h>=2*l+1 and rank(mul(N,M))==h
    # Project onto an l-dimensional direct summand avoiding ker(M+I).
    images=list(mul(N,plus(M,eye(k))))
    piv,deps=split(images)
    assert len(piv)>=l
    B=[N[i] for i in piv[:l]]
    C=[N[i] for i in piv[l:]]+[row(x,N) for x in deps]
    graph=[]
    assert conditional(B,C,M,z,graph)<1<<(2*len(C))
    # Choose each output functional bit by bit. A partially exposed output
    # imposes tests on fixed source bits. Implement via coefficient averaging.
    for _ in C:
        mask=0
        for j in range(l):
            options=[mask,mask^(1<<j)]
            mask=min(options,key=lambda y:partial(B,C,M,z,graph,y,j+1))
        graph.append(mask)
    assert conditional(B,C,M,z,graph)==0
    L=[x^row(col(graph,1<<i),C) for i,x in enumerate(B)]
    R=list(mul(L,M))
    assert rank(L+R)==2*l and rank(L+[z])==rank(R+[z])==l+1
    return L,R

def partial(B,C,M,z,graph,mask,j):
    """Conditional bound for one partially fixed Boolean functional.
    For each pair count solutions over free coefficients by its tail rank.
    """
    k=len(M)
    l,h=len(B),len(B)+len(C)
    J=B+C
    T=inverse(J+add_independent(J,eye(k),k-h))
    f=[col(T,e) for e in eye(k)]
    a=f[:l]
    b=[col(M,x) for x in a]
    base=f[h:]+[f[l+i]^row(y,a) for i,y in enumerate(graph)]
    eq=base+[col(M,x) for x in base]
    s=f[l+len(graph)]^row(mask,a)
    t=col(M,s)
    def count(extra):
        forms=eq+extra
        def size(L):return 1<<(k-rank(L))
        return (size(forms)-size(forms+a)-size(forms+b)-size(forms+list(plus(a,b)))
                +2*size(forms+a+b))
    tails=[a[j:],b[j:],list(plus(a[j:],b[j:]))]
    # None, exactly one, or all three of the tail forms vanish.
    both=tails[0]+tails[1]
    pairs=(count([])-sum(count(T) for T in tails)+2*count(both))
    pairs+=2*sum(count(T+[v])-count(both+[v]) for T,v in zip(tails,[s,t,s^t]))
    pairs+=4*count(both+[s,t])
    def event(x):
        if col(base,x) or not col(a,x):return 0
        return 1 if col(a[j:],x) else 2*int(not dot(s,x))
    y=solve([col(M,e) for e in eye(k)]+f[h:],
            [dot(e,z) for e in eye(k)]+[0]*(k-h))
    singles=event(z)+(event(y) if y is not None else 0)
    return pairs+(singles<<(len(C)-len(graph)))

def force_basis(A,z,K,t,d):
    """K spans the projected outside errors. Return a basis and its critical cut."""
    k=len(A)
    l=t-d
    if l<=0:
        R=add_independent([z],eye(k),k-1)
        return R+[z^total(R)],0
    N=basis_ker(K,k)
    L,R=split_rows(N,plus(eye(k),A),z,l)
    # R is consumed, L remains.
    spare=add_independent(R+L,eye(k),k-2*l)
    B=R+L+spare
    if rank(B[:2*l]+[z])>2*l:
        spare=add_independent(R+L+[z],eye(k),k-2*l-1)
        # Mix z with a nonzero vector of L.
        R=R+[z^L[0]]+spare
    else:R+=spare
    v=row(z,inverse(R+L))
    def summed(A,v):
        out=A[:]
        i=(v&-v).bit_length()-1
        assert i>=0
        out[i]^=row(v,A)^total(A)
        return out
    out=summed(R,v&((1<<len(R))-1))+summed(L,v>>len(R))
    assert total(out)==z and rank(out)==k
    return out,len(R)

def bounds(t,s):
    assert t>=2 and s>=0
    return (min(t,(s+1)//2),min(t,s))

def reset_path(b,U,Y,Q,z,R,n):
    """Universal upper bound t by independent round trips."""
    assert len(U)==len(Y)==len(R)==2*len(Q)+1
    assert rank([b]+U+Y)==1+2*len(Y) and rank(Y+R+Q+[z])==rank(Y)
    assert rank(R)==len(Y) and total(R)==z and rank(Q+[z])==len(Q)+1
    F=eye(n)
    frames=[F]
    reads=[]
    def move(v,d,observe=True):
        nonlocal F
        F=plus(F,outer(v,d,n))
        assert rank(F)==n and dot(b,v)
        frames.append(F)
        if observe:reads.append(len(frames)-1)
    for axes in [U,Y]:
        w=solve([b]+axes,[1]+[0]*len(axes))
        for d in loop(axes):move(w,d)
    for q in Q:
        w=solve([b,q],[1,1])
        move(w,b^q)
        move(w,b^q,False)
    w=solve([b]+Y,[1]+[0]*len(Y))
    move(w,z)
    D=[b]+U
    for d in D+D[::-1]:
        v=solve([b,row(d,inverse(F))],[1,0])
        move(v,d)
        move(v,d)
    for d in R:move(w,d)
    assert F==eye(n)
    return plan(n,b,frames,list(range(len(frames))),reads[:-1])

if __name__=='__main__':
    import json,sys
    from temporal import prices,challenge,greedy
    t=int(sys.argv[1])
    s=int(sys.argv[2]) if len(sys.argv)>2 else 2*t+1
    low,high=bounds(t,s)
    base=prices(t)['narrow']
    print(json.dumps(dict(width=4*t+3+s,lower=base+2*low,upper=base+2*high,
        sample=challenge(t,greedy,exact=True,surplus=min(s,2*t+1)) if s else None),indent=2))
