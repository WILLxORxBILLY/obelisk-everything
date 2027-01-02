"""Is a partner on the other side of a mirror a mass? (CHAIN step 502) Agent-written, Jan 2, 2027. Proofs: Partner.lean, Mirror.lean, Steps.lean.
Two sheets of a net of squares with the best ring signs (steps 490 and 494). Each point is linked to its partner on the other sheet, with weight m.
1. Closed nets, flat and cubic: is E^2 = p^2 + m^2 for every wave, with p^2 the sum of 4 sin^2 k? And if the second sheet has the same signs as the first?
2. Which signs of the second sheet have the greatest number of ways?
3. Long waves: how fast does a wave go, as a part of the speed without a mass, and how fast does it turn for one who goes along with it, beside Einstein's factor?
4. One point taken out: what is the size of the sum that lasts, as the net grows, in one, two and three directions?
5. If only a share of the points, thrown at random, has a partner: is the mass that share?"""
import itertools, math, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from LastingScan import closed
from StepsScan import box, table, best, number
rng=np.random.default_rng(6)
two=lambda A,C,t: np.block([[A,C],[-C,t*A]])
levels=lambda M: np.sort(np.abs(np.linalg.eigvalsh(1j*M)))
waves=lambda L: np.array([sum(4*math.sin(x)**2 for x in k) for k in itertools.product(*[[(j+.5)*2*math.pi/n for j in range(n)] for n in L])])
if __name__=='__main__':
    for L in ((8,8),(6,10),(6,6,6)):
        for m in (1,.3):
            P,A=closed(*L); n=len(P); p2=waves(L); w=np.sort(np.sqrt(np.repeat(p2,2)+m*m)); a=levels(two(A,m*np.eye(n),-1)); p=np.sqrt(p2); s=np.sort(np.abs(np.concatenate([p+m,p-m]))); b=levels(two(A,m*np.eye(n),1))
            print('1.',L,', m =',m,': turned signs, every wave has E^2 = p^2 + m^2 (off by less than 1e-12)',bool(abs(a-w).max()<1e-12),', slowest',round(a[0],3),'; same signs, every wave has E = p + m or p - m',bool(abs(b-s).max()<1e-12),', slowest',round(b[0],3))
    for L in ((2,2),(2,3),(3,3)):
        P,E=box(*L); n=len(P); A=table(n,E,best(E)); top=round(number(two(A,np.eye(n),-1))); same=round(number(two(A,np.eye(n),1))); R=[round(number(np.block([[A,np.eye(n)],[-np.eye(n),table(n,E,s)]]))) for s in itertools.product((1,-1),repeat=len(E))]
        print('2. sheets of',L,': choices for the second sheet',len(R),', greatest number',max(R),'in',R.count(max(R)),'; turned signs',top,', same signs',same)
    out=[]; m=.01
    for v in (0,.3,.6,.8,.9,.99):
        p=m*v/math.sqrt(1-v*v); d=np.array([1,2,2])/3; k=d*math.asin(p/2) if p else d*0; ph=lambda k: 2*math.atan(math.sqrt(4*sum(math.sin(x)**2 for x in k)+m*m)); h=1e-7; g=np.array([(ph(k+e)-ph(k-e))/(2*h) for e in np.eye(3)*h]); out.append((round(float(np.linalg.norm(g))/4,3),round((ph(k)-float(k@g))/ph(k*0),3),round(math.sqrt(1-v*v),3)))
    print('3. m = 0.01, three directions : (speed as a part of 4 links in a round, how fast it turns for one who goes along, Einstein) ',out,'; at rest with m = 1 it is turned by',round(2*math.degrees(math.atan(1))),'degrees in each round')
    for d,N in ((1,(8,32,128,512)),(2,(8,32,128,512)),(3,(8,16,32,64))):
        out={}
        for m in (0,.1,.3,1):
            for n in N:
                q=4*np.sin((np.arange(n)+.5)*2*np.pi/n)**2; t=q
                for _ in range(d-1): t=np.add.outer(t,q).ravel()
                out.setdefault(m,[]).append(round(float((1/(t+m*m)).mean()),3))
        print('4.',d,'direction(s), nets of',N,'points each way : size of the sum that lasts, by m',out)
    for L in ((24,24),):
        P,A=closed(*L); n=len(P); p0=math.sqrt(waves(L).min()); out=[]
        for r in (1,.5,.25,.1):
            e=np.zeros(n); e[rng.permutation(n)[:round(r*n)]]=1; out.append((r,round(float(levels(two(A,np.diag(e),-1))[:8].mean()),3),round(math.hypot(p0,r),3)))
        print('5.',L,': (share with a partner, mean of the 8 slowest, root of p^2 + share^2)',out)
