import random
src=open('/tmp/claude-0/s/717049487620/scratchpad/audit4/copy/recover.py').read().split("ids={}")[0]; exec(src)
rnd=random.Random(1)
def go(st,n,pick):
    B0=Counter({(p,i):1 for i,p in st}); cur=Counter(B0)
    for _ in range(n):
        new=Counter(B0)
        for (p,a),k in cur.items():
            for (q,b),l in cur.items():
                if B(p,q) and pick(p[:2],q[:2]): new[(mul(p,q),b)]+=k*l
        cur=new
    t=Counter()
    for (p,b),k in cur.items():
        if b==0: t[p[:2]]+=-k if p[2] else k
    return tuple(sorted((m,v) for m,v in t.items() if v))
def named(c): return [(0,base[0])]+[(i+1,base[i+1] if k==0 else (base[i+1][0],base[i+1][1],1)) for i,k in enumerate(c) if k<2]
held=0; N=40
for t in range(N):
    choice={}
    def pick(u,v):
        k=(min(u,v),max(u,v)); 
        if k not in choice: choice[k]=rnd.random()<.5
        return (u<v)==choice[k]
    f={}; held+=all(f.setdefault(c[:2],x)==x for c in cases for x in [go(named(c),2,pick)])
print(f'one order only, {N} random ways to choose the order: the limit held in {held}')
# mirror bound: a chain without short cuts of n+1 things needs comparison rank n+1 (n odd) or n (n even)
def rank(rows):
    rows=list(rows); r=0
    while rows:
        p=rows.pop()
        if p: r+=1; low=p&-p; rows=[x^p if x&low else x for x in rows]
    return r
print('rank of a chain of n+1 things, n links:',{n:rank([(1<<(i-1) if i else 0)|(1<<(i+1) if i<n else 0) for i in range(n+1)]) for n in range(1,9)})
