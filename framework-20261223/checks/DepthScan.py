"""Step 160, second road. Lines of made things on a net with no end, at the edge weight. P comes from the square law (step 158) by waves; then lines are followed step by step.
1. The local law, on a ring of 64 by 64: change of the change with depth + 8w x (neighbours less itself) = 0. 2. Lines of exactly n steps that lead d further on: their weight x rho^(k+1) / n, with
rho^2 = n^2 + r^2/(8w), should not depend on n and d far away; with lines whose two ends meet let through, and with such lines stopped. 3. Lines of n steps or more: weight x rho^(k-1). Uses numpy.
Agent-written, Dec 30, 2026."""
import numpy as np
from math import pi,sqrt
def net(k,L,off=0.):
    ax=2*pi*(np.arange(L)+off)/L; g=np.meshgrid(*[2-2*np.cos(ax)]*k,indexing='ij'); lap=sum(g); w=1/(8*np.sqrt(lap).mean()**2); return lap,w
lap,w=net(2,64); e=np.sqrt(8*w*lap); st=np.zeros((64,64)); st[1,0]=1; f=lambda X:np.real(np.fft.ifft2((1-e)*np.fft.fft2(X)))
A=f(f(st)); B=f(A); C=f(B); nb=sum(np.roll(A,s,a) for s in (1,-1) for a in (0,1))-4*A; x=float(abs(C-2*B+A+8*w*nb).max()); assert x<1e-15
P=np.real(np.fft.ifft2((1-e)/4)); print('local law, largest error %.1e'%x,'| a step may be of any length: P at 1, 2, 5, 10 along an axis:',[float('%.2g'%P[d,0]) for d in (1,2,5,10)])
for k,L,N,ns,ds in ((2,512,40,(10,20,40),((12,0),(20,0),(12,16))),(3,96,20,(12,16,20),((8,0,0),(6,4,4),(4,4,7)))):
    lap,w=net(k,L); e=np.sqrt(8*w*lap); c=sqrt(8*w)
    for stop in (False,True):
        X=np.zeros((L,)*k); X[(1,)+(0,)*(k-1)]=X[(-1,)+(0,)*(k-1)]=.5; o=[]
        for n in range(1,N+1):
            X=np.real(np.fft.ifftn((1-e)*np.fft.fftn(X)))
            if stop: X[(0,)*k]=0
            if n in ns: o.append((n,[round(float(X[d]*(n*n+sum(t*t for t in d)/(8*w))**((k+1)/2)/n),3) for d in ds]))
        print(k,'dimensions, exactly n steps, lines whose ends meet',('stopped' if stop else 'let through'),'| at',ds,':',o,'' if stop else '| far away it should be %.3f'%({2:1/(2*pi),3:1/pi**2}[k]/c**k),flush=True)
    for L2 in ({2:512,3:96}[k],{2:2048,3:192}[k]):      # two sizes of the ring: what is missing far away goes down with the size
        lap2,w2=net(k,L2,.5); e2=np.sqrt(8*w2*lap2); c2=sqrt(8*w2); ph=lambda d:np.exp(1j*pi*sum(d)/L2); o=[]
        for n in ns[:2]:
            G=np.fft.ifftn((1-e2)**n/e2); o.append((n,[round(float(np.real(G[d]*ph(d))*(n*n+sum(t*t for t in d)/(8*w2))**((k-1)/2)),3) for d in ds]))
        print('   n steps or more, ring of',L2,', x rho^%d:'%(k-1),o,'| far away it should be %.3f'%({2:1/(2*pi),3:1/(2*pi**2)}[k]/c2**k),flush=True)
