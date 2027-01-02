"""power series of the slack at the three word contacts in x = (a,xi,dl,a',xi',dl'), w = w0+a. slack = poly - R e e' , e^2 = xi^2+dl^2-dl^4."""
import sys,json,itertools,numpy as np; from q2 import *
def setup(K):
    global MON,IDX,DEG,MI,MJ,MK,KK; KK=K; MON=[]
    def rec(p,left,n):
        if n==0: MON.append(tuple(p)); return
        for v in range(left+1): rec(p+[v],left-v,n-1)
    rec([],K,6); MON.sort(key=lambda m:(sum(m),m)); IDX={m:i for i,m in enumerate(MON)}; A=np.array(MON); DEG=A.sum(1); B=(K+1)**np.arange(6); code=A@B; o=np.argsort(code); sc=code[o]; I=[];J=[];Kk=[]
    for i in range(len(MON)):
        j=np.where(DEG<=K-DEG[i])[0]; I.append(np.full(len(j),i)); J.append(j); Kk.append(o[np.searchsorted(sc,code[i]+code[j])])
    MI,MJ,MK=map(np.concatenate,(I,J,Kk))
mul=lambda p,q:np.bincount(MK,weights=p[MI]*q[MJ],minlength=len(MON))
def con(x): p=np.zeros(len(MON)); p[0]=x; return p
def var(k,x0=0.): p=con(x0); m=[0]*6; m[k]=1; p[IDX[tuple(m)]]=1.; return p
def powr(p,al): # p^al , p(0)>0
    v=p/p[0]; v[0]=0; o=con(1.); t=con(1.); c=1.
    for k in range(1,KK+1): t=mul(t,v); c*=(al-k+1)/k; o=o+c*t
    return o*p[0]**al
kap=lambda fn:float(F(json.load(open(fn))['kappa']))
def load(fn):
    C=json.load(open(fn)); FS={n:C['K'][n][0] for n in C['K']}; M={}
    for n in FS:
        m=np.zeros((len(FS[n]),)*2)
        for p,q,a,b in C['K'][n][1]: m[p,q]=m[q,p]=float(Q2(F(a),F(b)))
        M[n]=m
    return FS,M
def build(fn,K):
    setup(K); FS,M=load(fn); W=.5**.5; one=con(1.); S1=[var(0,W),var(1),var(2)]; S2=[var(3,W),var(4),var(5)]
    def side(s):
        w,x,d=s; pw=[one]; [pw.append(mul(pw[-1],w)) for _ in range(9)]; ph=[one]; [ph.append(mul(ph[-1],2*x)) for _ in range(6)]; pd=[one]; [pd.append(mul(pd[-1],d)) for _ in range(6)]
        P=(one-pw[2])/2; u=P-pd[2]; e=x-mul(w,d); m1=(u+e)/2; m2=(u-e)/2; f={n:np.array([mul(mul(ph[a],pd[b]),pw[i]) for a,b,i in FS[n]]) for n in FS}; return f,m1,m2,w
    f1,m1,m2,w=side(S1); f2,n1,n2,v=side(S2); C={}
    for n in FS: Y=M[n]@f2[n]; C[n]=sum(mul(f1[n][i],Y[i]) for i in range(len(Y)))
    q=mul(mul(m1,m2),mul(n1,n2)); r=powr(q,.25); r2=mul(r,r); r3=mul(r2,r); ww=mul(w,v); out={}
    for nm,s in (('other',1),('opp',-1)): out[nm]=16*kap(fn)*r2-s*4*mul(r3,5*C['A']+5*C['B']+C['C'])-2*mul(r2,5*C['D']+3*C['E'])-mul(C['F'],4*s*r-ww)-C['G']
    for nm,sg in (('other',1),('opp',-1)): out[nm]=out[nm]-mul(C['R'],mul(S1[1],S2[1])+mul(4*sg*r-ww,mul(S1[2],S2[2])))
    S=powr(mul(one+mul(w,w),one+mul(v,v)),.5); SS=mul(S,S); T1=mul(m1,n1);T2=mul(m2,n2);T=T1+T2; e2=SS/4+T; e3=mul(T,S)/2; P3=C['A']-C['B']+C['C']; P2=2*one-mul(2*C['A']-C['B'],S)-C['D']+C['E']; dT=T1-T2
    out['same0']=(.75+kap(fn))*SS-mul(C['A'],mul(S,SS-2*e2)+e3)-mul(C['B'],mul(S,e2)-e3)-mul(C['C'],e3)-mul(C['D'],SS-e2)-mul(C['E'],e2)-mul(C['F'],S-ww)-C['G']-2*e2; out['P3dT2']=mul(mul(P3,P3),mul(dT,dT)); out['P2']=P2; out['R']=C['R']; out['maxcoef']=max(np.abs(M[n]).max() for n in M); return out
