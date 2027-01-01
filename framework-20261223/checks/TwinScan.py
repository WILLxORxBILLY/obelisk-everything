"""How many of the made things behind a thing have their twin there too, and how many rings are there? (CHAIN step 326; asked by the framework session.) Needs LineScan.py and BehindScan.py beside it. Agent-written, Jan 1, 2027.
Twins: [p, q] and [q, p]. They have one depth and one meaning, so they are equally likely in the past of a thing of depth n.
1. The share by depth, from above: a thing of depth n has 2^i places i steps down; of N things of one depth and meaning, v places hold about N u, u = 1 - exp(-v / N), and a held one has its twin there with part u. Share = sum N u u / sum N u. Both makers are taken from the round before.
2. Why it cannot go to 1, and where it goes. At one depth j let x = v / N. Less deep things are all there but too few to count; deeper ones are all different, and together there are about v of them. So share = u u / (u + x). Its largest value; and it goes to 0 for small and for large x. N squares from one depth to the next, so the depths between two such moments get more and more.
3. Single things by lot, fixed seed: share, and independent rings for each made thing (links less points plus pieces), and rings with one twin on every link."""
import os, sys, math, numpy as np
from multiprocessing import Pool
sys.dont_write_bytecode=True; sys.setrecursionlimit(10000); sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import LineScan as Q, BehindScan as H
def share(a):
    st0,ns=a; nm,J,st,B,X,K,ix,A,T,I,start=H.setup(st0); P,ln=H.depths(start,T,40); W={k:H.split(P[k],A,I,K) for k in range(41)}; l2=math.log(2); out=[]
    for n in ns:
        r=P[min(n,40)].copy(); made=both=0.
        for i in range(n):
            d=n-i
            if i: r=r@W[min(d,40)]
            for m in range(K):
                if r[m]<=0 or P[min(d,40)][m]<=0: continue
                v=math.log(r[m])+(i-n)*l2                          # log of the places, less n log 2
                c=(ln[d]+math.log(P[d][m])-n*l2) if d<=40 else 1e300; x=v-c
                u=1. if x>4 else (1-math.exp(-math.exp(x)) if x>-30 else math.exp(x)); held=math.exp(v) if x<-30 else math.exp(c)*u; made+=held; both+=held*u
        out.append((n,both/made))
    return nm,out
def lot(a):
    n,seed=a; nm,J,st,B,X,K,ix,A,T,I,start=H.setup(Q.STARTS[1]); mean=list(st); mk=[None]*5; ends=[0,5]; rng=np.random.default_rng(seed)
    for r in range(1,4):
        k=len(mean); o=ends[-2]
        for i in range(k):
            for j in range(k):
                if (i>=o or j>=o) and B[mean[i]][mean[j]]: mean.append(int(mean[i]^mean[j])); mk.append((i,j))
        ends.append(len(mean))
    P,ln=H.depths(start,T,40); lists={(d,m):[t for t in range(ends[d],ends[d+1]) if ix[mean[t]]==m] for d in range(4) for m in range(K)}; made={}
    def parts(t):
        q=[t]
        while q:
            u=q.pop()
            if mk[u] is not None and u not in made: made[u]=mk[u]; q+=mk[u]
    cum={}
    def pick(d,m):
        if (d,m) not in cum: w=np.array([P[d-1][a]*P[d-1][I[m][a]] if A[m][a] else 0. for a in range(K)]); cum[d,m]=np.cumsum(w/w.sum())
        return min(int(np.searchsorted(cum[d,m],rng.random(),'right')),K-1)
    def thing(d,m):
        if d<=3: L=lists[d,m]; t=L[int(rng.random()*len(L))]; parts(t); return t
        t=(d,m,int(rng.random()*min(math.exp(min(ln[d],600))*P[d][m],1e15)))
        if t in made: return t
        made[t]=None; a=pick(d,m); u=thing(d-1,a); v=thing(d-1,int(I[m][a])); made[t]=(u,v); return t
    thing(n,int(rng.choice(K,p=P[n]))); d={}
    for t,(a,b) in made.items(): d.setdefault((a,b) if str(a)<str(b) else (b,a),[]).append(t)
    def rings(L):
        par={}; r=0
        def f(x):
            while par.setdefault(x,x)!=x: par[x]=par[par[x]]; x=par[x]
            return x
        for e in L:
            a,b=f(e[0]),f(e[1])
            if a==b: r+=1
            else: par[a]=b
        return r
    one=[e for e,v in d.items() if len(v)==1]; M=len(made); return n,M,2*(len(d)-len(one))/M,rings(d)/M,rings(one)/M
if __name__=='__main__':
    with Pool(4) as P:
        few=(3,4,5,6,7,8,9,10,11,12,13,14,15,16,18,20,22,24,26,28,30,35,40,45,50,60,70,80,90,100)
        print('1. part of the made things behind a thing that have their twin there: (depth, part)')
        for nm,o in P.imap(share,[(a,few) for a in Q.STARTS[1:]]): print('  ',nm,[(n,round(x,3)) for n,x in o])
        L=sum([o for _,o in P.imap(share,[(Q.STARTS[1],tuple(range(a,a+100))) for a in range(20,820,100)])],[]); print('   two linked pairs, every depth from 20 to 819: largest',max((round(x,4),n) for n,x in L),'; below 1 in 100 at',sum(x<.01 for _,x in L),'of',len(L),'depths; above 1 in 10 at',[n for n,x in L if x>.1])
        g=lambda x:(1-math.exp(-x))**2/(1-math.exp(-x)+x); b=max((g(k/1000),k/1000) for k in range(1,20000)); print('2. largest value of u u / (u + x):',round(b[0],4),'at x =',b[1],'; at x = 0.01 and 100:',round(g(.01),4),round(g(100),4))
        print('3. by lot, two linked pairs: (depth, how many, made things behind one, part with their twin there, rings for each, rings with one twin on every link for each)'); J=[(n,1000*n+s) for n,N in ((5,60),(8,60),(10,40),(12,24),(14,12),(16,8),(18,4),(20,4)) for s in range(N)]; R={}
        for o in P.imap_unordered(lot,J): R.setdefault(o[0],[]).append(o[1:])
        for n in sorted(R): a=np.array(sorted(R[n])); print('  ',n,len(a),round(float(a[:,0].mean()),1),*[round(float(a[:,i].mean()),3) for i in (1,2,3)])
