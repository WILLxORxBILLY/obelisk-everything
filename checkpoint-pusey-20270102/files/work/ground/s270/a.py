import numpy as np, math, collections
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
for m,K in ((4,(0,0)),(5,(3,0)),(5,(0,3)),(8,(8,4)),(6,(0,0)),(7,(1,4)),(3,(1,0)),(1,(1,0))):
    c=collections.Counter()
    for _ in range(40 if sq(*K)<m*m*.7 else 5): c[period(make(m,K))]+=1
    N=2*m; P=2*sq(*K)**.5; M=(N*N-P*P)**.5; v=P/N
    print('links %d, sum of ways %.3f, speed %.4f, weight at rest %.4f: comes back after (beats, moved by): %s | M/root(1-v^2) = %s'%(N,P,v,M,dict(c.most_common(3)),'%.4f'%(M/math.sqrt(1-v*v)) if v<1-1e-9 else '-'))
