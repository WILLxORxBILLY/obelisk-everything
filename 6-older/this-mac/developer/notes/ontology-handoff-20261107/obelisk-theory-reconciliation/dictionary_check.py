"""Check the dictionary between Obelisk's Euclidean pairing from A and THE-SPACE's Minkowski form.
Obelisk (THEORY.md section 8): B(q,p) = <x_q, x_p> + (1-h_q)(1-h_p); p opposes q iff B(q,p) < 0.
THE-SPACE (section 1, metric coordinates, unit height, c = 1): <u,v> = -D_u D_v + X_u.X_v with D = 1 - h.
Claim: <q,p>_M = -B(q, pbar) where pbar = (-x_p, h_p) is p reflected through the axis (antipodal direction).
So 'q opposed by p' (Obelisk) iff <q, pbar>_M > 0 iff q lies beyond the standard pbar (THE-SPACE Def 4.3 sign).
Also: the 45-degree cone is self-dual under B (Obelisk aperture claim) and the light cone is self-dual under <,>_M."""
import random, math
random.seed(1)
def B(q,p): return q[0]*p[0]+q[1]*p[1]+(1-q[2])*(1-p[2])
def M(u,v): return -(1-u[2])*(1-v[2]) + u[0]*v[0]+u[1]*v[1]
worst=0.0; agree=0; n=20000
for _ in range(n):
    q=(random.uniform(-1,1),random.uniform(-1,1),random.uniform(0,1))
    p=(random.uniform(-2,2),random.uniform(-2,2),random.uniform(0,1))
    pbar=(-p[0],-p[1],p[2])
    worst=max(worst,abs(M(q,pbar)+B(q,p)))
    agree += (B(q,p)<0)==(M(q,pbar)>0)
print("max |<q,pbar>_M + B(q,p)| over", n, "random pairs:", worst)
print("opposition (Obelisk) == beyond-the-antipodal-standard (THE-SPACE):", agree, "of", n)
# self-duality of the 45-degree cone under B: for q in the cone, B(q,p)>=0 for every p in the cone
def in_cone(v): return 0<=v[2]<=1 and math.hypot(v[0],v[1])<=1-v[2]
viol=0; tested=0
for _ in range(20000):
    q=(random.uniform(-1,1),random.uniform(-1,1),random.uniform(0,1)); p=(random.uniform(-1,1),random.uniform(-1,1),random.uniform(0,1))
    if in_cone(q) and in_cone(p):
        tested+=1
        if B(q,p)<-1e-12: viol+=1
print("cone points opposing each other under B (should be 0):", viol, "of", tested, "pairs")
# and a cone of slope s != 1 is not self-dual: find two points of the slope-2 cone with B<0
def in_cone_s(v,s): return 0<=v[2]<=1 and math.hypot(v[0],v[1])<=s*(1-v[2])
viol2=0;tested2=0
for _ in range(20000):
    q=(random.uniform(-2,2),random.uniform(-2,2),random.uniform(0,1)); p=(random.uniform(-2,2),random.uniform(-2,2),random.uniform(0,1))
    if in_cone_s(q,2) and in_cone_s(p,2):
        tested2+=1
        if B(q,p)<-1e-12: viol2+=1
print("slope-2 cone: mutually opposing pairs (should be > 0):", viol2, "of", tested2)
