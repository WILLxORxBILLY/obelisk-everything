"""Sharp identities and rational interval certificates."""
from pathlib import Path
import sympy as s,csv
if not __debug__:raise RuntimeError('require checks')
l,b,T=s.symbols('l beta T')
Q=s.Rational
v=(1+l)/(1+5*l)
x=(1-5*l*l)/(10*(1-l)*(1+3*l))
y=(1+5*l)**3/(10*(1+3*l)*(1+2*l+5*l*l))
z=4/(5*(1-l)*(1+2*l+5*l*l))
F=b*((1+l)/(1-l))**2+8*x/(1-l)
W=Q(4,5)+b
def zero(f):
    assert s.factor(f)==0,f
cert=[]
def pos(code,f):
    f=s.factor(f.subs(l,T/(5*(1+T))))
    n,d=f.as_numer_denom()
    if d.subs(T,1)<0:n,d=-n,-d
    for part,g in zip('nd',[n,d]):
        cs=s.Poly(g,T).all_coeffs()
        assert min(cs)>=0 and max(cs)>0,(code,cs)
        cert.append([code,part,*reversed(cs)])
for k,value in enumerate([1,0,Q(1,5),0,(1+l-4*l*l)/(5*(1+5*l))]):
    zero(x+y*(-v)**k+z*l**k-value)
pos('quartic',x+y*v**4+z*l**4-Q(3,35))
zero(F-W-4*l*(5*b*(1+3*l)-3*l*l-1)/(5*(1-l)**2*(1+3*l)))
zero(F.diff(l)-4*(1+l)*(5*b*(1+3*l)**2-15*l*l-1)/(5*(1-l)**3*(1+3*l)**2))
zero(F-b*((1+l)/(1-l))**2-8*((2*v-l)/5-v*v*l)/((1-l)**2*(1+v)**2))
star=(7-2*s.sqrt(5))/29
lo=F.subs(b,Q(7,50))
zero(lo.diff(l).subs(l,star))
zero(lo.subs(l,star)-(379-3*s.sqrt(5))/400)
assert lo.diff(l).subs(l,Q(1,5))==Q(9,64)
ex=(F-W).subs({b:Q(6,31),l:Q(1,200)})
assert ex<0
print('Lower-end relaxed price (379-3sqrt(5))/400. Difference at 0.06, l=1/200:',ex)
print('Sharp total degree changes at l=(sqrt(41)-4)/25')
u=1-l;w=v+l
zero(1+l-2*v*v-(1+l)*(25*l*l+8*l-1)/(1+5*l)**2)
zero(l*l-v/5+2*x*u*w+2*l*(1-5*l)*(5*l*l+4*l+1)/(5*(1+3*l)*(1+5*l)))
p=s.symbols('p')
q=(Q(1,25)-l**3-p*u**3)/(3*u*w*w)
r=x-p-q
t=(l*l-p*u*u-q*(w*w-2*u*w))/(w*w)
h=y-2*q-2*t
g=z-2*r-t-2*h
with Path('laws.csv').open('w') as out:
    C=csv.writer(out,lineterminator='\n')
    C.writerow(['type','column','numerator ascending','denominator ascending'])
    for name,eq in [('quadratic',t),('six',p-v*q+l*r)]:
        assert s.diff(eq,p,2)==0
        pos('slope'+name,(-1 if name=='quadratic' else 1)*s.diff(eq,p))
        fix=s.cancel(-eq.subs(p,0)/eq.diff(p))
        for label,e in zip('pqrthg',(p,q,r,t,h,g)):
            a=s.factor(e.subs(p,fix))
            if a!=0:pos(name+label,a)
            else:assert name=='quadratic' and label=='t'
            n,d=a.as_numer_denom()
            C.writerow([name,label,*[' '.join(map(str,reversed(s.Poly(j,l).all_coeffs()))) for j in (n,d)]])
with Path('proof.csv').open('w') as out: csv.writer(out,lineterminator='\n').writerows(cert)
print('Positive triple law and uniqueness controls:',len(cert),'polynomial rows')
assert lo.subs(l,Q(1,9))==Q(149,160)
eta=Q(1,4500);d=(5+eta)*eta
u=(6+d)*d
cost=[Q(43,50)*(Q(25,2)*d+d*d)+Q(18,25)*Q(13,2)*d,Q(7,20)*u+u*u,Q(7,20)*d+Q(43,50)*(Q(224,25)+d)*d]
err=sum(f.subs(l,Q(1,9))*e for f,e in zip((x,y,z),cost))
assert err<Q(41,5000)
print('Split lift error <=',err,'< 41/5000. Price < 18789/20000.')
print('PASS')
