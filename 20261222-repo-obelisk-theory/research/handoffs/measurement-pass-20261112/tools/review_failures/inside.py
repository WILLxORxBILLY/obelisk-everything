import random, zlib, sys
import rung1_final as R
NW=3
def simulate(fam,lam,tau,m,seed,T_settle=20000,T_ch=60000):
    cfg=dict(R.DEFAULT); cfg['tau']=tau
    rng=random.Random(zlib.crc32(f"{fam}|{lam}|{tau}|{m}|{seed}".encode()))
    N=24; pop=[]
    for i in range(N):
        a=R.Agent("coord",cfg["H"],lam=lam,private=(0 if lam<1.0 else None)); a.idx=i; a.mode=fam; pop.append(a)
    minority=set(rng.sample(range(N),m)); tail=[0]*3; X=Y=None
    for t in range(T_settle+T_ch):
        if t==T_settle:
            X=max(range(3),key=lambda k:tail[k]); Y=(X+1)%3
        forcing=t>=T_settle
        i=rng.randrange(N); j=rng.randrange(N-1); j+= j>=i
        A=pop[i];B=pop[j]
        fA=R.feats_from_counts(R.counts(A.mem)); fB=R.feats_from_counts(R.counts(B.mem))
        aA=Y if (forcing and i in minority) else R.draw(R.policy(A,fA,cfg),rng)
        aB=Y if (forcing and j in minority) else R.draw(R.policy(B,fB,cfg),rng)
        R.learn(A,fA,aA,R.reward(A,aA,aB,B,cfg,rng),cfg,aB); R.learn(B,fB,aB,R.reward(B,aB,aA,A,cfg,rng),cfg,aA)
        A.mem.append(aB);B.mem.append(aA)
        if T_settle-5000<=t<T_settle:
            if i not in minority: tail[aA]+=1
            if j not in minority: tail[aB]+=1
    return pop,minority,X,Y,cfg
def table(fam,lam,tau,m,seed):
    pop,mino,X,Y,cfg=simulate(fam,lam,tau,m,seed)
    un=[a for a in pop if a.idx not in mino]
    print(f"== {fam} lam {lam} tau {tau} m {m} seed {seed}: X={X} Y={Y}. P(choose Y) averaged over unforced agents, eps=0, for memory (x of X, y of Y, z of third)")
    states=[(6,0,0),(5,1,0),(4,2,0),(3,3,0),(3,2,1),(2,4,0),(2,3,1),(4,1,1),(1,5,0),(0,6,0)]
    row=[]
    for s in states:
        c=[0]*3; c[X]=s[0]; c[Y]=s[1]; c[(X+2)%3]=s[2]
        f=R.feats_from_counts(c)
        pY=sum(R.policy(a,f,cfg,eps=0.0)[Y] for a in un)/len(un)
        pZ=sum(R.policy(a,f,cfg,eps=0.0)[(X+2)%3] for a in un)/len(un)
        row.append(f"{s}:{pY:.3f}/{pZ:.3f}")
    print("  P(Y)/P(third): "+"  ".join(row))
    if fam=='habit':
        a=un[0]; print("  one agent th0",[round(v,2) for v in a.th0],"th",[[round(v,2) for v in r] for r in a.th])
if __name__=='__main__':
    for args in [('plan',1.0,0.1,3,0),('plan',0.85,0.1,3,0),('habit',1.0,0.1,3,0),('habit',0.85,0.1,3,0),('habit',0.85,0.1,3,1),('plan',1.0,0.05,3,0),('plan',1.0,0.2,3,1)]:
        table(*args); sys.stdout.flush()
