# Table of n each two other (0 diagonal, 1 off): signature 1 + (n-1). Pairings of four open ways square to -1 (Euclidean);
# times the kept J (product of the five) they square to +1 and det gives t^2 - x^2 - y^2 - z^2.
import numpy as np
for n in (3,4,5,6): print(n,'each two other, table 0 on diagonal, 1 off:',np.round(np.linalg.eigvalsh(np.ones((n,n))-np.eye(n)),6))
I2=np.eye(2);X=np.array([[0,1],[1,0]]);Y=np.array([[0,-1j],[1j,0]]);Z=np.diag([1,-1])
g=[np.kron(X,I2),np.kron(Y,I2),np.kron(Z,X),np.kron(Z,Y),np.kron(Z,Z)]
e=[1j*x for x in g]
J=e[0]@e[1]@e[2]@e[3]@e[4]
a,b,c=e[0]@e[1],e[0]@e[2],e[0]@e[3]
rng=np.random.default_rng(0)
for lab,(A,B,C) in [('t+xa+yb+zc',(a,b,c)),('t+x Ja+y Jb+z Jc',(J@a,J@b,J@c))]:
    t,x,y,z=rng.normal(size=4); M=t*np.eye(4)+x*A+y*B+z*C
    d=np.linalg.det(M).real; print(lab,': det^(1/2) =',round(np.sqrt(abs(d)),6),' t2+x2+y2+z2 =',round(t*t+x*x+y*y+z*z,6),' t2-x2-y2-z2 =',round(t*t-x*x-y*y-z*z,6))
# OUTPUT (as printed): eigenvalues n=4: [-1,-1,-1,3]; n=5: [-1,-1,-1,-1,4].
# t+xa+yb+zc : det^(1/2) = 0.454405 = t2+x2+y2+z2 ; t+x Ja+... : det^(1/2) = 2.441188 = |t2-x2-y2-z2|
