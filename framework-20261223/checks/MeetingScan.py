"""Neither names nor waiting for strangers (CHAIN step 314). Needs LineScan.py beside it. Agent-written, Jan 1, 2027. No chance.
Renamings are the ways to rename the start things that keep every comparison. Things that a renaming carries into one another look alike: they make a stage and take their turn together. In its turn a thing meets the older things that are other to it. Which acts wait for which: see Meeting.lean. Every act waits only for acts it shares a maker with.
1. The renamings of each start; the line of the stages; that it holds all acts there are. 2. Old groups: things of one early round such that any two meanings have one of them other to both. 3. The certificate of step 294 for this line, exact between stages, bounded inside them. So every share goes to even at the end of the stages, and by keeps_pace, few_last and still_even at every later moment, whatever happens side by side.
And each old thing meets someone first again and again (the premise of none_is_left). 4. The rule in small, against an opponent. It may choose each next act among all that the rule allows, and pushes one meaning. Shown: how far the share of that meaning gets from what it is in the line at the same size. And at every act keeps_pace is looked at: of every thing two or more stages back all acts are done, but perhaps last ones. Beside it the same opponent when each thing only meets the others in the order of the line."""
import os, sys, math, itertools, numpy as np
from multiprocessing import Pool
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import LineScan as Q
def renamings(B,st):
    n=len(st); out=[]
    def go(f):
        k=len(f)
        if k==n: out.append(tuple(f)); return
        for y in range(n):
            if y not in f and all(B[st[k]][st[i]]==B[st[y]][st[f[i]]] for i in range(k)): go(f+[y])
    go([]); return out
