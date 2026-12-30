"""truncated power series in x=(a,b,H,J) around a word pair, total degree <= K, with exact handling of orders 0 and 1"""
import sys,json,itertools,numpy as np
from q2 import *
class J:  # polynomial dict on index arrays, coefficients float
    K=8
    def __init__(s,c): s.c=c
def setK(K):
    global MON,IDX,MULI,MULJ,MULK,DEG
    J.K=K; MON=[m for d in range(K+1) for m in itertools.product(range(d+1),repeat=4) if sum(m)==d]; IDX={m:i for i,m in enumerate(MON)}; DEG=np.array([sum(m) for m in MON]); A=np.array(MON); I=[];Jj=[];Kk=[]
    for i,m in enumerate(MON):
        for j,n in enumerate(MON):
            if DEG[i]+DEG[j]<=K: I.append(i);Jj.append(j);Kk.append(IDX[tuple(A[i]+A[j])])
    MULI,MULJ,MULK=map(np.array,(I,Jj,Kk))
mul=lambda p,q:np.bincount(MULK,weights=p[MULI]*q[MULJ],minlength=len(MON))
const=lambda x:np.r_[float(x),np.zeros(len(MON)-1)]
def var(k,x0=0.): p=const(x0); m=[0]*4; m[k]=1; p[IDX[tuple(m)]]=1; return p
def uni(k,co): # sum co[i] x_k^i
    p=np.zeros(len(MON))
    for i,c in enumerate(co[:J.K+1]): m=[0]*4; m[k]=i; p[IDX[tuple(m)]]=c
    return p
def series_pow(c0,c1,c2,al,n): # (c0+c1 x+c2 x^2)^al
    a=[c0**al]; u=[c0,c1,c2]
    for m in range(1,n+1): a.append(sum((al*k-(m-k))*u[k]*a[m-k] for k in range(1,min(m,2)+1))/(m*c0))
    return a
def load(fn):
    C=json.load(open(fn)); FS={n:C['K'][n][0] for n in C['K']}; M={}
    for n in FS:
        m=np.zeros((len(FS[n]),)*2)
        for p,q,a,b in C['K'][n][1]: m[p,q]=m[q,p]=float(Q2(F(a),F(b)))
        M[n]=m
    return FS,M
def build(fn,K):
    setK(K); FS,M=load(fn); W=.5**.5; w=var(0,W);v=var(1,W);H=var(2);Jv=var(3); one=const(1.)
    def feats(x,h,fs):
        g=mul(h,one-mul(x,x)); px=[one];
        for _ in range(12): px.append(mul(px[-1],x))
        gh=[one]; 
        for _ in range(4): gh.append(mul(gh[-1],g))
        return [mul(gh[a],px[i]) for a,i in fs]
    f={}
    for n in FS:
        X=feats(w,H,FS[n]);Y=np.array(feats(v,Jv,FS[n])); Z=M[n]@Y; f[n]=sum(mul(X[i],Z[i]) for i in range(len(X)))
    al=series_pow(.5,-2*W,-1.,.5,K); be=series_pow(1.,0.,-1.,.25,K); s=mul(mul(uni(0,al),uni(1,al)),mul(uni(2,be),uni(3,be))); PP=mul(one-mul(w,w),one-mul(v,v))/4; HJ=mul(H,Jv); ww=mul(w,v)
    out={}
    s2=mul(s,s);s3=mul(s2,s)
    for nm,sg in (('other',1),('opp',-1)):
        out[nm]=s2/8-sg*mul(s3,5*f['A']+5*f['B']+f['C'])/16-mul(s2,5*f['D']+3*f['E'])/8-mul(f['F'],sg*s-ww)-f['G']-mul(mul(f['R'],PP),HJ)
    ga=series_pow(1.5,2*W,1.,.5,K); S=mul(uni(0,ga),uni(1,ga)); S2=mul(S,S); S3=mul(S2,S); T=mul(PP,one+HJ)/2; dT=mul(PP,H+Jv)/2; e2=S2/4+T; e3=mul(T,S)/2; P3=f['A']-f['B']+f['C']; P2=2*one-mul(2*f['A']-f['B'],S)-f['D']+f['E']
    out['same_noP3']=7/8*S2-mul(f['A'],S3-2*mul(S,e2)+e3)-mul(f['B'],mul(S,e2)-e3)-mul(f['C'],e3)-mul(f['D'],S2-e2)-mul(f['E'],e2)-mul(f['F'],S-ww)-f['G']-mul(mul(f['R'],PP),HJ)-2*e2; out['P3sq']=mul(mul(P3,P3),mul(dT,dT)); out['P2']=P2; return out
if __name__=='__main__':
    K=int(sys.argv[2]); o=build(sys.argv[1],K); o['same']=o['same_noP3']-o['P3sq']/(4*o['P2'][0])
    for nm in ('other','opp','same'):
        c=o[nm]
        for rho,sg in ((.05,np.array([1,1,3,3.])),(.05,np.array([1,1,2,2.])),(.1,np.array([1,1,3,3.]))):
            m=np.array([np.prod(sg**np.array(k)) for k in MON]); print(nm,'rho',rho,sg.astype(int).tolist(),'order sums /rho^2:',[float('%.1e'%(np.abs(c*m)[DEG==d].sum()*rho**(d-2) if d>1 else np.abs(c*m)[DEG==d].sum())) for d in range(K+1)])
