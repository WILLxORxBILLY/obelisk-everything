# shortest record for "all of 4", from both ends: no record with 15 or fewer entries; and exact shortest for every query on 3 items
import numpy as np, itertools, time
n=4; R=1<<n; t=time.time()
yes=np.array([[r>>c&1 for r in range(R)] for c in range(n)],bool)
def step(X,c): return np.where(yes[c],(X+1)%3,(3-X)%3).astype(np.uint8)
def unstep(X,c): return np.where(yes[c],(X+2)%3,(3-X)%3).astype(np.uint8)
pw=3**np.arange(R,dtype=np.int64)
code=lambda X:X.astype(np.int64)@pw
f=np.zeros((1,R),np.uint8); F=[f]; seen=code(f)
for d in range(8):
    X=np.concatenate([step(F[-1],c) for c in range(n)]); k,i=np.unique(code(X),return_index=True); m=~np.isin(k,seen); F.append(X[i[m]]); seen=np.union1d(seen,k)
print('forward layers',[len(x) for x in F])
g=np.zeros((2,R),np.uint8); g[0,R-1]=1; g[1,R-1]=2; Bk=[g]; sb=code(g)
for d in range(8):
    X=np.concatenate([unstep(Bk[-1],c) for c in range(n)]); k,i=np.unique(code(X),return_index=True); m=~np.isin(k,sb); Bk.append(X[i[m]]); sb=np.union1d(sb,k)
print('backward layers',[len(x) for x in Bk])
best=min((a+b for a in range(9) for b in range(9) if np.isin(code(F[a]),code(Bk[b])).any()),default=None)
print('shortest record for all of 4:',best,round(time.time()-t,1),'s')
# only the place (0,1,2) at each r matters for the answer; the second part of the state (even/odd) does not
n=3; R=8
def st(x,c): return tuple(((v+1)%3 if r>>c&1 else -v%3) for r,v in enumerate(x))
s=(0,)*R; seen={s:0}; fr=[s]; Q={}
while fr:
    nx=[]
    for u in fr:
        Q.setdefault(tuple(int(v!=0) for v in u),seen[u])
        for c in range(n):
            v=st(u,c)
            if v not in seen: seen[v]=seen[u]+1; nx.append(v)
    fr=nx
import collections
print('3 items:',len(Q),'queries; places',len(seen),'; how many need L entries:',sorted(collections.Counter(Q.values()).items()))
print('average entries',sum(Q.values())/128,'; bits at log2(3) each',sum(Q.values())/128*np.log2(3),'; the answer table is 7 bits')
