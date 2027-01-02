"""Worst-case ROC identities. Algebra plus independent matrix checks."""
from sympy import symbols,diff,cancel
import numpy as np
from memory import matrices
u,p,b,h=symbols('u p b h',positive=True)
L=u*u+p/b
s=L**2/u**2
f=(1+p/(u*u*b*b)-s)/(h-1)
assert cancel((1-L*b)*s-L*(1-b+b*(h-1)*f))==0
assert cancel(diff(f,b)-2*p*(b*L-1)/((h-1)*u*u*b**3))==0
assert cancel((h-1)*f-1+s-(L/u-u)**2/p)==0
cnt=0
for h in [3,4,7,12,32,256]:
 for d in sorted({1,max(1,h//3),h-2}):
  _,e,b0,*_=matrices(h,d)
  k=np.sqrt(1-d/h)
  l=(1-k)/d;u=1-l;p=(d-1)*l*l
  R=np.ones((d,d))/d;I=np.eye(d)
  pts=[(1,1/(d*(h-1)))]
  for b in np.linspace(b0,1,13):
   t=b*u/l
   U=np.sqrt(1-(d-1)/t)*R+np.sqrt(1+1/t)*(I-R)
   X=np.linalg.solve((1-b)*I+b*(U@U.T),U@(np.eye(h)-1/h)[:d])/np.sqrt(d)
   N=(X*X).sum()
   Z=(U.T@X)**2
   r=Z.trace()/N
   g=(Z.sum()/N-r)/(h-1)
   assert abs(r-((u*u+p/b)/u)**2)<1e-12
   assert abs(g-(1+p/(u*b)**2-r)/(h-1))<1e-12
   assert g<pts[-1][1]+1e-12 and r<pts[-1][0]+1e-12
   pts.append((r,g))
   cnt+=1
  assert abs(g-r/(h-1)**2)<1e-12
  for b in np.linspace(b0,1,51):
   L=u*u+p/b
   for s,f in pts+[(1-e,e),(0,0)]:
    assert (1-b*L)*s<=L*(1-b+b*(h-1)*f)+1e-11
print('Support, derivative and inverse symbolic identities passed.')
print(cnt,'direct instrument matrices, all endpoint and sampled support inequalities passed.')
