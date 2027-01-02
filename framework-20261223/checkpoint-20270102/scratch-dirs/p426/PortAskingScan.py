"""Askings at ports, act by act, in whole numbers (CHAIN step 446). Agent-written, Jan 2, 2027. Proofs: PortAsking.lean.
Six pairs: A and B share a start, and each of two who ask has a pair for p and q and one for r. Everything is a word, and an act by w is 1 + w.
Who asks at the port (u, v) first brings q x r to y by one act with counts (u, v) by z x. Then come the two acts, by q and by y. No port is measured and no odds are put in: only p is read at the end, a word.
1. A and B asked at two ports. How often do the two agree? Next to the count of step 78.
2. Both ask A, one after the other, at two ports. The same. 3. Each alone: even odds on the shared start."""
import itertools
from math import gcd
import numpy as np
from fractions import Fraction
I=((1,0),(0,1)); X=((0,1),(1,0)); Z=((1,0),(0,-1)); J=((0,-1),(1,0))
def word(**at): # a word on six pairs, as a place to go to and a sign for each of the 64 places
    w=[at.get(k,I) for k in ('A','B','Pa','Ra','Pb','Rb')]; to=np.zeros(64,int); sg=np.zeros(64,int)
    for k in range(64):
        b=[k>>(5-i)&1 for i in range(6)]; t=0; s=1
        for i in range(6):
            row=next(j for j in (0,1) if w[i][j][b[i]]); s*=w[i][row][b[i]]; t=t*2+row
        to[k]=t; sg[k]=s
    return to,sg
def do(w,f):
    g=np.zeros(64,dtype=object); g[w[0]]=w[1]*f; return g
def act(f,w,u=1,v=1): return u*f+v*do(w,f)          # u times left alone, v times w
def ask(f,side,who,u,v):
    P,R=('Pa','Ra') if who==0 else ('Pb','Rb'); q=word(**{P:J}); qxr=word(**{P:J,side:X,R:Z}); zx=word(**{side:J}); n=u*u+v*v
    # the acts undone in the other order, so that what is read at the end is p + the port + r: (1 - q)(n - y), and y = (u + v zx) qxr (u - v zx)
    y=lambda g: act(do(qxr,act(g,zx,u,-v)),zx,u,v)
    f=n*f-y(f); return act(f,q,1,-1)
def start(shared=True):
    f=np.zeros(64,dtype=object); pair=[(0,0),(1,1)] if shared else [(0,0)]
    for a,b in pair:
        for i,j in itertools.product((0,1),repeat=2): f[(a<<5)|(b<<4)|(i<<3)|(0<<2)|(j<<1)|0]=1   # p is X on its pair and plus, r is Z and plus
    return f
pa,pb=word(Pa=X),word(Pb=X); dot=lambda f,g:int((f*g).sum())
ports=[(u,v) for u in range(0,5) for v in range(-4,5) if gcd(u,abs(v))==1 and (u>0 or v==1)]
count=lambda q,w:(q[0]*w[1]-q[1]*w[0])**2; size=lambda q:q[0]**2+q[1]**2
if __name__=='__main__':
    bad1=bad2=bad3=n=0
    for q,w in itertools.product(ports,repeat=2):
        n+=1; full=size(q)*size(w); want=full-2*count(q,w)
        f=ask(ask(start(),'A',0,*q),'B',1,*w); N=dot(f,f); bad1+=dot(f,do(pa,do(pb,f)))*full!=want*N; bad3+=dot(f,do(pa,f))!=0 or dot(f,do(pb,f))!=0
        for s in (True,False):
            f=ask(ask(start(s),'A',0,*q),'A',1,*w); N=dot(f,f); bad2+=dot(f,do(pa,do(pb,f)))*full!=want*N
    print('ports',len(ports),'; pairs of ports',n)
    print('A and B asked: share that agrees is not the count of step 78 in',bad1)
    print('A asked twice, one after the other, from two starts: not the count in',bad2)
    print('on the shared start one alone is not even in',bad3)
    S=0
    for q,w,c in (((1,0),(3,1),1),((1,0),(3,-1),1),((1,1),(3,1),1),((1,1),(3,-1),-1)):
        f=ask(ask(start(),'A',0,*q),'B',1,*w); S+=c*Fraction(dot(f,do(pa,do(pb,f))),dot(f,f))
    print('the four ports of step 442, by acts: S =',S)
