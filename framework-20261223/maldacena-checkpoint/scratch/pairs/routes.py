import numpy as np, itertools
from math import cos,sin,sqrt,pi,cosh
# A. a front of growth: things step to each of 4 neighbours at rate 1 and make one more at rate r. Speed of a flat front facing direction t: least over q of (2cosh(q cos t)+2cosh(q sin t)-4+r)/q. Ray speed: least over fronts.
def flat(t,r): q=np.exp(np.linspace(-9,4,40001)); return ((2*np.cosh(q*cos(t))+2*np.cosh(q*sin(t))-4+r)/q).min()
for r in (.001,.01,.1,1,10,100):
    ts=np.linspace(0,pi/2,181); f=np.array([flat(t,r) for t in ts]); full=lambda u:min(f[i]/cos(t-u) for i,t in enumerate(ts) if cos(t-u)>1e-9)
    print(f"growth rate {r}: row {full(0):.4f}, diagonal {full(pi/4):.4f}, ratio {full(0)/full(pi/4):.4f}, 2 sqrt r = {2*sqrt(r):.4f}")
# B. whole-number linear rules with 2 amounts per place in 2 directions: entries from {0, +-z^m, sums of two}, det = +- monomial, all waves bounded. Are speeds finitely many?
rng=np.random.default_rng(5); ms=[(0,0),(1,0),(-1,0),(0,1),(0,-1)]
ent=[()]+[((s,m),) for s in (1,-1) for m in ms]+[((s,m),(u,k)) for s in (1,-1) for u in (1,-1) for i,m in enumerate(ms) for k in ms[i:] if not (m==k and s!=u)]
th=rng.uniform(-pi,pi,(12,2)); mono=np.array([np.exp(1j*(th@np.array(m))) for m in ms]); val=np.array([sum((s*mono[ms.index(m)] for s,m in e),np.zeros(12,complex)) for e in ent])
n=len(ent); tried=good=notlinear=0; slopes=set()
for a in range(n):
    for d in range(n):
        T=val[a]+val[d]; 
        if np.abs(T).max()>2+1e-9: continue
        ad=val[a]*val[d]
        for b in range(n):
            D=ad-val[b]*val            # all c at once
            ok=(np.abs(np.abs(D)-1)<1e-9).all(1); tried+=n
            for c in np.nonzero(ok)[0]:
                disc=np.sqrt(T*T-4*D[c]+0j); l1,l2=(T+disc)/2,(T-disc)/2
                if max(np.abs(np.abs(l1)-1).max(),np.abs(np.abs(l2)-1).max())>1e-6: continue
                good+=1
                # speeds by small steps at 3 random waves
                def W(p):
                    f=lambda e:sum(s*np.exp(1j*(p@np.array(m))) for s,m in ent[e]) if ent[e] else 0
                    t=f(a)+f(d); de=f(a)*f(d)-f(b)*f(c); q=np.sqrt(t*t-4*de+0j); return np.array([(t+q)/2,(t-q)/2])
                if good%97==0 or good<400:
                    for p in th[:3]:
                        w0=W(p); h=1e-5
                        for j in range(2):
                            v=[]
                            for ax in np.eye(2):
                                w1=W(p+h*ax); k=np.argmin(abs(w1-w0[j])); v.append(np.angle(w1[k]/w0[j])/h)
                            v=np.array(v)*2
                            if np.abs(v-np.round(v)).max()>1e-3 and abs(w0[0]-w0[1])>1e-3: notlinear+=1
                            else: slopes.add(tuple((np.round(v)/2).tolist()))
print("whole-number rules tried",tried,"bounded",good,"waves with a speed that is not a half or whole number of links:",notlinear,"speeds seen",sorted(slopes))
