# brute force. meanings = nonzero vectors of F2^n with a comparison B (any alternating form, also with silent directions).
import itertools, random
from collections import Counter
def form(n,edges): return lambda u,v: sum(((u>>i&1)&(v>>j&1))^((u>>j&1)&(v>>i&1)) for i,j in edges)&1
def close(S,B):
    S=set(S)
    while True:
        n={u^v for u in S for v in S if B(u,v)}-S
        if not n: return frozenset(S)
        S|=n
def parts(S,B):
    S=set(S); out=[]
    while S:
        c={S.pop()}; f=set(c)
        while f: f={v for v in S if any(B(u,v) for u in f)}; S-=f; c|=f
        out.append(c)
    return out
def orbits(items,pairs,gens):
    pairs=set(pairs); k=0
    while pairs:
        k+=1; f=[pairs.pop()]
        while f:
            u,v=f.pop()
            for g in gens:
                p=(g(u),g(v))
                if p in pairs: pairs.discard(p); f.append(p)
    return k
tot=bad=0; two=Counter(); opn=Counter(); r=random.Random(1)
for n in (2,3,4,5,6):
    E=list(itertools.combinations(range(n),2))
    for _ in range(60 if n<6 else 40):
        ed=[e for e in E if r.random()<.6]; B=form(n,ed)
        st=[r.randrange(1,1<<n) for _ in range(r.randint(2,n+1))]; T=close(st,B)
        pr=[(u,v) for u in T for v in T if B(u,v)]
        if not pr: continue
        g=[(lambda x,a=a: x^a if B(a,x) else x) for a in T]; assert all({h(x) for x in T}==set(T) for h in g)
        k=orbits(T,pr,g); c=sum(len(p)>1 for p in parts(T,B)); tot+=1; bad+=k!=c; two[(c,k)]+=1
print('closed worlds',tot,'| orbits of ordered other pairs = number of parts that hang together:',tot-bad,'of',tot,dict(two))
# laws that see only which meanings are present, on ONE pair: count them all
W=[frozenset(s) for k in (2,3) for s in itertools.combinations((1,2,3),k)]; B=form(2,[(0,1)])
cfg={(s,u,v) for s in W for u in s for v in s if B(u,v)}; k=0; left=set(cfg); reps=[]
while left:
    x=left.pop(); k+=1; reps.append(x); f=[x]
    while f:
        s,u,v=f.pop()
        for a in (1,2,3):
            t=lambda z:z^a if B(a,z) else z; y=(frozenset(map(t,s)),t(u),t(v))
            if y in left: left.discard(y); f.append(y)
print('one pair: kinds of question (world, pair) for a nameless law that sees which meanings are present:',k,'by world size',sorted(len(x[0]) for x in reps),'-> laws',2**k,', acting at x, y:',2**(k-1))
# laws that can count: is the every-pair law the only one at every round? group = all comparison-keeping maps that keep the counts
def sp(n,B):
    N=1<<n; out=[]
    def go(im):
        i=len(im)
        if i==n:
            out.append(im); return
        for v in range(1,N):
            if all(B(im[j],v)==B(1<<j,1<<i) for j in range(i)): go(im+[v])
    go([]); res=[]
    for im in out:
        m=[0]*N
        for x in range(1,N): b=x&-x; m[x]=m[x^b]^im[b.bit_length()-1]
        if len(set(m))==N: res.append(m)
    return res
for n,ed in ((2,[(0,1)]),(4,[(0,1),(1,2),(2,3)])):
    B=form(n,ed); G=sp(n,B); cnt=Counter(); wrong=[]
    starts=[Counter(dict(zip((1,2,3),c))) for c in itertools.product(range(4),repeat=3)] if n==2 else [Counter(x for x in range(1,16) for _ in range(r.choice((0,0,1,1,2)))) for _ in range(120)]+[Counter({x:c for x in T}) for T in {close(s,B) for s in itertools.combinations(range(1,16),4)} for c in (1,2)]
    for m0 in starts:
        m0=+m0; T=close(m0,B); ps=[p for p in parts(T,B) if len(p)>1]
        if len(ps)!=1: continue
        T=ps[0]; uni=len({m0[w] for w in T})==1; m=dict(m0); ok=True
        for rd in range(5):
            pr=[(u,v) for u in m for v in m if m[u] and m[v] and B(u,v)]; keep=[g for g in G if all(m.get(g[x],0)==c for x,c in m.items())]
            if orbits(m,pr,[(lambda x,g=g:g[x]) for g in keep])!=1: ok=False; break
            q=Counter(m0)
            for u,v in pr: q[u^v]+=m[u]*m[v]
            m=dict(q)
        cnt[(uni,ok)]+=1
        if uni!=ok: wrong.append(dict(m0))
    print('counting laws, rank',n,'group',len(G),'| (start equal on its reach, every-pair forced in rounds 0-4):',dict(cnt),'exceptions',wrong[:3])
