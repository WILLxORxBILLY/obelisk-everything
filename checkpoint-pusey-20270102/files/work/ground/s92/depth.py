import numpy as np
from math import pi,sqrt
def edge_net(k,L):
    ax=2*pi*np.arange(L)/L; g=np.meshgrid(*[2-2*np.cos(ax)]*k,indexing='ij'); lap=sum(g)     # s0 - s
    w=1/(8*np.sqrt(lap).mean()**2); return lap,w
def show(k,L,pts,N,kill):
    lap,w=edge_net(k,L); e=np.sqrt(8*w*lap); q=1-e; P=np.real(np.fft.ifftn((1-e)/4)); assert abs(P[(0,)*k])<1e-12
    st=np.zeros((L,)*k); st[(1,)+(0,)*(k-1)]=.5; st[(-1,)+(0,)*(k-1)]=.5
    # lines of exactly n steps: L_{n+1} = 4 P * L_n ; kill: a line stops when its two ends meet
    Ls=[st]; 
    for n in range(N):
        X=np.real(np.fft.ifftn(q*np.fft.fftn(Ls[-1])))
        if kill: X[(0,)*k]=0
        Ls.append(X)
    c=sqrt(8*w); return w,c,Ls
for k,L in ((2,1024),(3,160)):
    for kill in (False,True):
        N=60 if k==2 else 30; w,c,Ls=show(k,L,None,N,kill)
        # exactly n steps: n / rho^(k+1), rho^2 = n^2 + r^2/(8w)
        rows=[]
        for n in ((10,20,40) if k==2 else (8,16,24)):
            for d in (((8,0),(12,0),(20,0),(12,16)) if k==2 else ((5,0,0),(3,4,0),(8,0,0),(6,4,4))):
                r=sqrt(sum(x*x for x in d)); rho=sqrt(n*n+r*r/(8*w)); rows.append((n,d,round(float(Ls[n][d]*rho**(k+1)/n),4)))
        print(k,'dims | lines stop when ends meet:',kill,'| speed sqrt(8w) =',round(c,4),'| L_n(d) rho^%d / n:'%(k+1)); print('   ',rows)
# the local law, exactly, with lines that may pass through
lap,w=edge_net(2,64); e=np.sqrt(8*w*lap); st=np.zeros((64,64)); st[1,0]=1
f=lambda X:np.real(np.fft.ifft2((1-e)*np.fft.fft2(X)))
A=f(f(st)); B=f(A); C=f(B); nb=sum(np.roll(A,s,a) for s in (1,-1) for a in (0,1))-4*A
print('second difference in depth + 8w x (neighbours - itself): largest',float(abs(C-2*B+A+8*w*nb).max()))
