import math, random, itertools
import numpy as np
from collections import Counter
# 1. count real things from one x and one y by number of start items used, straight from the trees
by=[None,[1,2]]                       # by[n] = list of meanings of all things with n leaves
cnt=[None,Counter({1:1,2:1})]
trees={1:[(1,'x'),(2,'y')]}
for n in range(2,8):
    L=[]
    for k in range(1,n):
        for (m,a) in trees[k]:
            for (q,b) in trees[n-k]:
                if m!=q: L.append((m^q,(a,b)))
    trees[n]=L; assert len(set(L))==len(L)
print("things with n start items, by meaning:",[dict(Counter(m for m,_ in trees[n])) for n in range(1,8)])
print("4^k C(3k,k)/(2k+1):",[4**k*math.comb(3*k,k)//(2*k+1) for k in range(4)])
# 2. any frame: total = w + sum over others
def frame(p):
    N=4**p; B=np.array([[sum((m>>2*i&1)*(n>>2*i+1&1)+(m>>2*i+1&1)*(n>>2*i&1) for i in range(p))%2 for n in range(N)] for m in range(N)]); X=np.arange(N)[:,None]^np.arange(N)[None,:]
    return N,B,X
def Q(P,B,X): return (B*P[None,:]*P[X]).sum(1)      # sum over u other to m of P(u) P(m+u)
def total(w,B,X,it=200000,cap=.5000001):
    P=np.zeros_like(w)
    for k in range(it):
        R=w+Q(P,B,X)
        if R.max()>cap: return None
        if abs(R-P).max()<1e-15: break
        P=R
    return P
def gram(P,B,X,sup): 
    G=np.eye(len(P))-2*B*P[X]; return G[np.ix_(sup,sup)]
def edge(w,B,X):
    lo,hi=0.,1.
    while total(hi*w,B,X,4000) is not None: hi*=2
    for _ in range(45):
        mid=(lo+hi)/2; lo,hi=(mid,hi) if total(mid*w,B,X,20000) is not None else (lo,mid)
    return lo
rng=np.random.default_rng(1)
N,B,X=frame(1); acos=lambda c: math.degrees(math.acos(c))
print("one pair: weights, edge scale, angles there, their sum; at 0.9 of the edge, the sum")
for w in ([1,1,0],[1,1,1],[1,2,0],[1,.3,.7],[5,1,.2]):
    w=np.array([0]+w,float); e=edge(w,B,X); P=total(e*w,B,X,20000); a=[acos(2*c) for c in P[1:]]; P2=total(.9*e*w,B,X); a2=[acos(2*c) for c in P2[1:]]
    print(w[1:],round(e,6),[round(x,2) for x in a],round(sum(a),2),round(sum(a2),2), "1/e",round(1/e,5))
print("3 sqrt 3 =",3*3**.5)
N,B,X=frame(2)
print("two pairs, random starts: least eigenvalue of the shape at .5, .9, 1.0 of the edge; least angle sum over lines")
for t in range(9):
    w=np.zeros(N); k=rng.integers(2,7); w[rng.choice(np.arange(1,N),k,replace=False)]=rng.random(k)+.1
    if any(w[i] and not any(B[i,j]*w[j] for j in range(N)) for i in range(N)): continue
    e=edge(w,B,X); out=[]
    for f in (.5,.9,1):
        P=total(f*e*w,B,X,20000); sup=np.flatnonzero(P>0); G=gram(P,B,X,sup); ang=[math.pi/2]*0
        s=min(sum(math.acos(min(1,2*P[z])) for z in (i,j,i^j)) for i in sup for j in sup if B[i,j])
        out.append((round(float(np.linalg.eigvalsh(G)[0]),4),round(math.degrees(s),1)))
    print(k,len(sup),out)
