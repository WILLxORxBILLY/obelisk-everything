# My own recheck of the audit's main counterexamples.
import numpy as np
from math import atan, sqrt, degrees
def ex(M,t): w,V=np.linalg.eig(M*t+0j); return V@np.diag(np.exp(w))@np.linalg.inv(V)
X=np.array([[0,1],[1,0]],float); Z=np.diag([1.,-1.]); J=X@Z; I=np.eye(2)
S=X+Z; A=X; U=ex(S/2,4); E=U@A@np.linalg.inv(U)
print('real signs, {is, isnt}, t = 4: size of the part grew by a factor',round(float(np.linalg.norm(E)/np.linalg.norm(A)),1))
iX,iZ=1j*np.array([[0,1],[1,0]]),1j*np.diag([1,-1])
# H = Z, probe X: total of the probe's descendants after 0..4 rounds, each pair once ever
T=[iX]; 
for n in range(4): T.append(iX+(iZ@T[-1]-T[-1]@iZ)/2)
print('H = Z, probe X, size of what descends from the probe by round:',[round(float(np.linalg.norm(t)),3) for t in T])
# performed again every round instead of once ever
Q=[iX]; SS=iX+iZ
for n in range(3): Q.append(Q[-1]+(SS@Q[-1]-Q[-1]@SS)/2)
D=[Q[i+1]-Q[i] for i in range(3)]; ang=lambda a,b:degrees(np.arccos((np.trace(a.conj().T@b).real)/(np.linalg.norm(a)*np.linalg.norm(b))))
print('every pair performed again each round: turn per round',round(ang(D[0],D[1]),2),round(ang(D[1],D[2]),2),'| arctan of sqrt 2 =',round(degrees(atan(sqrt(2))),2))
P=lambda a,b:np.kron(a,b); print('the sign rule makes i on two pairs: (iX1)(i1X) times -i = iXX:',np.allclose(-1j*(P(iX,I)@P(I,iX)),1j*P(X,X)))
