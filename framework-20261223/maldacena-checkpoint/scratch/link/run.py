import numpy as np, sys, time
from math import pi,sqrt
C=np.array([[np.cos(k*pi/3),np.sin(k*pi/3)] for k in range(6)]); mv=[(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)]
rng=np.random.default_rng(int(sys.argv[1])); L=36; R=700; T=80; eps=.12
i,j=np.meshgrid(np.arange(L),np.arange(L),indexing='ij'); kind=sys.argv[2]
qs={"along a link":(2,1),"between links":(2,0)}
res={}
def link(n,a,par):
    d=mv[a]; co=i if a==0 else j; m=(co%2==par)
    far=lambda x:np.roll(x,(-d[0],-d[1]),(-2,-1)); w=[(a+1)%6,(a+2)%6,(a+4)%6,(a+5)%6]
    s=n[w[0]].astype(np.int8)-n[w[1]]-n[w[2]]+n[w[3]]; ok=((s+far(s))==0)&m; ok|=np.roll(ok,(d[0],d[1]),(-2,-1))
    for x,y in ((w[0],w[1]),(w[2],w[3])): t=n[x]^n[y]; t&=ok; n[x]^=t; n[y]^=t
for nm,(a,b) in qs.items():
    q=np.linalg.solve(np.array([C[0],C[1]]),2*pi*np.array([a,b])/L); k=np.linalg.norm(q); perp=np.array([-q[1],q[0]])/k; ph=2*pi*(a*i+b*j)/L; amp=[]
    n=np.array([rng.random((R,L,L))<.5+eps*(C[s]@perp)*np.cos(ph) for s in range(6)])
    for t in range(T+1):
        J=sum((C[s]@perp)*(n[s]-.5) for s in range(6)); amp.append((J*np.cos(ph)).mean())
        if t==T: break
        o=[(0,1,2),(1,2,0),(2,0,1)][t%3] if kind=="turn" else tuple(rng.permutation(3))
        for r in o:
            ps=(0,1) if kind=="turn" or rng.random()<.5 else (1,0)
            for p in ps: link(n,r,p)
        n=np.array([np.roll(n[s],mv[s],(-2,-1)) for s in range(6)])
    amp=np.array(amp); f=lambda u,v:-np.log(amp[v]/amp[u])/(v-u)/k**2; err=np.sqrt(3/4*.5/(R*L*L))/amp[T]/k**2/(T-10)*1.4
    print(kind,nm,f"k={k:.3f} direction {np.degrees(np.arctan2(q[1],q[0]))%60:.0f} deg: stream damping beats 10-40 {f(10,40):.4f}, 40-80 {f(40,80):.4f}, all {f(10,T):.4f} +- {err:.4f}",flush=True)
