import numpy as np, math
from fractions import Fraction
rng=np.random.default_rng(5)
def string(A,B):            # ways on a line, +1 or -1: A those of the one half, B those of the other; places of the beads at beat 0
    q=[0]
    for a,b in zip(A,B): q+=[q[-1]+a,q[-1]+a+b]
    assert q[-1]==0; return q[:-1]
def follow(A,B):
    q=string(A,B); n=len(q); s=list(q); w=0; hist=[]
    for t in range(n):
        hist.append(max(s)-min(s)); s=[(s[i-1]+s[(i+1)%n]-s[i]) if (i+t)%2==0 else s[i] for i in range(n)]
    d=s[0]-q[0]; assert all(a-b==d for a,b in zip(s,q)); return n,d,Fraction(sum(hist),n),hist
def events(A,B,r):          # all (beat, place) of beads: of bead i+j at beat j-i, i and j from -r to r
    m=len(A); pa=[0]; pb=[0]
    for z in A: pa.append(pa[-1]+z)
    for z in B: pb.append(pb[-1]+z)
    a={i:(i//m)*pa[m]+pa[i%m] for i in range(-r,r+1)}; b={i:(i//m)*pb[m]+pb[i%m] for i in range(-r,r+1)}
    return {(j-i,a[i]+b[j]) for i in a for j in b}
st=lambda l,p,q:[x for x in l for _ in range(p if x==1 else q)]
for run in range(4):
    m=int(rng.integers(3,6))*2
    while True:
        A=[int(z) for z in rng.choice((-1,1),m)]; B=[int(z) for z in rng.choice((-1,1),m)]
        if sum(A)+sum(B)==0 and sum(B)==0: break
    for k,(p,q) in ((2,(4,1)),(3,(9,1)),(6,(9,4))):
        r=follow(st(A,k,k),st(B,k,k)); g=follow(st(A,q,p),st(B,p,q)); v=Fraction(abs(g[1]),g[0])
        # events: light coordinates f=(t+x)/2, b=(t-x)/2; image p f, q b
        E=events(A,B,m); G=events(st(A,q,p),st(B,p,q),max(p,q)*m); ok=0; tot=0
        for t,x in E:
            f,b=(t+x),(t-x); T,X=(p*f+q*b)//2,(p*f-q*b)//2
            tot+=1; ok+=(T,X) in G
        print('m',m,'at rest: links %d, back after %d, mean width %s | seen moving: links %d, back after %d, speed %s, mean width %s | ratio of widths %.4f, root %.4f | events of the first found in the second %d of %d'%(r[0],r[0],r[2],g[0],g[0],v,g[2],g[2]/r[2],math.sqrt(1-v*v),ok,tot))
