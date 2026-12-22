"""python3 -B check.py /path/to/worktree; sympy/mpmath; do not use -O."""
import sys,runpy
from pathlib import Path
from mpmath import iv,mp
assert __debug__
cert=runpy.run_path(str(Path(sys.argv[1])/'lab/eta3-finite-challenge/stationary.py'))
iv.dps=mp.dps=180
F=cert['fun'](cert['F'],iv); J=cert['fun'](cert['J'],iv)
C=cert['C']; box=cert['box']
for _ in range(6):
 m=iv.matrix([v.mid for v in box]); j=J(*box); A=iv.eye(5)-C*iv.matrix([j[i:i+5] for i in range(0,25,5)])
 box=list(m-C*iv.matrix(F(*m))+A*(iv.matrix(box)-m))
r,y,t,g,Q=box
h=iv.mpf('1.5'); k=1-r;a=(1+k)*y; H=k+a*a
A=1+Q*t*t/4; mu=Q*t/2+g;n=(1+r)**2*(A-mu*k);m=(1-2*r)**2*(A+mu);o=g*(1+r)*(2-r)*(1-2*r)*y
rho=2*o/(m-n+iv.sqrt((m-n)**2+4*o**2));z=iv.sqrt((h*h-y*y)/(1+rho*rho));x=rho*z
I=iv.mpc(0,1); zero=iv.mpc(0); B0=[[-I*(1+r)*x,zero],[I*(1-2*r)*z,zero]]
def edges(b,y,B):
 k=1-b;a=(1+k)*y;H=k+a*a
 u,v=B[0];w,l=B[1];W=iv.mpc(u.real,-u.imag)*(k*v+a*l)+iv.mpc(w.real,-w.imag)*(a*v-l)
 return [I*y,I*u/(1+b),I*v,-I*w/(1-2*b),-I*l/k,-I*W/(H*b)]
def tube(b,Y,B,d):
 # Centered feasible diagonals only; choose s=d4 separately at each point.
 ref=[I*y,x,zero,z,zero,zero]; e=[abs(u-v).b for u,v in zip(edges(b,Y,B),ref)]
 Dg=max([abs(d[0]).b+e[0]+e[1]+e[2],abs(d[1]).b+e[0]+e[3]+e[4],abs(d[2]).b+e[1]+e[3]+e[5],e[2]+e[4]+e[5]])
 return max(Dg,6*(4*abs(b-r)+2*Dg).b)
rad=iv.mpf(['-1e-108','1e-108']);B=[[v+rad+I*rad for v in row] for row in B0]
cost=tube(r+rad,y+rad,B,[rad]*3+[iv.mpf(['-1.5','1.5'])]);assert cost<iv.mpf('1e-100');print('completion box cost',cost)
# Exact distinct nonremovable completion at r,y; norm slack certifies distance.
v=iv.mpf('.730');c=iv.sqrt(r*H/(1+2*a*v-k*v*v));eps=iv.mpf('1e-12');B=[[v*c,eps],[-c,eps*(a-iv.sqrt(H))]]
e=edges(r,y,B); live=iv.sqrt(sum(abs(e[j])**2 for j in [0,1,3]));arrow=iv.sqrt(sum(abs(e[j])**2 for j in [2,4,5]));assert live+arrow<h-iv.mpf('1e-8');print('exact-fiber witness: h - norm lower bound',h-live-arrow)
D=iv.diag([1,-k,-r,0]);G=iv.matrix(4);import itertools
for (i,j),u in zip(itertools.combinations(range(4),2),e): G[i,j]=u;G[j,i]=iv.mpc(u.real,-u.imag)
U=D+I*(G*D-D*G); U2=U*U;tau=sum(U2[i,i].real for i in range(4))/2;j=sum(D[i,i]*U2[i,i].real for i in range(4));ell=(1+k*k+r*r)/2
score=4*tau**2/(4*ell**2*tau+j*j);assert score<Q;print('witness score',score)
