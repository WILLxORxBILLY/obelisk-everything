"""Independent matrix and exact fixture tests. No imports of the primary check."""
from pathlib import Path
from itertools import combinations
from sympy import Matrix,eye,ones,zeros,diag,Rational as q
import json
if not __debug__:raise SystemExit('assertions required')
U=Matrix(json.loads(Path('../../cross/wide/modes.json').read_text())['signs'])
G=(U*U.T-3*ones(16))/2
I=eye(16)
A=G.applyfunc(lambda x:int(x==-1))
P=I-(U*U.T+ones(16))/16
assert G*P==zeros(16) and P*P==P and P.rank()==10
assert A==2*I+ones(16)/2-4*P
E=[(i,j) for i,j in combinations(range(16),2) if G[i,j]==-3]
assert len(E)==40
# Gram of B -> PBP on symmetric off-diagonal units, normalized by sqrt(2)
T=Matrix(40,40,lambda r,s:P[E[r][0],E[s][0]]*P[E[r][1],E[s][1]]+P[E[r][0],E[s][1]]*P[E[r][1],E[s][0]])
assert T.eigenvals()=={q(1,8):11,q(3,8):5,q(1,2):20,q(3,4):4}
print('direct compression eigenvalues',T.eigenvals())
for i in range(16):
    J=[j for j in range(16) if G[i,j]==-1]
    assert G.extract(J,J).eigenvals()=={-14:1,6:4,0:5}
    D=U[J,:]-ones(10,1)*U[i,:]
    assert (D.T*D/2).eigenvals()=={6:4,16:1}
    K=[j for j in range(16) if j!=i]
    D=(eye(15)-ones(15)/15)*U[K,:]
    assert (D.T*D/2).eigenvals()=={8:4,q(16,3):1}
    N=[j for j in range(16) if G[i,j]==-3]
    for j in N:
        # Search the twelve oriented uses directly, independent of the subset model.
        usable=set()
        for k in N:
            if k==j:continue
            for a in J:
                if G[k,a]!=-3:continue
                available=[c for c in range(16) if G[i,c]==G[a,c]==-1 and G[c,j]==G[c,k]==-3]
                if available:usable.add((a,k))
        assert len(usable)==12
        # Every opposite has three adjacent neighbors in a root triangle
        assert any(all(G[j,k]==-1 for k in t) and all(G[v,w]==-1 for v,w in combinations(t,2)) for t in combinations(J,3))
print('all 16 deleted frames and 80 ordered maxima verified')
# Walsh spectral estimates independent of auxiliary exact matrix claims.
h=q(1,10000)
assert 160*h*h+10*h+5*101*(h+50*h*h)<q(6,100)
assert (1+4*q(6,794))**2<q(9,8)
assert 2*10*(1+q(16,1000)*q(71,100))**2<(q(46,10)-q(16,1000))**2
assert q(67,100)*(1+q(95,100)*q(14,10)/q(51,100))-q(948,1000)**2*q(8,3)>q(15,1000)
assert q(67,100)*(q(163,32)+19*(q(46,10)/16)**2/q(51,100))<q(55,10)
assert q(8,10000)-h*q(45,10)>q(3,10000)
# Original sign fixture in this theorem's range, uniform radius-weighted law.
r=q(1,100000)
z=[q(4,5)-r*u for u in U[:,0]] # 2/a
assert q(5,2)*sum(z)/32==1
# For m=1/5 e is 1+(2/5-sqrt((2-z_i)(2-z_j)))/sqrt(z_i z_j).
# Rational enclosure by the adjacent grid endpoints on both square roots.
for x in set(z):
    for y in set(z):
        lo,hi=min(x,y),max(x,y)
        assert (2-lo)-q(2,5)<(1+h)*lo
        assert (2-hi)-q(2,5)>(1-h)*hi
assert q(45,32)*r>q(8,10000)*80*h+q(15,1000)*r*r*100
print('sign fixture admissible and strict at rho=1/100000')
# Exact boosted test from 54. All G entries are canonical.
c=q(160003,159997);v=q(800,159997)
assert c**2-3*v**2==1
Z=ones(16,1)*c+U[:,0]*v
W=U.copy()
W[:,0]=c*U[:,0]+3*v*ones(16,1)
assert W*W.T/2-q(3,2)*Z*Z.T==G
a=[1+q(3,2)*w*w for w in Z]
assert min(a)>q(24,10) and max(a)<q(26,10)
avg=16/sum(1/x for x in a)
assert q(14,100)*(avg-1)**2+avg/4-q(47,50)>q(15,1000)*q(3,2)*v**2
print('closed boost fixture has a positive variance payment')

# Lower quadratic bound on the two-dimensional zero-sum test if both
# largest deltas exceed 27 eta. Separately at eta=0 it is positive by strictness.
W=Matrix([[-q(1,2),-q(1,2)],[-q(1,2),-q(1,2)],[1,0],[0,1]])
assert W.T*ones(4,1)==zeros(2,1)
R=W.T*(diag(-6,-6,q(27,2),q(27,2))-q(351,100)*eye(4))*W
assert min(R.eigenvals())==q(12,25)
print("Octet restriction spare eigenvalue 12/25 verified")
