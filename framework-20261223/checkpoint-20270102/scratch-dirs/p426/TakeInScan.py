"""How fast does a past take in places? (CHAIN step 426) Agent-written, Jan 2, 2027. Proofs: TakeIn.lean.
A start of links between points, as in step 350, without an end: points of the net of three directions, one start thing for each link. A thing means its two ends. [x, y] is made if x and y have just one end in common. So a thing is a way of links from one end to the other.
All things up to a depth between two points, each counted once: N(d) for ends that lie d apart. N at depth n + 1 is the start, and twice the sum of N(e) N(d - e), and 0 for d = 0. Worked out on a closed net of 96 x 96 x 96, and only as long as the ways are short beside it.
For each depth: the mean number of start things in the past, the root of the mean square of the distance of the ends, and the power k in 'number goes as distance to the k' from one depth to the next."""
import math, numpy as np
if __name__=='__main__':
    L=96; g=np.minimum(np.arange(L),L-np.arange(L)).astype(float); r2=g[:,None,None]**2+g[None,:,None]**2+g[None,None,:]**2; s=np.zeros((L,L,L))
    for i in range(3):
        for a in (1,-1): x=[0,0,0]; x[i]=a; s[tuple(x)]=1.
    f=np.fft.rfftn; b=lambda x:np.fft.irfftn(x,s=(L,L,L),axes=(0,1,2)); S=s.sum(); p=s/S; w=p.copy(); old=None   # the numbers are S p, and the start things in all of them S w
    print('depth at most : start things in the past, distance of the ends, power')
    for n in range(9):
        m=w.sum(); a=math.sqrt((p*r2).sum()); print('  ',n,': %.1f , %.2f'%(m,a),'' if old is None else ', %.2f'%(math.log(m/old[0])/math.log(a/old[1]))); old=(m,a)
        few=1/(2*S*S) if S<1e100 else 0.; fp=f(p); q=few*s+b(fp*fp); v=few*s+2*b(f(w)*fp); q[0,0,0]=0; v[0,0,0]=0; t=q.sum(); S=2*S*S*t if S<1e100 else S; p=q/t; w=v/t
