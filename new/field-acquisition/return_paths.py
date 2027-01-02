"""Outward independent questions, hidden descending revisits. Positions start at 1."""
from itertools import product,combinations
from ordered import dot,rank,ones,eye,plus,outer,col,row
from causal import cuts

def windows(release):
    """Inclusion-minimal intervals of allowed cuts before late requests."""
    if not release or any(not 1<=r<=i for i,r in enumerate(release,1)):
        raise ValueError('invalid calendar')
    all_windows=[(r-1,i-1) for i,r in enumerate(release,1) if r>1]
    keep=[]
    for l,h in all_windows:
        if not keep or l>keep[-1][0]:keep.append((l,h))
    return keep

def legal(release,H):
    return all(any(lo<=j<=hi for j in H) for lo,hi in windows(release))

def product_calendar(widths):
    """Cut groups partition 1..p-1. Release after preceding group starts."""
    if any(d<=0 for d in widths):raise ValueError('positive widths required')
    p=1+sum(widths)
    r=[1]*p
    lo=1
    for d in widths:
        hi=lo+d-1
        r[hi]=lo+1
        lo=hi+1
    # Delay the intervening disclosures as far as monotonicity permits.
    for i in range(1,p):r[i]=max(r[i],r[i-1])
    assert windows(r)==[(sum(widths[:j])+1,sum(widths[:j+1])) for j in range(len(widths))]
    return r

def validates(p,sets):
    if not sets or len({len(R) for R in sets})!=1:raise ValueError("equal-length, nonempty menu required")
    if any(not set(R)<=set(range(1,p)) for R in sets):raise ValueError('invalid interior position')

def upper(H,sets):
    return max(len(set(H)|set(R)) for R in sets)

