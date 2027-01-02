"""Eight-dimensional arithmetic read interface. No empirical answer table."""
from functools import lru_cache,reduce
from itertools import combinations,permutations
from math import isqrt,prod
from operator import xor

P=(3,5,11,13,19,29,37,43)
def parity(x):return x.bit_count()&1
def bits(x):return (i for i in range(x.bit_length()) if (x>>i)&1)
def prime(q):
    return q==2 or q>2 and q%2 and all(q%d for d in range(3,isqrt(q)+1,2))
def mask(q):
    return sum(int(pow(q,(p-1)//2,p)==p-1)<<j for j,p in enumerate(P))
def candidates():
    # First occurrence of each singleton and first pair per nonsingleton.
    # Stop only when any future new factor would force higher cost than
    # the largest admitted ratio.
    first={};options={}
    q=17;bound=None
    while True:
        if bound and bound<=q:break
        if q not in P and prime(q):
            m=mask(q)
            if m and m not in options:
                if m.bit_count()==1:options[m]=(q,)
                elif m in first:options[m]=(first[m],q)
                else:first[m]=q
                if len(options)>=12:bound=sorted(map(prod,options.values()))[11]
        if bound and bound<=q:break
        q+=8
    return options,q
@lru_cache(None)
def panel():
    opts,bound=candidates()
    top=sorted(opts,key=lambda m:prod(opts[m]))[:12]
    checks=[m for m in top if m.bit_count()>1]
    units=[1<<i for i in range(8)]
    assert len(checks)==4 and set(units+checks)==set(top)
    G=tuple(units+checks)
    H=tuple(sum(((m>>j)&1)<<i for i,m in enumerate(checks)) for j in range(8))+(1,2,4,8)
    assert len(set(H)|{0})==13
    return G,H,tuple(opts[m] for m in G)
def encode(x):
    if not 0<=x<256:raise ValueError("key")
    return sum(parity(x&m)<<j for j,m in enumerate(panel()[0]))
def represent(x):
    if not 0<=x<256:raise ValueError("key")
    return prod(P[i] for i in bits(x))
def read_class(d):
    # Input is the promised squarefree representative in the fixed chart.
    # Invokes both partner places on doubletons independently.
    return sum(int(any(pow(d,(q-1)//2,q)!=1 for q in f))<<j
               for j,f in enumerate(panel()[2]))
def acquire(x):return read_class(represent(x))
def syndrome(t):
    if not 0<=t<4096:raise ValueError("alarm packet")
    H=panel()[1]
    return reduce(xor,(H[i] for i in bits(t)),0)
def decode(t):
    s=syndrome(t)
    if s:t^=1<<panel()[1].index(s)
    return t&255
def uncorrect(x,s):
    if not 0<=s<16:raise ValueError("syndrome")
    return encode(x)^(0 if s==0 else 1<<panel()[1].index(s))

def linBasis(U):
    D={}
    def eliminate(x):
        t=0
        while x and x.bit_length() in D:
            c,m=D[x.bit_length()]
            t^=m;x^=c
        return x,t
    def add(x):
        c,t=eliminate(x)
        if not c:return False
        D[c.bit_length()]=c,t^(1<<len(D))
        return True
    for v in U:assert add(v)
    return add,eliminate

@lru_cache(None)
def recipe(H=None):
    # Build one 13-point affine basis from an affine square through the 3 holes.
    if H is None:H=panel()[1]
    V=(0,)+H
    i,j,k=sorted(set(range(16))-set(V))
    def col(m):return sum(parity((v^i)&m)<<r for r,v in enumerate(V))
    T=[m for m in range(1,16) if (parity((i^j)&m),parity((i^k)&m))==(1,0)]
    U=[m for m in range(1,16) if (parity((i^j)&m),parity((i^k)&m))==(0,1)]
    VW=[m for m in range(1,16) if not (parity((i^j)&m)|parity((i^k)&m))]
    t,u,v,w=T[0],U[0],VW[0],VW[1]
    one=(1<<13)-1
    R=[one,col(t),col(u),col(v)^one,col(w)^one]
    R.extend([R[1]&R[2],R[3]&R[4]])
    add,elim=linBasis(R)
    pairs=[(1,2),(3,4)]
    for a,c in enumerate(R):
        for b in range(1,5):
            y=c&R[b]
            if add(y):R.append(y);pairs.append((a,b))
    assert len(R)==13 and len(pairs)==8
    coefs=[]
    for a in range(8):
        rem,f=elim(1<<(1+a));assert rem==0
        coefs.append(f)
    return i,(t,u,v,w),pairs,coefs
def net(net,pins,H=None):
    """Input is 12 little-endian *alarm* wires. Outputs list8, list4, scalar ID."""
    assert len(pins)==12
    def x(a,b):return net.gate("other",a,b)
    def mul(a,b):return net.gate("change",a,b)
    def join(p,m):return reduce(x,(p[j] for j in bits(m)),0)
    if H is None:H=panel()[1]
    s=[join(pins,sum(((h>>j)&1)<<i for i,h in enumerate(H))) for j in range(4)]
    i,aff,pairs,coefs=recipe(H)
    R=[1]+[x(join(s,m),parity(i&m)^int(k>=2)) for k,m in enumerate(aff)]
    for a,b in pairs:R.append(mul(R[a],R[b]))
    valid=x(1,mul(x(1,R[5]),R[6]))
    return [x(pins[j],join(R,c)) for j,c in enumerate(coefs)],s,valid

