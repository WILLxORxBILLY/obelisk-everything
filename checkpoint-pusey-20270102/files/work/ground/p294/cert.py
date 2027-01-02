"""Certificate that one whole pass is near enough, for the order rule by the shape of pasts. Exact vectors up to rounding; all bounds outward."""
import numpy as np, sys, math, multiprocessing as mp
J6=[36,20,11,4,2,1]; J8=[22,41,73,134,97,146,148,104]; J4=[2,1,8,4]; J2=[2,1]
def form(J):
    n=len(J); L=[0]*(1<<n)
    for x in range(1,1<<n): k=(x&-x).bit_length()-1; L[x]=L[x&(x-1)]^J[k]
    return [[(L[x]&y).bit_count()&1 for y in range(1<<n)] for x in range(1<<n)]
def reach(B,start):
    R=set(start)
    while 1:
        N={a^b for a in R for b in R if B[a][b]}|R
        if N==R: return sorted(R)
        R=N
def cert(a):
    nm,J,st=a; B=form(J); X=reach(B,st); K=len(X); ix={x:i for i,x in enumerate(X)}; A=np.array([[B[p][m] for p in X] for m in X]); h=int(A[0].sum()); assert (A.sum(0)==h).all()
    A2=A@A; off=~np.eye(K,dtype=bool); mu1=set(A2[(A==1)].tolist()); mu2=set(A2[(A==0)&off].tolist()); assert len(mu1)==len(mu2)==1 or K==3
    m1=mu1.pop(); m2=mu2.pop() if mu2 else m1
    # on vectors that add up to nothing A A = (h - m2) + (m1 - m2) A : the two numbers are the roots
    D=(m1-m2)**2+4*(h-m2); rt=math.isqrt(D); assert rt*rt==D; lam=max(abs(m1-m2+rt),abs(m1-m2-rt))/2
    I0=np.array([[ix[p] for p in X if B[p][m]] for m in X]); I1=np.array([[ix[p^m] for p in X if B[p][m]] for m in X])
    made=lambda f,g:(f[...,I0]*g[...,I1]).sum(-1)
    lev=[np.array([1. if x in st else 0. for x in X])]; lo=0
    for k in range(5):                                    # levels 0 .. 66
        hi=len(lev); V=np.array(lev)
        for i in range(lo,hi):
            F=2*made(V[i][None],V[:i+1]); F[i]/=2; lev+=list(F)
        lo=hi
    # window: the younger makers i run over one whole pass; the moments while level i acts
    V=np.array(lev); C=np.vstack([np.zeros(K),np.cumsum(V,0)]); T=C.sum(1); big=np.maximum.accumulate(V.sum(1)); n0=len(lev)-0; lo0=67 if len(lev)>67 else 11
    worst=[0,0]; pas=[]
    for i in range(lo0,len(lev)):
        before=lev[0]+made(C[i],C[i]); add=2*made(V[i],C[i])+made(V[i],V[i]); S=before.sum(); W=add.sum(); d=np.sqrt((((before/S)-1/K)**2).sum())
        dn=(d*S+math.sqrt((add**2).sum()+0)*1.0+W/math.sqrt(K)*0+0)/(S)            # crude: length of what is added, less even, is at most its length
        p=2*big[i]**2/S; worst=[max(worst[0],dn),max(worst[1],p)]
    d,b=worst; d*=1+1e-9; b*=1+1e-9; pas.append((d,b)); q=math.sqrt(K)+lam/math.sqrt(K)
    for _ in range(60):
        s=h/K-lam*d*d
        if s<=0 or b>1: break
        d,b=((2*lam/K+q*d)*d+4*b)/s*(1+1e-9),2*b*b/s*(1+1e-9); pas.append((d,b))
        if d<1e-12: break
    # constants for Lean's Enough
    ok=None
    for e in [x/4000 for x in range(1,400)]:
        s=h/K-lam*e*e; g=2*lam/K+q*e
        if s>0 and g/s<.97:
            r=(1+g/s)/2; kk=8/(s*(r)); bb=min(1,(r*kk-4/s)*s/(2*kk)*(1-1e-12)); 
            if e<=kk*bb: ok=(e,s,g,kk,bb,r)
    hit=next((i for i,(x,y) in enumerate(pas) if ok and x+ok[3]*y<=ok[0]),None)
    return nm,K,h,lam,len(lev),[(float('%.4g'%x),float('%.4g'%y)) for x,y in pas[:9]],ok and tuple(round(v,5) for v in ok),hit
if __name__=='__main__':
    js=[('one pair',J2,[1,2]),('two pairs, linked, five',J4,[1,2,4,8,5]),('rank 6, E',J6,[1,2,4,8,16,32]),('rank 6, U',J6,[14,13,11,7,16,32]),('rank 8, E',J8,[1<<i for i in range(8)]),('rank 8, U',J8,[14,13,11,7,16,32,64,128])]
    with mp.Pool(4) as p:
        for r in p.imap(cert,js): print(*r)
