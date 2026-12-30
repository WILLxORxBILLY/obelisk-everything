"""Step 164, second road. Which weight has no size of its own? Nets with no end (rings that are large). For each net, by waves: 1. the numbers of things of m start items from a place, m up to 160, and
from them the weight at which they neither swell nor die out; the same weight from the square law (mean of e over all waves is 1, with e = 0 for the longest). 2. at that weight the total at a place.
3. the weight of what is deeper than n, times 2n. 4. the mean square reach of things of m start items, divided by m. Uses numpy. Agent-written, Dec 30, 2026."""
import numpy as np
from math import pi
nets={'row':(1,[(1,)],4096,1<<15),'square':(2,[(1,0),(0,1)],64,512),'three ways in a plane':(2,[(1,0),(0,1),(1,1)],64,512),'square with long links too':(2,[(1,0),(0,1),(3,0),(0,3)],64,512),'cubic':(3,[(1,0,0),(0,1,0),(0,0,1)],20,96)}
def start(k,st,L):
    ax=2*pi*np.arange(L)/L; g=np.meshgrid(*[ax]*k,indexing='ij'); return sum(2*np.cos(sum(a*x for a,x in zip(d,g))) for d in st)
for nm,(k,st,L,L2) in nets.items():
    M=160; s=start(k,st,L).ravel()
    big=start(k,st,L2); s0=float(big.max()); wc=1/(8*np.sqrt(s0-big).mean()**2)
    A=np.zeros((M+1,s.size)); A[1]=wc*s                     # A[m]: things of m start items, times wc^m, by waves
    for m in range(2,M+1):
        q=2*np.einsum('ij,ij->j',A[1:m],A[m-1:0:-1]); A[m]=q-q.mean()
    t=A[:,0]; m=np.arange(M+1); f=[round(float((t[j]*j**1.5+t[j+1]*(j+1)**1.5)/2),4) for j in (40,80,159)]
    V=np.zeros(M+1); V[1]=wc*2*sum(sum(x*x for x in d) for d in st)      # the reach by size, exactly, from the law of step 156: V = w V(S) + 4 T V
    for j in range(2,M+1): V[j]=4*float(np.dot(t[1:j],V[j-1:0:-1]))
    r2=[round(float(V[j]/t[j]/j),3) for j in (40,80,160)]
    p=wc*big; o=[]
    for n in range(1,(400 if k<3 else 200)+1):
        q=2*p*p; p=wc*big+q-q.mean()
        if n in (50,100,200,400): o.append((n,round(float((.25-p.max())*2*n),4)))
    half=float(sum(t[1:])); miss=[1-v for _,v in o]; fall=[round(b/a,3) for a,b in zip(miss,miss[1:])]; lg=[round(float(np.log(2*n)/(2*np.log(n))),3) for n,_ in o[:-1]]
    print('%-28s| edge weight %.5f | weight of all things of m start items x m^(3/2), m = 40, 80, 160:'%(nm,wc),f,'| total up to size 160: %.4f, all: 0.25'%half,'| deeper than n, x 2n:',o,'| reach^2 / m:',r2,flush=True)
    for c in (.9,1.1): print('     what is missing from 1 falls, for twice as many depths, by',fall,'| (log n)/n falls by',lg,'and 1/log n by',[round(float(np.log(n)/np.log(2*n)),3) for n,_ in o[:-1]]) if c==.9 else None; print('     at %.1f of that weight the same at m = 40, 80, 160:'%c,['%.2g'%(t[j]*c**j*j**1.5) for j in (40,80,160)])
# rings with an end to them (the Maldacena session's numbers, worked out again): where things run away, the least e there, and where lines run away
def ring(N,w):
    S=np.zeros((N,N))
    for i in range(N): S[i,(i+1)%N]=S[(i+1)%N,i]=1
    P=w*S
    for _ in range(60000):
        Q=2*P@P; np.fill_diagonal(Q,0); Q=w*S+Q
        if Q.max()>5: return None
        if abs(Q-P).max()<1e-13: return Q
        P=Q
    return P
for N in (3,6,12,24):
    lo,hi=.05,.2
    for _ in range(22):
        c=(lo+hi)/2; lo,hi=(lo,c) if ring(N,c) is None else (c,hi)
    e=np.linalg.eigvalsh(np.eye(N)-4*ring(N,lo)); a,b=.05,lo
    for _ in range(22):
        c=(a+b)/2; a,b=(a,c) if np.linalg.eigvalsh(np.eye(N)-4*ring(N,c)).min()<0 else (c,b)
    print('a ring of',N,'places: things run away at %.4f, the least e there is %.2f, lines run away at %.4f'%(lo,e.min(),a),flush=True)
