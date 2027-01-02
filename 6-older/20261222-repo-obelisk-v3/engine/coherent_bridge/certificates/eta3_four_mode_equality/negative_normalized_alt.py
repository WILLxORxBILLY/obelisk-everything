from mpmath import iv
iv.dps=40
I=iv.mpf
Q=I(['10.001174053854019','10.001174053854022']); t=I(['.00502338769662516','.00502338769662519']);g=I(['.95319319909172232','.95319319909172235']);v=Q*t/2; A=1+Q*t*t/4
for i in range(12):
 for j in range(4):
  b=I('.002')+(i+I([0,1]))*I('.001');y=I('1.48')+(j+I([0,1]))*I('.005');k=1-b;H=k+(1+k)**2*y**2
  n=(1+b)**2*(A-v*(1-b)-g*k);m=(k-b)**2*(A-v*(-b-k)+g);c=g*(1+k)*y*(1+b)*(k-b);rad=iv.sqrt((n-m)**2+4*c**2);l=(n+m+rad)/2
  e=iv.sqrt((1+(n-m)/rad)/2);z=iv.sqrt((1-(n-m)/rad)/2)
  # mixed bilinear Schur form diag(s-1,k+s) K diag(u-1,k+u)/H
  s,u=[I(['-.01025','0'])]*2
  a=(s-1)*k*(u-1)/H;h=(s-1)*(1+k)*y*(k+u)/H;h2=(u-1)*(1+k)*y*(k+s)/H;d=-(k+s)*(k+u)/H
  ee=a*e**2+(h+h2)*e*z+d*z**2;nn=a*z**2-(h+h2)*z*e+d*e**2;en=(d-a)*e*z+h*e**2-h2*z**2;ne=(d-a)*e*z+h2*e**2-h*z**2
  assert ee<I('-.29') and ee>I('-.34') and nn>I('.29') and nn<I('.34') and abs(en)<I('.014') and abs(ne)<I('.014'),(ee,nn,en,ne)
  assert l>I('3.5') and l-rad<I('-1.7') and (A+v*b)*(1-s)**4/H<I('.12')
# Bounds on normalized columns J_s/sqrt(|s|) = alpha_s e + beta_s n.
M=I('9.64')
for _ in range(4):
 C=2*Q+I('8.8')*M+I('.12')*M**2
 B=iv.sqrt(C*I('.01025')/I('1.7'))
 # 1>= .29 alpha^2-2*.014 alpha B-.34 B^2 ; alpha <=sqrt(M)
 hi=iv.sqrt((1+2*I('.014')*iv.sqrt(M)*B+I('.34')*B**2)/I('.29'));M=hi**2+B**2
print('M,C,B',M,C,B)
# C,B from last iteration control the deficit and beta. hi controls alpha.
lo=iv.sqrt((1-2*I('.014')*hi*B)/I('.34')) # nn positive
inner=I('.29')*lo**2-2*I('.014')*hi*B-I('.34')*B**2
lhs=lo*inner/iv.sqrt(I('.0065'))
rhs=iv.sqrt(C*((I('1.5')+B*iv.sqrt(I('.007')))**2/I('3.5')+I('2.25')/I('1.7')))
print('lhs,rhs',lhs,rhs);assert lhs>rhs
