"""What a thing has behind it (CHAIN step 318). Needs LineScan.py beside it. Agent-written, Jan 1, 2027.
What a thing has behind it: its parts, itself counted, each thing once. No order, no clock. The share of a meaning among them is a fact about the thing.
1. All things of rounds 1 to 3, in full. 2. Counted by depth: the average number of parts of each depth and meaning, worked out exactly but for one step: both makers are taken from the round just before, and the part of the things for which that is not so dies out doubly fast. The single pair as well (a question of the framework session). 3. Counted by depth, single things picked by lot (fixed seed): how far the worst share is from even. 4. Counted by size (how many start things went in, with repeats): the shares of the meanings at a size, exactly; the sign of the square. 5. Counted by size: what a thing of size s has behind it on average, worked out from how many things there are of each size and what each can go into; and where that goes. 6. The same seen on single things picked by lot. The lot is only used to look at single things; nothing in the results rests on it."""
import os, sys, math, numpy as np
from multiprocessing import Pool
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import LineScan as Q
def setup(a):
    nm,J,st,_=a; B,X,K,ix,A,h,lam,T=Q.frame(J,st); return nm,J,st,B,X,K,ix,A,T,np.array([[ix.get(x^m,0) for m in X] for x in X]),np.array([1. if x in st else 0. for x in X])
def depths(start,T,jm=30):
    al=start.copy(); new=start.copy(); L=0.; P=[new/new.sum()]; ln=[math.log(new.sum())]; f=lambda v:np.array([2*(v[x]*v[y]).sum() for x,y in T])
    for k in range(1,jm+1): old=al-new; nw=f(al)-f(old); P.append(nw/nw.sum()); ln.append(math.log(nw.sum())+2*L); al=nw+(al*math.exp(-L) if L<300 else 0); new=nw; z=al.sum(); al=al/z; new=new/z; L=2*L+math.log(z)
    return P,ln
def split(q,A,I,K):
    w=np.array([[q[a]*q[I[y][a]]*A[y][a] for a in range(K)] for y in range(K)]); s=w.sum(1,keepdims=True); return np.where(s>0,w/np.where(s>0,s,1),0)
def mean_past(a,ns,full=True):
    """a thing of depth n has 2^i places i steps down. What stands there has depth n - i; its meaning is found from above, place by place (a deep part is not a typical thing of its depth, for it also had to go into something). There are N things of that depth and meaning, and each counts once: of N things, v places hold about N (1 - exp(-v / N)) different ones. With full, the small depths are also worked out without that formula, and the two are compared"""
    nm,J,st,B,X,K,ix,A,T,I,start=setup(a); P,ln=depths(start,T,40); out=[]; worst=0.; J0=max(j for j in range(20) if ln[j]<600); hit=[None]*(J0+1); ex={}; W={k:split(P[k],A,I,K) for k in range(41)}
    if full:
        for k in range(1,max(ns)+1):
            w=W[min(k-1,40)]
            for j in range(min(k-1,J0)+1):
                H=np.diag([math.exp(-ln[j])/P[j][m] if P[j][m]>0 else 0. for m in range(K)]) if k-1==j else hit[j]; hit[j]=np.array([(w[y][:,None]*(H+H[I[y]]-H*H[I[y]])).sum(0) for y in range(K)])
            if k in ns: ex[k]=[math.exp(ln[j])*P[j]*(P[min(k,40)][:,None]*hit[j]).sum(0) for j in range(min(k-1,J0)+1)]
    for n in ns:
        r=P[min(n,40)].copy(); t=np.zeros(K); l2=math.log(2); base=(n-1)*l2; t+=math.exp(-base)*r if base<700 else 0; lev=[]
        for i in range(1,n+1):
            r=r@W[min(n-i,40)]; d=n-i
            if i>3000 and d>60: continue                     # far down the meanings have settled, and these parts are too few or all alike in share
            v=np.log(np.maximum(r,1e-300))+i*l2; c=np.log(np.maximum(P[min(d,40)],1e-300))+(ln[d] if d<=40 else 1e300); x=np.exp(np.minimum(v-c,50.)); q=np.where(v-c<-30,np.exp(np.maximum(v-base,-745.)),np.exp(np.clip(c-base,-745.,700.))*(1-np.exp(-x))); q=np.where(r>0,q,0.); q=np.where(P[min(d,40)]>0,q,0.)
            if full and n in ex and d<len(ex[n]) and base<600: e=ex[n][d]*math.exp(-base); q,worst=e,max(worst,float(np.abs(e-q).sum()))
            t+=q
        out.append((n,round(float(t.min()/t.sum()*K),3),round(float(t.max()/t.sum()*K),3)))
    return nm,out,'; formula against the full count, largest difference as a part of 2^(n-1):',round(worst,4)
