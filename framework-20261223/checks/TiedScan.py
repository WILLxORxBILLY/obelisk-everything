"""Are the rings round a link tied to each other? (CHAIN step 342; after Ellis's run 83, asked by the framework session.) Needs LineScan.py and BehindScan.py beside it. Agent-written, Jan 1, 2027.
Run 83: if any copy of each link may stand in a ring, 160,000 rings are made of 80 signs, and the mean of a bend is not a sum in what is told. Here a ring is as in step 330: each link meets the next in the same thing.
The test is run 83's. Two bends u, v, each in units of its own root mean square. Told is u + 2 v = t. The least squares say u = 0.2 t. Printed: the mean of u / t for t near 0.5, 1 and 2 times its usual size, and the mean fourth power over the square of the mean square (3 for a bell curve).
1. A model: m things for each of four places, all links with one twin. 2. The past of single things by lot, two linked pairs, links of depth 3 at most; then links of depth 4 between things of depth 3. Pairs of links whose ends have the same two meanings are left out, for these have the very same rings: what is other to both ends hangs on the meanings alone. All seeds fixed. 3. From the law of step 330: at which depths do two layers of links give rings at once? Only then can a link of one ring stand inside a link of another (Alike.lean, same_layer)."""
import os, sys, math, numpy as np
from multiprocessing import Pool
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import LineScan as Q, BehindScan as H
def told(u,v):
    """two gaps in units of their own root mean square; told u + 2 v = t. mean of u / t near 0.5, 1, 2 times the usual size of t (least squares: 0.2), and the fourth moment (3 for a bell curve)"""
    t=u+2*v; z=np.abs(t)/math.sqrt(5); o=[]
    for a in (.5,1,2): w=np.abs(z-a)<.15*a; o.append(round(float((u[w]*np.sign(t[w])).sum()/np.abs(t[w]).sum()),3) if w.sum()>50 else None)
    return o,round(float((np.concatenate([u,v])**4).mean()/(np.concatenate([u,v])**2).mean()**2),2)
def model(a):
    m,kind,n=a; rng=np.random.default_rng(1000*m+(kind=='same')); out=[]
    for _ in range(0,2*n,2000):
        if kind=='same': A=[rng.choice([-1.,1.],size=(2000,m,m)) for _ in range(4)]; out.append(np.einsum('nij,nji->n',A[0]@A[1],A[2]@A[3]))
        else: out.append(np.prod([rng.choice([-1.,1.],size=(2000,m*m)).sum(1) for _ in range(4)],0))
    g=np.concatenate(out); g=g/math.sqrt((g**2).mean()); return m,m**4,kind,told(g[:n],g[n:2*n])
def pairs(s,rng):
    """s: bends, a line for each thing and a column for each pair of meanings"""
    rms=np.sqrt((s**2).mean(0)); ok=rms>.5; u=s[:,ok]/rms[ok]; k=u.shape[1]; pr=[(a,b) for a in range(k) for b in range(k) if a!=b]; pr=[pr[q] for q in rng.choice(len(pr),size=min(600,len(pr)),replace=False)]
    a=np.concatenate([u[:,x] for x,_ in pr]); b=np.concatenate([u[:,y] for _,y in pr]); return k,round(math.sqrt((s[:,ok]**2).mean()),1),told(a,b),round(float((a*b).mean()),3)
def small(a):
    n,R,seed=a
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
    rng=np.random.default_rng(seed); mp=[(a,b) for a in range(K) for b in range(a+1,K) if A[a][b]]; C=[np.nonzero(A[a][M[:N2]]*A[b][M[:N2]])[0] for a,b in mp]; s=[]
    ten=np.array([(i,j,t) for (i,j),t in idm.items()]); ii,jj,tt=ten.T
    for _ in range(R):
        w=lot(n)[tt].astype(float); Z=np.zeros((N2,N2)); np.add.at(Z,(ii,jj),w); np.add.at(Z,(jj,ii),-w); s.append([four(Z,c,sq) if len(c) else 0. for c in C])
    return np.array(s)
