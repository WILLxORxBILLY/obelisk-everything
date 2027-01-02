"""The order rule without names (CHAIN step 302): only the shape of a past counts. Agent-written, Jan 1, 2027. No chance.
Things whose pasts have one shape make a level. Level 0 is the start. The acts of level i on level j (j at most i) are one level; levels come in the order (i, j). Within a level any order is allowed.
Shown here: in some round, at every boundary between levels, the shares are near enough to even and the levels small enough for `even_on_the_way` in EvenOnTheWay.lean (through `levels_rule`). So every share goes to even at every later moment, in any order within the levels.
How. Rounds 1 to 6 have 2,598,061 levels; all are made. Of their boundaries some are kept, and likewise in each later round, so that between two neighbours there is either one level, or the whole grows by a small part only. The kept ones are true boundaries, worked out exactly (up to rounding): what stands before a younger level l is the start and what the prefix before l makes, and then 2 made(l, C) for an older prefix C. So no error is carried on. A boundary that is not kept lies between two that are: its shares are off by at most sqrt(2) times the growth."""
import numpy as np, sys, math
from multiprocessing import Pool
J6=[36,20,11,4,2,1]; J8=[22,41,73,134,97,146,148,104]; J4=[2,1,8,4]
STARTS=[('two pairs, linked, five things',J4,[1,2,4,8,5]),('rank 6, E',J6,[1,2,4,8,16,32]),('rank 6, U',J6,[14,13,11,7,16,32]),('rank 8, E',J8,[1<<i for i in range(8)]),('rank 8, U',J8,[14,13,11,7,16,32,64,128])]
def frame(J,st):
    n=len(J); L=[0]*(1<<n)
    for x in range(1,1<<n): k=(x&-x).bit_length()-1; L[x]=L[x&(x-1)]^J[k]
    B=np.array([[(L[x]&y).bit_count()&1 for y in range(1<<n)] for x in range(1<<n)],dtype=np.int64); R=set(st)
    while True:
        N={a^b for a in R for b in R if B[a][b]}|R
        if N==R: break
        R=N
    X=sorted(R); K=len(X); ix={x:i for i,x in enumerate(X)}; A=B[np.ix_(X,X)]; h=int(A[0].sum()); assert (A.sum(0)==h).all(); A2=A@A; m1=set(A2[A==1].tolist()); m2=set(A2[(A==0)&~np.eye(K,dtype=bool)].tolist()); assert len(m1)==len(m2)==1; m1=m1.pop(); m2=m2.pop(); D=(m1-m2)**2+4*(h-m2); rt=math.isqrt(D); assert rt*rt==D
    return X,K,ix,A.astype(float),h,max(abs(m1-m2+rt),abs(m1-m2-rt))/2,[(np.array([ix[a] for a in X if B[a][m] and a<a^m]),np.array([ix[a^m] for a in X if B[a][m] and a<a^m])) for m in X]
def enough(K,h,lam):
    """numbers that meet `Enough` of the Lean file; the widest e"""
    best=None
    for i in range(1,400):
        e=i/4000; s=(h/K-lam*e*e)*(1-1e-12); g=(2*lam/K+(math.sqrt(K)+lam/math.sqrt(K))*e)*(1+1e-12)
        if s<=0 or g/s>=.97: break
        r=(1+g/s)/2; k=8/(s*r); b=min(1,(r*k-4/s)*s/(2*k)*(1-1e-12))
        if e<=k*b: best=(e,s,g,k,b,r)
    return best
