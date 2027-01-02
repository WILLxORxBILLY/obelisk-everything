"""The share along the way under two order rules (CHAIN step 294). Agent-written, Jan 1, 2027. No chance.
Line: the start things stand in the order given; then first come, first served: each thing meets all that stand before it, both ways.
1. Certificate for the line. Pass 0 is every moment from N0 things to M(N0), by exact counts on a grid. One pass sends the counts c to start + (what c makes) exactly. Every moment between grid points, and between passes, is bounded outward (u). Near enough: the numbers of `Enough` in EvenOnTheWay.lean.
2. The rule by shape alone (no order in the start): rounds 1 to 6, all levels, exact.
3. Two rules that fail: newest first, and a thing that meets all at once."""
import numpy as np, sys, math
from multiprocessing import Pool
J6=[36,20,11,4,2,1]; J8=[22,41,73,134,97,146,148,104]; J4=[2,1,8,4]; J2=[2,1]
STARTS=[('one pair',J2,[1,2],12000),('two pairs, linked, five things',J4,[1,2,4,8,5],12000),('rank 6, E',J6,[1,2,4,8,16,32],12000),('rank 6, U',J6,[14,13,11,7,16,32],12000),('rank 8, E',J8,[1<<i for i in range(8)],12000),('rank 8, U',J8,[14,13,11,7,16,32,64,128],12000)]
def frame(J,st):
    n=len(J); L=[0]*(1<<n)
    for x in range(1,1<<n): k=(x&-x).bit_length()-1; L[x]=L[x&(x-1)]^J[k]
    B=np.array([[(L[x]&y).bit_count()&1 for y in range(1<<n)] for x in range(1<<n)],dtype=np.int64); R=set(st)
    while True:
        N={a^b for a in R for b in R if B[a][b]}|R
        if N==R: break
        R=N
    X=sorted(R); K=len(X); ix={x:i for i,x in enumerate(X)}; A=B[np.ix_(X,X)]; h=int(A[0].sum()); assert (A.sum(0)==h).all()
    # on vectors that add up to nothing A squared is (h - m2) + (m1 - m2) A, so the second numbers are the two roots
    lam=1.0                                               # one pair: all three are other to each other, and the second number is -1
    if K>3:
        A2=A@A; m1=set(A2[A==1].tolist()); m2=set(A2[(A==0)&~np.eye(K,dtype=bool)].tolist()); assert len(m1)==len(m2)==1; m1=m1.pop(); m2=m2.pop(); D=(m1-m2)**2+4*(h-m2); rt=math.isqrt(D); assert rt*rt==D; lam=max(abs(m1-m2+rt),abs(m1-m2-rt))/2
    return B,X,K,ix,A.astype(float),h,lam,[(np.array([ix[a] for a in X if B[a][m] and a<a^m]),np.array([ix[a^m] for a in X if B[a][m] and a<a^m])) for m in X]
def enough(K,h,lam):
    best=None
    for i in range(1,400):
        e=i/4000; s=(h/K-lam*e*e)*(1-1e-12); g=(2*lam/K+(math.sqrt(K)+lam/math.sqrt(K))*e)*(1+1e-12)
        if s<=0 or g/s>=.97: break
        r=(1+g/s)/2; k=8/(s*r); b=min(1,(r*k-4/s)*s/(2*k)*(1-1e-12))
        if e<=k*b: best=(e,s,g,k,b,r)
    return best
