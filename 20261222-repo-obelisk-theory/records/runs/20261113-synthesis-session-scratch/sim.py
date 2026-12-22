from lat import *
import sys, math
n=4; imax=200
lam=float(sys.argv[1]) if len(sys.argv)>1 else 0.0
K=rates(n,imax)
P=list(K); idx={x:k for k,x in enumerate(P)}
out=[[(idx[y],float(r)) for y,r in K[x].items()] for x in P]
tot=[sum(r for _,r in o) for o in out]
dd=[float(d(x,n)) for x in P]
core=[x[0]<=n-1 for x in P]
u=[float(count(x,n)) if x[0]<n else 0.0 for x in P]
U0=sum(u); u=[v/U0 for v in u]
dt=0.1; m=0.0
marks=[10,100,500,1000,2000,4000,8000]
step=0
while marks:
    du=[-tot[k]*u[k]-lam*u[k] for k in range(len(P))]
    for k,o in enumerate(out):
        uk=u[k]
        for y,r in o: du[y]+=r*uk
    u=[u[k]+dt*du[k] for k in range(len(P))]
    m+=dt; step+=1
    if m>=marks[0]-1e-9:
        U=sum(u); C=sum(u[k] for k in range(len(P)) if core[k]); G=sum(dd[k]*u[k] for k in range(len(P)))
        edge=sum(u[k] for k in range(len(P)) if P[k][0]>imax-5)
        print(f"m={marks[0]} U={U:.6f} core={C:.6g} core*m/n^2={C*marks[0]/n**2:.4f} G={G:.4f} M={G/U:.4f} edge={edge:.2e}")
        marks.pop(0)