if __name__=='__main__':
    import time; t=time.time(); K=int(sys.argv[2]); o=build(sys.argv[1],K); print('monomials',len(MON),'t %.1f'%(time.time()-t),'largest coefficient of K %.1f'%o['maxcoef'],'R(words) %.4f P2 %.3f'%(o['R'][0],o['P2'][0])); o['same']=o['same0']-o['P3dT2']/(4*o['P2'][0]*.97)
    for nm in ('other','opp','same'): c=o[nm]; print(nm,'orders 0,1: %.1e %.1e'%(abs(c[0]),np.abs(c[DEG==1]).max()),'sum|c| by order',[float('%.2g'%np.abs(c[DEG==d]).sum()) for d in range(2,K+1)]); H=np.zeros((6,6)); 
def tail(fn,K,r,lowP2,N=60):
    """rigorous bound of sum over orders > K of |slack series| / rho^2 for |x_i| <= rho <= r: every factor is replaced by the series with absolute values (majorant), in one variable rho.
    The kernel is first written in powers of a = w - w0 (exactly), so its majorant has no cancellation to lose."""
    from math import comb; C=json.load(open(fn)); cv=lambda p,q:np.convolve(p,q)[:N]; P=lambda *c:np.r_[np.array(c,float),np.zeros(N-len(c))]; W=.5**.5; W_=Q2(0,F(1,2)); f={}
    for n in C['K']:
        fs=[tuple(x) for x in C['K'][n][0]]; ix={g:i for i,g in enumerate(fs)}; m=len(fs); M=[[Q2(0)]*m for _ in range(m)]
        for p,q,a,b in C['K'][n][1]: M[p][q]=M[q][p]=Q2(F(a),F(b))
        T=[[Q2(0)]*m for _ in range(m)]
        for i,(a,b,e) in enumerate(fs):
            for k in range(e+1): T[i][ix[(a,b,k)]]=W_**(e-k)*comb(e,k)
        R=[[sum((M[i][j]*T[j][c] for j in range(m) if not T[j][c].zero()),Q2(0)) for c in range(m)] for i in range(m)]; Z=np.array([[float(sum((R[i][c]*T[i][q] for i in range(m) if not T[i][q].zero()),Q2(0))) for c in range(m)] for q in range(m)])
        g=np.zeros(N)
        for i,(a,b,e) in enumerate(fs):
            for j,(c,d,h) in enumerate(fs): g[a+b+e+c+d+h]+=abs(Z[i,j])*2.**(a+c)
        f[n]=g*(1+1e-9)
    def pw(p,al): # majorant of p^al for p(0)>0 , p given by absolute values
        v=p/p[0]; v=v.copy(); v[0]=0; o=P(1.); t=P(1.); c=1.
        for k in range(1,N): t=cv(t,v); c*=(al-k+1)/k; o=o+abs(c)*t
        return o*p[0]**al
    w=P(W,1.); u=P(.25,W,.5+1.); e=P(0,1.+W,1.); q=(cv(u,u)+cv(e,e))/4; q[0]=1/64; m1=(u+e)/2; r1=pw(q,.25); s2=cv(r1,r1); s2=cv(s2,P(1.)); S1=cv(r1,r1); S2=cv(S1,S1); S3=cv(S2,S1); ww=cv(w,w)
    # 4 sqrt D = 4 (q q')^(1/4): S1 = majorant of (q q')^(1/4), S2 of its square, S3 of its cube
    g1=16*kap(fn)*S2+4*cv(S3,5*f['A']+5*f['B']+f['C'])+2*cv(S2,5*f['D']+3*f['E'])+cv(f['F'],4*S1+ww)+f['G']
    X2=P(0,0,1.); g1=g1+cv(f['R'],X2+cv(4*S1+ww,X2)) # the overlap bound
    sq=pw(P(1.5,2*W,1.),.5); S=cv(sq,sq); SS=cv(S,S); T=2*cv(m1,m1); e2=SS/4+T; e3=cv(T,S)/2; P3=f['A']+f['B']+f['C']; g2=(.75+kap(fn))*SS+cv(f['A'],cv(S,SS+2*e2)+e3)+cv(f['B'],cv(S,e2)+e3)+cv(f['C'],e3)+cv(f['D'],SS+e2)+cv(f['E'],e2)+cv(f['F'],S+ww)+f['G']+2*e2+cv(cv(P3,P3),cv(T,T))/(4*lowP2)
    out=[]
    for g in (g1,g1,g2):
        t=g[K+1:]*r**(np.arange(K+1,N)-2.); q_=(g[N-1]/g[N-31])**(1/30)*r; assert q_<.5; out.append(float(t.sum()+2*t[-1]*q_/(1-q_)))
    return out
