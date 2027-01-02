import numpy as np, matplotlib; matplotlib.use("Agg"); import matplotlib.pyplot as plt
from math import acos, cos, sin, pi, degrees, sqrt
def total(s):
    P=np.array([s,s,0.])
    for _ in range(400000):
        R=np.array([s+2*P[1]*P[2],s+2*P[0]*P[2],2*P[0]*P[1]])
        if abs(R-P).max()<1e-15: break
        P=R
    return P
edge=1/(3*sqrt(3)); fig=plt.figure(figsize=(12,4.9)); cols=["#1f6feb","#d1495b","#2a9d5c"]
cases=[(0.0,"Almost nothing made"),(.7,"70% of the way"),(1.0,"The edge: the count runs away")]
for k,(f,name) in enumerate(cases):
    P=total(f*edge) if f<1 else np.array([1/(2*sqrt(3)),1/(2*sqrt(3)),1/6]); A=[acos(2*p) for p in P]; tot=sum(map(degrees,A))
    ax=fig.add_subplot(1,3,k+1)
    if f<1:
        # sides from angles, on the unit sphere; then seen from straight above the middle
        side=[acos((cos(A[i])+cos(A[(i+1)%3])*cos(A[(i+2)%3]))/(sin(A[(i+1)%3])*sin(A[(i+2)%3]))) for i in range(3)]
        a,b,c=side; V=np.array([[0,0,1],[sin(c),0,cos(c)],[sin(b)*cos(A[0]),sin(b)*sin(A[0]),cos(b)]])
        m=V.sum(0); m/=np.linalg.norm(m); e=V[0]-m*(V[0]@m); e/=np.linalg.norm(e); g=np.cross(m,e); see=lambda v:np.array([v@e,v@g])/(1+v@m)*2
        def arc(p,q):
            w=acos(p@q); return np.array([see((sin((1-t)*w)*p+sin(t*w)*q)/sin(w)) for t in np.linspace(0,1,60)])
        C=[see(v) for v in V]; edges=[arc(V[i],V[(i+1)%3]) for i in range(3)]
    else:
        C=[np.array([0,0]),np.array([sin(A[2]),0]),sin(A[1])*np.array([cos(A[0]),sin(A[0])])]; m=sum(C)/3; C=[2.0*(c-m) for c in C]; edges=[np.array([C[i],C[(i+1)%3]]) for i in range(3)]
    mid=np.mean(C,axis=0); C=[c-mid for c in C]; edges=[e-mid for e in edges]
    if f<1:
        q=pi/2-np.arctan2(*C[2][::-1]); T=np.array([[cos(q),-sin(q)],[sin(q),cos(q)]]); C=[T@c for c in C]; edges=[e@T.T for e in edges]
    ring=np.vstack(edges); ax.fill(ring[:,0],ring[:,1],color="#eef2f7"); ax.plot(ring[:,0],ring[:,1],color="#333",lw=2)
    for i,nm in enumerate(["x","y","x + y"]):
        ax.plot(*C[i],"o",color=cols[i],ms=9); t=C[i]*(1+.44/np.linalg.norm(C[i])); ax.text(t[0],t[1],f"{nm}\n{degrees(A[i]):.1f}°",ha="center",va="center",color=cols[i],fontsize=12,fontweight="bold")
    ax.set_title(name,fontsize=13); ax.text(.5,-.04,f"angles add up to {tot:.0f}°",transform=ax.transAxes,ha="center",fontsize=12); ax.set_aspect("equal"); ax.axis("off"); r=1.95; ax.set_xlim(-r,r); ax.set_ylim(-r,r)
fig.suptitle("Everything that can be made from one x and one y, counted as a triangle",fontsize=14); fig.tight_layout(rect=(0,.02,1,.96)); fig.savefig(S:="<scratch>/shape/triangle.png",dpi=170)
