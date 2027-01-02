"""Push and pull (CHAIN step 530). Agent-written, Jan 2, 2027. Proof: PushPull.lean.
1. Two sources in a box of cubes, held at 0 on its border. The least cost when a number lives on places, and when it lives on links, less what each source costs by itself. Alike, and opposite. At distances 1 to 8.
2. The same number, times 4 pi r: does it go to 1?
3. What is on links has ends at two places. Let the round of step 526 go on, once with a number on places as well, and once with links and squares only. How much is left of the ends after some rounds?"""
import itertools, math
import numpy as np
def box(R): # places inside, and all links, also those to the border. G u = differences
    n=2*R-1; P=list(itertools.product(range(n),repeat=3)); return n,P
def solve(b): # G^T G w = b by conjugate gradients; outside is 0
    def K(v): p=np.pad(v,1); return 6*v-sum(np.roll(p,s,d) for d in range(3) for s in (1,-1))[1:-1,1:-1,1:-1]
    x=np.zeros_like(b); r=b.copy(); p=r.copy(); s=(r*r).sum(); z=s
    while s>1e-24*z: q=K(p); a=s/(p*q).sum(); x+=a*p; r-=a*q; t=(r*r).sum(); p=r+t/s*p; s=t
    return x
def grad(u): p=np.pad(u,1); return [np.diff(p,axis=d)[tuple(slice(None) if e==d else slice(1,-1) for e in range(3))] for d in range(3)]
if __name__=='__main__':
    R=24; n,_=box(R); c=R-1; rows=[]
    for r in (1,2,4,6,8):
        a,b=(c-r//2,c,c),(c-r//2+r,c,c); q1=np.zeros((n,)*3); q2=q1.copy(); q1[a]=1; q2[b]=1; w1,w2=solve(q1),solve(q2); row=[r]
        for sign in (1,-1):
            q=q1+sign*q2; w=w1+sign*w2; on_places=sum((g*g).sum() for g in grad(w))/2-(q*w).sum(); on_links=sum((g*g).sum() for g in grad(w))/2; alone=(q1*w1).sum()/2+(q2*w2).sum()/2; row+=[round(float(on_places+alone),4),round(float(on_links-alone),4)]
        rows.append(tuple(row)+(round(float((q1*w2).sum()),4),))
    print('1. (distance, alike: on places, on links; opposite: on places, on links; the number K between them)',rows)
    far=solve((lambda q: (q.__setitem__((c,c,c),1.),q)[1])(np.zeros((n,)*3))); print('2. 4 pi r K, with the border taken off',[(r,round(float(4*math.pi*r*(far[c+r,c,c]-far[c+16,c,c])/(1-r/16)),2)) for r in (1,2,4,6,8)])
    L=5; P=list(itertools.product(range(-L,L+1),repeat=3)); at={p:i for i,p in enumerate(P)}; B=np.zeros((len(P),)*2)
    for p in P:
        along=[d for d in range(3) if p[d]%2]
        for k,d in enumerate(along):
            for e in (1,-1): B[at[p[:d]+(p[d]+e,)+p[d+1:]] if p[:d]+(p[d]+e,)+p[d+1:] in at else at[p],at[p]]+=(e*(-1)**k if p[:d]+(p[d]+e,)+p[d+1:] in at else 0)
    kind=np.array([sum(x%2 for x in p) for p in P]); A=B.T-B; E=np.eye(len(P)); a,b=at[(-2,0,0)],at[(2,0,0)]; f0=np.zeros(len(P)); f0[at[(-1,0,0)]]=f0[at[(1,0,0)]]=1; ends=lambda f: np.where(kind==0,B@np.where(kind==1,f,0),0); out=[]
    for nm,keep in (('with places',np.ones(len(P),bool)),('links and squares only',(kind==1)|(kind==2))):
        M=A*np.outer(keep,keep); O=np.linalg.solve(E-M,E+M); f=f0.copy(); row=[]
        for t in range(13):
            if t in (0,1,4,12): g=ends(f); row.append((t,round(float(g[b]),3),round(float(g[a]),3),round(float(np.abs(g).sum()-abs(g[a])-abs(g[b])),3)))
            f=O@f
        out.append((nm,row))
    print('3. (round, end at the one place, at the other, all ends elsewhere)',out)
