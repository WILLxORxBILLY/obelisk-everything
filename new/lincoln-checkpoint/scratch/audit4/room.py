"""R3: how far apart can start items be with r pairs?  Exact search, formula, repeats, dependent items (audit 4)."""
import random
par=lambda v: bin(v).count('1')&1
def B(u,v): return par(u[0]&v[1])^par(u[1]&v[0])
def longest(r,repeat):
    V=[(x,z) for x in range(2**r) for z in range(2**r)]; best=[0,None]
    def go(path):
        if len(path)-1>best[0]: best[0],best[1]=len(path)-1,list(path)
        for v in V:
            if B(path[-1],v) and not any(B(v,u) for u in path[:-1]) and (repeat or v not in path): go(path+[v])
    go([(1,0),(0,1)]); return best[0]
print('longest chain without a short cut, different meanings only :',{r:longest(r,False) for r in (1,2,3)})
print('longest chain without a short cut, repeated meanings allowed:',{r:longest(r,True) for r in (1,2,3)})
def attain(r):   # X1, Z1, X1X2, Z2, ..., X_{r-1}X_r, Z_r, X_r : 2r + 1 things, 2r links
    P=[(1,0)]
    for i in range(r):
        P.append((0,1<<i)); P.append(((1<<i)|(1<<(i+1)),0) if i<r-1 else (1<<i,0))
    return P
for r in range(1,13):
    P=attain(r); n=len(P)-1
    assert n==2*r and all(B(P[i],P[j])==(abs(i-j)==1) for i in range(n+1) for j in range(n+1))
    assert (len(set(P))==len(P))==(r>1)
print('2r links reached for r = 1 to 12; all meanings different for r > 1, and for r = 1 the two ends are the same meaning')
# random starts, repeats and dependent items included: largest finite distance never above 2r
rnd=random.Random(8); worst={}
for t in range(60000):
    r=rnd.choice((1,2,3)); k=rnd.randint(2,9); S=[(rnd.randrange(2**r),rnd.randrange(2**r)) for _ in range(k)]
    d={0:0}; Q=[0]
    for i in Q:
        for j in range(k):
            if j not in d and B(S[i],S[j]): d[j]=d[i]+1; Q.append(j)
    worst[r]=max(worst.get(r,0),max(d.values()))
print('60,000 random starts, largest finite distance seen:',worst)
