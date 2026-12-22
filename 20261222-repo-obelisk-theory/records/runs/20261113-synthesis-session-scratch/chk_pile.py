import sys
sys.argv=['x']
from chk_routeA import build
def run(n,mode,beta,T=0.25,dt=0.1):
    u,links,cm=build(n,mode,beta,True,'harm',False)
    P=[l[0] for l in links];Q=[l[1] for l in links];A=[l[2] for l in links];B=[l[3] for l in links]
    for _ in range(int(round(T*n*n/dt))):
        du=[0.0]*len(u)
        for k in range(len(P)):
            f=A[k]*u[P[k]]-B[k]*u[Q[k]];du[P[k]]-=f;du[Q[k]]+=f
        u=[x+dt*d for x,d in zip(u,du)]
    return u
for mode,beta in [("places",1),("links",1),(None,1)]:
  for n in [16,32,64,128]:
    u=run(n,mode,beta)
    def band(a,b): return sum(u[a:b])
    print(mode,beta,n,"crossed %.4f | within 1/8 outside %.4f | beyond 1+1/8 %.4f | beyond 1+1/4 %.4f | within 1/8 inside %.4f | in bands n-1,n %.4f"%(
      band(n,3*n),band(n,n+n//8),band(n+n//8,3*n),band(n+n//4,3*n),band(n-n//8,n),u[n-1]+u[n]))
