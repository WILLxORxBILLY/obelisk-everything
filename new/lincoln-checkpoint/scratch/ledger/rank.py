import numpy as np, itertools
def rank(rows):
    rows=[r for r in rows if r];rk=0;piv=[]
    for r in rows:
        for p in piv: r=min(r,r^p)
        if r: piv.append(r);rk+=1
    return rk
def B(x,y): return ((x&1)*(y>>1&1)+(x>>1&1)*(y&1))%2
# items = (meaning, acted bit). Start: F2's witnessed pair a=1,b=2, nothing acted.
items=[(1,0),(2,0)]; seen=set()
print('register: items are derivations; a trace is a new item with an old meaning (reading I)')
for rd in range(0,5):
    n=len(items)
    D=[sum(B(items[i][0],items[j][0])<<j for j in range(n)) for i in range(n)]
    A=any(items[i][0]==items[j][0] for i in range(n) for j in range(i))
    # border the table with one reader w: w compares positively with exactly the items that carry the acted bit
    acted=[it[1] for it in items]; Dw=[D[i]|(acted[i]<<n) for i in range(n)]+[sum(acted[i]<<i for i in range(n))]
    print(f'round {rd}: items {n}, meanings {len({m for m,_ in items})} of 3, rank {rank(D)} -> pairs {rank(D)//2} | different items, same meaning, silent: {A} | with the acted bit made comparable: rank {rank(Dw)} -> pairs {rank(Dw)//2}')
    new=[]
    for i,j in itertools.combinations(range(n),2):
        if B(items[i][0],items[j][0]) and (i,j) not in seen:
            seen.add((i,j)); new.append((items[i][0]^items[j][0],1))
    items+=new
    if len(items)>900: break
# general: one more item changes the rank of a table like this by 0 or 2, never more
import random; random.seed(1); jumps=set()
for _ in range(4000):
    n=random.randint(2,9); M=[0]*n
    for i in range(n):
        for j in range(i):
            if random.random()<.5: M[i]|=1<<j; M[j]|=1<<i
    v=random.getrandbits(n); M2=[M[i]|((v>>i&1)<<n) for i in range(n)]+[v]
    jumps.add(rank(M2)-rank(M))
print('adding one item changes the rank by',sorted(jumps))
# geometry: directions of the cone t^2 - sum x_i^2 for r pairs
X=np.array([[0,1],[1,0]],complex);Y=np.array([[0,-1j],[1j,0]]);Z=np.diag([1,-1]).astype(complex)
def k(l):
    r=np.eye(1)
    for a in l:r=np.kron(r,a)
    return r
rng=np.random.default_rng(0)
for r in (1,2,3):
    g=[]
    for q in range(r): g+=[k([Y]*q+[X]+[np.eye(2)]*(r-q-1)),k([Y]*q+[Z]+[np.eye(2)]*(r-q-1))]
    g.append(k([Y]*r)); x=rng.normal(size=len(g)); t=1.7; T=sum(a*b for a,b in zip(x,g)); I=np.eye(2**r)
    ok=np.allclose((t*I+T)@(t*I-T),(t*t-(x**2).sum())*I)
    print(r,'pair(s): cone t^2 minus',len(g),'squares, holds:',ok,'| sharp-state conditions trivial' if r==1 else '')
