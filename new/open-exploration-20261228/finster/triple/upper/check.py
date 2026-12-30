"""Homogenize directly in two nonnegative indeterminates. Only integer products."""
from pathlib import Path
from flint import fmpz_mpoly_ctx
from itertools import combinations_with_replacement
import sys
if not __debug__:raise SystemExit('enable assertions')
f=[[100000]*3]+[[int(v.replace('.','')) for v in s.split()] for s in Path('factors.txt').read_text().splitlines()]
assert len(f)==9 and all(len(z)==3 and min(z)>0 for z in f)
ctx=fmpz_mpoly_ctx.get(['x','y'])
x,y=ctx.gens()
def mark(j,x):
    a=j+(j+1)*x;b=160*(1+x)
    T=b*b-6*a*a-6*a*b;Q=b*b-6*a*a+4*a*b;D=b*b+6*a*a
    I=3*Q*Q-2*T*T
    assert 3*Q*Q+2*T*T==5*D*D
    return T,Q,D,I,[w+z*x for w,z in zip(f[j],f[j+1])]
def signs(j,k):
    t,q,d,i,f=mark(j,x);s,r,e,h,g=mark(k,y)
    l=3*q*r-2*t*s;b=3*q*r+2*t*s;D=5*d*e
    G=1249*D**2+1250*i*h-1685*(i*e**2+h*d**2)*5
    # 6250*G' has coefficients 1249,1250,-1685
    scale=224*10**10*(1+x)*(1+y)
    C,H,Z=[6250*k*w*z for k,w,z in zip([96,175,175],f,g)]
    P=C-6250*75*f[2]*g[2]
    R=218750*f[1]*g[1]*D**2-scale*G
    return [R*D-P*l*D**2-H*l**2*D-Z*l**3,
      6250*scale*(D+b)*(D-l)+R-(P+H+Z)*D**2,
      6250*scale*(l+b)*D-P*D**2-2*H*l*D-3*Z*l**2,
      18*Z*H*P*R*D**2-4*H**3*R*D**2-H**2*P**2*D**4+4*Z*P**3*D**4+27*Z**2*R**2]
out=['left,right,test,degree,min_positive_coefficient,zeros']
for j,k in combinations_with_replacement(range(8),2):
 for name,p,n in zip(['hinge','end','slope','discriminant'],signs(j,k),[7,5,5,12]):
    vals=p.to_dict()
    assert p.degrees()==(n,n),(name,p.degrees())
    m=min(vals.values())
    assert m>0,(j,k,name,m)
    z=(n+1)**2-len(vals)
    assert z==int(j==k==0 and name!='slope'),(j,k,name,z)
    if z:assert (0,0) not in vals
    out.append(f'{j},{k},{name},{n},{m},{z}')
target=Path('upper.csv')
data='\n'.join(out)+'\n'
if '--write' in sys.argv:target.write_text(data)
assert target.read_text()==data
print(len(out)-1,'integer polynomials,',36*(8**2+2*6**2+13**2),'nonnegative coefficients, three origin zeros, full product cover')
