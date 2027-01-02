"""Places in a past, and room in the start (CHAIN step 346; after Ellis's run 85 and a question of the framework session). Needs LineScan.py and BehindScan.py beside it. Agent-written, Jan 1, 2027.
1. Two linked pairs. Links of depth 4 between the 3,568 things of depth 3, in the past of single things by lot. "Round a link" is taken as joined to both ends by an act in this past, and not as other to both ends. Rings of four with one twin on every link, the sum of their signs, and how alike the sums are for two links whose ends have the same two meanings. And the part of all pairs of places that are within two steps of joining.
2. A start with room: points on a closed net of side s in three directions, one start thing for each link. A thing is [u, v] with u from a to b and v from b to c, a not c; it means its two ends (run 85, two_ends). Things of depth n are drawn evenly: numbers by depth and ends from the exact recursion, both makers of the depth just before. How often does one thing use each start link that it uses at all? All seeds fixed."""
import os, sys, math, numpy as np
from multiprocessing import Pool
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import LineScan as Q, BehindScan as H
nm,J,st,B,X,K,ix,A,T,I,start=H.setup(Q.STARTS[1]); mean=list(st); mk=[None]*5; size=[1]*5; ends=[0,5]
for r in range(1,4):
    k=len(mean); o=ends[-2]
    for i in range(k):
        for j in range(k):
            if (i>=o or j>=o) and B[mean[i]][mean[j]]: mean.append(int(mean[i]^mean[j])); mk.append((i,j)); size.append(size[i]+size[j])
    ends.append(len(mean))
P,ln=H.depths(start,T,40); N2=ends[3]; M=np.array([ix[m] for m in mean]); idm={m:t for t,m in enumerate(mk) if m}
# places: things of rounds 0 to 2 (N2 of them); links: things of rounds 1 to 3
O=np.array([[B[mean[a]][mean[b]] for b in range(N2)] for a in range(N2)],float); sq=np.array([(-1.)**(size[a]-1) for a in range(N2)])
Wm={k:H.split(P[k],A,I,K) for k in range(41)}
def occ(n):
    """places for things of depth j and meaning m in a thing of depth n (average), and the part that is held"""
    r=P[min(n,40)].copy(); out={}
    for i in range(1,n+1):
        r=r@Wm[min(n-i,40)]; d=n-i
        if d<=3: out[d]=r*2.**i
    return out
def four(A4,C,w):
    """sum over rings of four different places of C of the product of the links, each ring once; w: a sign for each place"""
    Z=A4[np.ix_(C,C)]; s=w[C]; D=s[:,None]*Z; t=np.trace(D@D@D@D); E=Z*Z.T; deg=(E*s[None,:]).sum(1); return (t-2*(deg**2).sum()+(E*E*(s[:,None]**2)*(s[None,:]**2)).sum())/8
rng=np.random.default_rng(330); lists={(d,m):np.array([t for t in range(ends[d],ends[d+1]) if M[t]==m]) for d in range(4) for m in range(K)}
def lot(n):
    """the things up to round 3 that one thing of depth n has behind it: places of depth 3 by steps down, then their parts"""
    r=np.array([int(rng.choice(K,p=P[n]))]); 
    for i in range(1,n-3+1):
        c=np.cumsum(Wm[min(n-i,40)],1)[r]; a=np.minimum((rng.random(len(r))[:,None]*c[:,-1:]>=c).sum(1),K-1); r=np.concatenate([a,I[r,a]])
    held=np.zeros(ends[4],bool)
    for m in range(K): L=lists[3,m]; k=int((r==m).sum()); held[L[rng.integers(len(L),size=k)]]=True
    for t in range(ends[4]-1,4,-1):
        if held[t]: held[list(mk[t])]=True
    return held
T3=ends[4]-ends[3]; L=[lists[3,m] for m in range(K)]; off=np.cumsum([0]+[len(x) for x in L]); order=np.concatenate(L); g=np.array([1.-2*((size[t]-1)%2) for t in order],np.float32); mea=np.repeat(np.arange(K),[len(x) for x in L])
def past(n,rng):
    r=np.array([int(rng.choice(K,p=P[n]))])
    for i in range(1,n-3+1):
        c=np.cumsum(Wm[min(n-i,40)],1)[r]; u=rng.random(len(r)); a=np.zeros(len(r),int)
        for m in range(K): w=r==m; a[w]=np.minimum(np.searchsorted(c[w][0] if w.any() else [1.],u[w],'right'),K-1)
        if i==n-3: break
        r=np.concatenate([a,I[r,a]])
    b=I[r,a]; l=np.array([len(x) for x in L]); u=off[a]+(rng.random(len(r))*l[a]).astype(int); v=off[b]+(rng.random(len(r))*l[b]).astype(int); Y=np.zeros((T3,T3),np.int8); Y[u,v]=1; return Y
