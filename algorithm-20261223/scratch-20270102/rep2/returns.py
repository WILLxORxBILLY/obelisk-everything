import itertools, numpy as np
from fractions import Fraction as F
from math import sqrt, sin, pi
perms=[(0,1,2),(1,0,2),(2,1,0),(0,2,1),(1,2,0),(2,0,1)]     # identity, three transpositions, two three-cycles
def sign(p):
    s=1
    for i in range(3):
        for j in range(i+1,3):
            if p[i]>p[j]: s=-s
    return s
v=[F(sign(p),6) for p in perms]
D=[F(1),0,0,0,0,0]
psi=[D[i]-2*v[i] for i in range(6)]
w=[x*x for x in psi]
inv=lambda p:tuple(sorted(range(3),key=lambda k:p[k]))
parts={'constant':[list(range(6))],'changed?':[[0],[1,2,3,4,5]],
       'up to exchange':[[0],[1],[2],[3],[4,5]],'full':[[i] for i in range(6)]}
ret={k:sum(sum(w[i] for i in P)**2 for P in Ps) for k,Ps in parts.items()}
fixed=[i for i,p in enumerate(perms) if inv(p)==p]
print("psi =",[str(x) for x in psi],"weights",[str(x) for x in w],"| exchange fixes",fixed)
print("returns:",{k:str(r) for k,r in ret.items()})
# two-branch formula: U = I + (z-1)|u><u|, u = normalized signed sum over all N permutations of s depths
ok=True
for s in (2,3,4):
    P=list(itertools.permutations(range(s))); N=len(P)
    sg=np.array([1 if sum(1 for i in range(s) for j in range(i+1,s) if p[i]>p[j])%2==0 else -1 for p in P],float)
    u=sg/np.linalg.norm(sg); Dv=np.zeros(N); Dv[P.index(tuple(range(s)))]=1
    for phi in np.linspace(0.1,3.1,7):
        z=np.exp(1j*phi); U=np.eye(N)+(z-1)*np.outer(u,u); ps=U@Dv
        p_off=1-abs(ps[P.index(tuple(range(s)))])**2
        ok&= abs(p_off-4*(N-1)*sin(phi/2)**2/N**2)<1e-12
eps=F(1,50); A=2*sqrt(eps*(1-eps)); R=1-2*0.25*(1-A)
print("p = 4(N-1)sin^2(phi/2)/N^2 for N = 2, 6, 24:",ok,"| balanced split, crossover 1/50: echo",R,"(source 16/25 =",16/25,")")
