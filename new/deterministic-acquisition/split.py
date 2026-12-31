"""Frame-blind scalar recovery in a public orthonormal chart. No oracle state access."""
from functools import cache
from fractions import Fraction
from math import comb
from source.codes import total,bits,combine,pack
def axes(n):return [1<<i for i in range(n)]
def dot(x,y):return (x&y).bit_count()&1
def embed(E,x):return combine(E,x)
def coord(E,x):return pack(dot(e,x) for e in E)
def extend(X,Y=()):
    piv={};out=[]
    for v in [*X,*Y]:
        u=v
        while u:
            i=u.bit_length()-1
            if i not in piv:
                piv[i]=u;out.append(v);break
            u^=piv[i]
    return out
def check(b):
    if not b:raise ValueError('invalid projection')
def orth(X):
    X=extend(X);R=[]
    while X:
        a=next((x for x in X if dot(x,x)),0)
        if a:
            X.remove(a);R.append(a)
            X=[v^a*dot(v,a) for v in X]
        else:
            p=X.pop();q=next((x for x in X if dot(p,x)),0)
            check(q and R)
            X.remove(q);a=R.pop();R.extend((a^p,a^q,a^p^q))
            X=[v^p*dot(q,v)^q*dot(p,v) for v in X]
    check(all(dot(x,y)==int(i==j) for i,x in enumerate(R) for j,y in enumerate(R)))
    return R
def solve(E,L,V):
    """The unique vector in span(E) pairing to V against the basis L."""
    piv={}
    for a,b in zip(L,V,strict=True):
        z=coord(E,a)
        while z:
            j=z.bit_length()-1
            if j not in piv:
                piv[j]=z,b;break
            u,c=piv[j];z^=u;b^=c
    check(len(piv)==len(E))
    v=0
    for j in range(len(E)):
        z,b=piv[j]
        v|=(b^dot(z,v))<<j
    return embed(E,v)
def fast(r,scalar,rng,trace):
    def cell(E):
        n=len(E)
        if n<=3:return E
        x=embed(E,rng.randrange(1,(1<<n)-1));a,b=[x],[total(E)^x]
        costs=[]
        while len(a)+len(b)<n:
            U=a+b
            basis=extend(U,E)
            k=len(U)
            # Uniform nonzero quotient representative. No rejection loop.
            y=embed(basis[k:],rng.randrange(1,(1<<(n-k))))
            L=extend(U+[y],E)
            C=[dot(y,v) for v in a]+[0]*len(b)+[dot(x,y)]
            Z=L[k+1:]
            J=scalar([(x,y,z) for z in Z]) if Z else []
            p=solve(E,L,C+J)
            a1=extend(a,[p]);b1=extend(b,[p^y])
            costs.append([len(Z),len(a1)-len(a),len(b1)-len(b)])
            a,b=a1,b1
            check(k<len(a)+len(b)<=n)
        trace.append(dict(n=n,x=x,a=len(a),b=len(b),costs=costs))
        return cell(orth(a))+cell(orth(b))
    return sorted(cell(axes(r)))
@cache
def charge(p,q):
    if not p or not q:return Fraction(comb(p+q,2))
    a,b=2**p-1,2**q-1
    return p+q-1+(a*b*charge(p-1,q-1)+a*charge(p-1,q)+b*charge(p,q-1))/(a*b+a+b)
@cache
def mean(s,new=True):
    if s<=3:return Fraction()
    return sum(comb(s,a)*(mean(a,new)+mean(s-a,new)+(charge(a-1,s-a-1) if new else comb(s-1,2)))
               for a in range(1,s))/(2**s-2)
def frames(r):
    if not r:return 1
    ordered=2**(r*(r-1)//2)
    for j in range(1,(r-1)//2+1):ordered=ordered//4**j*(4**j-1)
    from math import factorial
    return ordered//factorial(r)
