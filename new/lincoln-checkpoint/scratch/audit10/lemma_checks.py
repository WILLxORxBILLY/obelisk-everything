# numeric checks of the steps used in my proof about random single acts, and two schedule examples
import numpy as np, random
from random_long import setup
from start_kept import meanings, together
rng=np.random.default_rng(4); path=lambda n:[(i,i+1) for i in range(n-1)]
worst=1e9; cs=1e9; n=0
for nn,E in ((2,path(2)),(4,path(4)),(5,[(0,1),(1,2),(2,3),(3,4),(0,4)]),(6,path(6)),(6,path(5)+[(2,5)]),(4,[(0,1),(2,3)])):
    S,B,cnt,P=setup(nn,E); N=len(S)
    mk=lambda x:np.bincount(P[:,2],weights=x[P[:,0]]*x[P[:,1]],minlength=N)
    for _ in range(3000):
        x=np.floor(np.exp(rng.random(N)*rng.choice([1,3,8,14])))*(rng.random(N)<rng.choice([.4,.8,1])); M=mk(x); T=x@M
        if T==0: continue
        pr=x>0; p=M/M.sum(); q=x@x
        F=lambda y:np.log(y@mk(y))-1.5*np.log(y@y)
        d=sum(p[w]*(F(x+np.eye(N)[w])-F(x)) for w in range(N) if p[w]>0)
        G=3/M.sum()*((M[pr]@M[pr])/T-T/q); err=4.5*(p[pr]/x[pr]**2).sum()+1.5/q
        worst=min(worst,d-(G-err)); cs=min(cs,G); n+=1
print('E[change of F] >= G - err at',n,'random states; smallest slack %.3g'%worst,'| smallest G %.2g (should be >= 0)'%cs)
# (A) equal readings kept as different meanings (premise "told apart" dropped): one pair with a silent label z in {0,1}: 6 members, hangs together, more than three
Bz=lambda a,b:a[0]!=b[0]; S=[(m,z) for m in (1,2,3) for z in (0,1)]; x={s:1. for s in S}; x[(3,0)]=x[(3,1)]=2.; out=[]
for t in range(12):
    y={w:sum(x[u]*x[(u[0]^w[0],u[1]^w[1])] for u in S if Bz(u,w)) for w in S}; s=sum(y.values()); x={k:v/s for k,v in y.items()}; out.append(round(x[(3,0)]+x[(3,1)],4))
print('told-apart dropped, 6 members: share of the third class, round by round:',out)
# (B) schedules that obey "every positive pair performs" (act number k^2 performs the oldest pair still waiting), one act at a time
def sched(kind,acts,seed=0):
    rnd=random.Random(seed); nn,E=(2,path(2)) if kind!='swing10' else (4,path(4))
    S,Bm,cnt=meanings(nn,E); S=[s for s in S if s]; ix={s:i for i,s in enumerate(S)}; N=len(S)
    it=[s for s in S for _ in range(cnt.get(s,0))]; c=[cnt.get(s,0) for s in S]
    pairs={(a,b) for a in S for b in S if Bm(a,b)}; i,j=0,1; out=[]; mark=2000; tgt=0; nxt=4*len(it); sq=1
    makers=[[(ix[a],ix[b]) for a,b in pairs if a^b==w] for w in S]
    for k in range(1,acts+1):
        if k==sq*sq:
            sq+=1
            while True:
                a,b=it[i],it[j]; i+=1
                if i>=j: i=0; j+=1
                if (a,b) in pairs: break
            w=a^b
        elif kind=='mix':
            while True:
                a,b=it[rnd.randrange(len(it))],it[rnd.randrange(len(it))]
                if a!=b and (a,b) in pairs: break
            w=a^b
        else:                                               # favour one meaning for a long stretch, then the next
            if len(it)>=nxt: out.append((len(it),round(c[tgt]/len(it),3))); tgt=(tgt+1)%N; nxt=4*len(it)
            t=tgt
            if not any(c[a]*c[b] for a,b in makers[t]): 
                t=next(w for w in range(N) if any(c[a]*c[b] for a,b in makers[w]) and (c[w]==0 or all(c))) if any(any(c[a]*c[b] for a,b in makers[w]) and (c[w]==0 or all(c)) for w in range(N)) else next(w for w in range(N) if any(c[a]*c[b] for a,b in makers[w]))
            w=S[t]
        it.append(w); c[ix[w]]+=1
        if kind=='mix' and k==mark: out.append((k,round(max(c)/min(c),3))); mark*=5
    return out,'oldest-first queue has reached item %d'%j
print('one pair, mixed schedule (law obeyed in the long run): acts, largest/smallest',sched('mix',300000))
print('family of 10, stretched schedule (law obeyed in the long run): items, share of the favoured meaning',sched('swing10',900000))
