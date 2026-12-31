"""Interval replay by all ordered sign pairs and an independent quadratic series."""
from mpmath import iv
import csv, json, itertools, sympy as S
if not __debug__:raise RuntimeError
iv.dps=94
u,k=S.symbols('u k')
s=S.Rational('.4')+u/2;t=s-u;p=S.Rational('.5')+k*u
A=p/s+(1-p)/t
m=-S.sqrt(S.Rational('.04')-u**2)+S.sqrt(S.Rational('.64')-u**2)/2
h=(S.sqrt(s*t)+m)**2-(1-s)*(1-t)
L=S.Rational('.14')*(A-1)**2+(p*p/s+(1-p)**2/t)/2+p*(1-p)*h/(s*t)
assert h.series(u,0,3).removeO()==5*u**2/2
assert S.expand(L.series(u,0,3).removeO()-S.Rational('.94')-u*u*(S.Rational(2059,640)+5*(k-S.Rational(23,20))**2/2))==0
print('Exact quadratic contribution passed')
def parse(v):
 r=S.Rational(v)
 return iv.mpf(int(r.p))/int(r.q)
M=[iv.matrix([[parse(v)for v in row]for row in H])for H in json.load(open('../union/kernel.json'))]
def B(s,j):
 n=[6,6,6,5,4][j];r=iv.mpf('.4')
 t=[1,1,1,3*(s-r),8*(s-r)*(s-iv.mpf('.5'))][j]
 v=max(0,iv.mpf('.99225')-s*5/2)
 return iv.matrix([t*(2*s-iv.mpf('.9'))**i for i in range(n)]+[v**j for j in [2,3,4]])*(iv.mpf('.9999994') if v>0 else 1)
rows=list(csv.reader(open('path.csv')))[1:];assert len(rows)==51
signs=[v for v in itertools.product([1,-1],repeat=5)if sum(v)%4==1]
assert len(signs)==16
for j,(d,*tgt) in enumerate(rows):
 d=int(d);assert d==100*2**j
 x=iv.mpf(1)/d
 S0={i:(iv.mpf('.8')+i*x)/2 for i in [-1,1]}
 p0={i:(iv.mpf('.5')+i*23*x/20)/8 for i in [-1,1]}
 A=sum(p0[v[0]]/S0[v[0]]for v in signs)
 W={}
 E=G=N=P=0
 for a,b in itertools.product(signs,repeat=2):
  i=a[0];l=b[0];q=sum(u*v for u,v in zip(a[1:],b[1:]))
  if (i,l,q)not in W:
   r=S0[i];s=S0[l]
   m=i*l*iv.sqrt((1-2*r)*(1-2*s))+q*iv.sqrt(r*s)/2
   z=(1-r)*(1-s)
   C=iv.mpf('.14')*z+iv.mpf([0,1])*iv.mpf('1e-89')
   h=(iv.sqrt(s*r)+m)**2-z
   if h>0:C+=h
   elif not h<0:assert abs(h)<iv.mpf('1e-89')
   C-=iv.mpf('.94')*s*r
   g=[iv.mpf(1),m]
   for n in range(2,6):g.append(((2*n+1)*m*g[-1]-(n-1)*g[-2])/(n+2))
   K=sum((B(r,j).T*M[j]*B(s,j))[0]*g[n] for j,n in enumerate([1,2,3,5,4]))
   weight=p0[i]*p0[l]/s/r
   W[i,l,q]=C*weight,K*weight,m
  c,g,m=W[i,l,q];E+=c;G+=g
  if c<g:
   if m<0:N+=g-c
   else:P+=g-c
  else:assert c>g
 r=A*A*x
 for val,lo in zip([E/(x*x),G/(x*r),N/r,P/r,(E+P+N)/r],tgt,strict=True):
  assert int(lo)<val*10**24<int(lo)+3
print('13056 ordered pairs and all 255 directed intervals matched.')
