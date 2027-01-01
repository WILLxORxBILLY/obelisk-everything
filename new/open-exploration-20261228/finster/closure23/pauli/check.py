"""Exact expansion of the square-root product charge and spectral reserve."""
import sympy as s
import csv,math,collections
from fractions import Fraction as Q
assert __debug__
r,t,x,y,z,p,q=s.symbols('r t x y z p q')
R=s.Rational
def transform(P,j,a,b):
    n=max(p[j] for p in P)
    def coef(k):
        for u in range(k+1):
            for v in range(1 if b is None else n-k+1):
                yield (u+v,math.comb(k,u)*a**(k-u)*(1 if b is None else math.comb(n-k,v)*b**u))
    ans=collections.defaultdict(int)
    coeff=[list(coef(i))for i in range(n+1)]
    for i,val in P.items():
        for k,l in coeff[i[j]]:ans[i[:j]+(k,)+i[j+1:]]+=val*l
    return ans
def radix(a):
    b,c=a.expand().collect(s.sqrt(10),evaluate=False),s.sqrt(10)
    assert set(b)<={s.S.One,c}
    return Q(b.get(1,0)),Q(b.get(c,0))
def low(a):
    x,y=radix(a)
    return x+y*Q(math.isqrt(10**41)+(y<0),10**20)
P=1;B=t*t;u=1+x;v=B+y
F=R(43,50)*(u*u+v*v-(P*P+B*B)/2)-R(18,100)*(u+v)**2-R(7,50)*B
with open('charts.csv','w') as out:
 w=csv.writer(out,lineterminator='\n')
 w.writerow('type chart branch left right count leastPositive'.split())
 for L,lo,hi in [(R(2),0,Q(1,2)),(R(1),Q(1,2),1)]:
    d=(1-t)**2*(t*t*(1+x/2)*(1+L)+(B+y/2)*(1+1/L))/4
    H=(B+R(2,3)*F)*F**2-d**2
    for j in [0,1]:
        T=s.Poly(H.subs(y,x+y) if j else H.subs(x,x+y),t,x,y)
        assert T.degree_list()==(12,6,6)
        Z=transform({p:Q(v)for p,v in T.terms()},0,lo,hi)
        for a,b in [(0,Q(1,4)),(Q(1,4),Q(1,2)),(Q(1,2),Q(3,4)),(Q(3,4),None)]:
            V=transform(Z,2,a,b)
            assert min(V.values())>=0
            pos=[v for v in V.values()if v]
            w.writerow(['pair',L,j,a,b if b else 'inf',len(pos),min(pos)])
 print('16 nonnegative product charts')
 a,b=r+1,r-1
 G2=(a*a-p*p)*(b*b-q*q)
 diags=[a+p,a-p,-b+q,-b-q]
 C=R(43,200)*sum(i**4 for i in diags)-R(45,1000)*sum(i**2 for i in diags)**2
 f=4*r*r+(2*r*r+2+R(122,25)*r)*p*p+(2*r*r+2-R(122,25)*r)*q*q+(p*p-q*q)**2/4
 assert (C-R(7,50)*G2-f).expand()==0
 L=R(6,25)*(r*r+1)+R(234,25)*r
 C1=2*R(234,25)*r-L
 E=(R(5,2)-r*r)*(4+R(56,25)*(r*r+R(1,2)))
 H=E+L*q*q-q**4/4
 assert (16*R(47,50)-C-R(21,10)*G2-H+C1*p*p+p**4/4+R(87,50)*p*p*q*q).expand()==0
 H=H.subs(q,b*s.sqrt(1-t*t)).expand()
 assert all(v<0 for v in s.Poly(H.subs({t:0,r:r+R(3,2)}),r).all_coeffs()[:-1])
 D=a*a*b*b*((1-t*t)*(a+b*t)**2/2+(1-t)**2*(a-b*t)**2/4)
 g=a*b*t
 V=((D/(1-t))**2-(g*g+R(2,3)*H)*(H/(1-t))**2).subs(r,s.sqrt(R(5,2))).cancel().expand()
 assert s.degree(V,t)==10
 for i in range(4):
    A=s.Poly(((1+z)**10*V.subs(t,(i+z*(i+1))/4/(1+z))).cancel().expand(),z)
    row=list(map(low,A.all_coeffs()))
    assert min(row)>20
    w.writerow(['spectrum','D',0,Q(i,4),Q(i+1,4),len(row),min(row)])
 print('Spectral identity, monotone envelope, 44 strict lower coefficients above 20')
