"""What it costs to be alone (CHAIN step 642). Agent-written, Jan 2, 2027. Proof: AloneCosts.lean.
1. A charge 1 at one place of a net in d = 1 to 4 directions. Links that lead out of the box with r places to each side: how many? The sum of one over that number, for r from 0 on, is the least that the charge can cost (the sum of the squares on all links), whatever the light does. Does it have an end?
2. Light in lumps, full run as in step 586, for a flat net and the one direction more that this way of counting has: closed, 14 places in each of three directions. What one link more costs at 2, 3, 4 and 5 links between two charges, for counts k = 1.5 to 4. If that falls off as one over the distance or slower, the sum has no end and no charge comes free. In three directions with k = 1.1 it was a third at each step from 2 to 3 (steps 586 and 590).
The lots are fixed, but a processor of another kind may round otherwise and then draw others. The numbers then differ by about what is given as stray."""
import math, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from multiprocessing import Pool
import numpy as np
from NoFreeScan import ratio
L=14; D=3
def leads_out(r,d): return 2*d*(2*r+1)**(d-1)
def run(x):
    k,seed,rounds=x; rng=np.random.default_rng(seed); A=np.zeros((D,)+(L,)*D); par=np.indices((L,)*D).sum(0)%2==0; rl=lambda p,d,s=1: np.roll(p,-s,d); w=1.3/math.sqrt(k); rows=[]; S_=[(R,T) for R in range(1,6) for T in (4,5)]
    def close(d): return sum(np.exp(1j*(rl(A[e],d)-rl(A[d],e)-A[e]))+np.exp(1j*(-rl(rl(A[e],e,-1),d)-rl(A[d],e,-1)+rl(A[e],e,-1))) for e in range(D) if e!=d)
    for t in range(rounds):
        for d in range(D):
            for m in (par,~par):
                S=close(d); s=np.angle(S); h=abs(S)
                for _ in range(3): B=A[d]+w*(2*rng.random(A[d].shape)-1); ok=m&(rng.random(A[d].shape)<np.exp(np.minimum(0,k*h*(np.cos(B+s)-np.cos(A[d]+s))))); A[d]=np.where(ok,B,A[d])
                A[d]=np.where(m,-2*s-A[d],A[d])
        if t>=rounds//5 and t%3==0:
            u=np.exp(1j*A); mean=[]
            for d in range(D): S=close(d); h=abs(S); mean.append(S.conj()/h*ratio(k*h,0))
            def lines(u):
                line=[[u[d]] for d in range(D)]
                for d in range(D):
                    for r in range(1,5): line[d].append(line[d][-1]*rl(u[d],d,r))
                return line
            a,b=lines(u),lines(mean); W={}
            for R,T in S_:
                long=b if R>=2 else a # the long sides at their mean, if they are two links apart or more
                W[R,T]=np.mean([(a[d][R-1]*rl(long[e][T-1],d,R)*(long[e][T-1]*rl(a[d][R-1],e,T)).conj()).real.mean() for d in range(D) for e in range(D) if d!=e])
            rows.append(W)
    def f(rs): W={x:np.mean([r[x] for r in rs]) for x in S_}; V=[math.log(W[R,4]/W[R,5]) for R in range(1,6)]; return [V[i+1]-V[i] for i in range(4)]
    m=len(rows)//10; J=np.array([f(rows[:i*m]+rows[(i+1)*m:]) for i in range(10)]); return f(rows),np.sqrt(9*J.var(0))
if __name__=='__main__':
    for d in (1,2,3,4): s=np.cumsum([1/leads_out(r,d) for r in range(100000)]); print('1.',d,'direction(s) : links that lead out of boxes with 0, 1, 2, 3 to each side',[leads_out(r,d) for r in range(4)],'; least cost with boxes up to 10, 100, 1000, 10000, 100000',[round(float(s[n-1]),3) for n in (10,100,1000,10000,100000)])
    N=int(sys.argv[1]) if len(sys.argv)>1 else 3000; ks=(1.5,2.,3.,4.)
    with Pool(4) as p: R=p.map(run,[(k,70+i,N) for i,k in enumerate(ks)],chunksize=1)
    for k,(c,e) in zip(ks,R): print('2. flat net, count k =',k,': one link more costs at 2, 3, 4, 5 links',[round(x,3) for x in c],'give or take',[round(float(x),3) for x in e],'; times the distance less one half, over the first',[round(c[i]*(i+1.5)/(c[0]*1.5),2) for i in range(4)])
