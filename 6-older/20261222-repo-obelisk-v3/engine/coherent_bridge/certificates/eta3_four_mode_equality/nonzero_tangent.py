"""Pass path to lab/eta3-finite-challenge as argv[1]. No repository writes."""
import sys,runpy
from pathlib import Path
import sympy as S
lab=Path(sys.argv[1]); D=runpy.run_path(str(lab/'face_dual.py')); globals().update({k:D[k] for k in ('iv','I','Q','t','g','v','A','interval')})
b=I(['0','.02445']);k=1-b;y=I(['1.456','1.5']);s=I(['-.02995','.02995']);f=I('2.25')-y**2;H=k+(1+k)**2*y**2
for u in [g,I('.6')]:
 n1=-2*(1-s)*(A-v*(1+s)-u*k)-v*(1-s)**2
 n2=2*(k+s)*(A-v*(s-k)+u)-v*(k+s)**2
 off=u*(1+k)*y*(b-2*s)
 assert all(abs(u)+abs(off)<I('4.4') for u in [n1,n2])
s0=-b
n=(1-s0)**2*(A-v*(1+s0)-g*k); w=(k+s0)**2*(A-v*(s0-k)+g); c=g*(1+k)*y*(1-s0)*(k+s0); rad=iv.sqrt((n-w)**2+4*c*c)
assert (n+w+rad)/2>I('3.5') and (n+w-rad)/2<-I('1.7')
assert (A+v*b)*2*f*I('1.03')**4/H<I('.05')
assert abs(I('.6')-g)*H+(2*Q+2*v*b)*abs(s)+2*f*I('4.4')<I('5.3')
x,Y,T,G,U=S.symbols('x Y T G U');a=1+x;c=1-2*x;z=2-x;P=x*(1-x);ell=1-P;AA=1+U*T*T/4;lm=U*T/2+G
O=AA*(ell+z*z*Y*Y)-U*ell**2-(3*U*T/2+G)*P-lm*x*z*z*Y*Y
n=a*a*(AA-lm*(1-x));w=c*c*(AA+lm);off=G*a*z*c*Y
E=O+(S.Rational(9,4)-Y*Y)*(n+w+S.sqrt((n-w)**2+4*off**2))/2
calc=S.lambdify((x,Y,T,G,U),[E.diff(x,2),E.diff(x,Y),E.diff(Y,2)],modules=[{'mpf':I,'sqrt':iv.sqrt},'mpmath'],cse=True)
for i in range(8):
 for j in range(8):
  h,l,m=calc(interval('0','.02445',i,8),interval('1.456','1.5',j,8),t,g,Q)
  assert h+6<0 and (h+6)*(m+6)>l**2,(i,j,h,l,m)
h,l,m=calc(I(['.00455','.00458']),I(['1.49515','1.49519']),t,g,Q)
assert h+30<0 and (h+30)*(m+7)>l**2
print('Both multiplier sets: derivative cost <4.4, det charge <.05, total q cost <5.3. Hessian <= -6I globally on localization; <= -diag(30,7) on contact rectangle.')
