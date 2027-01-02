# Step 478 on a square: R = 1 + a+b+c+d + ac + bd is a turn in each ring sector, with R R^dagger = 5 (W = +1) and 9 (W = -1).
import numpy as np
I=np.eye(2);X=np.array([[0,1],[1,0]]);Y=np.array([[0,-1j],[1j,0]]);Z=np.diag([1.,-1]);k=np.kron
for sgn in (1,-1):
    a,b,c,d=1j*k(X,I),1j*k(Z,Z),1j*k(I,X),sgn*1j*k(Y,Y)
    W=a@b@c@d; R=np.eye(4)+a+b+c+d+a@c+b@d
    P=R@R.conj().T; ev=np.linalg.eigvalsh(P)
    print('ring sign W =',np.round(W[0,0],6),' R R^dagger eigenvalues:',np.round(ev,6))
# OUTPUT (as printed):
# ring sign W = (1+0j)  R R^dagger eigenvalues: [5. 5. 5. 5.]
# ring sign W = (-1+0j)  R R^dagger eigenvalues: [9. 9. 9. 9.]