def line(J,st,N0,mk=None):
    """the meanings in the order of the line; where stages begin; the frame; the renamings; the stage of each thing that has had its turn"""
    F=Q.frame(J,st); B=F[0]; G=renamings(B,st); g=len(G); n=len(st); span={0:()}
    for i,x in enumerate(st):
        if x not in span:
            for y,c in list(span.items()): span[y^x]=c+(i,)
    gm=np.zeros((g,256),dtype=np.uint8)
    for a,f in enumerate(G):
        for y,c in span.items():
            z=0
            for i in c: z^=st[f[i]]
            gm[a][y]=z
        assert all(gm[a][st[i]]==st[f[i]] for i in range(n))
    ix={f:i for i,f in enumerate(G)}; mul=np.array([[ix[tuple(h[q[i]] for i in range(n))] for q in G] for h in G]); Bi=np.zeros((256,256),dtype=bool); Bi[:len(B),:len(B)]=B==1
    s=np.zeros(int(N0*N0*.9)+6000*g+2000000,dtype=np.uint8); lim=N0+2*g; act=np.full((g,lim),-1,dtype=np.int64); order=[]
    for i in range(n):
        if i not in order: order+=sorted({f[i] for f in G})
    pos={x:k for k,x in enumerate(order)}; s[:n]=[st[i] for i in order]; N=n
    for a,f in enumerate(G):
        for i in range(n): act[a][pos[i]]=pos[f[i]]
    k=0; stages=[0]
    while k<N0:
        O=np.unique(act[:,k]); e=len(O); assert O[0]==k and O[-1]==k+e-1; stab=np.nonzero(act[:,k]==k)[0]; old=np.nonzero(Bi[s[k]][s[:k]])[0]; inn=[int(j) for j in O if j!=k and Bi[s[k]][s[j]]]
        if len(stab)>1: old=old[(act[stab][:,old]>=old[None]).all(0)]                # one of each set that the renamings that leave thing k alone carry into one another
        if len(stab)==1:
            for block,twice in ((old,2),(np.array(inn,dtype=np.int64),1)):
                if not len(block): continue
                col=np.repeat(gm[:,s[block]^s[k]],twice,axis=1); w=col.shape[1]; s[N:N+w*g]=col.T.reshape(-1)
                if N<lim:
                    c=min(w,-(-(lim-N)//g)); idx=N+np.arange(c)[None]*g+np.arange(g)[:,None]; ok=idx<lim
                    for h in range(g): act[h][idx[ok]]=idx[mul[h]][ok]
                    if mk is not None:
                        y=np.repeat(block,twice)[:c]; mk[0][idx[ok]]=np.broadcast_to(act[:,k][:,None],idx.shape)[ok]; mk[1][idx[ok]]=act[:,y][ok]
                N+=w*g
        else:
            done=set()
            for j in list(map(int,old))+inn:
                for x,y in ((k,j),(j,k)) if j<k else ((k,j),):
                    if (x,y) in done: continue
                    code=act[:,x]*(1<<32)+act[:,y]; u,first=np.unique(code,return_index=True); px=act[first,x]; py=act[first,y]; m=len(u); s[N:N+m]=s[px]^s[py]
                    if j>k: done|=set(zip(px.tolist(),py.tolist()))
                    if N<lim:
                        for h in range(g): z=N+np.searchsorted(u,act[h][px]*(1<<32)+act[h][py]); w=min(m,lim-N); act[h][N:N+w]=z[:w]
                        if mk is not None: mk[0][N:N+w]=px[:w]; mk[1][N:N+w]=py[:w]
                    N+=m
        k+=e; stages.append(k)
    return s[:N],stages,F,G
def near(s,n0,F,T0,g):
    """as LineScan.line, but turns are taken in groups of up to g. A prefix inside a stage is the count between stages and 2 made(l, C), l the group, C an older prefix: off by at most 2 (g / n) (lam/K + m) / S, m the largest off of any older prefix, weighed by its size"""
    B,X,K,ix,A,h,lam,T=F; M0=len(s); c=np.bincount(s[:n0],minlength=256)[X].astype(np.int64); assert T0+int(c@A.astype(np.int64)@c)==M0; early=np.cumsum(s[:n0][None]==np.array(X)[:,None],axis=1)/np.arange(1,n0+1); md=float((np.sqrt(((early-1/K)**2).sum(0))*np.arange(1,n0+1)).max()/n0); grid=[n0]
    while grid[-1]<M0: grid.append(min(M0,grid[-1]+max(1,grid[-1]//6000)))
    Cs=[c]
    for a,b in zip(grid,grid[1:]): c=c+np.bincount(s[a:b],minlength=256)[X]; Cs.append(c)
    G=np.array(grid,dtype=float); p=np.array(Cs).T/G; r2=math.sqrt(2); u=r2*np.append(np.diff(G),0)/G; size=G.copy(); En=Q.enough(K,h,lam); out=[]; before=md; smin=float(size.min())
    for j in range(14):
        d=np.sqrt(((p-1/K)**2).sum(0)); W=float((d+u).max()); out.append(round(W,4))
        if En and W*(1+1e-9)+En[3]*g/size.min()<=En[0]: return j,out
        m=max(before,W); H=np.array([2*(p[x]*p[y]).sum(0) for x,y in T]); S=H.sum(0); q=H/S; sg=A@p; sb=sg-sg.mean(0); row=(A@np.abs(p-1/K)).max(0); dF=(2*(lam/K+row)+math.sqrt(h)*u)*u; dS=(2*np.sqrt((sb*sb).sum(0))+lam*u)*u; Sl=S-dS
        if (Sl<=0).any(): return None,out
        u=((dF+np.sqrt((q*q).sum(0))*dS)/Sl+2*g/size*(lam/K+m)/Sl+r2*(4*g*g+T0)/(Sl*size*size))*(1+1e-9)+1e-13; size=np.minimum(Sl*size*size,1e150); p=q; new=float(size.min()); before=max(W,before*smin/new); smin=new       # older windows weigh less by their size
    return None,out
def one(a):
    nm,J,st,_=a; s,sg,F,G=line(J,st,12000); B,X,K,ix,A,h,lam,T=F; n=sg[-1]; g=int(np.diff(sg).max()); c=np.bincount(s[:n],minlength=256)[X]; allof=len(st)+int(c@A.astype(np.int64)@c)==len(s); rounds=[len(st)]; pl=[]
    while len(pl)<5 and rounds[-1]<n: c=np.bincount(s[:rounds[-1]],minlength=256)[X]; rounds.append(len(st)+int(c@A.astype(np.int64)@c))
    for r in range(len(rounds)-1):
        R=sorted({ix[x] for x in s[rounds[r]:min(rounds[r+1],len(s))].tolist()}); pl.append((r+1,rounds[r+1]-rounds[r],bool((A[:,R]@A[:,R].T>0).all())))
    j,out=near(s,n,F,len(st),g); return nm,': renamings',len(G),', largest stage',g,', turns',n,', things',len(s),', all acts there are',allof,'; (round, its things, can any two meet there):',pl,'; furthest from even, pass by pass:',out,'; near enough in pass',j
def small(a):
    """the rule act by act. Things take their turn from stage k0 on, when both old groups are there; what was before is done. kind 0: the rule of Meeting.lean. kind 1: each thing meets the others in the order of the line, and nothing else waits. An act makes both things, [n, p] and [p, n]"""
    nm,J,st,turns,kind,how=a; mk=[np.full(turns+2000,-1,dtype=np.int64) for _ in range(2)]; s,sg,F,G=line(J,st,turns,mk); B,X,K,ix,A,h,lam,T=F; g=int(np.diff(sg).max()); n1=sg[-1]; stage=np.zeros(n1,dtype=int)
    for q,(x,y) in enumerate(zip(sg,sg[1:])): stage[x:y]=q
    m_=[int(x) for x in s[:n1]]; oth=[[B[x][y]==1 for y in range(256) if y<len(B)] for x in range(len(B))]; full=lambda R:bool((A[:,R]@A[:,R].T>0).all()); R=[]; q=sg.index(next(x for x in sg if x>=len(st)))
    while len(R)<2:                                         # two old groups, each whole stages, each so that any two meanings meet in it
        b=q
        while not full(sorted({ix[m_[i]] for i in range(sg[b],sg[q])})) : q+=1
        R.append(set(range(sg[b],sg[q])))
    k0=q; lo=sg[k0]; part={n:[p for p in range(n) if oth[m_[n]][m_[p]]] for n in range(lo,n1)}; inn={n:[p for p in range(sg[stage[n]],sg[stage[n]+1]) if p>n and oth[m_[n]][m_[p]]] for n in range(lo,n1)}
    for n in range(lo,n1): part[n]+=[]                      # acts inside a stage are listed once, with the later thing
    mine=lambda n,x:m_[n]^m_[x]; by={p:[] for p in range(n1)}
    for n in range(lo,n1):
        for p in part[n]: by[p].append(n)
    made=[int((s[:lo][None]==0).sum())]; have=np.bincount(s[:lo],minlength=256).astype(int)
    c=have.copy(); c=np.array([1 if x in st else 0 for x in range(256)]); cX=np.array([(m_[:lo]).count(x) for x in X]); M=A.astype(int); pre=np.array([2*sum(cX[u]*cX[v] for u,v in zip(*T[i])) for i in range(K)])+np.array([1 if x in st else 0 for x in X]); cnt={x:int(pre[i]) for i,x in enumerate(X)}; tot=sum(cnt.values())
    maker={}                                                # which act makes thing i, if that act is still to come
    for i in range(lo,n1):
        x,y=int(mk[0][i]),int(mk[1][i]); 
        if x>=0 and max(x,y)>=lo: maker.setdefault((max(x,y),min(x,y)),[]).append(i)
    there=[True]*n1
    for v in maker.values():
        for i in v: there[i]=False
    prev=[set() for _ in range(len(sg))]
    for n in range(lo,n1):
        for p in part[n]:
            if p in R[0] or p in R[1]: prev[stage[n]].add(p)
    sort={}; left=[[0,0] for _ in range(n1)]
    for n in range(lo,n1):
        for p in part[n]:
            z=0
            if kind==0: z=1 if p in R[stage[n]%2] and p in prev[stage[n]-1] and stage[n]>k0 else 2 if p in R[(stage[n]+1)%2] else 0
            sort[n,p]=z; left[n][0]+=z==1; left[n][1]+=z!=2
    done=set(); absent=set(); state={}; free={x:[] for x in X}; cur={p:0 for p in range(n1)}; nextp={n:0 for n in range(lo,n1)}
    def ok(n,p):
        if (n,p) in state or not there[n] or not there[p]: return False
        if kind==1: return part[n][nextp[n]]==p and by[p][cur[p]]==n and (p<lo or nextp[p]>=len(part[p]))
        z=sort[n,p]
        if z==1:
            if stage[by[p][cur[p]]]<stage[n] and not there[by[p][cur[p]]]: absent.add((n,p))
            return stage[by[p][cur[p]]]>=stage[n]
        return left[n][1]==0 if z==2 else left[n][0]==0
    def offer(n,p):
        if ok(n,p): state[n,p]=1; free[mine(n,p)].append((n,p))
    def wake(n):
        if kind==1:
            if nextp[n]<len(part[n]): offer(n,part[n][nextp[n]])
            return
        for p in part[n]: offer(n,p)
    for n in range(lo,n1): wake(n)
    target=how; worst=[]; mark=[30000,100000,300000]; peak=0.; steps=0; total=sum(len(x) for x in part.values()); inline=np.cumsum(s==target); behind=k0; notlast=[0]*(len(sg)+1); pace=True
    for n in range(lo,n1): notlast[stage[n]]+=left[n][1]
    while True:
        if free[target]: n,p=free[target].pop()
        else:
            o=[x for x in X if free[x]]
            if not o: break
            n,p=max((free[x][-1] for x in o),key=lambda v:(v[0],-v[1])) if kind==0 else min((free[x][-1] for x in o),key=lambda v:(v[1],v[0])); x=mine(n,p); free[x].remove((n,p))
        x=mine(n,p); cnt[x]+=2; tot+=2; done.add((n,p)); steps+=1; before=cur[p]
        if kind==0:
            z=sort[n,p]; left[n][0]-=z==1; left[n][1]-=z!=2; notlast[stage[n]]-=z!=2
            while notlast[behind]==0 and behind<len(sg)-1: behind+=1
            pace&=bool(stage[n]<=behind+1)                   # the earliest stage that is not done but for last ones
            while cur[p]<len(by[p]) and (by[p][cur[p]],p) in done: cur[p]+=1
            if cur[p]!=before and cur[p]<len(by[p]):
                q=stage[by[p][cur[p]]]; i=cur[p]
                while i<len(by[p]) and stage[by[p][i]]==q: offer(by[p][i],p); i+=1
            if (z==1 and left[n][0]==0) or (z!=2 and left[n][1]==0): wake(n)
        else:
            nextp[n]+=1; cur[p]+=1; wake(n)
            if cur[p]<len(by[p]): offer(by[p][cur[p]],p)
            if nextp[n]>=len(part[n]) and by[n]: offer(by[n][0],n)
        for i in maker.get((n,p),()):
            there[i]=True; wake(i)
            if cur[i]<len(by[i]): offer(by[i][cur[i]],i)
        peak=max(peak,abs(cnt[target]-int(inline[min(tot,len(inline))-1]))/tot)
        if mark and tot>=mark[0]: worst.append((mark.pop(0),round(peak*K,3))); peak=0.
    return nm,('the rule with meeting places' if kind==0 else 'each in the order of the line, nothing else waits'),': groups of',[len(x) for x in R],', turns',n1-lo,', acts done',steps,'of',total,', pushed meaning',target,'; furthest from its share in the line, times K, up to a size of',worst,', after that',round(peak*K,3),*((', keeps pace at every act:',pace,', first acts that found an earlier one still to come with a thing not there yet:',len(absent),'of',sum(z==1 for z in sort.values())) if kind==0 else ())
def again(a):
    """does every old thing meet someone first again and again? A fact about the line, not about a run. In its turn a thing w makes, with each older partner j in order, [w, j] and [j, w], two stages that mean the same; then it goes on to the next partner j'. So let p be other to w + j and to w + j', j and j' next to each other in the list of w's partners. Then p stands next to itself over two stages both ways, and the later one is of each of the two sorts once. That list begins the same for all things of one meaning, and every meaning comes again without end. So for each p one such meaning w is enough"""
    nm,J,st,_=a; s,sg,F,G=line(J,st,400); B,X=F[0],F[1]; h=s[:400].astype(int).tolist(); bad=[]
    for p in X:
        ok=False
        for w in X:
            l=[j for j in h[:200] if B[w][j]]
            if any(B[p][w^x] and B[p][w^y] for x,y in zip(l,l[1:])): ok=True; break
        if not ok: bad.append(p)
    return nm,': meanings that meet someone first again and again, for either group:',len(X)-len(bad),'of',len(X)
if __name__=='__main__':
    print('1 to 3.')
    with Pool(3) as P:
        for o in P.imap(one,Q.STARTS[1:]): print('  ',*o,flush=True)
    for a in Q.STARTS[1:]: print('  ',*again(a))
    print('4. an opponent that pushes one meaning (one of each set that the renamings carry into one another)')
    jobs=[Q.STARTS[1][:3]+(n,k,m) for n in (1000,) for k in (0,1) for m in (1,2,3,5,6,7,10,11,15)]
    with Pool(3) as P:
        for o in P.imap(small,jobs): print('  ',*o,flush=True)
