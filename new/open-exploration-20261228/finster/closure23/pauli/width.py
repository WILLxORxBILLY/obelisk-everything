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
P=1;B=t*t;u=1+x;v=B+y
F=R(43,50)*(u*u+v*v-(P*P+B*B)/2)-R(18,100)*(u+v)**2-R(7,50)*B
with open('width.csv','w') as out:
 w=csv.writer(out,lineterminator='\n')
 w.writerow('type chart branch left right count leastPositive'.split())
 for L,lo,hi in [(R(5),0,Q(1,16)),(R(3),Q(1,16),Q(1,8)),(R(2),Q(1,8),Q(1,4)),(R(3,2),Q(1,4),Q(1,2)),(R(1),Q(1,2),1)]:
    d=(1-t)**2*(t*t*(1+x/2)*(1+L)+(B+y/2)*(1+1/L))/4
    H=(B+R(47,100)*F)*F**2-d**2
    for j in [0,1]:
        T=s.Poly(H.subs(y,x+y) if j else H.subs(x,x+y),t,x,y)
        assert T.degree_list()==(12,6,6)
        Z=transform({p:Q(v)for p,v in T.terms()},0,lo,hi)
        for a,b in [(0,Q(1,4)),(Q(1,4),Q(1,2)),(Q(1,2),Q(3,4)),(Q(3,4),None)]:
            V=transform(Z,2,a,b)
            assert min(V.values())>=0
            pos=[v for v in V.values()if v]
            w.writerow(['pair',L,j,a,b if b else 'inf',len(pos),min(pos)])
 print('40 sharper pair charts')
 a,b=r+1,r-1
 A=R(6,25)*(r*r+1)+R(234,25)*r
 H1=(A+R(134,25))*b*b*(1-t*t)-b**4*(1-t*t)**2/4
 D=a*a*b*b*((1-t*t)*(a+b*t)**2/2+(1-t)**2*(a-b*t)**2/4)
 g=a*b*t
 V=((D**2-(g*g+R(7,25)*H1)*H1**2)/(1-t)**2/b**4).cancel().expand()
 T=s.Poly(V,t,r)
 assert T.degree_list()==(10,8)
 Z=transform({p:Q(v)for p,v in T.terms()},0,0,1)
 Z=transform(Z,1,Q(7,5),Q(791,500))
 assert len(Z)==99 and min(Z.values())>242
 w.writerow(['spectrum',0,0,'7/5','791/500',len(Z),min(Z.values())])
 print('99 positive coefficients in mixed-radius chart, each above 242')
assert Q(47,100)*(Q(1,2)+1/(16*Q(66,100)))<Q(7,25)
for r0 in [1,Q(7,5),Q(791,500)]:
 a,b=r0+1,r0-1
 L=Q(6,25)*(r0*r0+1)+Q(234,25)*r0
 M=Q(234,25)*r0-Q(6,25)*(r0*r0+1)
 assert (M-Q(134,25))*Q(22,5)>L+Q(134,25)
 if r0>1:
    assert M-Q(134,25)>7 and L+Q(134,25)<Q(211,10)
    assert (b/a)**2<Q(51,1000) and b*b<Q(34,100)
    assert 4*r0*r0-Q(912,1000)*Q(34,100)>Q(188,25)
assert Q(7,5)**2+Q(27,10)*Q(2,5)**2<Q(5,2)
assert Q(791,500)**2>Q(5,2)
assert Q(51,1000)*Q(100,33)<1-Q(91,100)**2
assert Q(51,1000)<(Q(91,100)/4)**2 and Q(51,1000)/Q(191,100)<Q(27,1000)
assert Q(91,100)**4>Q(1,2)
print('Radius, split and concentration constants hold')
