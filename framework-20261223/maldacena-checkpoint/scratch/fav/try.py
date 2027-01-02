import random, math
import numpy as np
def V(k): return (k[0]-k[1])**2+(k[1]-k[2])**2+(k[2]-k[0])**2
def ready(k,s): return [2*k[1]*k[2]-(k[0]-s[0]),2*k[0]*k[2]-(k[1]-s[1]),2*k[0]*k[1]-(k[2]-s[2])]
# the count of ready pairs, on real records
rng=random.Random(1)
for s in [(1,1,0),(2,1,0),(1,2,1)]:
    R=[(m,('s',m,j)) for m in range(3) for j in range(s[m])]; done=set()
    for _ in range(40):
        rd=[(u,v) for u in R for v in R if u[0]!=v[0] and (u[1],v[1]) not in done]
        k=[sum(u[0]==m for u in R) for m in range(3)]; c=[sum(3-u[0]-v[0]==m for u,v in rd) for m in range(3)]
        assert c==ready(k,s),(c,ready(k,s))
        u,v=rng.choice(rd); done.add((u[1],v[1])); R.append((3-u[0]-v[0],(u[1],v[1])))
print("ready pairs = 2 k l - made: ok")
def sim(s,n,g):
    k=np.tile(np.array(s,float),(4000,1)); s=np.array(s,float); out={}
    for t in range(1,n+1):
        r=np.stack([2*k[:,1]*k[:,2]-(k[:,0]-s[0]),2*k[:,0]*k[:,2]-(k[:,1]-s[1]),2*k[:,0]*k[:,1]-(k[:,2]-s[2])],1); c=r.cumsum(1); u=g.random(len(k))*c[:,2]
        w=(u[:,None]>c).sum(1); k[np.arange(len(k)),w]+=1
        if t in (10,100,1000,n): out[t]=(k/k.sum(1,keepdims=True), ((k[:,0]-k[:,1])**2+(k[:,1]-k[:,2])**2+(k[:,2]-k[:,0])**2).mean())
    return out
g=np.random.default_rng(0)
for s in [(1,1,0),(10,1,0),(30,2,0),(5,5,5)]:
    o=sim(s,6000,g); v0=V(s)
    print(s,"V0",v0,{t:(np.round(a.mean(0),3).tolist(),"spread",round(float(a[:,0].std()),3),"V/n",round(float(v/t),3),"bound",v<=v0+t*(2+v0/2)) for t,(a,v) in o.items()})
x,y,z=1,1,0
r=[]
for d in range(9): x,z=1+2*x*z,2*x*x; r.append(round(z/x,4))
print("rounds, z/x:",r)
# big start: a path of the proportions
a,b,c=3.,1.,.5
for N in (100,1000,10000):
    k=[int(a*N),int(b*N),int(c*N)]; s=k[:]; 
    for _ in range(4*N):
        r=ready(k,s); k[rng.choices(range(3),r)[0]]+=1
    q=[v/N for v in k]; print("start",N,"x^2-y^2",round(q[0]**2-q[1]**2,3),"want",a*a-b*b,"; x^2-z^2",round(q[0]**2-q[2]**2,3),"want",a*a-c*c)
