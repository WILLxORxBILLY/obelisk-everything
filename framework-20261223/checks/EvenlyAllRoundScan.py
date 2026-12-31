"""Step 210, second road. All things of just s start items, those that turn back too, each once; those whose ends meet are left out (they are silent to what would come next). A row and a square net.
1. The mean square of the way from end to end, for each size. 2. Is it alike in every direction: (5, 0) against (3, 4), both 5 away. 3. How many are straight. Needs numpy. Agent-written, Dec 31, 2026."""
import numpy as np
from math import comb
def by_size(H1,smax):      # waves over the net, times q^s to keep the numbers small
    H=[None,H1]
    for s in range(2,smax+1):
        v=np.zeros_like(H1)
        for r in range(1,s//2+1): v+=H[r]*H[s-r]*(4 if 2*r<s else 2)
        H.append(v-v.mean())
    return H
N=512; t=2*np.pi*np.arange(N)/N; row=by_size(.125*np.cos(t),240); d=np.minimum(np.arange(N),N-np.arange(N))
one=[None]+[np.fft.ifft(h).real for h in row[1:]]
ones=lambda s:2**(s-1)*comb(2*s-2,s-1)//s
print('row: mean square way over the size, sizes 10, 30, 60, 120, 240:',['%.3f'%((one[s]*d*d).sum()/one[s].sum()/s) for s in (10,30,60,120,240)])
M=128; u=2*np.pi*np.arange(M)/M; w=.034; H=by_size(w*2*(np.cos(u)[:,None]+np.cos(u)[None,:]),121); e=np.minimum(np.arange(M),M-np.arange(M)); X,Y=e[:,None]*np.ones((1,M)),e[None,:]*np.ones((M,1))
sg=np.where(np.arange(M)<M//2,np.arange(M),np.arange(M)-M); SX,SY=sg[:,None]*np.ones((1,M)),sg[None,:]*np.ones((M,1))
for s in (3,11,31,61,121):
    a=np.fft.ifft2(H[s]).real; n=a.sum(); ms2=(a*(X*X+Y*Y)).sum()/n/s; st=sum(comb(s,k) for k in range(s+1))*4-4      # shortest walks of s links from a place: 4 slants, the 4 along an axis once
    print('square net, size %3d: mean square way over the size %.3f; along an axis x 2 %.4f, along a slant x 2 %.4f; things to (5, 0) for one to (3, 4): %s; straight ones among all: %.1e'%(s,(a*(X*X+Y*Y)).sum()/n/s,2*(a*X*X).sum()/n/s,2*(a*(SX+SY)**2/2).sum()/n/s,'%.4f'%(a[5,0]/a[3,4]) if s>=7 else '-',st*ones(s)*w**s/n))
# on a row it does not settle: numbers and mean squares by size, by the exact recursions R(s) = 4 x sum R(r) N(s - r) (step 210); 1/4 for each factor e is expected (step 158)
S=960; K=1024; th=2*np.pi*np.arange(K)/K; w=np.pi**2/128; Z=np.zeros((S+1,K)); Z[1]=w*2*np.cos(th)
for s in range(2,S+1): v=2*np.einsum('ij,ij->j',Z[1:s],Z[s-1:0:-1]); Z[s]=v-v.mean()
Nn=Z[:,0]; R=np.zeros(S+1); R[1]=2*w
for s in range(2,S+1): R[s]=4*np.dot(R[1:s],Nn[s-1:0:-1])
q=[(s,R[s]/Nn[s]/s) for s in (30,60,120,240,480,960)]; print('row, further on: mean square way over the size',['%d: %.3f'%x for x in q],'| more for each doubling, over log 2:',['%.3f'%((b[1]-a[1])/np.log(2)) for a,b in zip(q,q[1:])])
# far out on the row, from the square law of step 158: N(w) = (1 - e)/4 and R(w) = 2 w/e, where e solves: mean over all waves of sqrt(e^2 + 32 w sin^2) = 1; the numbers by size are integrals over the cut beyond the edge.
# The mean is an elliptic integral, taken by its series for small e with the logarithm carried on. (The framework session's question: does the slope turn back to 1/4?)
from math import pi,log
n0=np.arange(40); an=np.cumprod(np.r_[1.0,((n0[1:]-.5)/n0[1:])]); dn=log(4)-np.r_[0,np.cumsum(2*(1/(2*n0[1:]-1)-1/(2*n0[1:])))]; bn=an*np.cumprod(np.r_[1.0,(n0[1:]+.5)/(n0[1:]+1)])
def F(le,M):
    e=np.exp(le); r=np.sqrt(e*e+M); lk=le-np.log(r); k2=np.exp(2*lk); P=k2[:,None]**n0
    return 2/pi*r*(1+.5*k2*(P*bn*(-lk[:,None]+dn-1/((2*n0+1)*(2*n0+2)))).sum(1))-1,2/pi*(P*an**2*(-lk[:,None]+dn)).sum(1)/r*e*e
x=np.linspace(log(1e-60),log(.3),12000); dl=np.exp(x); mc=pi/2; base=np.log(mc)+.5*x-1j*pi/2; le=base.copy()
for _ in range(60): le=base-.5*np.log(np.log(4*mc)-le+.5)
big=dl>1e-9
for _ in range(20): f,g=F(le[big],mc*mc*(1+dl[big])); le[big]-=f/g
ee=np.exp(le)
def far(s): g=np.exp(-(s+1)*np.log1p(dl))*dl; return abs(((2*pi**2/128*(1+dl)/ee).imag*g).sum()/((ee/4).imag*g).sum())/s
print('row, far out, more for each doubling, over log 2:',['10^%d: %.4f'%(k,(far(2*10.**k)-far(10.**k))/log(2)) for k in (5,6,8,10,13,16,20,30,40)])
# why 1.34 (the Maldacena session's closed form): mean square over size goes to 2k x mean(1/root q)/mean(root q), q = 2k - the start's wave, means over all waves, k directions; midpoint grids, two sizes, taken to no width
def closed(k,m):
    a=2-2*np.cos(2*np.pi*(np.arange(m)+.5)/m); q=a
    for _ in range(k-1): q=np.add.outer(q,a)
    return 2*k*(1/np.sqrt(q)).mean()/np.sqrt(q).mean()
c2=[closed(2,m) for m in (1000,2000)]; c3=[closed(3,m) for m in (80,160)]; lim2=2*c2[1]-c2[0]; lim3=(4*c3[1]-c3[0])/3
m=48; a=2*np.cos(2*np.pi*np.arange(m)/m); C3=by_size(.0243*(a[:,None,None]+a[None,:,None]+a[None,None,:]),41); d=np.minimum(np.arange(m),m-np.arange(m))**2; f=np.fft.ifftn(C3[41]).real
print('closed form: square net %.4f, cubic net %.4f | by size: square net %.4f at 121, cubic net %.4f at 41'%(lim2,lim3,ms2,3*(f*d[:,None,None]).sum()/f.sum()/41))
