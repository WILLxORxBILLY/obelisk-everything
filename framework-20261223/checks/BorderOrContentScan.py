"""Step 194, second road. 1. An endless row, all things at most n deep, counted by the rule of step 156: A(d) = S(d) + 2 x sum of A(e) A(d - e), d not 0 (checked against all things built one by one).
How even is the number of things with ends d apart; and how much of everything is other to a stretch of L places, for each thing at a place. 2. A closed row of 8 places: in the end all pairs of places are joined
alike (step 162), and C goes as (places in) x (places out). 3. The same stretches by size, no size favoured (steps 158, 164). Needs numpy. Agent-written, Dec 30, 2026."""
import numpy as np
from math import pi,sqrt,log
def one_by_one(n,B):      # things on a row long enough: count by ends from the place 0
    from collections import Counter
    R=2**B+1; T=[(i,i+1) for i in range(-R,R)]; done=set()
    for _ in range(B):
        by={}
        for i,(p,q) in enumerate(T): by.setdefault(p,[]).append(i); by.setdefault(q,[]).append(i)
        for i,j in [(i,j) for l in by.values() for i in l for j in l if len(set(T[i])&set(T[j]))==1 and (i,j) not in done]: done.add((i,j)); T.append(tuple(sorted(set(T[i])^set(T[j]))))
    c=Counter(q for p,q in T if p==0); return [c[d] for d in range(1,2**B+1)]
def by_depth(n,size):      # shares, to keep numbers small; index d mod size
    a=np.zeros(size); a[1]=a[-1]=1.0; s=a.copy(); L=0.0      # a x exp(L) are the numbers
    for _ in range(n):
        b=2*np.fft.irfft(np.fft.rfft(a)**2,size)+s*np.exp(-2*L); b[0]=0; m=b.max(); a=np.maximum(b/m,0); L=2*L+log(m)
    return a,L
for B in (1,2): a,L=by_depth(B,64); assert [round(a[d]*np.exp(L)) for d in range(1,2**B+1)]==one_by_one(0,B)
print('the rule gives the same as all things built one by one, 1 and 2 deep:',one_by_one(0,1),one_by_one(0,2))
Ls=(1,4,16,64,256,1024)
for n in (4,6,8,10,12,14):
    a,_=by_depth(n,2**17); d=np.arange(len(a)); d=np.minimum(d,len(a)-d); t=a.sum(); spread=sqrt((a*d*d).sum()/t)
    C=[float((a*np.minimum(d,L)).sum()/t) for L in Ls]
    print('depth %2d: typical length %7.1f. Things with ends 8 apart for each with ends 1 apart: %.4f. C for each thing at a place, stretch of'%(n,spread,a[8]/a[1]),dict(zip(Ls,[round(c,2) for c in C])),'| border alone would be %.1f'%float((a*d).sum()/t))
N=8; A=np.array([[1. if (p-q)%N in (1,N-1) else 0. for q in range(N)] for p in range(N)]); st=A.copy(); L=0.
for _ in range(60):
    B=2*A@A+st*np.exp(-2*L); np.fill_diagonal(B,0); m=B.max(); A=B/m; L=2*L+log(m)
print('closed row of 8 places, 60 deep: least and greatest number of things for a pair of places, as shares: %.6f, %.6f'%(A[~np.eye(N,dtype=bool)].min(),A.max()),'| C for 1 to 7 places, over C for 1:',[round(float(A[:k,k:].sum()/A[:1,1:].sum()),4) for k in range(1,8)],'| k(8 - k)/7:',[round(k*(8-k)/7,4) for k in range(1,8)])
P=lambda k:1/(4*(4*k*k-1)); print('by size, no size favoured: C for each thing at a place, same stretches:',{L:round(sum(2*P(k)*min(k,L) for k in range(1,200001))/.25+4*2*L/(8*400001),2) for L in Ls})
a=np.zeros(2**16); a[1]=a[-1]=1.; s=a.copy(); L=0.; d=np.minimum(np.arange(2**16),2**16-np.arange(2**16)); r=[]; old=None      # why 1.7: the mean square of the length grows by 2/(1 - z), z the share of joins whose ends meet
for n in range(1,15):
    c=np.fft.irfft(np.fft.rfft(a)**2,2**16); z=c[0]/c.sum(); b=2*c+s*np.exp(-2*L); b[0]=0; m=b.max(); a=np.maximum(b/m,0); L=2*L+log(m); ms=(a*d*d).sum()/a.sum(); r.append((n,ms/2**n,ms/old if old else 0,2/(1-z))); old=ms
print('depth, mean square of the length over 2^n, its growth, 2/(1 - z):',[(n,'%.3f %.4f %.4f'%(x,y,w)) for n,x,y,w in r if n in (6,8,10,12,14)]); assert all(abs(y-w)<1e-3 for n,x,y,w in r if n>4)
# by size (the Maldacena session's point): things of just s start items have a typical length too; only all sizes together, at the edge weight, have none
K=2048; th=2*pi*np.arange(K)/K; w=pi**2/128; mx=600; H=np.zeros((mx+1,K)); H[1]=w*2*np.cos(th)      # waves of the numbers by size, times w^s
for q in range(2,mx+1):
    v=2*(H[1:q]*H[q-1:0:-1]).sum(0); H[q]=v-v.mean()      # ends that meet are left out
d=np.minimum(np.arange(K),K-np.arange(K)); f=lambda h:np.fft.ifft(h).real
def show(a): t=a.sum(); return [round(float((a*np.minimum(d,L)).sum()/t),2) for L in (1,2,4,8,16,32,64)]
print('one size s: root mean square length',{q:round(float(sqrt((f(H[q])*d*d).sum()/f(H[q]).sum())),1) for q in (100,200,400,600)},'| C for each thing at a place, L = 1, 2, 4, .. 64, s = 600:',show(f(H[600])))
Cw=lambda L:2*sum(P(k)*min(k,L) for k in range(1,200001))+2*L/(8*400001)
print('all sizes at the edge weight: C(2L) - C(L) at L = 8, 32: %.4f, %.4f, and 1/8 log 2 = %.4f'%(Cw(16)-Cw(8),Cw(64)-Cw(32),log(2)/8))
a,_=by_depth(14,2**17); d=np.minimum(np.arange(2**17),2**17-np.arange(2**17)); print('depth 14: plain mean of the length %.1f, root mean square %.1f; share of things longer than 16, 64, 256, 1024:'%((a*d).sum()/a.sum(),sqrt((a*d*d).sum()/a.sum())),['%.3f'%(a[d>L].sum()/a.sum()) for L in (16,64,256,1024)])