def shape(a):
    nm,J,st,g,n0,n1,rnd,stop=a; X,K,ix,A,h,lam,T=frame(J,st); En=enough(K,h,lam); I=np.array([[ix.get(x^m,0) for m in X] for x in X]); made=lambda F,f:F@(f[I]*A)            # every row of F with f
    V=np.zeros((n1,K)); V[0]=[1. if x in st else 0. for x in X]; n=1; lo=0
    while n<n1:
        hi=n
        for i in range(lo,hi): F=2*made(V[:i+1],V[i]); F[i]/=2; V[n:n+i+1]=F; n+=i+1
        lo=hi
    # kept boundaries: P shares before it; t log of the whole before it; L the next level as a part of the whole, if it stands alone (else 0); mx the largest level up to the next kept one, as a part; one: does one level stand between
    P=[]; t_=[]; L=[]; mx=[]; one=[]; last=V[0].copy(); start=None
    def keep(F,last):
        cum=np.cumsum(F,0)+last; before=np.vstack([last[None],cum[:-1]]); t=before.sum(1); r=F.sum(1)/t; heavy=np.nonzero(r>g)[0]; end=cum[-1].sum(); k=0
        while k<len(t):
            w=np.searchsorted(heavy,k); nh=int(heavy[w]) if w<len(heavy) else len(t); P.append(before[k]/t[k]); t_.append(math.log(t[k]))
            if nh==k: L.append(F[k]/t[k]); mx.append(float(r[k])); one.append(True); k+=1; continue
            q=max(k+1,min(nh,int(np.searchsorted(t,t[k]*(1+g),side='right'))-1)) if end>t[k]*(1+g) or nh<len(t) else len(t); q=min(q,len(t)); L.append(np.zeros(K)); mx.append(float((F[k:q].sum(1)/t[k]).max())); one.append(False); k=q
        return cum[-1]
    last=keep(V[1:],last); first=len(t_)
    for i in range(n0,n1): F=2*made(V[:i+1],V[i]); F[i]/=2; last=keep(F,last)
    P.append(last/last.sum()); t_.append(math.log(last.sum())); L.append(np.zeros(K)); mx.append(0.); one.append(False)
    P=np.array(P); t_=np.array(t_); L=np.array(L); mx=np.array(mx); one=np.array(one); out=[]; hit=None; r0=rnd
    def look(P,t,mx,one,first,bstart):
        """over one round: the furthest from even at any boundary, and the largest level so far as a part of the whole"""
        grow=np.expm1(np.diff(t[first:])); d=np.sqrt(((P[first:]-1/K)**2).sum(1)); w=np.where(one[first:-1],0,grow); D=max(float((np.maximum(d[:-1],d[1:])+math.sqrt(2)*w).max()),float(d[-1])); lv=np.log(np.maximum(mx[first:-1],1e-300))+t[first:-1]; run=np.maximum.accumulate(np.append(bstart,lv)); b=np.exp(run[1:]-t[first:-1]); return D*(1+1e-9)+1e-12,float(b.max())*(1+1e-9),float(w.max()),float(run[-1])
    oldest=-1e300; bs=float((np.log(np.maximum(mx[:first],1e-300))+t_[:first]).max()); D,b,w,bs=look(P,t_,mx,one,first,bs); out.append((rnd,len(t_)-first,round(D,4),float('%.3g'%b),float('%.2g'%w)))
    while rnd<16:
        if rnd==stop: break
        if not stop and D+En[3]*b*(1+1e-9)<=En[0]: hit=rnd; break
        nP=[]; nt=[]; nL=[]; nm_=[]; no=[]; N0=first; far_back=np.maximum.accumulate(np.append(oldest,np.log(np.maximum(mx,1e-300))+t_))[1:]      # log of the largest level so far, never forgotten
        Fs=np.array([2*(P[N0:,x]*P[N0:,y]).sum(1) for x,y in T]).T; Ss=Fs.sum(1); step=2*g*2**(rnd-r0)      # the step doubles with the round, as the growth between neighbours does
        for N in range(N0,len(t_)-1):
            f=Fs[N-N0]; S=float(Ss[N-N0]); base=2*t_[N]
            if not one[N] or mx[N]<step/4:                 # light: from this prefix to the next kept one
                nP.append(f/S); nt.append(base+math.log(S)); nL.append(np.zeros(K)); nm_.append(2*mx[N]*math.exp(far_back[N]-t_[N])/S); no.append(False); continue
            l=L[N]; M=l[I]*A; col=M.sum(1); fr=np.exp(t_[:N+1]-t_[N]); tot=S+2*fr*(P[:N+1]@col); sz=np.append(np.diff(tot),0.)     # the whole at each older prefix; what stands between
            ks=[0]; pos=0
            while pos<N:
                if one[pos] and sz[pos]>step*tot[pos]: nx=pos+1
                else:
                    nx=int(np.searchsorted(tot,tot[pos]*(1+step),side='right'))-1; nx=max(pos+1,min(nx,N)); hv=np.nonzero(one[pos:nx]&(sz[pos:nx]>step*tot[pos:nx]))[0]
                    if len(hv): nx=max(pos+1,pos+int(hv[0]))
                ks.append(nx); pos=nx
            ks=np.array(ks); c=f[None]+2*(P[ks]*fr[ks][:,None])@M; c[0]=f; s=c.sum(1)
            for q in range(len(ks)):
                nP.append(c[q]/s[q]); nt.append(base+math.log(s[q]))
                if q==len(ks)-1: v=made(l[None],l)[0]/s[q]; nL.append(v); nm_.append(float(v.sum())); no.append(True); continue      # the level on itself
                x,y=ks[q],ks[q+1]; al=x>0 and y==x+1 and one[x]                     # the first step also holds all levels older than the first kept one
                if al: v=2*(L[x]*fr[x])@M/s[q]; nL.append(v); nm_.append(float(v.sum())); no.append(True)
                else: nL.append(np.zeros(K)); nm_.append(2*mx[N]*max(float((mx[x:y]*fr[x:y]).max()),float(fr[0]) if x==0 else 0.)/s[q]); no.append(False)
        f=Fs[-1]; S=float(Ss[-1]); first=len(t_)-1
        # the new round begins where the old one ends; older prefixes stay needed
        cut=int(np.searchsorted(t_,t_[first]-80)); oldest=float(far_back[cut-1]) if cut else oldest; P=np.vstack([P[cut:-1],np.array(nP),f[None]/S]); t_=np.concatenate([t_[cut:-1],nt,[2*t_[-1]+math.log(S)]]); L=np.vstack([L[cut:-1],np.array(nL),np.zeros((1,K))]); mx=np.concatenate([mx[cut:-1],nm_,[0.]]); one=np.concatenate([one[cut:-1],no,[False]]).astype(bool); first-=cut
        rnd+=1; D,b,w,bs=look(P,t_,mx,one,first,bs); out.append((rnd,len(t_)-first,round(D,4),float('%.3g'%b),float('%.2g'%w)))
        if len(t_)>400000: break
    return nm,'meanings',K,'numbers of Enough (e, s, g, k, b, r)',[float('%.4g'%v) for v in En],'; (round, kept boundaries, furthest from even at any boundary, largest level as a part, largest growth between two kept ones):',out,'; NEAR ENOUGH in round' if hit else '; not reached',hit