def optimum(release,sets,n):
    """Exact when the dimension or a matching lower bound certifies it."""
    p=len(release)
    if n<p+1:raise ValueError("sensor and outward rows must be independent")
    sets=[set(R) for R in sets]
    validates(p,sets)
    W=windows(release)
    disjoint=all(x[1]<y[0] for x,y in zip(W,W[1:]))
    if disjoint:
        choices=product(*(range(l,h+1) for l,h in W))
    else:
        choices=(H for bits in range(1<<(p-1))
                 if legal(release,H:=[i+1 for i in range(p-1) if bits>>i&1]))
    L,H=min((upper(H,sets),list(H)) for H in choices)
    B=len(cuts([r-1 for r in release]))
    # universal lower bound from disjoint growth events alone
    basic=max(B-1,len(sets[0]))
    if len(sets)==2:
        shared=len(sets[0]&sets[1])
        basic=max(basic,len(sets[0])+max(0,(B-1-shared+1)//2))
    if len(sets)>2 and sum(map(len,sets))==len(set.union(*sets)):
        basic=max(basic,len(sets[0])+B-1-(B-1)//len(sets))
    exact=n>=p+L+1 or L==basic
    return dict(cuts=H,turns=2*(p+1+L),exact=exact,
                lower=2*(p+1+(L if exact else basic)),windows=W)

def binary(s):
    if any(x not in '01' for x in s):raise ValueError('binary word expected')
    return {2*i+1+int(x) for i,x in enumerate(s)}

def center(a,b):
    if len(a)!=len(b):raise ValueError('length mismatch')
    z=list(a)
    D=[i for i,(x,y) in enumerate(zip(a,b)) if x!=y]
    for i in D[:len(D)//2]:z[i]=b[i]
    return ''.join(z)

def splice(release,A,B):
    """Both sets legal, equal cardinality. Build a balanced legal hybrid."""
    A,B=set(A),set(B)
    validates(len(release),[A,B])
    assert legal(release,A) and legal(release,B)
    d=len(A-B)
    if not d:return sorted(A)
    x,y=sorted(A-B)[(d-1)//2],sorted(B-A)[(d-1)//2]
    if x<y:A,B,x=B,A,y
    H={a for a in A if a<=x}|{b for b in B if b>x}
    assert legal(release,H) and upper(H,[A,B])<=len(A)+(d+1)//2
    return sorted(H)

def compile_path(n,b,Q,release,H,R):
    """Records H are planned checkpoints. R is disclosed only at the summit."""
    p=len(Q)
    H,R=set(H),set(R)
    if len(release)!=p or not legal(release,H):raise ValueError('illegal plan')
    if not H|R<=set(range(1,p)):raise ValueError('bad positions')
    a=[b]+list(Q)
    if any(not 0<x<1<<n for x in a) or rank(a)!=p+1:raise ValueError('need independent nonzero labels')
    checkpoints=[0]+sorted(H)+[p]
    M=eye(n)
    inverse=M
    steps=[]
    positions=[0]
    def walk(j,w):
        nonlocal M,inverse
        i=positions[-1]
        d=a[i]^a[j]
        u=row(d,inverse)
        v=col(M,w)
        assert dot(u,v)==0 and row(b,M)==a[i]
        steps.append([(u,v)])
        M=plus(M,outer(v,d,n))
        inverse=plus(inverse,outer(w,u,n))
        assert row(b,M)==a[j]
        positions.append(j)
    labels=[]
    for l,h in zip(checkpoints,checkpoints[1:]):
        assert all(release[i-1]<=l+1 for i in range(l+1,h+1))
        w=ones(a[l:h+1])
        labels.append((l,h,w))
        for i in range(l+1,h+1):walk(i,w)
    # No use of the return menu choice in any outward actor.
    for l,h,w in reversed(labels):
        for i in range(h-1,l,-1):
            if i in R:walk(i,w)
        walk(l,w)
    assert M==inverse==eye(n)
    reads=list(range(1,p+1))+[j for j in range(p+1,len(positions)-1) if positions[j] in R]
    return dict(n=n,sensor=b,positions=positions,requests=[a[positions[i]] for i in reads],
                reads=reads,masks=[a[i] for i in positions],blocks=steps,turns=2*len(steps))

def clause_set(v,clause):
    """Literal ±j, one-based variable indexing. H uses odd for false, even for true."""
    if len({abs(x) for x in clause})!=3 or len(clause)!=3 or any(not 1<=abs(x)<=v for x in clause):
        raise ValueError('three distinct variables per clause')
    return set(range(1,2*v+1))-{2*abs(x)-int(x>0) for x in clause}

def pivot_bound(release,sets):
    """All dimensions. Exponential certificate search over unrestricted positions."""
    p=len(release)
    windows(release)
    validates(p,sets)
    B=len(cuts([r-1 for r in release]))
    return 2*(p+1+min(upper(K,sets) for K in combinations(range(1,p),B-1)))

def guarded(v,clauses):
    """Reduce distinct-variable 3-CNF to an exact full-span four-turn decision."""
    if v<3 or not clauses:raise ValueError("need at least one three-variable clause")
    t=3*v
    def first(literal):
        return (1 if literal>0 else -1)*(3*abs(literal)-2)
    demands=[]
    for c in clauses:
        clause_set(v,c)
        demands.append(clause_set(t,[first(j) for j in c]))
    guards=[]
    all_positions=set(range(1,2*t+1))
    for group in range(v):
        for i,j in combinations(range(3*group,3*group+3),2):
            for side in range(2):
                x,y=2*i+1+side,2*j+2-side
                for k in range(t):
                    if k in (i,j):continue
                    for z in (2*k+1,2*k+2):
                        guards.append(all_positions-{x,y,z})
    return product_calendar([2]*t),guards,demands

def one_extra(t,sets):
    """Product pairs. Return a center missing at most one position per list, or None.
    Literal index 2*i+s means choose side s for cell i. Use transitive closure.
    """
    validates(2*t+1,sets)
    N=2*t
    reaches=[{i} for i in range(N)]
    for R in sets:
        M=sorted(set(range(1,N+1))-set(R))
        for i in M:
            for j in M:
                if i!=j:reaches[i-1].add((j-1)^1)
    for k in range(N):
        for i in range(N):
            if k in reaches[i]:reaches[i]|=reaches[k]
    chosen=set()
    for i in range(0,N,2):
        for a in (i,i+1):
            T=chosen|reaches[a]
            if not any((x^1) in T for x in T):
                chosen=T
                break
        else:return None
    return sorted(i+1 for i in chosen)

if __name__=='__main__':
    import argparse,json
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('words',nargs='+')
    args=parser.parse_args()
    l=len(args.words[0])
    if any(len(w)!=l for w in args.words):parser.error("words must have the same length")
    rs=list(map(binary,args.words))
    if len(rs)==2:
        mid=center(*args.words)
        print(json.dumps(dict(center=mid,turns=2*(2*l+2+upper(binary(mid),rs)),exact=True)))
    else:print(json.dumps(optimum(product_calendar([2]*l),rs,4*l+2)))
