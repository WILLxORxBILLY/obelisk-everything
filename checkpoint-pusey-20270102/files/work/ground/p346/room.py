"""A start with room: points on a closed net of side s in three directions, one start thing for each link. A thing is [u, v] with u from a to b and v from b to c, a not c; it means its two ends (run 85, two_ends). Things of depth n are drawn evenly: numbers by depth and ends from the exact recursion, both makers of the depth just before. How often does one thing use each start link that it uses at all?"""
import sys, math; import numpy as np
def steps(s):
    V=s**3; ix=lambda x,y,z:(x%s)*s*s+(y%s)*s+z%s; A=np.zeros((V,V))
    for x in range(s):
        for y in range(s):
            for z in range(s):
                for d in ((1,0,0),(0,1,0),(0,0,1)): a=ix(x,y,z); b=ix(x+d[0],y+d[1],z+d[2]); A[a,b]=A[b,a]=1
    return V,A
def run(s,ns,R,seed=346):
    rng=np.random.default_rng(seed); V,A=steps(s); E=int(A.sum()/2); X=[A/A.sum()]
    for d in range(max(ns)):
        q=X[-1]@X[-1]; np.fill_diagonal(q,0.); q=np.maximum(q,0); X.append(q/q.sum())
    out=[]
    for n in ns:
        u=[];used=[]
        for _ in range(R):
            p=X[n].ravel(); k=int(rng.choice(V*V,p=p)); a=np.array([k//V]); c=np.array([k%V])
            for d in range(n-1,-1,-1):
                w=X[d][a]*X[d][c]; cs=np.cumsum(w,1); b=np.minimum((rng.random(len(a))[:,None]*cs[:,-1:]>=cs).sum(1),V-1); a,c=np.stack([a,b],1).ravel(),np.stack([b,c],1).ravel()
            l=np.minimum(a,c)*V+np.maximum(a,c); m=len(np.unique(l)); u.append(len(l)/m); used.append(m/E)
        out.append((n,round(float(np.mean(u)),2),round(float(np.mean(used)),3)))
    print('side',s,': start things',E,', log 2 of that',round(math.log2(E),1),'; (depth, uses of each start link that is used, part of the start links used)',out,flush=True)
for s,ns,R in ((3,(4,6,8,10,12),12),(5,(4,6,8,10,12),8),(8,(4,6,8,10,12),4),(10,(6,8,10,11),3)): run(s,ns,R)
