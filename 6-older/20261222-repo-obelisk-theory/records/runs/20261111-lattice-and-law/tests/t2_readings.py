# Cheapest test, AGENDA 6: do the three readings settle differently? Synthetic. No data.
# Five places in a row at height 1/2, from the cone surface (r=1/2) out to the edge (r=1).
import math
r=[0.5,0.625,0.75,0.875,1.0]; h=0.5
def falloff(q, w):  # one interior fact at q=(rq,hq) (same meridian), weight w, profile 1/(1+s^2)
    return [w/(1+(ri-q[0])**2+(h-q[1])**2) for ri in r]
shape=[ri-(1-h) for ri in r]
fields={
 "shape only": shape,
 "shape + fact on axis (w=2)":[s+f for s,f in zip(shape,falloff((0,0.5),2))],
 "fact on axis only (w=2)": falloff((0,0.5),2),
 "flat": [0]*5,
}
c=[[1.0 if abs(i-j)==1 else 0.0 for j in range(5)] for i in range(5)]
def run(k,u,tau=0.05,steps=200000):
    for _ in range(steps):
        v=u[:]
        for i in range(5):
            for j in range(5):
                v[i]+=tau*(k[j][i]*u[j]-k[i][j]*u[i])
        u=v
    return u
def fmt(u): return "["+", ".join(f"{x:.4f}" for x in u)+f"]  total {sum(u):.6f}"
u0=[0,0,0,0,1.0]
for name,P in fields.items():
    print("FIELD:",name,[round(x,4) for x in P])
    for beta in (+4.0,-4.0):
        k=[[c[i][j]*math.exp(beta*(P[j]-P[i])/2) for j in range(5)] for i in range(5)]
        u=run(k,u0[:])
        pred=[math.exp(beta*p) for p in P]; Z=sum(pred); pred=[x/Z for x in pred]
        print(f"  (a) field sets where it collects, strength {beta:+}: {fmt(u)}")
        print(f"      predicted exp(strength*field)/sum:           {fmt(pred)}")
    # (b) field sets only ease of flow: symmetric mobility
    k=[[c[i][j]*(1+abs(P[i])+abs(P[j])) for j in range(5)] for i in range(5)]
    for steps in (20,200000):
        print(f"  (b) field sets only how fast, after {steps} steps:   {fmt(run(k,u0[:],steps=steps))}")
    k0=[[c[i][j] for j in range(5)] for i in range(5)]
    print(f"      same with no field, after 20 steps:          {fmt(run(k0,u0[:],steps=20))}")
    # (c) change in place: each place relaxes toward a level the field sets there
    u=u0[:]
    for _ in range(20000): u=[x+0.05*(p-x) for x,p in zip(u,P)]
    print(f"  (c) change in place:                             {fmt(u)}")
