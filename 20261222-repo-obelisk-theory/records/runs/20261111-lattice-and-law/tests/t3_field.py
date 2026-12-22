# Cheapest test, AGENDA 5: how much of the inside can outside places learn from a field that falls
# off with separation (profile 1/(1+s^2))? Synthetic, exact rational arithmetic. No data.
from fractions import Fraction as F
import random, itertools
random.seed(7)
def rank(M):
    M=[row[:] for row in M]; rk=0; rows=len(M); cols=len(M[0]) if M else 0
    for c in range(cols):
        piv=next((r for r in range(rk,rows) if M[r][c]!=0),None)
        if piv is None: continue
        M[rk],M[piv]=M[piv],M[rk]
        for r in range(rows):
            if r!=rk and M[r][c]!=0:
                f=M[r][c]/M[rk][c]; M[r]=[a-f*b for a,b in zip(M[r],M[rk])]
        rk+=1
    return rk
def K(p,q): return 1/(1+sum((a-b)**2 for a,b in zip(p,q)))
def rnd_inside():
    while True:
        x,y,h=F(random.randint(-20,20),20),F(random.randint(-20,20),20),F(random.randint(0,19),20)
        if x*x+y*y<(1-h)**2: return (x,y,h)
def grid_outside(N, dirs):
    # places on the cone-aligned grid: separation i/N, height j/N, a few rational directions
    P=[]
    for (cx,cy) in dirs:
        for i in range(1,N+1):
            for j in range(N):
                if i+j>=N: P.append((F(i,N)*cx,F(i,N)*cy,F(j,N)))
    return P
dirs4=[(F(1),F(0)),(F(0),F(1)),(F(-1),F(0)),(F(3,5),F(4,5))]
print("A. Positions inside known, weights unknown: rank of the readings matrix (places x inside points)")
for k in (1,2,3,5,8,12):
    Q=[rnd_inside() for _ in range(k)]
    for N,dirs,label in ((4,dirs4[:1],"one slice, N=4 (10 places)"),(4,dirs4,"four directions, N=4 (40 places)")):
        P=grid_outside(N,dirs)
        print(f"  k={k:2d} inside points, {label}: rank {rank([[K(p,q) for q in Q] for p in P])} (need {k})")
print("B. Mirror pair across the slice: places all in one slice cannot tell them apart")
q1=(F(1,4),F(1,5),F(1,2)); q2=(F(1,4),F(-1,5),F(1,2))
P=grid_outside(8,dirs4[:1]); print("  one slice, N=8:", "identical readings" if all(K(p,q1)==K(p,q2) for p in P) else "different")
P=grid_outside(8,dirs4[:2]); print("  two directions, N=8:", "identical readings" if all(K(p,q1)==K(p,q2) for p in P) else "different")
print("C. Positions AND weights unknown: rank of the derivative of readings w.r.t. (weight, x, y, h) of each inside point")
def jac(P,Q,W):
    rows=[]
    for p in P:
        row=[]
        for q,w in zip(Q,W):
            k=K(p,q); row.append(k)
            for a in range(3): row.append(w*2*(p[a]-q[a])*k*k)
        rows.append(row)
    return rows
for k in (1,2,3,4):
    Q=[rnd_inside() for _ in range(k)]; W=[F(random.randint(1,9),3) for _ in range(k)]
    for N,dirs,label in ((4,dirs4[:1],"one slice (10 places)"),(4,dirs4,"four directions (40 places)")):
        P=grid_outside(N,dirs)
        print(f"  k={k}, {label}: rank {rank(jac(P,Q,W))} (need {4*k} to pin down everything locally)")
print("D. Look-alikes from the seal (pair left/right of axis vs one double fact on the axis): how many grid places tell them apart?")
qA=(F(0),F(0),F(1,2)); qL=(F(1,4),F(0),F(1,2)); qR=(F(-1,4),F(0),F(1,2))
P=grid_outside(8,dirs4); d=[K(p,qL)+K(p,qR)-2*K(p,qA) for p in P]
print(f"  places: {len(P)}, told apart at: {sum(1 for x in d if x!=0)}, largest gap {float(max(abs(x) for x in d)):.4f}, smallest nonzero gap {float(min(abs(x) for x in d if x!=0)):.5f}")
print("E. Can negative weights hide an inside from every grid place? (null space of readings matrix, k > places)")
P=grid_outside(2,dirs4[:1]); Q=[rnd_inside() for _ in range(len(P)+1)]
print(f"  {len(P)} places, {len(Q)} inside points: rank {rank([[K(p,q) for q in Q] for p in P])} -> a nonzero weight vector (signs mixed) reads 0 everywhere on these places")
