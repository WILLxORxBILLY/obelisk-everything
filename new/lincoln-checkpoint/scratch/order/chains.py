# The chain formula, checked against direct runs, and in the language. word = acts in time order.
import itertools, random
rnd=random.Random(9)
def frame(n,E):
    adj=[0]*n
    for i,j in E: adj[i]|=1<<j; adj[j]|=1<<i
    return adj
def B(adj,u,v):
    s=0
    for i in range(len(adj)):
        if u>>i&1: s^=bin(adj[i]&v).count('1')&1
    return s
def direct(adj,w,y):
    x=y
    for a in w:
        if B(adj,1<<a,x): x^=1<<a
    return B(adj,y,x)
def coef(adj,w):                                  # N[i][j]: parity of chains of otherness i -> j, forward in time (listed one by one)
    n=len(w); N={}
    for i in range(n):
        for j in range(i+1,n):
            c=0; mid=range(i+1,j)
            for k in range(len(mid)+1):
                for m in itertools.combinations(mid,k):
                    p=(i,)+m+(j,); c+=all(adj[w[p[t]]]>>w[p[t+1]]&1 for t in range(len(p)-1))
            N[i,j]=c&1
    return N
def formula(adj,w,y,N):
    r=[B(adj,1<<a,y) for a in w]; s=sum(r)
    for (i,j),c in N.items(): s+=c*r[i]*r[j]
    return s&1
bad=tot=0
for _ in range(1500):
    n=rnd.randint(2,6); adj=frame(n,[e for e in itertools.combinations(range(n),2) if rnd.random()<.5]); w=[rnd.randrange(n) for _ in range(rnd.randint(1,8))]; N=coef(adj,w)
    for y in [rnd.randrange(2**n) for _ in range(12)]: tot+=1; bad+=direct(adj,w,y)!=formula(adj,w,y,N)
print(f'chain formula against direct runs, repeats allowed: {tot} checks, {bad} failures')
# with `other` free, what can traces ask together? Expected: sums of single readings, and products of readings joined by otherness
def span_dim(vs):
    b=[]
    for v in vs:
        for x in b: v=min(v,v^x)
        if v: b.append(v)
    return len(b)
def rank(rows): return span_dim(rows)
ok=cnt=0
for n in (2,4):
    for k in range(n*(n-1)//2+1):
        for E in itertools.combinations(list(itertools.combinations(range(n),2)),k):
            adj=frame(n,E)
            if rank(adj)<n: continue
            comp=list(range(n))
            for _ in range(n):
                for i,j in E: comp[i]=comp[j]=min(comp[i],comp[j])
            joined=sum(comp[i]==comp[j] for i,j in itertools.combinations(range(n),2))
            asks=set()
            for L in range(0,6 if n==4 else 5):
                for w in itertools.product(range(n),repeat=L): asks.add(sum(direct(adj,w,y)<<y for y in range(2**n)))
            cnt+=1; ok+=span_dim(asks)==n+joined
print(f'independent starts on one and two pairs: {cnt}; questions asked by traces and `other` = single readings + products of joined pairs: {ok}')
# the language runs the turns; Python supplies only the chain formula
adj=frame(4,[(0,1),(1,2),(2,3)]); P='abcd'; words=[tuple(rnd.randrange(4) for _ in range(rnd.randint(2,6))) for _ in range(38)]+[(0,1),(1,0)]; Ns=[coef(adj,w) for w in words]
e=lambda S:('q0' if not S else [P[i] for i in range(4) if S>>i&1][0] if bin(S).count('1')==1 else None)
o=['# A chain of four: a-b-c-d. 40 traces, all 16 things y. The language carries y through each trace and compares y with what it became.','# "want" is the chain formula: first readings, plus products of readings with an odd number of chains of otherness between their acts, forward in time.','model Chain {\n  port [a, b, c, d]\n  compare = [[0, 1, 0, 0], [1, 0, 1, 0], [0, 1, 0, 1], [0, 0, 1, 0]]\n}','q0 = other(a, a)']
for y in range(16):
    x='q0'
    for i in range(4):
        if y>>i&1: x=P[i] if x=='q0' else f'other({x}, {P[i]})'
    o.append(f'y{y} = {x if x!="q0" else "other(b, b)"}'); L=[]
    for t,w in enumerate(words):
        x=f'y{y}'
        for a in w: x=f'turn({P[a]}, {x})'
        o.append(f'r{y}_{t} = {x}'); L.append(f'r{y}_{t}')
    o.append(f'case after{y} = [{", ".join(L)}]\nread zero{y} = compare(q0, after{y})\nread got{y} = compare(y{y}, after{y})\nread want{y} = {[formula(adj,w,y,N) for w,N in zip(words,Ns)]}\nread gap{y} = other(got{y}, want{y})\nprove force(zero{y}, 0, gap{y}, 0)')
open('chains.obl','w').write('\n'.join(o)+'\n')
