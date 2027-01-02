"""Has light a count of its own, 0 or 1? (CHAIN step 590.) Agent-written, Jan 2, 2027. It tests step 578 with the full run of step 586.
1. The light of one angle, full run as in step 586, on a closed net of 8 places in each of four directions. What does one link more cost at 2 and at 3 links? If charges are held it is nearly the same at both. If they are free the second is about a third of the first, as at k = 1.5 in step 586. From which count k on is light free? For large k the angle hardly changes, and the cost is a fixed number over k. That gives the count that is seen, for each k where light is free.
2. What do things add to that count at the length of a few links (step 578, first correction), for one place of eight points? For a push, and for what goes round the squares.
3. So how many such places would it take, if light had no count of its own? And for the light of names of step 582, where each of the two alike has half the angle?
The lots are fixed, but a processor of another kind may round otherwise and then draw others. The numbers then differ by about what is given as stray."""
import os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from multiprocessing import Pool
import numpy as np
import NoFreeScan as F
from SeenFarScan import by_waves
F.L=8; F.par=np.indices((8,)*4).sum(0)%2==0
def job(x):
    rows=F.angle(x); c,e=F.cost(rows); return float(np.mean([r[1,1] for r in rows])),c,e
if __name__=='__main__':
    ks=(.8,.9,.96,1.,1.02,1.05,1.1,1.2,8.)
    with Pool(4) as p: R=p.map(job,[(k,30+i,700) for i,k in enumerate(ks)],chunksize=1)
    for k,(sq,c,e) in zip(ks,R): print('1. count k =',k,': mean of one square',round(sq,3),'; one link more costs at 2 and 3 links',[round(x,3) for x in c[:2]],'give or take',[round(float(x),3) for x in e[:2]],'; the second over the first',round(c[1]/c[0],2))
    c8=R[-1][1][0]*8; print('1. the count that is seen, by the cost at 2 links',[(k,round(c8/c[0],2)) for k,(_,c,_) in zip(ks,R) if 1.01<k<8])
    n=240; add=[(l,*[round(float(x),3) for x in by_waves(n,n//l,1e-3)]) for l in (2,3,4,6,12)]; print('2. (wave length in links, what two alike add by a push, and round the squares)',add)
    most=max(max(a[1:]) for a in add[:4]); print('3. at most',most,'up to 6 links : to come to 1.01 without a count of its own it takes at least',int(np.ceil(1.01/most)),'places of eight points, and for a count of 5 for the light of names, a quarter each,',int(np.ceil(5/(most/4))))
