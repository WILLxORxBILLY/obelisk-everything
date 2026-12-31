"""A closed string of ways is a body that goes (CHAIN step 270). Agent-written, Dec 31, 2026.
Beads in a ring on the net of triangles, each one link from the next. At a beat every second bead goes to the other side of the middle between its two neighbours, at the next beat the others. N links; P the sum of the ways, those of the one half less those of the other; speed v = P / N; weight at rest M = root(N^2 - P^2). Whole numbers throughout, but for lengths.
1. Drawn by chance: after how many beats is a string the same again, and moved by what? 2. A bent place on a straight string: how fast does it go along? 3. How long and how wide are strings, in the mean over all strings of N links with that sum, all beats and beads (root mean square from the middle)? 600 drawn for each. 4. The same for very long strings, by the most even way to share out the ways for a given sum; in a plane, along a way and between two ways, and in three directions (12 ways). 5. The bodies of steps 258 and 262: what the acts of a whole body take in a beat, beside M root(1 - v^2). 6. Strings whose ways are all on one line: one at rest, each way put k times, and the same with ways forth put p times and back q times, p q = k^2 (SeenMoving.lean): clock, mean length over a period (exact), and is each event of the one, forth and back stretched so, an event of the other?"""
import numpy as np, math, collections, itertools
from functools import lru_cache
W=[(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)]; sq=lambda a,b:a*a-a*b+b*b
rng=np.random.default_rng(270)
def beat(q,t):          # every second bead goes to the other side of the middle between its two neighbours
    n=len(q); return [((q[i-1][0]+q[(i+1)%n][0]-q[i][0],q[i-1][1]+q[(i+1)%n][1]-q[i][1]) if (i+t)%2==0 else q[i]) for i in range(n)]
def make(m,K):          # a closed string of 2m links: the even links go one way round, the odd ones the other. sum of the odd ones K, of the even ones -K
    def walk(K):
        while True:
            d=[W[i] for i in rng.integers(0,6,m)]
            if (sum(a for a,b in d),sum(b for a,b in d))==K: return d
    A=walk((-K[0],-K[1])); B=walk(K); d=[z for p in zip(A,B) for z in p]; q=[(0,0)]
    for a,b in d[:-1]: q.append((q[-1][0]+a,q[-1][1]+b))
    return q
def period(q,far=400):
    s=q
    for t in range(1,far):
        s=beat(s,t-1); d=(s[0][0]-q[0][0],s[0][1]-q[0][1])
        if t%2==0 and all((a[0]-b[0],a[1]-b[1])==d for a,b in zip(s,q)): return t,d
print('1. closed strings of six ways, 40 of each kind')
for m,K in ((4,(0,0)),(5,(3,0)),(5,(0,3)),(8,(8,4)),(6,(0,0)),(7,(1,4)),(3,(1,0)),(1,(1,0))):
    c=collections.Counter()
    for _ in range(40 if sq(*K)<m*m*.7 else 5): c[period(make(m,K))]+=1
    N=2*m; P=2*sq(*K)**.5; M=(N*N-P*P)**.5; v=P/N
    print('   links %d, sum of ways %.3f, speed %.4f, weight at rest %.4f: comes back after (beats, moved by): %s | M/root(1-v^2) = %s'%(N,P,v,M,dict(c.most_common(3)),'%.4f'%(M/math.sqrt(1-v*v)) if v<1-1e-9 else '-'))
n=200; q=[(i,0) for i in range(n)]; q[100]=(100,1); s=[(x,y) for x,y in q]      # links (1,0) but for two at bead 100
for t in range(60): s=[((s[i-1][0]+s[i+1][0]-s[i][0],s[i-1][1]+s[i+1][1]-s[i][1]) if (i+t)%2==0 and 0<i<n-1 else s[i]) for i in range(n)]
bent=[i for i in range(n-1) if (s[i+1][0]-s[i][0],s[i+1][1]-s[i][1])!=(1,0)]; print('2. a bent place on a straight string of 200 beads, at bead 100; after 60 beats the links that are not straight are at',bent)
h=3**.5/2; C=np.array([(1,0),(.5,h),(-.5,h),(-1,0),(-.5,-h),(.5,-h)]); WA=np.array([(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)])
def bridges(m,K,n):     # n rows of m ways with sum K, all alike likely (by tables of counts)
    @lru_cache(None)
    def num(k,a,b): 
        if k==0: return int(a==0 and b==0)
        if a*a-a*b+b*b>k*k: return 0
        return sum(num(k-1,a-int(w[0]),b-int(w[1])) for w in WA)
    R=np.zeros((n,m),int)
    for r in range(n):
        a,b=K
        for k in range(m,0,-1):
            p=np.array([num(k-1,a-int(w[0]),b-int(w[1])) for w in WA],float); i=rng.choice(6,p=p/p.sum()); R[r,m-k]=i; a-=int(WA[i][0]); b-=int(WA[i][1])
    return R
