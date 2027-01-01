"""Counts that can be read off a thing, and what each makes of the past (CHAIN step 322). Needs LineScan.py and BehindScan.py beside it. Agent-written, Jan 1, 2027.
1. The family max + a min + 1, from depth (a = 0) to size (max + min): shares of the meanings among the things of one count, worked out in full (two linked pairs; parts rounded down to whole numbers), and, apart from that, the shares in the past of such a thing on average: the places are followed from above, and of N things v places hold about N (1 - exp(-v / N)) different ones. 2. Things by the number of acts that went into them, each act once: all things up to 5 acts. 3. Which shares let a thread grow fastest: each act joins what was made last with an earlier thing, so the number of ways is twice the number of earlier things that are other to it. The largest part of them that stays so for ever, looked for from 200 beginnings. 4. Long threads themselves, followed by many followers that are redrawn in proportion to their number of ways (fixed seeds): which meanings are behind them, and whether these are one pair with its shadows (Counts.lean, one_pair). 5. Twins and rings in the pasts of things counted by depth (a question of the framework session, after run 82): twins are [p, q] and [q, p]; a ring is three or more things joined round, each to the next; the number of independent rings is links less points plus pieces. All things of rounds 1 to 3, and single things by lot (fixed seed; things up to depth 3 are the listed ones, both makers from the round before)."""
import os, sys, math, itertools, numpy as np
from collections import Counter
from multiprocessing import Pool
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import LineScan as Q, BehindScan as H
def classes(F,top,start,T,K):
    """logs of the numbers of things by count and meaning; F is the count of [u, v] from those of u and v"""
    L=np.full((top+1,K),-np.inf); L[1]=np.where(start>0,0.,-np.inf); prs=[[] for _ in range(top+1)]
    for i in range(1,top+1):
        for j in range(1,top+1):
            n=F(i,j)
            if n<=top: prs[n].append((i,j))
    for n in range(2,top+1):
        if not prs[n]: continue
        a=np.array(prs[n]); M=L[a[:,0]].max(1)+L[a[:,1]].max(1); ok=np.isfinite(M)
        if not ok.any(): continue
        a=a[ok]; big=M[ok].max(); acc=np.zeros(K)
        for m in range(K): x,y=T[m]; z=np.concatenate([L[a[:,0]][:,x]+L[a[:,1]][:,y],L[a[:,0]][:,y]+L[a[:,1]][:,x]],1)-big; acc[m]=np.exp(np.clip(z,-700,50)).sum()
        L[n]=np.where(acc>0,np.log(np.maximum(acc,1e-300))+big,-np.inf)
    return L,prs
def past(L,prs,n,A,I,K):
    top=np.exp(L[n]-L[n].max()); v=np.zeros((n+1,K)); v[n]=top/top.sum()
    for c in range(n,1,-1):
        if v[c].sum()<1e-12 or not prs[c]: continue
        a=np.array(prs[c]); Li=L[a[:,0]]; Lj=L[a[:,1]]
        for m in range(K):
            if v[c][m]<1e-12: continue
            z=np.where(A[m]>0,Li+Lj[:,I[m]],-np.inf)-L[c][m]; w=v[c][m]*np.where(np.isfinite(z),np.exp(np.clip(z,-700,1)),0.); np.add.at(v,a[:,0],w)
            for q in range(K):
                if A[m][q]: np.add.at(v[:,I[m][q]],a[:,1],w[:,q])
    t=np.zeros(K)
    for c in range(1,n+1):
        for m in range(K):
            if np.isfinite(L[c][m]) and v[c][m]>0: N,x=L[c][m],v[c][m]; t[m]+=x if N>30+math.log(x) else math.exp(N)*(1-math.exp(-x/math.exp(N)))
    return t/t.sum()*K
