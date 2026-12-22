# tracker #226 proof review scratch
from fractions import Fraction as F
from solver import *
import numpy as np
print('T conserving', [closing_space('T',n,F(1,3),False)[0] for n in range(2,7)], 'expect 3(n-1)')
print('S removal', [closing_space('S',n,F(1,2),True)[0] for n in range(2,7)], 'expect 5, 3n')
print('S conserving', [closing_space('S',n,F(1,2),False)[0] for n in range(2,7)])
print('ac conserving', [closing_space('ac',n,F(1,2),False)[0] for n in range(2,7)], 'expect n^2-1')

# n=2 whole cells, all rates one, w=1/2: theta_0 from (d): r((1,0)->(0,0)) = q_1 + (1-w) theta
w=F(1,2); p0=w*1; q1=(1-w)*1
theta=(1-q1)/(1-w); print('n=2 whole cells theta_0 =',theta, 'check other (d):', p0+w*theta)
# direct: is T a state? kernel of T at n=2: vector on (0,0),(1,0),(1,1)
def Qmat(n,rate,kap=None):
    pl=places(n); ix={x:k for k,x in enumerate(pl)}; Q=np.zeros((len(pl),len(pl)),dtype=object)
    for a in range(len(pl)):
        for b in range(len(pl)): Q[a,b]=F(0)
    for (s,t) in moves(n):
        r=rate(s,t); Q[ix[t],ix[s]]+=r; Q[ix[s],ix[s]]-=r
    return Q,pl,ix
Q,pl,ix=Qmat(2,lambda s,t: F(1))
Lam=reading('T',2,w); Lm=np.array([[Lam[x][a] for x in pl] for a in range(2)],dtype=object)
k=np.array([F(1),F(-2),F(1)],dtype=object)  # order (0,0),(1,0),(1,1)
print('pl',pl,'Lam k',Lm.dot(k),'Lam Q k', Lm.dot(Q.dot(k)))
