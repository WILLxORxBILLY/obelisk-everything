"""Binary profiles first. Little-endian integer masks throughout."""
from functools import cache
from itertools import combinations

ROWS = (22,41,73,134,97,146,148,104)
E = tuple(1<<i for i in range(8))
V = range(256)
HYP = ((6,33),(9,18),(105,106),(151,255))
LOOPS = [(22,197,217,207,211,10),(188,46,50,142,146,160),(11,68,172,227,167,232),
         (232,12,81,185,228,181),(110,167,68,141,42,227)]
def parity(x): return x.bit_count() & 1
@cache
def eta(x,y):
    return sum(parity(y & (i | ((i-1)&r))) for i,r in zip(E,ROWS) if x&i)%2
def B(x,y): return eta(x,y)^eta(y,x)
def q(x): return eta(x,x)
def T(a,x): return x^a*B(a,x)
def P(a,g):
    x=g&255
    return g^((a | eta(a,x)<<8)*B(a,x))
def births():
    live=set(E)
    parents={}
    seen=set()
    waves=[8]
    while True:
        more={}
        for a,b in combinations(sorted(live),2):
            if (a,b) in seen: continue
            seen.add((a,b))
            if B(a,b) and a^b not in live: more.setdefault(a^b,(a,b))
        if not more: break
        parents.update(more)
        live.update(more)
        waves.append(len(live))
    assert waves==[8,20,68,120] and len(seen)==7140
    assert live=={x for x in V if q(x)}
    return parents
PARENTS=births()
A=sorted([*E,*PARENTS])
def xz(v):
    return tuple(sum(B(v,pair[i])<<j for j,pair in enumerate(HYP)) for i in (1,0))
@cache
def phase(v):
    if not v: return 0
    u=v&-v
    return phase(v^u)^parity(xz(u)[1]&xz(v^u)[0])
def ctrl(a,g):
    x,t=g&255,(g>>8)&1
    h,k,f,r=(B(i,x) for i in (1,7,2,34))
    if a==1: g^=((1-h)*(1-k)<<8)|((f^h*r)<<9)
    if a==7: g^=(t^(1-k)*f)<<9
    return g^(a*B(a,x))
def joint(g): return B(1,g&255)*B(7,g&255)
def K(g): return ctrl(7,ctrl(1,g)) if joint(g) else g
CTRL=[x | i<<8 for x in A for i in range(4)]

class Basis:
    def __init__(self):
        self.rows={}
        self.cols=[]
    def reduce(self,v):
        mask=0
        while v and (i:=v.bit_length()-1) in self.rows:
            w,u=self.rows[i]
            v^=w
            mask^=u
        return v,mask
    def add(self,v):
        w,m=self.reduce(v)
        if not w: return False
        self.rows[w.bit_length()-1]=(w,m^(1<<len(self.cols)))
        self.cols.append(v)
        return True
    def coeff(self,v):
        w,m=self.reduce(v)
        assert not w
        return m

def bits(x):
    while x:
        i=x&-x
        yield i.bit_length()-1
        x^=i
def pull(v,perm):
    return sum(((v>>j)&1)<<i for i,j in enumerate(perm))
def close(states,perms,views):
    idx={x:i for i,x in enumerate(states)}
    maps=[[idx[f(x)] for x in states] for f in perms]
    assert all(len(set(p))==len(states) for p in maps)
    b=Basis()
    b.add((1<<len(states))-1)
    for f in views: b.add(sum(f(x)<<i for i,x in enumerate(states)))
    for v in b.cols:
        for p in maps: b.add(pull(v,p))
    assert len({tuple(v>>i&1 for v in b.cols) for i in range(len(states))})==len(states)
    return b,maps
def tracking(which):
    if which=='ref':
        return close(range(512),[lambda x,a=a:P(a,x) for a in A],[lambda x:x>>8])
    return close(CTRL,[lambda x,a=a:ctrl(a,x) for a in A]+([K] if which=='joint' else []),
                 [lambda x:x>>9,lambda x:joint(x),lambda x:B(2,x&255)])
if __name__=='__main__':
    for t in ('ref','ctrl','joint'):
        b,m=tracking(t)
        print(t,len(b.cols)-1)
