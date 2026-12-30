#!/usr/bin/env python3
"""usage: python3 local10.py kernel.json     Near the ten words: slack >= 0, with zero only at the words.
x = (w-w0, w'-w0, H, H'), box |x1|,|x2| <= r, 0 <= x3,x4 <= 3 r, r = 0.08.  Orders 0 and 1 of the slack vanish exactly (exactside.py checks this in Q(sqrt2)).
Blow-up: x = rho*(y1,y2,3y3,3y4), max|y| = 1, 0<=rho<=r. slack/rho^2 = polynomial in (rho,y) of order <= KP  -  rest, with a proved bound for the rest."""
import sys, numpy as np
from math import comb
import jets
from jets import *
R0=float(__import__('os').environ.get('R0','.08')); SG=np.array([1,1,3,3.]); KP=int(__import__('os').environ.get('KP','11')); KT=int(__import__('os').environ.get('KT','17'))
def absval(fn,r):
    """value at |x| = (r,r,3r,3r) of the series with all coefficients replaced by absolute values (majorants of every factor), as truncated series in one variable rho up to order KT and as a full value"""
    FS,M=load(fn); W=.5**.5; N=400
    def m1(co): return np.abs(np.array(co))        # one variable, step r
    w=np.zeros(N); w[0]=W; w[1]=1
    def cut(p): return p[:N]
    al=m1(series_pow(.5,-2*W,-1.,.5,N-1)); ga=m1(series_pow(1.5,2*W,1.,.5,N-1)); b=m1(series_pow(1.,0.,-1.,.25,N-1)); be=b*3.**np.arange(N)   # x3 = 3 rho y3
    P=lambda *c: np.r_[np.array(c,float),np.zeros(N-len(c))]; conv=lambda p,q: np.convolve(p,q)[:N]
    ww=P(W,1.); u=P(.5,2*W,1.); up=P(1.5,2*W,1.); h=conv(P(0,3.),u)      # |1-w^2| <= .5 + 2W|a| + a^2
    pw=[P(1.)]; [pw.append(conv(pw[-1],ww)) for _ in range(12)]; ph=[P(1.)]; [ph.append(conv(ph[-1],h)) for _ in range(4)]
    f={}
    for n in FS: X=np.array([conv(ph[a],pw[i]) for a,i in FS[n]]); Y=np.abs(M[n])@X; f[n]=sum(conv(X[i],Y[i]) for i in range(len(X)))
    s=conv(conv(al,al),conv(be,be)); s2=conv(s,s); s3=conv(s2,s); PP=conv(u,u)/4; HJ=P(0,0,9.); w2=conv(ww,ww); g1=s2/8+conv(s3,5*f['A']+5*f['B']+f['C'])/16+conv(s2,5*f['D']+3*f['E'])/8+conv(f['F'],s+w2)+f['G']+conv(conv(f['R'],PP),HJ)
    S=conv(ga,ga); S2=conv(S,S); S3=conv(S2,S); T=conv(PP,P(1.)+HJ)/2; dT=conv(PP,P(0,6.))/2; e2=S2/4+T; e3=conv(T,S)/2; P3=f['A']+f['B']+f['C']
    g2=7/8*S2+conv(f['A'],S3+2*conv(S,e2)+e3)+conv(f['B'],conv(S,e2)+e3)+conv(f['C'],e3)+conv(f['D'],S2+e2)+conv(f['E'],e2)+conv(f['F'],S+w2)+f['G']+conv(conv(f['R'],PP),HJ)+2*e2+conv(conv(P3,P3),conv(dT,dT))/(4*P2LOW)
    out=[]
    for g in (g1,g1,g2):
        t=g[KT+1:]*r**(np.arange(KT+1,N)-2.); q=(g[N-1]/g[N-51])**(1/50)*r; assert q<.6; out.append(t.sum()+t[-1]*q/(1-q)*2)      # geometric end: ratio of late coefficients
    return out
def be(m): return np.linalg.inv(np.array([[comb(m,j)*(i/m)**j*(1-i/m)**(m-j) for j in range(m+1)] for i in range(m+1)]))
P2LOW=float(__import__('os').environ.get('P2L','.7'))
if __name__=='__main__':
    fn=sys.argv[1]; o=build(fn,KT); DEG,MON=jets.DEG,np.array(jets.MON); p2=o['P2']; sm=np.array([np.prod(SG**k) for k in MON]); assert p2[0]-(np.abs(p2*sm)*R0**DEG)[1:].sum()>P2LOW or print('P2 low',p2[0]-(np.abs(p2*sm)*R0**DEG)[1:].sum())
    o['same']=o['same_noP3']-o['P3sq']/(4*P2LOW); tails=absval(fn,R0); ok=True
    for nm,tail in zip(('other','opp','same'),tails):
        c=o[nm]*sm; assert np.abs(c[DEG<=1]).max()<1e-11; mid=sum(np.abs(c[DEG==d]).sum()*R0**(d-2) for d in range(KP+1,KT+1)); rest=mid+tail+1e-9
        # polynomial g(rho,y): coefficient arrays [d-2][k1][k2][k3][k4]
        G=np.zeros((KP-1,)+(KP+1,)*4)
        for i in np.where((DEG>=2)&(DEG<=KP))[0]: G[(DEG[i]-2,)+tuple(MON[i])]+=c[i]*R0**(DEG[i]-2)      # rho scaled to [0,1]
        cells=0; least=9
        for face in range(4):
            for sgn in ((1,-1) if face<2 else (1,)):
                T=np.moveaxis(G,face+1,-1)@(float(sgn)**np.arange(KP+1)); oth=[k for k in range(4) if k!=face]; lo=np.array([0.]+[-1. if k<2 else 0. for k in oth]); hi=np.ones(4); st=[(lo,hi)]
                deg=[KP-2,KP,KP,KP]; B=[be(d) for d in deg]
                while st:
                    batch=st[-256:]; st=st[:-256]; cells+=len(batch); L=np.array([x[0] for x in batch]); U=np.array([x[1] for x in batch]); V=np.broadcast_to(T,(len(batch),)+T.shape)
                    for ax in range(4): # power basis on [l,u] -> Bernstein : nodes then inverse
                        d=deg[ax]; t=np.arange(d+1)/d; x=L[:,ax,None]+(U-L)[:,ax,None]*t; VM=x[:,:,None]**np.arange(d+1); Q=np.einsum('ij,njk->nik',B[ax],VM); V=np.moveaxis(np.einsum('nik,n...k->n...i',Q,np.moveaxis(V,ax+1,-1)),-1,ax+1)
                    mn=V.reshape(len(batch),-1).min(1); good=mn>rest+1e-6; least=min(least,mn[good].min()-rest if good.any() else 9)
                    for q in np.where(~good)[0]:
                        v=V[q]; sp=[np.abs(np.diff(v,axis=a)).max()*deg[a] for a in range(4)]; a=int(np.argmax(sp)); m=(L[q,a]+U[q,a])/2; h1=U[q].copy(); h1[a]=m; l2=L[q].copy(); l2[a]=m; st+=[(L[q],h1),(l2,U[q])]
                    if cells>400000: ok=False; print('STOP',nm,face,sgn,'worst',mn.min(),L[mn.argmin()],U[mn.argmin()]); break
        print('%-6s rest %.1e (orders %d-%d: %.1e, beyond: %.1e)  cells %d  least margin %.1e'%(nm,rest,KP+1,KT,mid,tail,cells,least),flush=True)
    print('LOCAL PROVED' if ok else 'LOCAL FAILED')