def line(a):
    nm,J,st,N0=a; B,X,K,ix,A,h,lam,T=frame(J,st); T0=sum(1 for _ in st)
    Bi=np.zeros((256,256),dtype=bool); Bi[:len(B),:len(B)]=B==1
    top=int(N0*N0*.9)+1000; s=np.zeros(top,dtype=np.uint8); s[:T0]=st; N=T0; n=0
    while n<N0: w=s[n]; o=s[:n]; m=np.repeat(o[Bi[w][o]]^w,2); s[N:N+len(m)]=m; N+=len(m); n+=1
    M0=N; s=s[:M0]; c=np.bincount(s[:N0],minlength=256)[X].astype(np.int64); assert T0+int(c@A.astype(np.int64)@c)==M0
    grid=[N0]
    while grid[-1]<M0: grid.append(min(M0,grid[-1]+max(1,grid[-1]//6000)))
    Cs=[c]
    for a0,b0 in zip(grid,grid[1:]): c=c+np.bincount(s[a0:b0],minlength=256)[X]; Cs.append(c)
    G=np.array(grid,dtype=float); p=np.array(Cs).T/G; G2=np.sqrt(2)
    u=G2*np.append(np.diff(G),0)/G; size=G.copy(); out=[]; En=enough(K,h,lam)
    for j in range(12):
        d=np.sqrt(((p-1/K)**2).sum(0)); hi=float((p.max(0)+u).max()*K); lo=float((p.min(0)-u).min()*K); W=float((d+u).max()); out.append((round(W,5),round(hi,3),round(max(lo,0),3)))
        if En and W*(1+1e-9)+En[3]/size.min()<=En[0]: return nm,K,h,lam,N0,M0,len(grid),out,[float('%.4g'%v) for v in En],j
        F=np.array([2*(p[x]*p[y]).sum(0) for x,y in T]); S=F.sum(0); q=F/S; sg=A@p; sb=sg-sg.mean(0)
        dF=(2*sg.max(0)+math.sqrt(h)*u)*u; dS=(2*np.sqrt((sb*sb).sum(0))+lam*u)*u; Sl=S-dS
        if (Sl<=0).any(): out.append('bound lost'); break
        small=size*(1-0)  # things there are at the moment the pass starts from
        u=((dF+np.sqrt((q*q).sum(0))*dS)/Sl+G2*(2*small+2+T0)/(Sl*small*small))*(1+1e-9)+1e-13; size=np.minimum(Sl*small*small,1e150); p=q
    return nm,K,h,lam,N0,M0,len(grid),out,En and [float('%.4g'%v) for v in En],None
def shape(a):
    nm,J,st,_=a; B,X,K,ix,A,h,lam,T=frame(J,st); rounds=6 if K<100 else 5; lev=[np.array([1. if x in st else 0. for x in X])]; lo,hi=0,1; out=[]
    I0=np.array([np.concatenate(t) for t in T]); I1=np.array([np.concatenate(t[::-1]) for t in T])
    for k in range(rounds):
        V=np.array(lev); bound=V.sum(0); w=[0,0,9,0]; new=[]
        for i in range(lo,hi):
            F=(V[i][I0][None]*V[:i+1][:,I1]).sum(2)*2; F[i]/=2; run=np.cumsum(F,0)+bound; tt=np.append(bound.sum(),run[:-1].sum(1)); p=run/run.sum(1)[:,None]
            w=[max(w[0],float(np.sqrt(((p-1/K)**2).sum(1)).max())),max(w[1],float(p.max())*K),min(w[2],float(p.min())*K),max(w[3],float((F.sum(1)/tt).max()))]; bound=run[-1]
            if k<rounds-1: new.extend(F)
        out.append(tuple(round(v,3) for v in w)); lev+=new; lo,hi=hi,len(lev)
    return nm,out
def fails(a):
    nm,J,st,_=a; B,X,K,ix,A,h,lam,T=frame(J,st); return nm,f'{3}/{K+2*h} and 1/{K+2*h}',round(3*K/(K+2*h),3),round(K/(K+2*h),3)
if __name__=='__main__':
    with Pool(3) as P:
        print('1. the line: start, meanings K, each other to h, second number, N0, M(N0), grid points; for each pass the largest distance from even, the highest and the lowest share times K, over ALL moments; numbers of Enough (e, s, g, k, b, r); the pass that is near enough')
        for r in P.imap(line,STARTS): print('  ',*r)
        print('2. by shape alone: for each round the largest distance, highest and lowest share times K, largest level against all before it')
        for r in P.imap(shape,STARTS): print('  ',*r)
    print('3. if the shares are even and one thing then meets all there is at once: shares of the meanings it is other to, and of the rest; the same times K')
    for a in STARTS: print('  ',*fails(a))
