"""python3 -B check.py /path/to/worktree. Assertions must be enabled."""
from pathlib import Path
from runpy import run_path
import sys
from mpmath import iv, mp
assert __debug__
sys.dont_write_bytecode=True
repo=Path(sys.argv[1]).resolve(); cert=run_path(str(repo/'lab/eta3-finite-challenge/stationary.py'))
r,y,t,g,Q=cert['box']; h=iv.mpf('1.5'); I=iv.mpc(0,1)
k=1-r;p=-r;gap=r; a,b,c=1+r,2-r,1-2*r;f=h*h-y*y
A=1+Q*t*t/4;mu=Q*t/2+g;n=a*a*(A-mu*(1-r));m=c*c*(A+mu);o=g*a*b*c*y
assert f>0 and o>0 and n*m-o*o<0
rho=2*o/(m-n+iv.sqrt((m-n)**2+4*o**2));z=iv.sqrt(f/(1+rho**2));x=rho*z
D=iv.diag([1,-k,p]);G=iv.matrix([[0,I*y,x],[-I*y,0,z],[x,z,0]]);U=D+I*(G*D-D*G);d=sum((U*U)[j,j].real for j in range(3))/2
T=U/iv.sqrt(d);plus=(T*T+T)/2;minus=(T*T-T)/2
assert plus[0,0].real>0 and minus[0,0].real>0
# Ports (column arrays); each phase fixed by a positive first entry.
v=plus[:,0]/iv.sqrt(plus[0,0].real);w=minus[:,0]/iv.sqrt(minus[0,0].real)
# Rational intervals (n/10^10,(n+1)/10^10), certified by inclusion, not float formatting.
for label,V in [('k',k),('p',p),('gap=b',r),('y',y),('Q',Q),('rho=x/z',rho),('x',x),('z',z),('Im B1p',-a*x),('Im B2p',c*z),('tau',d),('t',t),('g',g)]:
 den=10**10;lo=int(mp.floor(mp.mpf(V.mid)*den));assert V*den>lo and V*den<lo+1
 print(label,lo,lo+1,'over',den)
for label,V in [('plus',v),('minus',w)]: print(label,[complex(float(V[i].real.mid),float(V[i].imag.mid)) for i in range(3)],'(display only)')
print('Root certificate and ordered reconstruction passed.')
