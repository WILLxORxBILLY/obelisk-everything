import numpy as np
N=2048; t=2*np.pi*np.fft.fftfreq(N); g=2*(1-np.cos(t))+0.0
S=np.sqrt(g[:,None]+g[None,:])            # s(0)-s = 2(1-cos x)+2(1-cos y); e = sqrt(8w (s0-s)), mean of e is 1
r8w=1/S.mean(); e=r8w*S; P=np.fft.ifft2((1-e)/4).real; kap=r8w/(8*np.pi)
print('w =',r8w**2/8,'P(0) = %.1e'%P[0,0],'total',P.sum(),'P r^3 / kappa at (20,0), (12,16):',P[20,0]*8000/kap,P[12,16]*8000/kap)
def C(A):
    F=np.fft.fft2(A); ac=np.fft.ifft2(np.abs(F)**2).real      # places p in A with p + d in A
    return float((P*(A.sum()-ac)).sum())
x=np.arange(N)-N//2; X,Y=np.meshgrid(x,x,indexing='ij')
def square(L): return ((X>=0)&(X<L)&(Y>=0)&(Y<L)).astype(float),4*L,4*L
def diamond(R): A=(np.abs(X)+np.abs(Y)<=R).astype(float); return A,4*np.sqrt(2)*(R+.5),4*(2*R+1)
def disc(R): A=(X*X+Y*Y<=R*R).astype(float); return A,2*np.pi*np.sqrt(A.sum()/np.pi),4*(2*int(R)+1)
for name,f,sz in (('square',square,(32,64,128,256)),('diamond',diamond,(22,45,90,181)),('disc',disc,(20,40,80,160))):
    pr=None
    for s in sz:
        A,eu,li=f(s); c=C(A); 
        print(name,s,'round border %.1f, links cut %d, C = %.4f, C/round %.5f'%(eu,li,c,c/eu),'| growth of C/round per doubling / (2 kappa log 2): %.4f'%((c/eu-pr)/(2*kap*np.log(2))) if pr is not None else '')
        pr=c/eu
# below the edge: a finite range
for e0 in (.3,):
    f=lambda k:np.sqrt(e0**2+k*k*S**2).mean()-1
    lo,hi=0,2
    for _ in range(60):
        m=(lo+hi)/2; lo,hi=(m,hi) if f(m)<0 else (lo,m)
    P=np.fft.ifft2((1-np.sqrt(e0**2+lo*lo*S**2))/4).real
    for name,fn,sz in (('square',square,(64,256)),('diamond',diamond,(45,181)),('disc',disc,(40,160))):
        print('below the edge, e0 =',e0,name,['C/round %.5f, C/links %.5f'%(C(fn(s)[0])/fn(s)[1],C(fn(s)[0])/fn(s)[2]) for s in sz])
