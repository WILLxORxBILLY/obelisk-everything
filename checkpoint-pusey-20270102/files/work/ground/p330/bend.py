import sys, math, time; sys.dont_write_bytecode=True; sys.setrecursionlimit(10000)
import numpy as np, LineScan as Q, BehindScan as H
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
links=[(a,b) for a in range(5,N2) for b in range(a+1,N2) if O[a][b]]; pick=[links[i] for i in rng.choice(len(links),size=60,replace=False)]; t0=time.time()
for n in (8,10,11,12,13,14,15,16,17,18):
    R=60 if n<16 else 20; s=[]; held=[]; tw=[]
    for _ in range(R):
        h=lot(n); Z=np.zeros((N2,N2)); Y=np.zeros((N2,N2))
        for (i,j),t in idm.items():
            if t<ends[4] and h[t]: Z[i,j]+=1; Z[j,i]-=1; Y[i,j]=Y[j,i]=1
        one=np.abs(Z)
        for a,b in pick: C=np.nonzero(O[a]*O[b])[0]; s.append(four(Z,C,sq)); held.append(four(one,C,np.ones(N2)))
    v=occ(n); q=np.zeros((N2,N2))
    for (i,j),t in idm.items():
        d=3 if t>=ends[3] else (2 if t>=ends[2] else 1); u=1-math.exp(-v[d][M[t]]/len(lists[d,M[t]])) if len(lists[d,M[t]]) else 0.; q[i,j]=2*u*(1-u)
    e=[four(q,np.nonzero(O[a]*O[b])[0],np.ones(N2)) for a,b in pick]; s=np.array(s); print(n,'rings with one twin on every link, round one link: mean',round(np.mean(held),1),'worked out',round(np.mean(e),1),'; sum of signs: mean',round(s.mean(),2),'root mean square',round(math.sqrt((s**2).mean()),2),'worked out',round(math.sqrt(np.mean(e)),2),round(time.time()-t0,1))
