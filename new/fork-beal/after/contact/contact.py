"""Finite signed charge algebra. No matrices or floating point."""
from functools import reduce
from operator import xor
from itertools import product
from collections import Counter
from pathlib import Path
import json, sys
G={6:[36,20,11,4,2,1],8:[22,41,73,134,97,146,148,104]}
def dot(x,y): return (x&y).bit_count()%2
def lin(t,k): return reduce(xor,(a for j,a in enumerate(t) if k>>j&1),0)
def bit(m,i): return (m>>i)&1
class Frame:
    def __init__(self,n):
        self.n=n
        self.all=range(1<<n)
        e=[7,39]+([10,48] if n==6 else [36,96])
        def off(t):return t^lin(e,sum(self.B(t,e[i^1])<<i for i in range(4)))
        e+=list(map(off,[59,3] if n==6 else [118,6]))
        while len(e)<n:
            perp=[i for i in self.all if i and not any(self.B(i,j) for j in e)]
            e.extend(next((i,j) for i in perp for j in perp if self.B(i,j)))
        assert all(self.B(x,y)==(i^j==1) for i,x in enumerate(e) for j,y in enumerate(e))
        self.e=e
        self.c={lin(e,i):i for i in self.all}
        assert len(self.c)==len(self.all)
        self.words={x:''.join('IXZY'[(self.c[x]>>i)&3] for i in range(0,n,2)) for x in self.all}
    def B(self,x,y): return dot(x,lin(G[self.n],y))
    def turn(self,a,t): return t^(a*self.B(a,t))
    def pick(self,m):
        A,B,C,D=[bit(m,i) for i in range(4)]
        p,q,r,s,t=self.e[:5]
        return [p,q,r^A*q^C*p,(t if A*D^B*C else s)^B*q^D*p]
    def cross(self,h):
        return sum(self.B(x,y)<<i for i,(x,y) in enumerate(product(h[:2],h[2:])))
    def stamp(self,x,sign=0):return x,(self.words[x].count('Y')+2*sign)%4
    def mul(self,*args):
        x=k=0
        for y,b in args:
            k=(k+b+2*dot((self.c[x]>>1)&85,self.c[y]))%4
            x^=y
        return x,k
    def rev(self,x):return x[0],(self.mul(x,x)[1]+x[1])%4
    def ad(self,x,y):return self.mul(x,y,self.rev(x))
    def f(self,X,T):
        x,y=X
        u,v=[self.B(a[0],T[0]) for a in X]
        return self.mul((0,2*u),T,*([x,y] if u^v else []))
    def spell(self,t):
        return ['','i','-','-i'][(t[1]-self.stamp(t[0])[1])%4]+self.words[t[0]]
def test(C,h,signs):
    m=C.cross(h)
    A,B,D,E=[bit(m,i) for i in range(4)]
    u,v=A^D,A^B
    odd=A^B^D^E
    a,b=h[0]^h[1],h[2]^h[3]
    X=[C.stamp(t,bit(signs,i)) for i,t in enumerate(h)]
    P,Q=X[:2],X[2:]
    L=[C.mul(x,y) for x,y in product(P,Q)]
    R=[C.mul(y,x) for x,y in product(P,Q)]
    assert all(y==C.mul((0,2*bit(m,i)),x) for i,(x,y) in enumerate(zip(L,R)))
    assert len({t[0] for t in L})==(4 if a!=b else 2)
    def sumterms(terms):
        d=Counter()
        for x,k in terms:d[x,k%2]+=(-1)**(k//2)
        return {p:v for p,v in d.items() if v}
    K=sumterms(C.mul(x,y) for x,y in product(L,repeat=2))
    k=None
    if odd:
        assert len(K)==4 and all(abs(z)==2 for z in K.values())
        assert C.turn(a,C.turn(b,a))!=C.turn(b,C.turn(a,a))
    else:
        k=C.mul((0,2*(A^u)),*(P*u+Q*v))
        assert K==sumterms([k]*4)
        assert k[0]==u*a^v*b
        assert sumterms(L)==sumterms(C.mul(k,t) for t in R)
    scalar=k!=None and not k[0]
    assert [sumterms(L)==sumterms(C.mul((0,2*j),t) for t in R) for j in [0,1]]==[scalar and k[1]==2*j for j in [0,1]]
    if a!=b:assert scalar==(m in (0,15))
    else:assert scalar and m in (6,9)
    return k,L,R
def row(C,h):
    m=C.cross(h)
    assert all(C.B(h[i],h[i+1]) for i in (0,2))
    span=set(lin(h,i) for i in range(16))
    assert len(span)==16
    sep=lambda t:sum(C.B(p,t)<<i for i,p in enumerate(h))
    seen=set(map(sep,span))
    extras=[]
    for t in C.all:
        z=sep(t)
        if z not in seen:
            extras.append(t)
            seen=seen|{x^z for x in seen}
    assert len(seen)==16
    for s in range(16):
        k,L,R=test(C,h,s)
        if s:continue
        X=[C.stamp(t) for t in h]
        P,Q=X[:2],X[2:]
        probes=[]
        for t in C.all:
            T=C.stamp(t)
            l=C.f(P,C.f(Q,T));r=C.f(Q,C.f(P,T))
            if k!=None:
                assert C.ad(k,r)==l
                assert (l!=r)==bool(C.B(k[0],r[0]))
            probes.append([t,C.spell(l),C.spell(r),int(l!=r),int(t in span)])
        assert any(f[3] for f in probes)==(m not in (0,15))
        assert any(f[3]*f[4] for f in probes)==(m not in (0,6,9,15))
        data=dict(m=m,h=h,words=list(map(C.spell,X)),left=list(map(C.spell,L)),right=list(map(C.spell,R)),
                  k=k,echo=C.spell(k) if k else None,extra=extras,probes=probes)
    return data
def main():
    D={}
    for n in G:
        C=Frame(n)
        rows=[row(C,C.pick(m)) for m in range(16)]
        assert [r['m']for r in rows]==list(range(16))
        print(n,'axes',C.e,'outside dimensions',Counter(len(r['extra'])for r in rows))
        print('returns',[r['echo']for r in rows])
        D[n]=dict(axes=C.e,rows=rows)
        c=Counter()
        for r,s in product(C.all,repeat=2):
            if C.B(r,s):
                h=[7,39,r,s]
                k,_,_=test(C,h,0)
                if r^s==32:
                    k2,_,_=test(C,h,8)
                    assert k2==(0,k[1]^2)
                c['alias' if r^s==32 else 'scalar' if k and k[0]==0 else 'word' if k else 'split']+=1
        print(n,'all positive second pairs',dict(sorted(c.items())))
        assert sum(c.values())==(2**n-1)*2**(n-1)
    s=json.dumps(D,sort_keys=True,separators=(',',':'))+'\n'
    if '--write' in sys.argv:Path('grid.json').write_text(s)
    assert s==Path('grid.json').read_text()
if __name__=='__main__':main()
