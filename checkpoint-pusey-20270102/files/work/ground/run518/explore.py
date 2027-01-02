import numpy as np, math
rng=np.random.default_rng(8)
sx=np.array([[0,1],[1,0]],complex); sz=np.diag([1,-1]).astype(complex); J=np.array([[0,1],[-1,0]],complex)
def act(f,g1,g2,m): # steps in two directions with weights on the links, and the kept thing J with weight m at each place
    r=lambda h,d: np.roll(h,-1,d+1); l=lambda h,d: np.roll(h,1,d+1); N=f.shape[1]
    a=g1*r(f,0)-l(g1[None]*f,0); b=g2*r(f,1)-l(g2[None]*f,1); M=lambda S,h: (S@h.reshape(2,-1)).reshape(f.shape)
    return M(sx,a)+M(sz,b)+M(J,m*f)
def turn(f,g1,g2,m):
    A=lambda h: act(h,g1,g2,m); b=A(f)+f; b=A(b)+b; x=b/2; r=b-(x-A(A(x))); p=r.copy(); s=(abs(r)**2).sum()
    while s>1e-16: z=p-A(A(p)); al=s/(p.conj()*z).sum().real; x+=al*p; r-=al*z; t=(abs(r)**2).sum(); p=r+t/s*p; s=t
    return x
N=64; X,Y=np.meshgrid(np.arange(N),np.arange(N),indexing='ij'); o=np.ones((N,N))
print('a long wave; each link acts in a share of the rounds, drawn anew each round: turn per round over the turn with all links acting, and what is left of the wave')
for n in (1,2,4):
    k=2*math.pi*n/N; f0=np.array([1,1])[:,None,None]/math.sqrt(2)/N*np.exp(1j*k*X); base=2*math.atan(2*math.sin(k))
    for g in (.75,.5,.25):
        f=f0.copy(); T=int(round(2*math.pi/(base*g))); ph=0; last=1
        for t in range(T):
            f=turn(f,(rng.random((N,N))<g)*1.,(rng.random((N,N))<g)*1.,0); c=(f0.conj()*f).sum(); ph+=np.angle(c/last); last=c
        print(' wave of',N//n,'links, share',g,': ratio',round(abs(ph)/T/base,3),', left after one whole turn of',T,'rounds',round(abs(c),3))
print('falling: all links and J count N(x) = 1 - a x')
N=96; X,Y=np.meshgrid(np.arange(N)-N//2,np.arange(N)-N//2,indexing='ij'); a=.0015; Nx=1-a*X; g1=1-a*(X+.5); g2=1-a*X
for m in (.1,.2,.4):
    f=np.array([1,1j])[:,None,None]*np.exp(-((X+15)**2+Y**2)/(4*8.**2)); f/=math.sqrt((abs(f)**2).sum()); out=[]
    for t in range(41):
        if t%10==0: out.append(round(float(((abs(f)**2).sum(0)*X).sum()),2))
        f=turn(f,g1,g2,m*Nx)
    print(' mass',m,': place every ten rounds',out,', expected at 40:',round(-15+.5*16*a*1600,1))
