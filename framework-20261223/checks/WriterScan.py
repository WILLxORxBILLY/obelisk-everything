"""Light between two charges is a writer (CHAIN step 558). Agent-written, Jan 2, 2027. Proof: Writer.lean.
1. Nets of 5 to 9 points, all links, and one act more that reads two charges together: four points, two at one place and two at another. What is made, and can a record be kept (one made thing other to three that are silent to each other and told apart)? Beside it: links alone.
2. How fast is a record written? Two charges cost e^2 q r K, with K from step 530, and what two things have together is half of how far one round turns them (step 550). Let one thing be at two places at once, 4 and 8 links from a charge that can be at two places as well, one link apart. After how many rounds does the charge tell the two places apart: what is left of the one thing's being at both (1 at first, 0 when it is told)?
3. Does it stay told? With one such charge, and with 3, 10, 30 and 100 of them at different distances. Each round is looked at."""
import itertools, math, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from PushPullScan import box, solve
one=lambda x: bin(x).count('1')
other=lambda s,t: one(s&t)&1
def made(S):
    got=set(S); new=set(S)
    while new: new={x^y for x in new for y in S if other(x,y)}-got-{0}; got|=new
    return got
def record(W,S): # is there one thing other to three that are silent to each other and told apart? Every one is tried (the framework session's recount asked for that: with the act that reads two charges the links do not all look alike)
    tells={x:tuple(other(x,s) for s in S) for x in W}; kind={}
    for x in W: kind.setdefault(tells[x],x) # things that answer alike are one here
    V=sorted(kind.values(),key=one)
    for c in V:
        N=[a for a in V if other(a,c)]
        for a,b in itertools.combinations(N,2):
            if other(a,b): continue
            for d in N:
                if d in (a,b) or other(a,d) or other(b,d): continue
                if any(other(a^b^d,s) for s in S): return one(c)
    return None
if __name__=='__main__':
    for n in range(5,10):
        links=[1<<i|1<<j for i,j in itertools.combinations(range(n),2)]; out=[]
        for nm,S in (('links alone',links),('with one act that reads two charges',links+[0b1111])): W=made(S); out.append((nm,'made',len(W),'sizes',sorted({one(x) for x in W}),'a record, kept by a thing of so many points',record(W,S)))
        print('1.',n,'points :',out)
    R=24; n,_=box(R); c=R-1; q=np.zeros((n,)*3); q[c,c,c]=1; w=solve(q); K=lambda *d: float(w[c+d[0],c+d[1],c+d[2]])
    e2=9
    def still(writers,t): # the thing at place 0 or at place 1; each charge at its place u or at v, both as likely. What is left of being at both: the product over the charges of the mean of exp(i times the difference of turns)
        out=1
        for near,far in writers: out*=sum(np.exp(-2j*e2*t*(K(*x)-K(*y))) for x,y in zip(near,far))/2
        return abs(out)
    def charge_near(d): # at d links from the one place and d + 4 from the other, or one link farther from both
        return [((d,0,0),(d+1,0,0)),((d+4,0,0),(d+5,0,0))]
    for d in (2,4,8): print('2. a charge',d,'and',d+4,'links away : what is left after 0, 10, 20, 50, 100, 200 rounds',[round(float(still([charge_near(d)],t)),3) for t in (0,10,20,50,100,200)],'; told apart for the first time after',next((t for t in range(1,20000) if still([charge_near(d)],t)<.05),None),'rounds')
    rng=np.random.default_rng(12); out=[]; t=np.arange(2000,20001)
    for m in (1,3,10,30,100):
        L=np.ones(len(t),complex)
        for d in rng.integers(2,12,size=m): L*=sum(np.exp(-2j*e2*t*(K(*x)-K(*y))) for x,y in zip(*charge_near(int(d))))/2
        out.append((m,round(float(abs(L).mean()),3),round(float(abs(L).max()),3),round(float((abs(L)>.1).mean()),4)))
    print('3. each round from 2000 to 20000 : (charges, what is left on the mean, at most, share of the rounds with more than 0.1)',out)
