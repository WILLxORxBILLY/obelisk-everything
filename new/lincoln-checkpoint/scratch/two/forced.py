# separate check: on every lawful record of up to 5 acts from one x and one y, and on random long ones from other starts, two others are there that have not met. And what a world that stops leaves out.
import random
from functools import lru_cache
@lru_cache(None)
def kind(a): return {'x':1,'y':2}[a] if isinstance(a,str) else kind(a[0])^kind(a[1])
other=lambda a,b: kind(a)!=kind(b) and kind(a)*kind(b)!=0
n=0
def unmet(T,s): return [(a,b) for a in T for b in T if other(a,b) and (a,b) not in s and (b,a) not in s]
def go(h,left):
    global n
    n+=1; T=['x','y']+list(h); s=set(h); assert unmet(T,s)
    if left:
        for a in T:
            for b in T:
                if other(a,b) and (a,b) not in s: go(h+((a,b),),left-1)
go((),5); print('records of up to 5 acts:',n,'| on each, two others are there that have not met in either order')
random.seed(1); c=0
for m in (3,4,5):
    for _ in range(40):
        G=[[0]*m for _ in range(m)]
        for i in range(m):
            for j in range(i): G[i][j]=G[j][i]=random.random()<.5
        B=lambda p,q: sum(G[i][j] for i in range(m) if p>>i&1 for j in range(m) if q>>j&1)&1
        if not any(map(any,G)): continue
        T=[(1<<i,i) for i in range(m)]; done=set()
        for _ in range(60):
            R=[(a,b) for a in T for b in T if B(a[0],b[0]) and (a,b) not in done]; e=random.choice(R); done.add(e); T.append((e[0][0]^e[1][0],e))
            assert any(B(a[0],b[0]) and (a,b) not in done and (b,a) not in done for a in T for b in T); c+=1
print('other starts, random order:',c,'records, the same')