def whole(a):
    """round 6 in full: every boundary. To test the way of keeping boundaries: it is begun one round earlier, makes round 6 by its own rule, and must bound this from above and come near it"""
    nm,J,st=a; X,K,ix,A,h,lam,T=frame(J,st); I=np.array([[ix.get(x^m,0) for m in X] for x in X]); V=np.zeros((2279,K)); V[0]=[1. if x in st else 0. for x in X]; n=1; lo=0
    while n<2279:
        hi=n
        for i in range(lo,hi): F=2*(V[:i+1]@(V[i][I]*A)); F[i]/=2; V[n:n+i+1]=F; n+=i+1
        lo=hi
    last=V.sum(0); big=V.sum(1).max(); D=b=0.
    for i in range(67,2279):
        F=2*(V[:i+1]@(V[i][I]*A)); F[i]/=2; c=np.cumsum(F,0)+last; t=np.append(last.sum(),c[:-1].sum(1)); l=F.sum(1); D=max(D,float(np.sqrt(((c/c.sum(1)[:,None]-1/K)**2).sum(1)).max())); b=max(b,float((np.maximum(np.maximum.accumulate(l),big)/t).max())); big=max(big,float(l.max())); last=c[-1]
    r5,r6=next(x for x in shape((nm,J,st,.0008,11,67,5,6)) if isinstance(x,list) and isinstance(x[0],tuple)); ok=D<=r6[2]+5e-5 and b<=r6[3]*1.01 and r6[2]<D+.01 and r6[3]<b*1.1
    return nm,': round 6 in full, furthest from even',round(D,4),', largest level',round(b,4),'; by kept boundaries from round 5 on:',r6[2],r6[3],'holds' if ok else 'DOES NOT HOLD'
def depths(a):
    """rules that read less than the shape: how large is the last level of a round, as a part of all there is at its end"""
    nm,J,st=a; X,K,ix,A,h,lam,T=frame(J,st); new=np.array([1. if x in st else 0. for x in X]); old=np.zeros(K); o1=[]; o2=[]
    for k in range(7):
        m=lambda f,g:np.array([(f[np.append(x,y)]*g[np.append(y,x)]).sum() for x,y in T]); own=m(new,new); cross=2*m(new,old); allt=old+new; nx=own+cross; end=(allt+nx).sum(); o1.append(round(float(nx.sum()/end),4)); o2.append(round(float(own.sum()/end),4)); old,new=allt,nx
        if end>1e140: break
    return nm,': by depth alone',o1,'; by the depths of both makers',o2
if __name__=='__main__':
    with Pool(3) as P_:
        print('1. the way of keeping boundaries, tried on a round that is made in full')
        for o in P_.imap(whole,STARTS[:3]): print('  ',*o,flush=True)
        print('2. the rule by shape')
        for o in P_.imap(shape,[s+(.0008,67,2279,6,0) for s in STARTS]): print('  ',*o,flush=True)
    print('3. rules that read less: the last level of rounds 1, 2, ..., as a part of all things at its end. It does not go to nothing, so the order inside it stays free to move the shares')
    for s in STARTS: print('  ',*depths(s))
