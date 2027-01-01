"""Integer/rational certification. Intervals stored as outward decimal grid indices."""
from math import comb,isqrt
import sys,json
sys.path.insert(0,'inputs')
from bloch import s,Q,b,m,B,k,add,neg,term,mul,S,ln2
def h(x):return add(term(x,x),term(1-x,1-x))
def pure(x):return x,x
def price(d):return Q(2,5**(2*d+4)*sum((2*i+2)*comb(2*i+1,i)**2 for i in range(d+2)))
z=m[1,1]
L=add(pure(Q(1)),S(B),neg(S(z)))
E=add(S(k(b+s.diag(1,-1)/5,b)),neg(S(z)))
cap=Q('1.270541306944')
J=add(E,mul(2,add(pure(cap),neg(L))))
a=10**32
x=isqrt(21*a*a//25)
g=(h((1-Q(x+1,a))/2)[0],h((1-Q(x,a))/2)[1])
w=Q(1,500)
d=Q(7,1000)
F=add(pure(d),mul(1+d,h(d/(1+d))))
flat=add(g,neg(F),neg(h(w)),pure(-w))
W=2*d**2-Q(5,10**8)/w-Q(2,10**5)
def grid(p):
    return [int(s.floor(p[0]*10**16)),int(s.ceiling(p[1]*10**16))]
raw=Q(open('inputs/certificates/audit-dual.log').read().split()[-1])
new=tuple(1+(raw+price(9))/v for v in reversed(ln2))
assert Q('1.270450366546')<new[0]<new[1]<cap
assert J[1]<Q('.15021')<Q('.1601')<flat[0]
assert W==Q(53,10**6)
u=s.symbols('u')
for i in range(11):
    P=s.Poly(s.jacobi(i,1,0,2*u-1),u)
    assert P==s.Poly(sum(comb(i+1,j)*comb(i,j)*(u-1)**(i-j)*u**j for j in range(i+1)),u)
    for j in range(i+1):
        v=(P*s.Poly(u**j*(1-u),u)).integrate()
        assert v.eval(1)-v.eval(0)==(Q(1,2*i+2)/P.LC() if i==j else 0)
data=dict(grid=16,parallel=grid(L),pair=grid(E),competitive=grid(J),tagged=grid(flat),plane=grid(g),dual=grid(new),band=str(W),a=[str(price(i)) for i in range(21)])
print(json.dumps(data,sort_keys=True))
