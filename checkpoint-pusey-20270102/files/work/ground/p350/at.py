"""rings at one point of a start with room; from the exact numbers of things by depth and ends, closed nets of side s in three directions"""
import sys, math, time; import numpy as np
def steps(s):
    V=s**3; A=np.zeros((V,V)); ix=lambda x,y,z:(x%s)*s*s+(y%s)*s+z%s
    for x in range(s):
        for y in range(s):
            for z in range(s):
                for d in ((1,0,0),(0,1,0),(0,0,1)): a=ix(x,y,z); b=ix(x+d[0],y+d[1],z+d[2]); A[a,b]=A[b,a]=1
    return V,A
def law(s,ns):
    V,A=steps(s); D=12; P=[A/A.sum()]; ln=[math.log(A.sum()/2)]; cum=A.copy(); L=0.       # cum: all things so far, by ends, times exp(-L)
    new=A.copy()
    for d in range(1,D):
        q=2*(cum@cum); old=cum-new; q-=2*(old@old); np.fill_diagonal(q,0); q=np.maximum(q,0); ln.append(math.log(q.sum()/2)+2*L); P.append(q/q.sum()); cum=q+(cum*math.exp(-L) if L<300 else 0); new=q.copy(); z=cum.sum(); cum/=z; new/=z; L=2*L+math.log(z)
    out=[]
    for n in ns:
        best=None
        for d in range(1,D):                                   # links of depth d: [b-x, b-y], of things of depth d-1
            if d>n: break
            lx=math.log(2.)*(n-d)-ln[d]                        # places of depth d for each thing of depth d (ends drawn alike, for the deep past goes everywhere)
            x=math.exp(min(lx,6)); q=-2*math.expm1(-x)*math.exp(-x); t=P[d-1][0]*2; m=t*math.exp(ln[d-1]) if ln[d-1]<600 else None
            if q<=0 or ln[d-1]>600: continue
            c=np.array([i for i in range(1,V)]); w=m[c]; S1=w.sum(); Q=w[:,None]*(1-np.eye(len(c)))*q; tr=np.trace(np.linalg.matrix_power(Q,4))/8
            if best is None or tr>best[1]: best=(d,tr,x)
        out.append((n,best[0],float('%.3g'%best[1])))
    return V,ln,out
t0=time.time()
for s in (3,4,6):
    V,ln,o=law(s,range(6,41,1)); print('side',s,'points',V,'log2 of start things',round(math.log2(3*V),1),'log10 of the things of each depth',[round(x/math.log(10),1) for x in ln[:7]]); print('   (depth, depth of links, rings at one point)',o,round(time.time()-t0,1))
