import sys, math; sys.dont_write_bytecode=True
import LineScan as Q, BehindScan as H, numpy as np
def far(a,ns):
    """for very deep things: a thing of depth n has 2^(n-j) places for things of depth j, and there are N_j of those; each counts once"""
    nm,J,st,B,X,K,ix,A,T,I,start=H.setup(a); P,ln=H.depths(start,T,40); out=[]
    for n in ns:
        t=np.zeros(K)
        for j in range(min(n,40)):
            a_,b=ln[j]-n*math.log(2),-j*math.log(2)                # log of the number there is, and of the places, both less n log 2
            r=b-a_; d=math.exp(a_)*(1-math.exp(-math.exp(min(r,50)))) if r>-30 else math.exp(b); t+=d*P[j]
        t/=t.sum(); out.append((n,np.round(t*K,3).tolist()))
    return out
for o in far(Q.STARTS[0],(100,200,400,800,1600,3200,6400,12800,25600,51200,102400)): print(o)
r=[x for _,x in far(Q.STARTS[0],[int(1000*1.02**i) for i in range(350)])]; r=np.array(r); print('range from depth 1,000 to a million: x',r[:,0].min(),r[:,0].max(),'x+y',r[:,2].min(),r[:,2].max()); r2=np.array([x for _,x in far(Q.STARTS[1],[int(1000*1.02**i) for i in range(350)])]); print('two linked pairs, same depths:',r2.min(),r2.max())