def size(m,K,n=1500):
    A=C[bridges(m,(-K[0],-K[1]),n)]; B=C[bridges(m,K,n)]; e=np.array(K,float)@np.array([(1,0),(-.5,h)]); l=np.linalg.norm(e); e=e/l if l else np.array([1.,0]); f=np.array([-e[1],e[0]])
    al=ac=0; T=2*m
    # places of the beads at beat t: right movers and left movers as walks. bead i at time t: A up to (i-t)/2, B up to (i+t)/2
    wa=np.concatenate([np.zeros((n,1,2)),np.cumsum(A,1)],1); wb=np.concatenate([np.zeros((n,1,2)),np.cumsum(B,1)],1); KA=wa[:,-1:]; KB=wb[:,-1:]
    def at(w,Kk,a): q,r=divmod(a,m); return w[:,r]+q*Kk[:,0]
    for t in range(T):
        X=np.stack([at(wa,KA,(i-t)//2)+at(wb,KB,(i+t)//2) for i in range(t%2,t%2+2*m,2)],1); X=X-X.mean(1,keepdims=True); al+=((X@e)**2).mean()/T; ac+=((X@f)**2).mean()/T
    return al**.5,ac**.5
rng=np.random.default_rng(3)
for fam in (((8,(0,0)),(10,(6,0)),(16,(16,8))),((12,(0,0)),(15,(9,0)),(13,(5,0)),(20,(16,0)))):
    base=None
    for m,K in fam:
        P=2*(K[0]**2-K[0]*K[1]+K[1]**2)**.5; N=2*m; v=P/N; a,b=size(m,K,600)
        base=base or (a,b); print('3. links %d speed %.3f weight at rest %.2f: size along %.3f, across %.3f; beside the one at rest %.3f and %.3f; root(1-v^2) %.3f'%(N,v,(N*N-P*P)**.5,a,b,a/base[0],b/base[1],math.sqrt(1-v*v)))
def ratio(C,e,v):       # C the ways, e the direction of the sum, v its size for each way: along and across, beside a string at rest of the same M
    D=C.shape[1]; k=np.zeros(D)
    for _ in range(300):
        w=np.exp(C@k); w/=w.sum(); m=w@C; H=(C*w[:,None]).T@C-np.outer(m,m); d=np.linalg.solve(H,v*e-m); k+=d
        if abs(d).max()<1e-13: break
    g=1/math.sqrt(1-v*v); al=w@(C@e)**2-v*v; return math.sqrt(D*g*al),math.sqrt(D*g*(1-v*v-al)/(D-1))
A3=np.array([z for z in itertools.product((-1,0,1),repeat=3) if sum(map(abs,z))==2])/2**.5
for v in (.1,.2,.3,.5,.7): print('4. very long strings, speed %.1f: root(1-v^2) %.4f; plane, along a way: length %.4f width %.4f, between two ways: %.4f %.4f; three directions, along a way: %.4f %.4f'%(v,math.sqrt(1-v*v),*ratio(C,C[0],v),*ratio(C,np.array([h,.5]),v),*ratio(A3,A3[0],v)))
for nm,N,P2,take in (('pair',2,3,.25),('three',3,7,2/9),('five',5,19,.24),('six at rest',6,0,1.)): M=math.sqrt(N*N-P2); v2=P2/N/N; print('5. %s: M %.4f, all acts in a beat take %.4f, M root(1-v^2) = %.4f'%(nm,M,N*take,M*math.sqrt(1-v2)))
rng=np.random.default_rng(5)
from fractions import Fraction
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
        i,j=r[2]-1,g[2]-1; print('6. a string on a line, at rest: links %d, the same again after %d beats, mean length less one link %s | seen moving: links %d, after %d beats, speed %s, mean length less one link %s: %s of the first, root(1-v^2) %.5f | events of the first found in the second, forth x %d, back x %d (over %d): %d of %d'%(r[0],r[0],i,g[0],g[0],v,j,j/i,math.sqrt(1-v*v),p,q,k,ok,tot))
