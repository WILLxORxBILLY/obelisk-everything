"""Independent reconstruction; not an author-supplied script. Requires SymPy."""
from sympy import Rational as F, Matrix, eye, diag, zeros, I, expand
m=14; d=F(1,m*m); k=1-d; w=F(12251,2000); alpha=-F(129,100)
y=(w-k/w)/(2*(2-d)); h=(1+k)*y; H=k+h*h
s=(w+k/w)/(2*m); assert s*s==H*d
sp=s*153/185; sq=s*104/185
p=-sp**2/H; q=-sq**2/H; assert p+q==k-1
A=Matrix([[1,h],[h,-k]]); a1=2*sp*alpha/(H-alpha**2)
a2=sp*(H+alpha**2)/(H-alpha**2)+h*a1
bp=Matrix([a1,a2]); bq=I*F(104,153)*bp; B=bp.row_join(bq)
W=B.H*A.inv()*B; assert [W[0,0],W[1,1]]==[p,q]
U=A.row_join(B).col_join(B.H.row_join(W)); D=diag(1,-k,p,q); M=zeros(4)
for i in range(4):
 for j in range(i+1,4):
  M[i,j]=I*U[i,j]/(D[i,i]-D[j,j]); M[j,i]=M[i,j].conjugate()
assert M==M.H and abs(M[2,3])==F(15912,12593)
C=M[:2,2:]; L=(F(9,4)-y*y)*eye(2)-C*C.H
assert L[0,0]>0 and L.det()>0 and abs(M[2,3])<F(3,2)
ell=(D**2).trace()/2; tau=(U**2).trace()/2; j=(D*U**2).trace(); R=tau/(ell**2+j**2/(4*tau))
assert F('10.001210657611172')<R<F('10.001210657611175')
# New rational witness, not the partially clipped PDF vectors. Rephase to i times real skew.
P=diag(1,1,1,-I); N=P.H*M*P; assert N==-N.conjugate()
# A rational power of I+N applied to an endpoint, and conjugate pairing.
v=Matrix([1,0,0,0]); x=(eye(4)+N)**6*v; z=x.conjugate();
T=(x*x.H-z*z.H).applyfunc(expand); assert all(T[i,i]==0 for i in range(4))
# Difference of equal-norm rank-one outer products: eigenvalues +-sqrt(trace(T^2)/2).
num=expand((N*T).trace()); nuc2=expand(2*(T*T).trace()); assert num>0 and nuc2>0 and num*num>F(9,4)*nuc2
assert num*num>F('1.5075')**2*nuc2 and U**3==tau*U
print('R',R,float(R),'g34',M[2,3],'dual lower bound',float(num/(nuc2**F(1,2))))