def four(Z,w):
    Z=Z.astype(np.float32); D=Z*w[:,None]; q=D@D; e=Z*Z; d=(e*w[None,:]).sum(1); return (float((q*q.T).sum())-2*float((d**2).sum())+float(e.sum()))/8
def joined(a):
    n,seed=a; rng=np.random.default_rng(seed); Y=past(n,rng); J=(Y+Y.T)>0; Z=Y-Y.T; out=[]
    for ma,mb in ((0,1),(3,8),(5,6)):
        ma,mb=[(p,q) for p in range(K) for q in range(p+1,K) if A[p][q]][ma*7+mb]; sub=np.argwhere(J[off[ma]:off[ma+1],off[mb]:off[mb+1]]); pick=sub[rng.choice(len(sub),size=min(12,len(sub)),replace=False)]; row=[]
        for x,y in pick: x+=off[ma]; y+=off[mb]; c=np.nonzero(J[x]&J[y])[0]; row.append((four(Z[np.ix_(c,c)],g[c]),four(np.abs(Z[np.ix_(c,c)]),np.ones(len(c),np.float32)),len(c)))
        out.append(row)
    far=(J.astype(np.float32)@J.astype(np.float32))>0; np.fill_diagonal(far,True); return n,J.mean(),out,float((far|J).mean())
def steps(s):
    V=s**3; ix=lambda x,y,z:(x%s)*s*s+(y%s)*s+z%s; A=np.zeros((V,V))
    for x in range(s):
        for y in range(s):
            for z in range(s):
                for d in ((1,0,0),(0,1,0),(0,0,1)): a=ix(x,y,z); b=ix(x+d[0],y+d[1],z+d[2]); A[a,b]=A[b,a]=1
    return V,A
def room(a):
    s,ns,R=a; rng=np.random.default_rng(346); V,A=steps(s); E=int(A.sum()/2); X=[A/A.sum()]
    for d in range(max(ns)):
        q=X[-1]@X[-1]; np.fill_diagonal(q,0.); q=np.maximum(q,0); X.append(q/q.sum())
    out=[]
    for n in ns:
        u=[];used=[]
        for _ in range(R):
            p=X[n].ravel(); k=int(rng.choice(V*V,p=p)); a=np.array([k//V]); c=np.array([k%V])
            for d in range(n-1,-1,-1):
                w=X[d][a]*X[d][c]; cs=np.cumsum(w,1); b=np.minimum((rng.random(len(a))[:,None]*cs[:,-1:]>=cs).sum(1),V-1); a,c=np.stack([a,b],1).ravel(),np.stack([b,c],1).ravel()
            l=np.minimum(a,c)*V+np.maximum(a,c); m=len(np.unique(l)); u.append(len(l)/m); used.append(m/E)
        out.append((n,round(float(np.mean(u)),2),round(float(np.mean(used)),3)))
    return ('side',s,': start things',E,', log 2 of that',round(math.log2(E),1),'; (depth, uses of each start link that is used, part of the start links used)',out)
if __name__=='__main__':
    with Pool(4) as Po:
        print('1. joined to both ends: (depth, part of the pairs of places joined, things joined to both ends, own rings round a link, root mean square of the bend, two links with the same meanings at their ends: mean product over mean square, pairs of places within two steps)')
        for n,R in ((20,4),(22,4),(23,8),(24,12),(25,8),(26,8),(27,4)):
            o=Po.map(joined,[(n,1000*n+q) for q in range(R)]); s2=[];cr=[];N=[];C=[]
            for _,_,out,_ in o:
                for row in out: x=np.array(row); N+=list(x[:,1]); C+=list(x[:,2]); s2+=list(x[:,0]**2); cr+=[x[a,0]*x[b,0] for a in range(len(x)) for b in range(a)]
            print('  ',(n,round(float(np.mean([x[1] for x in o])),3),round(float(np.mean(C)),1),round(float(np.mean(N)),1),round(math.sqrt(np.mean(s2)),1),round(float(np.mean(cr)/np.mean(s2)),2) if np.mean(s2)>.1 else None,round(float(np.mean([x[3] for x in o])),2)))
        print('2. a start with room')
        for x in Po.imap(room,[(3,(4,6,8,10,12),12),(5,(4,6,8,10,12),8),(8,(4,6,8,10,12),4),(10,(6,8,10,11),3)]): print('  ',*x)
