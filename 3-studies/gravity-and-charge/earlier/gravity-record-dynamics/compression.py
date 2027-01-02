"""Optimal one-memory cost for the balanced pair source and its reliability loss."""
import math
from fractions import Fraction as R
from itertools import product
import numpy as np
from scipy.stats import binom

# Keep highest-probability strings first, breaking ties inside the last shell.
def exact(n,p,delta):
    k=0
    need=1-delta
    for j in range(n,-1,-1):
        atom=p**j*(1-p)**(n-j)
        take=min(math.comb(n,j),math.ceil(need/atom))
        k+=take
        need-=take*atom
        if need<=0: return k
    raise ArithmeticError

def log_rank(n,p,delta):
    j=int(binom.ppf(delta,n,p))
    f=1-(delta-binom.cdf(j-1,n,p))/binom.pmf(j,n,p)
    assert -1e-9<=f<=1.000000001
    f=np.clip(f,0,1)
    logk=binom.logsf(j,n,.5)
    if f:
        logk=np.logaddexp(logk,binom.logpmf(j,n,.5)+np.log(f))
    return np.log(2)*n+logk

for n in range(1,12):
    p=R(3,5)
    law=sorted([p**sum(x)*(1-p)**(n-sum(x)) for x in product((0,1),repeat=n)],reverse=True)
    for need in (R(12,13),R(19,20),R(127,128)):
        k=exact(n,p,1-need)
        assert sum(law[:k-1])<need<=sum(law[:k])
        assert abs(np.exp(log_rank(n,float(p),float(1-need)))-k)<1.000001
print('33 exact leading-mass comparisons passed. For the large N table ranks are relaxed by <1.')
print('s = N^(−1/3). Entries are (N ln 2 − ln k)/(Ns²) for b=1.')
print('delta = exp(−gamma a)/a, with a=Ns². Squared infidelity is 2 delta − delta².')
G=[0.,.02,.125,.5,.75]
print('N           '+''.join('%12.3f'%g for g in G))
for a in (32,128,512):
    n=a**3
    v=[]
    for gamma in G:
        s=1/a
        p=(1+math.sin(s))/2
        delta=math.exp(-gamma*a)/a
        v.append((n*math.log(2)-log_rank(n,p,delta))/a)
    assert all(-1e-8<=b<=c+1e-8 for b,c in zip(v[::-1],v[-2::-1]))
    print('%-12d'%n+''.join('%12.6f'%x for x in v))
print('limit       '+''.join('%12.6f'%(max(0,1-math.sqrt(2*g))**2/2) for g in G))
# Elementary check of the readout, including two real phases in two distinct blocks.
for t in np.linspace(-.7,.7,21):
    psi=np.array([1,np.exp(1j*t)])/math.sqrt(2)
    split=np.array([[1,-1j],[1,1j]])/math.sqrt(2)
    coeff=split@psi
    assert abs(abs(coeff[0])**2-(1+math.sin(t))/2)<1e-14
    assert abs(abs(coeff[1])**2-(1-math.sin(t))/2)<1e-14
print('21 balanced detector comparisons passed')
