"""How large is the bend at one link, in the past of one thing? (CHAIN step 330.) Needs LineScan.py and BehindScan.py beside it. Agent-written, Jan 1, 2027.
By Ellis's run 82 the bend at a link is the sum of the signs of the rings round it. A ring here: four different things, each other to both ends of the link, and each joined to the next. A link held with both twins counts 0, one held with one twin counts plus or minus. The sign of a ring is the product of its four things; that is the four orders times the squares of the four places.
1. Two linked pairs, single things by lot (fixed seed): their parts up to round 3, both makers taken from the round before. 60 links between things of rounds 1 and 2. Rings with one twin on every link, the sum of their signs, and both as worked out: if u is the part that is held, a link has one twin alone with 2 u (1 - u), and different rings have nothing to do with each other (run 82, two_rings), so the mean square of the sum is the number of rings.
2. The same number from the law for every depth to 200 and five starts: places of depth d - 1, links of depth d. It counts four places also if two are the same thing, so it is a little too high where things are few."""
import os, sys, math, numpy as np
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import LineScan as Q, BehindScan as H
def by_lot():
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
    links=[(a,b) for a in range(5,N2) for b in range(a+1,N2) if O[a][b]]; pick=[links[i] for i in rng.choice(len(links),size=60,replace=False)]
    print('1. by lot: (depth, how many things, rings round one link, worked out; sum of their signs: mean, root of the mean square, worked out)')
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
        e=[four(q,np.nonzero(O[a]*O[b])[0],np.ones(N2)) for a,b in pick]; s=np.array(s); print('  ',n,R,round(float(np.mean(held)),1),round(float(np.mean(e)),1),'; signs:',round(float(s.mean()),2),round(math.sqrt((s**2).mean()),2),round(math.sqrt(np.mean(e)),2))
def rings(st0,ns,L=4):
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
        out.append((n,tot/math.log(10),m[1]))
    return nm,out
if __name__=='__main__':
    by_lot(); print('2. rings of four round one link with one twin on every link, from the law: (depth, how many, depth of the links that give most)')
    for a in Q.STARTS[1:]:
        nm,o=rings(a,range(8,201)); w=lambda t:round(10**t,1) if t<4 else '10^%.0f'%t
        print('  ',nm,[(n,w(t),d) for n,t,d in o if n in (10,12,14,16,18,20,25,30,40,50,60,80,100,150,200)]); print('      fewest at the depths 22 to 200:',min((round(10**min(t,300),1),n) for n,t,_ in o if n>=22),'; rings of six at depths 14, 25, 50, 100:',[w(t) for _,t,_ in rings(a,(14,25,50,100),6)[1]])
