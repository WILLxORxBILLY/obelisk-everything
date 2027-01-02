# Step 474's round on a row a-m-b: 1 + c(a+m+b) + d ab is a turn only for d = c^2 (or d = c_a c_b); each thing's own weight is free.
import numpy as np
I=np.eye(2);X=np.array([[0,1],[1,0]]);Z=np.diag([1.,-1]);k=np.kron
a=1j*k(Z,I); b=1j*k(I,Z); m=1j*k(X,X); one=np.eye(4)
def isturn(R):
    P=R@R.conj().T; return np.allclose(P,P[0,0]*one,atol=1e-9)
print('path a-m-b, R = 1 + c(a+m+b) + d ab:')
for c in (0.5,1,2):
    ok=[d for d in np.round(np.linspace(-5,5,2001),3) if isturn(one+c*(a+m+b)+d*(a@b))]
    print('  c =',c,' turn for d =',ok)
for ca,cm,cb in [(1,2,1),(1,1,2),(2,1,1)]:
    ok=[d for d in np.round(np.linspace(-5,5,2001),3) if isturn(one+ca*a+cm*m+cb*b+d*(a@b))]
    print('  weights a,m,b =',(ca,cm,cb),' turn for d =',ok)
# OUTPUT (as printed):
# path a-m-b, R = 1 + c(a+m+b) + d ab:
#   c = 0.5  turn for d = [0.25]
#   c = 1  turn for d = [1.0]
#   c = 2  turn for d = [4.0]
#   weights a,m,b = (1, 2, 1)  turn for d = [1.0]
#   weights a,m,b = (1, 1, 2)  turn for d = [2.0]
#   weights a,m,b = (2, 1, 1)  turn for d = [2.0]
