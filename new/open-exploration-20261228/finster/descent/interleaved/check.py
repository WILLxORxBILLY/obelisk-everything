"""Build exact polynomial charts. No floating point or root solver."""
import sympy as S
import csv, sys
if not __debug__:raise SystemExit("assertions required")
x,R,t,s=S.symbols("x R t s")
p,q=t+s,t-s
Y=[1+R+p,1+R-p,1-R+q,1-R-q]
def h3(Y):return (sum(Y)**3+3*sum(Y)*sum(y*y for y in Y)+2*sum(y**3 for y in Y))/6
def e2(Y):return (sum(Y)**2-sum(y*y for y in Y))/2
a=R**2+t**2+s**2
H=20+12*a+8*R*t*s
g2=(a-1-2*t*t)**2-4*(R*s-t)**2
assert S.expand(S.prod(Y)-g2)==0
assert S.expand(h3(Y)-H)==0
assert S.expand(e2([y*y for y in Y])-(4*a*a+104*a+2*g2-8*H+164))==0
assert S.expand(sum(y*y for y in Y)/4-1-a)==0
print("PASS determinant, symmetric cube, exterior square and trace identities")
def coeffs(p):return S.Poly(S.cancel(p),x).all_coeffs()[::-1]
rat=S.Rational
rows=[]
for i in (1,2):
    r=[x**4]*i+[1]*(4-i)
    m=sum(r)/4;Q=sum(y*y for y in r)/4
    f=rat(43,50)*Q-rat(18,25)*m*m-rat(7,50)*x**(2*i)
    target=rat(29,2)**2*e2(r)*f*f-(h3(r)-20*x**(3*i)-24*m*f)**2
    c=coeffs(40000*target/(x-1)**4)
    assert len(c)==21
    if i==1:
        assert min(coeffs((Q-2*m*m).subs(x,x+2)))>=0
        for l,u in [(0,1),(1,2)]:
            cc=coeffs(sum(z*(l+u*x)**j*(1+x)**(20-j) for j,z in enumerate(c)))
            assert len(cc)==21 and min(cc)>0
            rows.append([i,l,u,*cc])
    else:
        assert min(c)>0
        rows.append([i,0,'inf',*c])
out=[','.join(map(str,row))+'\n' for row in rows]
if sys.argv[1:]==['--write']:open('roots.csv','w').writelines(out)
else:assert sys.argv[1:]==[] and out==open('roots.csv').readlines()
print("PASS 3 charts of degree 20, all coefficients positive")