def large(a):
    """links of depth 4 between the 3,568 things of depth 3"""
    n,R,seed=a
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
    rng=np.random.default_rng(seed); L=[lists[3,m] for m in range(K)]; pos=np.zeros(ends[4],int); off=np.cumsum([0]+[len(x) for x in L]); g=[1.-2*((size[t]-1)%2) for x in L for t in x]; g=np.array(g); mp=[(a,b) for a in range(K) for b in range(a+1,K) if A[a][b]][::3]; C=[np.concatenate([np.arange(off[m],off[m+1]) for m in range(K) if A[a][m]*A[b][m] and len(L[m])]) for a,b in mp]; s=[]; T3=off[-1]
    for _ in range(R):
        r=np.array([int(rng.choice(K,p=P[n]))])
        for i in range(1,n-4+1): c=np.cumsum(Wm[min(n-i,40)],1)[r]; a=np.minimum((rng.random(len(r))[:,None]*c[:,-1:]>=c).sum(1),K-1); r=np.concatenate([a,I[r,a]])
        c=np.cumsum(Wm[3],1)[r]; a=np.minimum((rng.random(len(r))[:,None]*c[:,-1:]>=c).sum(1),K-1); b=I[r,a]; ln3=np.array([len(x) for x in L]); u=off[a]+(rng.random(len(r))*ln3[a]).astype(int); v=off[b]+(rng.random(len(r))*ln3[b]).astype(int)
        Y=np.zeros((T3,T3),np.int8); Y[u,v]=1; row=[]
        for c in C: z=Y[np.ix_(c,c)].astype(np.float32); z=(z-z.T)*g[c][:,None].astype(np.float32); q=z@z; e=z*z; d=(e*g[c][None,:]).sum(1); row.append((float((q*q.T).sum())-2*float((d**2).sum())+float(e.sum()))/8)
        s.append(row)
    # the same from the law of step 330: x places for each thing [u, v], one twin alone with 2 w (1 - w), w = 1 - exp(-x)
    r=P[min(n,40)].copy()
    for i in range(1,n-4+1): r=r@Wm[min(n-i,40)]
    X4=np.array([[r[I[a][b]]*2.**(n-4)*Wm[3][I[a][b]][a]/max(len(L[a])*len(L[b]),1) if A[a][b] else 0. for b in range(K)] for a in range(K)]); w=1-np.exp(-X4); D=np.array([len(x) for x in L])[:,None]*2*w*(1-w)*A; law=[]
    for a,b in mp: c=[m for m in range(K) if A[a][m]*A[b][m]]; law.append(float(np.trace(np.linalg.matrix_power(D[np.ix_(c,c)],4)))/8)
    return np.array(s),law
def layers(st0,ns,L=4):
    """the law of step 330: for each depth the part of the rings of four round a link that the second layer of links gives, and the log of the number of rings"""
    nm,J,st,B,X,K,ix,A,T,I,start=H.setup(st0); P,ln=H.depths(start,T,40); W={k:H.split(P[k],A,I,K) for k in range(41)}; l2=math.log(2); out=[]
    pr=[(a,b) for a in range(K) for b in range(K) if A[a][b]]; pr=pr if len(pr)<200 else [pr[i] for i in range(0,len(pr),len(pr)//60)]
    for n in ns:
        r=P[min(n,40)].copy(); N=[]
        for i in range(1,n):
            r=r@W[min(n-i,40)]; d=n-i                                      # links of depth d, places of depth d-1
            if d>40 or ln[d-1]>n*l2: continue                              # far more places there than things behind one: no ring
            c=ln[d]+np.log(np.maximum(P[d],1e-300)); v=np.log(np.maximum(r,1e-300))+i*l2; x=np.exp(np.clip(v-c,-700,6)); q=np.where((r>0)&(P[d]>0),-2*np.expm1(-x)*np.exp(-x),0.)
            if not q.any(): continue
            big=math.log(q.max()); M=A*(q/q.max())[I]; D=P[d-1][:,None]*M; t=0.
            for a,b in pr: C=np.nonzero(A[a]*A[b])[0]; Z=D[np.ix_(C,C)]; t+=np.trace(np.linalg.matrix_power(Z,L))
            if t>0: N.append((math.log(t/len(pr)/(2*L))+L*(ln[d-1]+big),d))
        m=max(N) if N else (-999,0); tot=m[0]+math.log(sum(math.exp(y-m[0]) for y,_ in N)) if N else -999
        ys=sorted((y for y,_ in N),reverse=True); out.append((n,math.exp(ys[1]-tot) if len(ys)>1 else 0.,tot/math.log(10)))
    return nm,out
if __name__=='__main__':
    with Pool(4) as Po:
        print('1. model: (things for each place, rings, how links meet, (mean of u / t at 0.5, 1, 2; fourth power))')
        for o in Po.imap(model,[(m,k,20000) for m in (2,3,5,8,10) for k in ('same','any')]): print('  ',*o)
        print('2. single things by lot: (depth, depth of the links, things, pairs of meanings, root mean square of the bend, (mean of u / t at 0.5, 1, 2; fourth power), mean product of two bends)')
        for n,f,R,d in ((13,small,200,3),(14,small,200,3),(15,small,200,3),(20,large,40,4),(22,large,24,4)):
            o=Po.map(f,[(n,R,100*n+q) for q in range(4)]); law=round(math.sqrt(np.mean(o[0][1])),1) if f is large else None; s=np.concatenate([x[0] if f is large else x for x in o]); print('  ',n,d,len(s),*pairs(s,np.random.default_rng(n)),'; root mean square from the law:',law)
        print('3. depths 12 to 200 at which a second layer gives more than 1 in 100 of the rings: (depth, part, number of rings)')
        for nm,o in Po.starmap(layers,[(a,range(12,201)) for a in Q.STARTS[1:]]): print('  ',nm,[(n,round(x,3),round(10**t,1)) for n,x,t in o if x>.01],'of',len(o))
