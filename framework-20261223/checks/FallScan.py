"""What a link counts is its length, and then things fall (CHAIN step 518). Agent-written, Jan 2, 2027. Proofs: Fall.lean.
In the round of all ways a link that acts counts g beside 1 for a link that does not (step 474). Here g may differ from link to link, and m from place to place for the kept thing (step 502).
1. One g for each direction: is E^2 = the sum of g^2 4 sin^2 k, and m^2, for each wave?
2. All that is at a place, links and mass, counts N(x) = 1 - a x. Let go of things at rest, with different masses. How far have they fallen, beside 8 a t^2 over (1 + m^2)^2?
3. A wave without a mass that goes past, square to the slope. How far has it fallen? And if the links count N^2 and the mass N, so that lengths are stretched as well: how far does the wave fall then, and how far a mass at rest?
4. If a link acts in each round by chance, with share g, drawn anew each time: does a long wave go as if the link counted g?"""
import itertools, math
import numpy as np
sx=np.array([[0,1],[1,0.]]); sz=np.diag([1,-1.]); J=np.array([[0,1],[-1,0.]])
def row(n,link,mass): # a row of n places with two points, not closed
    A=np.zeros((2*n,2*n))
    for x in range(n):
        A[2*x:2*x+2,2*x:2*x+2]+=mass(x)*J
        if x+1<n: A[2*x:2*x+2,2*x+2:2*x+4]+=link(x+.5)*sx; A[2*x+2:2*x+4,2*x:2*x+2]-=link(x+.5)*sx
    return A
def fall(a,m,T,stretch=False,n=700,width=40,start=None): # let go of a mass at rest, all of one sign of turning
    c=n//2; N=lambda x: 1-a*(x-c); link=(lambda x: N(x)**2) if stretch else N; E=np.eye(2*n); R=np.linalg.solve(E-row(n,link,lambda x: m*N(x)),E+row(n,link,lambda x: m*N(x)))
    k=2*np.pi*np.fft.fftfreq(n); x=np.arange(n); g=np.fft.fft(np.exp(-(x-c)**2/(4*width**2))); f=[]
    H=[-1j*(2j*math.sin(q)*sx+m*J) for q in k]; v=np.array([(np.eye(2)+h/math.sqrt(4*math.sin(q)**2+m*m))@np.array([1,1j])/2 for h,q in zip(H,k)]) # the half that turns one way
    f=np.array([np.fft.ifft(v[:,i]*g) for i in (0,1)]).T.reshape(-1); f/=np.linalg.norm(f); where=lambda f: float(((abs(f)**2).reshape(n,2).sum(1)*x).sum())-c; p0=where(f)
    for _ in range(T): f=R@f
    return where(f)-p0
def step(f,g1,g2): # two directions, no mass
    M=lambda S,h: (S@h.reshape(2,-1)).reshape(f.shape); return M(sx,g1*np.roll(f,-1,1)-np.roll(g1[None]*f,1,1))+M(sz,g2*np.roll(f,-1,2)-np.roll(g2[None]*f,1,2))
def turn(f,g1,g2): # (1 + A) / (1 - A) f = (1 + A)^2 / (1 - A^2) f
    A=lambda h: step(h,g1,g2); b=A(f)+f; b=A(b)+b; x=b/2; r=b-(x-A(A(x))); p=r.copy(); s=(abs(r)**2).sum()
    while s>1e-18: z=p-A(A(p)); al=s/(p.conj()*z).sum().real; x+=al*p; r-=al*z; t=(abs(r)**2).sum(); p=r+t/s*p; s=t
    return x
def light(a,k,T,power,n=144,width=11):
    X,Y=np.meshgrid(np.arange(n)-n//2,np.arange(n)-n//2,indexing='ij'); q=2*np.pi*np.fft.fftfreq(n); Q=np.meshgrid(q,q,indexing='ij'); g=np.fft.fft2(np.exp(-(X**2+(Y+36)**2)/(4*width**2)+1j*k*Y)); r=np.sqrt(np.sin(Q[0])**2+np.sin(Q[1])**2)+1e-15; u,w=np.sin(Q[0])/r,np.sin(Q[1])/r
    f=np.array([np.fft.ifft2(g*(1+w)),np.fft.ifft2(g*u)]); f/=math.sqrt((abs(f)**2).sum()); W=lambda f,Z: float(((abs(f)**2).sum(0)*Z).sum()); N=lambda x: (1-a*x)**power; x0,y0=W(f,X),W(f,Y); g1,g2=N(X+.5),N(X*1.)
    for _ in range(T): f=turn(f,g1,g2)
    return W(f,X)-x0,W(f,Y)-y0
if __name__=='__main__':
    L=(6,8); g=(1,.5); m=.3; A=np.zeros((2*48,)*2); at=lambda p: 2*(p[0]%6*8+p[1]%8)
    for p in itertools.product(range(6),range(8)):
        i=at(p); A[i:i+2,i:i+2]+=m*J
        for d,S in enumerate((sx,sz)): q=(p[0]+(d==0),p[1]+(d==1)); s=-1 if q[d]==L[d] else 1; j=at(q); A[i:i+2,j:j+2]+=s*g[d]*S; A[j:j+2,i:i+2]-=s*g[d]*S
    E=np.sort(abs(np.linalg.eigvalsh(1j*A))); w=np.sort([math.sqrt(sum((2*c*math.sin((j+.5)*2*math.pi/n))**2 for c,j,n in zip(g,k,L))+m*m) for k in itertools.product(range(6),range(8)) for _ in (0,1)]); print('1. links that count 1 and 1/2, by direction : every wave has E^2 = the sum of g^2 4 sin^2 k, and m^2',bool(abs(E-w).max()<1e-12))
    a=.0004; T=100
    for m in (.1,.2,.4): d=fall(a,m,T); e=fall(a,m,T,True); s=8*a*T*T; print('2. mass',m,': fallen in',T,'rounds',round(d,1),'links, 8 a t^2 / (1 + m^2)^2 =',round(s/(1+m*m)**2,1),'; 3. with lengths stretched as well',round(e,1))
    a=.002; k=.15; T=20; e2=4*math.sin(k)**2; d1,y1=light(a,k,T,1); d2,y2=light(a,k,T,2); s=8*a*T*T/(1+e2)**2; print('3. a wave without a mass, gone',round(y1),'links in',T,'rounds : fallen',round(d1,2),', 8 a t^2 / (1 + E^2)^2 =',round(s,2),'; with lengths stretched as well',round(d2,2),', twice as far :',round(d2/d1,2))
    rng=np.random.default_rng(8); n=64; X=np.arange(n)[:,None]*np.ones((1,n)); out=[]
    for j in (1,4):
        k=2*math.pi*j/n; f0=np.array([1,1])[:,None,None]/math.sqrt(2)/n*np.exp(1j*k*X)
        for share in (.75,.5):
            T=int(round(2*math.pi/(2*math.atan(2*math.sin(k))*share))); f=f0.copy()
            for _ in range(T): f=turn(f,(rng.random((n,n))<share)*1.,(rng.random((n,n))<share)*1.)
            out.append((n//j,share,T,round(float(abs((f0.conj()*f).sum())),2)))
    print('4. links that act by chance : (length of the wave, share, rounds for one whole turn, how much of the wave is left after them)',out)