def first_rounds():
    nm,J,st,B,X,K,ix,A,T,I,start=setup(Q.STARTS[1]); m=list(st); dp=[0]*5; past=[frozenset([i]) for i in range(5)]; res=[]
    for r in range(1,4):
        n=len(m); new=[(u,v) for u in range(n) for v in range(n) if max(dp[u],dp[v])==r-1 and B[m[u]][m[v]]]
        for u,v in new: m.append(int(m[u]^m[v])); dp.append(r); past.append(past[u]|past[v]|{len(m)-1})
        ends=[frozenset(i for i,d in enumerate(dp) if d<=k) for k in range(r+1)]; res.append((r,len(new),min(len(past[i]) for i in range(n,len(m))),max(len(past[i]) for i in range(n,len(m))),sum(1 for i in range(n,len(m)) if past[i]-{i} in ends)))
    return res,m,dp,past
def lot_depth(n,count,base):
    """things of depth n, both makers always from the round before; from depth 3 down the true things"""
    nm,J,st,B,X,K,ix,A,T,I,start=setup(Q.STARTS[1]); P,ln=depths(start,T); _,m,dp,past=base; rng=np.random.default_rng(318+n); real=[[i for i in range(len(m)) if dp[i]==3 and ix[m[i]]==x] for x in range(K)]; worst=[]
    for _ in range(count):
        lev=[np.array([rng.choice(K,p=P[min(n,30)])])]
        for k in range(n-1,2,-1):
            w=split(P[min(k,30)],A,I,K); c=np.cumsum(w,1); y=lev[-1]; a=(rng.random(len(y))[:,None]>c[y]).sum(1); a=np.minimum(a,K-1); b=I[y,a]; lev.append(np.stack([a,b],1).reshape(-1))
        ids=np.array([real[x][rng.integers(len(real[x]))] for x in lev[-1]]); cnt=np.zeros(K); low=set()
        for i in np.unique(ids): low|=past[i]
        for i in low: cnt[ix[m[i]]]+=1
        for y in reversed(lev[:-1]): pair=ids.reshape(-1,2); u,inv=np.unique(pair[:,0]*(1<<31)+pair[:,1],return_inverse=True); seen=np.zeros(len(u),dtype=int); seen[inv]=y; cnt+=np.bincount(seen,minlength=K); ids=inv
        worst.append(float(np.abs(cnt/cnt.sum()*K-1).max()))
    worst.sort(); return n,count,round(worst[len(worst)//2],3),round(worst[-1],3)
def sizes(a,smax):
    nm,J,st,B,X,K,ix,A,T,I,start=setup(a); W=np.zeros((smax+1,K)); rho=.1; W[1]=start*rho; pr=[(x,y) for x,y in T]; g=None
    for it in range(2):                                     # the second time with the growth found, so that the numbers stay in range
        W[:]=0; W[1]=start*rho
        for s in range(2,(200 if it==0 else smax)+1):
            M=W[1:s].T@W[s-1:0:-1]; W[s]=[2*M[x,y].sum() for x,y in pr]
        if it==0: rho*=math.sqrt(W[198].sum()/W[200].sum())*(198/200)**.75       # over two sizes, for odd and even differ; the numbers also fall off as s^(-3/2)
    return W,rho,K,X,ix,I,A
def behind_by_size(a,at):
    """W[k] is the number of things of size k by meaning, growth taken out. u: what a thing of each meaning can go into, the first vector of the table of how the numbers feed one another; its number must be 1. A part of size k and meaning m then occurs about c W[k][m] u[m] times in a thing of size s; each thing counts once"""
    W,rho,K,X,ix,I,A=sizes(a,1200); y=W.sum(0)
    for p in (1199,1200): y=y+W[p]*p**1.5/math.sqrt(p+1)     # the tail of the sum, odd and even apart
    M=np.array([[2*y[I[v][m]]*A[v][m] for m in range(K)] for v in range(K)]); ev,V=np.linalg.eig(M.T); i=int(np.argmax(ev.real)); u=np.abs(V[:,i].real); sh=lambda v:np.round(v/v.sum()*K,2).tolist(); out=[]; end=(W[1199]+W[1200])*u
    for s in at:
        c=s/sum((W[k]*u).sum() for k in range(1,1201)); t=np.zeros(K)
        for k in range(1,1201): n=W[k]/rho**k if k<250 else np.where(W[k]>0,1e250,0.); e=c*W[k]*u; t+=n*(1-np.exp(-e/np.where(n>0,n,1)))
        out.append(('%.0e'%s,sh(t)))
    return a[0],': the number that must be 1:',round(float(ev[i].real),4),'; share times',K,'for',X if K<20 else 'the lowest and the highest meaning',out if K<20 else [(q,min(v),max(v)) for q,v in out],'; where it goes:',sh(end) if K<20 else (min(sh(end)),max(sh(end))),'; most over least',round(float((end/end.sum()).max()/(end/end.sum()).min()),2)
def lot_size(a):
    s,count,smax=a; W,rho,K,X,ix,I,A=sizes(Q.STARTS[1],smax); rng=np.random.default_rng(s); res=[]
    for _ in range(count):
        ids={}; cnt=np.zeros(K); stack=[(s,int(rng.choice(K,p=W[s]/W[s].sum())),0)]; val=[]
        while stack:
            n,y,done=stack.pop()
            if done: b=val.pop(); c=val.pop(); key=(c,b)
            elif n==1: key=(-1,y)
            else:
                V=W[1:n]*W[n-1:0:-1][:,I[y]]*A[y]; f=V.reshape(-1); q=min(int(np.searchsorted(np.cumsum(f),rng.random()*f.sum())),len(f)-1); k,x=divmod(q,K); stack.append((n,y,1)); stack.append((n-k-1,int(I[y][x]),0)); stack.append((k+1,x,0)); continue
            if key not in ids: ids[key]=len(ids); cnt[y]+=1
            val.append(ids[key])
        res.append(cnt/cnt.sum()*K)
    r=np.array(res); return s,count,np.round(r.mean(0),2).tolist(),round(float(np.abs(r-1).max(1).min()),3)
if __name__=='__main__':
    base=first_rounds(); print('1. two linked pairs: (round, things, fewest and most things behind one, how many have a whole number of rounds behind them)',base[0])
    print('2. by depth: (depth, lowest and highest share times the number of meanings)')
    for a in Q.STARTS[1:]: print('  ',*mean_past(a,(5,10,20,50,100,200)))
    print('  ',*mean_past(Q.STARTS[0],(5,10,20,50,100,200))); o=mean_past(Q.STARTS[0],tuple(range(60,800)),False)[1]; off=[x[0] for x in o if x[2]>1.02]; sp=[]
    for n in off: sp=sp[:-1]+[(sp[-1][0],n)] if sp and sp[-1][1]==n-1 else sp+[(n,n)]
    print('   one pair, every depth from 60 to 799: lowest and highest share times 3',min(x[1] for x in o),max(x[2] for x in o),'; within 2 parts in 100 of even at',len(o)-len(off),'of',len(o),'depths; the spells where it is not:',sp)
    with Pool(4) as P:
        print('3. by depth, two linked pairs, single things: (depth, how many, worst share off even times 15: the middle one, the worst one)'); print('  ',P.starmap(lot_depth,[(n,60,base) for n in (6,8,10,12,14,16)]))
        print('4. by size: growth, and the shares times the number of meanings')
        for a in Q.STARTS[1:3]:
            W,rho,K,X,ix,I,A=sizes(a,401); t=W.sum(1); print('  ',a[0],': things of size s grow by',round(1/rho,4),'; meanings that occur at even sizes',sum(W[400]>0),', at odd sizes',sum(W[401]>0),', at both',sum((W[400]>0)&(W[401]>0)),'; size 400: highest over lowest that occurs',round(float(W[400].max()/W[400][W[400]>0].min()),3),', size 401:',round(float(W[401].max()/W[401][W[401]>0].min()),3))
        print('5. by size: what a thing of size s has behind it on average')
        for a in Q.STARTS[1:4]: print('  ',*behind_by_size(a,(1e3,3e3,1e6,1e12,1e24)))
        print('6. by size, single things of two linked pairs: (size, how many, mean share times 15 for each meaning, how far the best of them is from even)')
        for o in P.imap(lot_size,[(300,24,300),(1000,16,1000),(3000,8,3000)]): print('  ',o)
