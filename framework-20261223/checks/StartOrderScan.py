"""Does the order of the start count? (CHAIN step 302). Needs LineScan.py beside it. Agent-written, Jan 1, 2027. No chance. Two pairs linked by a fifth thing, first come, first served (step 294), with the five start things in each of their 120 orders. Uses checks/LineScan.py.
1. How far apart the shares of the 120 runs are, at every moment up to 20,000 things and at some later ones. (The framework session asked for every moment; its own code gives 0.229 for 14 to 84 things.) 2. For each order the certificate of step 294."""
import os, sys, itertools, numpy as np
from multiprocessing import Pool
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import LineScan as Q
AT=[30000,100000,300000]; ALL=20000
def curve(st):
    B,X,K,ix,A,h,lam,T=Q.frame(Q.J4,list(st)); Bi=B==1; s=np.zeros(1000000,dtype=np.int64); s[:5]=st; N=5; n=0
    while N<AT[-1]: w=s[n]; o=s[:n]; m=np.repeat(o[Bi[w][o]]^w,2); s[N:N+len(m)]=m; N+=len(m); n+=1
    return np.array([np.cumsum(s[:ALL]==x) for x in X],dtype=np.int32),[[int((s[:a]==x).sum()) for x in X] for a in AT]
def cert(st): return Q.line(('five',Q.J4,list(st),6000))[-1]
if __name__=='__main__':
    O=list(itertools.permutations((1,2,4,8,5)))
    with Pool(4) as P: R=P.map(curve,O); o=P.map(cert,O)
    hi=R[0][0].copy(); lo=hi.copy()
    for c,_ in R: np.maximum(hi,c,out=hi); np.minimum(lo,c,out=lo)
    gap=(hi-lo).max(0)/np.arange(1,ALL+1); C=np.array([c for _,c in R])
    print('1. the largest difference of a share between two of the 120 orders; rounds end at 13, 85 and 3,653 things')
    for a in (13,85,3653): print('   at',a,'things:',round(float(gap[a-1]),4))
    for a,b in ((14,84),(86,3652),(3654,ALL)): k=int(gap[a-1:b].argmax()); print('   every moment from',a,'to',b,': at most',round(float(gap[a-1+k]),4),'at',a+k,'things')
    for a,d in zip(AT,(C.max(0)-C.min(0)).max(1)): print('   at',a,'things:',round(d/a,4))
    print('2. orders for which a pass is near enough to even:',sum(x is not None for x in o),'of',len(o),'; which pass:',sorted({str(x) for x in o}))
