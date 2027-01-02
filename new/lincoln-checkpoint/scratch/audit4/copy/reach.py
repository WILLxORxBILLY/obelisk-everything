# Items one by one (as counts): word, sign, the start item it descends from as target, and the farthest start item used in making it.
import random, itertools
from collections import Counter
pc=lambda v:bin(v).count('1')&1
def B(p,q): return pc(p[0]&q[1])^pc(p[1]&q[0])
def mul(p,q): return (p[0]^q[0],p[1]^q[1],(p[2]+q[2]+pc(p[1]&q[0]))&1)
def links(st,part):
    d={i:(0 if i in part else None) for i in range(len(st))}; fr=list(part)
    while fr:
        nx=[]
        for i in fr:
            for j in range(len(st)):
                if d[j] is None and B(st[i],st[j]): d[j]=d[i]+1; nx.append(j)
        fr=nx
    return {i:(99 if v is None else v) for i,v in d.items()}
def run(st,n,d):
    base=Counter({(p,i,d[i]):1 for i,p in enumerate(st)}); cur=Counter(base); out=[cur]
    for _ in range(n):
        new=Counter(base)
        for (p,a,f),k in cur.items():
            for (q,b,g),l in cur.items():
                if B(p,q): new[(mul(p,q),b,max(f,g))]+=k*l
        cur=new; out.append(cur)
    return out
def tot(X,part):
    t=Counter()
    for (p,b,f),k in X.items():
        if b in part: t[p[:2]]+=-k if p[2] else k
    return {m:v for m,v in t.items() if v}
# a chain: each item is other to its neighbours only. X1, Z1, X1X2, Z2, X2X3, Z3, ...
def chain(L):
    r=L//2+1; st=[]
    for i in range(L): st.append((1<<(i//2),0,0) if i%2==0 and i==0 else ((0,1<<(i//2),0) if i%2 else ((1<<(i//2-1))|(1<<(i//2)),0,0)))
    return st
st=chain(9); assert all(B(st[i],st[j])==(abs(i-j)==1) for i in range(9) for j in range(9))
d=links(st,{0}); R=run(st,3,d); print('chain of 9, following item 0')
for n,X in enumerate(R):
    far=max(f for (p,b,f),k in X.items() if b==0); prev=tot(R[n-1],{0}) if n else {}
    news={m:tot(X,{0}).get(m,0)-prev.get(m,0) for m in set(tot(X,{0}))|set(prev)}; news={m:v for m,v in news.items() if v}
    x=[i for i in range(9)]
    # farthest link whose removal changes the signed total
    dep=[i for i in range(1,9) if tot(run([s for j,s in enumerate(st) if j!=i],n,{jj:0 for jj in range(8)})[n],{0})!=tot(X,{0})]
    print(f'  round {n}: farthest start item used by some trace: {far} | farthest start item the signed total depends on: {max(dep,default=0)} | traces in this part: {sum(k for (p,b,f),k in X.items() if b==0)} | signed size: {sum(abs(v) for v in tot(X,{0}).values())}')
rnd=random.Random(12); bad=tests=0; tight=0
for _ in range(150):
    r=rnd.choice((2,3,4)); s=[(rnd.randrange(2**r),rnd.randrange(2**r),rnd.randrange(2)) for _ in range(rnd.randint(4,7))]; s=[w for w in s if w[:2]!=(0,0)]
    if len(s)<3: continue
    dd=links(s,{0}); full=run(s,3,dd)
    for n in (1,2,3):
        cut=[w for i,w in enumerate(s) if dd[i]<=n]; tests+=1; bad+=tot(run(cut,n,{i:0 for i in range(len(cut))})[n],{0})!=tot(full[n],{0})
print(f'random starts on two to four pairs: cutting away everything more than n links off changed the part by round n in {bad} of {tests}')
# without signs there is no such limit
s=chain(5); full=run(s,2,links(s,{0})); cut=run(s[:3],2,{i:0 for i in range(3)})
un=lambda X:Counter({m:sum(k for (p,b,f),k in X.items() if b==0 and p[:2]==m) for m in {p[:2] for (p,b,f) in X if b==0}})
print('counts without signs, chain of 5, round 2, cut at 2 links: same as uncut?',un(full[2])==un(cut[2]))
# how far apart can two different meanings be, with r pairs? longest chain with no short cut
def longest(r):
    N=4**r; b=lambda u,v:sum(((u>>2*k)&1)*((v>>2*k+1)&1)+((u>>2*k+1)&1)*((v>>2*k)&1) for k in range(r))%2
    adj=[[v for v in range(1,N) if b(u,v)] for u in range(N)]; best=[1]
    def go(path):
        best[0]=max(best[0],len(path)-1)
        for v in adj[path[-1]]:
            if v not in path and not any(b(v,u) for u in path[:-1]): go(path+[v])
    go([1,2]); return best[0]
print('farthest two different meanings can be, in links:',{r:longest(r) for r in (1,2,3)})
