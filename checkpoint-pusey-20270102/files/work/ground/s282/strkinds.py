import numpy as np, collections
rng=np.random.default_rng(2783)
W=[(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)]
res=collections.Counter()
for _ in range(2000):
    n=int(rng.integers(3,11)); R=int(rng.integers(1,n))
    while True:
        d=rng.integers(0,6,n)
        if sum(W[i][0] for i in d)==0==sum(W[i][1] for i in d):break
    typ=[0]*n
    for i in rng.choice(n,R,replace=False): typ[i]=1
    p=[(0,0)]
    for i in d[:-1]:p.append((p[-1][0]+W[i][0],p[-1][1]+W[i][1]))
    P=p[:]; lk=[(W[d[i]],typ[i],i) for i in range(n)]; done=collections.Counter()
    S=tuple(sum(W[d[i]][c] for i in range(n) if typ[i]==0) for c in (0,1)); acts=0; k=[0]*n
    while True:
        rd=[i for i in range(n) if lk[i-1][1]==1 and lk[i][1]==0 and done[lk[i-1][2]]<n-R]
        if not rd:break
        i=rd[int(rng.integers(len(rd)))]; a,b,c=P[i-1],P[(i+1)%n],P[i]; P[i]=(a[0]+b[0]-c[0],a[1]+b[1]-c[1]); done[lk[i-1][2]]+=1; lk[i-1],lk[i]=lk[i],lk[i-1]; acts+=1; k[i]+=1
    true=all((P[(i+1)%n][0]-P[i][0],P[(i+1)%n][1]-P[i][1])==lk[i][0] for i in range(n))
    s=[s for s in range(n) if [z[2] for z in lk]==[(i+s)%n for i in range(n)]]
    same=bool(s) and all((P[i][0]-p[(i+s[0])%n][0],P[i][1]-p[(i+s[0])%n][1])==S for i in range(n))
    res[(true,acts==R*(n-R),same)]+=1
print('(links as said, R L acts, the same string moved by S):',dict(res))
