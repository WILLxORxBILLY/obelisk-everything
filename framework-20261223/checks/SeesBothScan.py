"""Why nobody sees both (CHAIN step 566). Agent-written, Jan 2, 2027. Proof: SeesBoth.lean.
A thing at two places at once, 4 links from each other, and charges near by, each at one of two places as likely. The light between them turns each way by its own cost (steps 530, 550 and 562, strength e = 3).
1. Ten charges, after 400 rounds: the whole as one list of numbers, one for each way to be. Somebody may act on the thing and on some of the charges in the best way there is, and on no others. How much of the thing's being at both can that one see at most? Beside it the product of step 558 over the charges that are left out.
2. Do all who were told tell the same? Ask each of the charges in the best way, in each run of 20000, with the share 0.3 put in (step 454 has where shares come from). In how many runs do all of those who are sure agree? 
3. How many charges in reach of a thing, one at each place of the net, have been told after some rounds?"""
import itertools, math, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from PushPullScan import box, solve
R=24; n,_=box(R); c=R-1; q=np.zeros((n,)*3); q[c,c,c]=1; w=solve(q); K=lambda d: float(w[c+d[0],c+d[1],c+d[2]]); e2=9
def turned(x,t): # a charge at x or one link farther along: its two numbers in the way where the thing is at 0, and where it is at (-4, 0, 0)
    u=(x[0]+1,x[1],x[2]); far=lambda y: (y[0]+4,y[1],y[2]); return np.exp(-2j*e2*t*np.array([K(x),K(u)]))/2**.5,np.exp(-2j*e2*t*np.array([K(far(x)),K(far(u))]))/2**.5
if __name__=='__main__':
    rng=np.random.default_rng(14); near=[(a,b,d) for a in range(1,7) for b in range(-4,5) for d in range(-4,5)]; pick=[near[i] for i in rng.choice(len(near),10,replace=False)]; t=400; pairs=[turned(x,t) for x in pick]
    way=[np.array([1.]),np.array([1.])]
    for a,b in pairs: way=[np.kron(way[0],a),np.kron(way[1],b)]
    out=[]
    for miss in (0,1,2,4,6,10):
        k=10-miss; X=way[0].reshape(2**k,2**miss); Y=way[1].reshape(2**k,2**miss) # acts on the first k charges only
        seen=np.linalg.svd(X@Y.conj().T,compute_uv=False).sum(); by=abs(math.prod(complex(np.vdot(b,a)) for a,b in pairs[k:])); out.append((miss,round(float(seen),4),round(float(by),4)))
    print('1. (charges left out, most that can be seen of being at both, the product over those left out)',out)
    told=[(1+math.sqrt(1-abs(np.vdot(b,a))**2))/2 for a,b in pairs]; sure=[i for i,p in enumerate(told) if p>.95]; S=20000; place=rng.random(S)<.3; says=np.array([np.where(rng.random(S)<told[i],place,~place) for i in range(10)]); print('2. how sure each charge is',[round(p,2) for p in told],'; runs where all that are surer than 0.95 tell the same',round(float((says[sure]==says[sure][0]).all(0).mean()),3),'of',len(sure),'charges')
    out=[]
    for t in (10,30,100,300,1000):
        o=[abs(np.vdot(*turned((a,b,d),t)[::-1])) for a in range(-9,10) for b in range(-9,10) for d in range(-9,10) if (a,b,d) not in ((0,0,0),(-1,0,0),(-4,0,0),(-5,0,0))]; out.append((t,len(o),int(sum(x<.5 for x in o)),round(float(-sum(math.log10(max(x,1e-12)) for x in o)))))
    print('3. (round, charges in a box of 19 each way, those with less than half of what they were, what is left if all are left out: 1 part in 10 to the power of)',out)