FAM=(('depth, max + 1',lambda i,j:max(i,j)+1,30,(8,12,20,30)),('max + min/4 + 1',lambda i,j:max(i,j)+min(i,j)//4+1,320,(20,40,80,160,240,320)),('max + min/2 + 1',lambda i,j:max(i,j)+min(i,j)//2+1,320,(20,40,80,160,240,320)),('max + 3 min/4 + 1',lambda i,j:max(i,j)+3*min(i,j)//4+1,320,(20,40,80,160,240,320)),('size, max + min',lambda i,j:i+j,320,(20,40,80,160,240,320)))
def family(k):
    nm,J,st,B,X,K,ix,A,T,I,start=H.setup(Q.STARTS[1]); name,F,top,ns=FAM[k]; L,prs=classes(F,top,start,T,K); o=[]; h=[]
    for n in ns: p=np.exp(L[n]-L[n].max()); p/=p.sum(); o.append((n,round(float(p.min()*K),3),round(float(p.max()*K),3))); t=past(L,prs,n,A,I,K); h.append((n,round(float(t.min()),3),round(float(t.max()),3)))
    return name,': among the things (count, lowest and highest share times 15)',o,'; in the past of one of them',h,'; log of the number for each unit of count at the last two',[round(float(L[n].max()/n),3) for n in ns[-2:]]
def by_acts():
    nm,J,st,B,X,K,ix,A,T,I,start=H.setup(Q.STARTS[1]); mean=list(st); past=[frozenset() for _ in st]; by=[[0,1,2,3,4]]; out=[]
    for n in range(1,6):
        new=[(u,v) for a in range(n) for b in range(n) if max(a,b)==n-1 or a+b>=n-1 for u in by[a] for v in by[b] if B[mean[u]][mean[v]] and len(past[u]|past[v])==n-1]; base=len(mean)
        for u,v in new: mean.append(int(mean[u]^mean[v])); past.append(past[u]|past[v]|{len(mean)-1})
        by.append(list(range(base,len(mean)))); out.append((n,len(new),dict(sorted(Counter(len({mean[j] for j in past[i]}) for i in by[n]).items()))))
    return out
def best(a):
    nm,J,st,B,X,K,ix,A,T,I,start=H.setup(a); rng=np.random.default_rng(322); o=[]; ph=lambda x:float((A*np.outer(x,x)*x[I]**2).sum())
    for r in range(200):
        x=np.abs(rng.normal(size=K)); x/=np.linalg.norm(x)
        for it in range(6000):
            M=A*x[I]**2; C=(A*x[None,:]*x[I]).sum(1); y=np.maximum(x+.3*(2*M@x+2*x*C),0); y/=np.linalg.norm(y)
            if np.abs(y-x).max()<1e-11: break
            x=y
        o.append((round(ph(x),4),int((x>1e-3).sum())))
    return nm,': (part, number of meanings in use): how often',sorted(Counter(o).items(),reverse=True)[:5],'; if all are used alike',round(float(A.sum()/K/K),4)
def near(S,X,B):
    """is this set of meanings one pair with its shadows? three classes that are silent inside and other across, closed"""
    S=sorted(S); x=S[0]; y=next((v for v in S if B[x][v]),None)
    if y is None: return False
    c=[[v for v in S if (B[x][v],B[y][v])==q] for q in ((0,1),(1,0),(1,1))]; return sum(map(len,c))==len(S) and len(set(map(len,c)))==1 and all(not B[a][b] for k in c for a in k for b in k) and all(B[a][b] and a^b in S for i in range(3) for j in range(3) if i!=j for a in c[i] for b in c[j])
def follow(a):
    (arg,N,marks,seed)=a; nm,J,st,B,X,K,ix,A,T,I,start=H.setup(arg); rng=np.random.default_rng(seed); out=[]; prs=[(p,q) for p in range(K) for q in range(K) if A[p][q] and start[p] and start[q]]; z=rng.integers(len(prs),size=N); last=np.array([I[prs[q][0]][prs[q][1]] for q in z]); made=np.zeros((N,K),dtype=np.float32); made[np.arange(N),last]+=1; c=made+start.astype(np.float32)
    for n in range(2,max(marks)+1):
        pool=c*A[last]; w=pool.sum(1).astype(float); g=w.mean(); idx=rng.choice(N,size=N,p=w/w.sum()); c=c[idx]; made=made[idx]; last=last[idx]; cs=np.cumsum(pool[idx],1); q=np.minimum((rng.random(N)[:,None]*cs[:,-1:]>=cs).sum(1),K-1); last=I[last,q]; c[np.arange(N),last]+=1; made[np.arange(N),last]+=1
        if n in marks:
            sh=made/made.sum(1,keepdims=True); o=np.argsort(-sh,1); srt=np.take_along_axis(sh,o,1); k=(np.cumsum(srt,1)<.95).sum(1)+1; ok=sum(near({X[j] for j in o[i][:k[i]]},X,B) for i in range(0,N,10))/len(range(0,N,10)); out.append((n,round(float(g/n),3),int(np.median(k)),round(ok,3)))
    return nm,': seed',seed,'; (acts, ways for each act as a part, how many meanings hold 95 of 100 (the middle thread), part of the threads for which these are one pair with its shadows)',out
def look(mk):
    """mk: thing -> its two makers (made things of one past). twins held both, links, independent rings, rings left if only links with one twin count"""
    d={}
    for t,(a,b) in mk.items(): d.setdefault(frozenset((a,b)),[]).append(t)
    def rings(L):
        par={}
        def f(x):
            while par.setdefault(x,x)!=x: par[x]=par[par[x]]; x=par[x]
            return x
        r=0
        for e in L:
            a,b=map(f,tuple(e))
            if a==b: r+=1
            else: par[a]=b
        return r
    one=[e for e,v in d.items() if len(v)==1]; return len(mk),2*(len(d)-len(one)),rings(d),rings(one)
def twins_and_rings():
    nm,J,st,B,X,K,ix,A,T,I,start=H.setup(Q.STARTS[1]); mean=list(st); mk=[None]*5; ends=[0,5]; out=[]
    for r in range(1,4):
        n=len(mean); o=ends[-2]
        for i in range(n):
            for j in range(n):
                if (i>=o or j>=o) and B[mean[i]][mean[j]]: mean.append(int(mean[i]^mean[j])); mk.append((i,j))
        ends.append(len(mean))
    def parts(t):
        s={}; q=[t]
        while q:
            u=q.pop()
            if mk[u] is not None and u not in s: s[u]=mk[u]; q+=mk[u]
        return s
    for r in range(1,4): L=[look(parts(t)) for t in range(ends[r],ends[r+1])]; out.append((r,len(L),sum(x[1]>0 for x in L),sum(x[2]>0 for x in L)))
    P,ln=H.depths(start,T,40); rng=np.random.default_rng(323); lists={(d,m):[t for t in range(ends[d],ends[d+1]) if ix[mean[t]]==m] for d in range(4) for m in range(K)}; lots=[]
    def thing(d,m,made):
        if d<=3: t=lists[(d,m)][rng.integers(len(lists[(d,m)]))]; made.update(parts(t)); return t
        t=(d,m,int(rng.random()*min(math.exp(min(ln[d],600))*P[d][m],1e15)))
        if t in made: return t
        made[t]=None; w=np.array([P[d-1][a]*P[d-1][I[m][a]] if A[m][a] else 0. for a in range(K)]); a=rng.choice(K,p=w/w.sum()); u=thing(d-1,a,made); v=thing(d-1,I[m][a],made); made[t]=(u,v); return t
    for n,N in ((4,40),(6,40),(8,40),(10,40),(12,12),(14,8)):
        L=[]
        for _ in range(N): made={}; thing(n,rng.choice(K,p=P[n]),made); L.append(look(made))
        a=np.array(L,float); lots.append((n,N,round(float(a[:,0].mean()),1),round(float((a[:,1]/a[:,0]).mean()),3),round(float((a[:,2]/a[:,0]).mean()),3),round(float((a[:,3]/a[:,0]).mean()),3),int((a[:,3]>0).sum())))
    return '(round, things, with both twins of something behind it, with a ring)',out,'; by lot: (depth, how many, made things behind one, part of these with their twin there, rings for each, rings with one twin on every link for each, how many things have such a ring)',lots
if __name__=='__main__':
    with Pool(4) as P:
        print('1. from depth to size')
        for o in P.imap(family,range(5)): print('  ',*o)
        print('2. by acts: (acts, things, how many different meanings were made on the way: how many things)',by_acts())
        print('3. the largest part of earlier things that a thread can keep other to its last one')
        for o in P.imap(best,Q.STARTS[1:3]): print('  ',*o)
        print('4. long threads')
        for o in P.imap(follow,[(Q.STARTS[1],8000,(30,100,300,1000,2000),s) for s in (1,2)]+[(s,4000,(30,100,300,1000,2000),7) for s in Q.STARTS[2:]]): print('  ',*o)
        print('5. twins and rings in pasts by depth, two linked pairs',*P.apply(twins_and_rings))
