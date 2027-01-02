# very different complete orders: is what exists up to a depth the same, and the same as the rounds?
import random
from collections import Counter
def chain(u,v): return ((u&1)&(v>>1&1))^((u>>1&1)&(v&1))^((u>>1&1)&(v>>2&1))^((u>>2&1)&(v>>1&1))
def run(start,D,seed,deepfirst):
    r=random.Random(seed); items=[((i,),m,0) for i,m in enumerate(start)]; need=[]; rest=[]
    def file(i,j): (need if max(items[i][2],items[j][2])<D else rest).append((i,j))
    for i in range(len(items)):
        for j in range(len(items)):
            if chain(items[i][1],items[j][1]): file(i,j)
    while need:
        box=rest if rest and len(items)<1500 and r.random()<deepfirst else need; q=r.randrange(len(box)); box[q],box[-1]=box[-1],box[q]; i,j=box.pop()
        a,b=items[i],items[j]; n=len(items); items.append(((a[0],b[0]),a[1]^b[1],1+max(a[2],b[2])))
        for k in range(n):
            if chain(items[n][1],items[k][1]): file(n,k); file(k,n)
    return items
for start,D in (([1,2],3),([1,2,4],2),([1,1,2,4],2)):
    sets=[]; 
    for seed,p in ((0,0),(1,.5),(2,.9),(3,.97)):
        it=run(start,D,seed,p); sets.append(({x[0] for x in it if x[2]<=D},Counter(x[1] for x in it if x[2]<=D),len(it),Counter(x[1] for x in it[:40])))
    x0=Counter(start); x=Counter(start)
    for _ in range(D): x=Counter({w:x0[w]+sum(x[u]*x[w^u] for u in list(x) if chain(u,w)) for w in range(1,8)})
    print(start,'depth',D,'| same things in 4 orders:',all(s[0]==sets[0][0] for s in sets),'| same as',D,'rounds:',+sets[0][1]==+x,dict(+x),'| things made in all:',[s[2] for s in sets],'| first 40 differ:',len({tuple(sorted(s[3].items())) for s in sets}))
