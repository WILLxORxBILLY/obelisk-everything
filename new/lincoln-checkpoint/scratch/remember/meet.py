# (1) the balance, in random orders. (2) do ANY two starts with the same reach meet exactly? search for a common present state.
import random, itertools
from collections import Counter
def chain(n): return lambda u,v:sum((u>>i&1)&(v>>j&1) for i in range(n) for j in range(n) if abs(i-j)==1)&1
def reach(st,B):
    S=set(st)
    while True:
        n={u^v for u in S for v in S if B(u,v)}-S
        if not n: return sorted(S)
        S|=n
bad=tot=0
for seed in range(60):
    r=random.Random(seed); n=r.choice((2,3,4)); B=chain(n); st=[r.randrange(1,2**n) for _ in range(r.randint(2,5))]; items=list(st); done=set(); x0=Counter(st)
    for t in range(60):
        P=[(i,j) for i in range(len(items)) for j in range(len(items)) if B(items[i],items[j])]; W=[p for p in P if p not in done]
        if not W: break
        pr=Counter(items); pa=Counter(items[i]^items[j] for i,j in P); wa=Counter(items[i]^items[j] for i,j in W)
        for w in range(1,2**n): tot+=1; bad+=pr[w]+wa[w]!=x0[w]+pa[w]
        p=r.choice(W); done.add(p); items.append(items[p[0]]^items[p[1]])
print('balance checked at every act of 60 random runs:',tot,'checks,',bad,'failures')
def meet(a,b,B):
    """fewest-acts style greedy: raise both to the same amounts. An act that makes w is allowed while pairs(w) - made(w) > 0."""
    S=reach(a,B); assert S==reach(b,B); P={w:[(u,w^u) for u in S if B(u,w)] for w in S}
    A,Bb=Counter(a),Counter(b); mA,mB=Counter(),Counter(); acts=[0,0]; r=random.Random(0)
    for step in range(100000):
        if all(A[w]==Bb[w] for w in S) and all(A[w]>0 for w in S): return acts,{w:A[w] for w in S}
        T={w:max(A[w],Bb[w],1) for w in S}; moved=False
        for X,m,k in ((A,mA,0),(Bb,mB,1)):
            for w in S:
                if X[w]<T[w] and sum(X[u]*X[v] for u,v in P[w])>m[w]: X[w]+=1; m[w]+=1; acts[k]+=1; moved=True
        if not moved:                                     # nothing can be raised to the common level: lift the level
            for X,m,k in ((A,mA,0),(Bb,mB,1)):
                w=r.choice([w for w in S if sum(X[u]*X[v] for u,v in P[w])>m[w]]); X[w]+=1; m[w]+=1; acts[k]+=1
    return None
B=chain(2); print('one pair: {x,y} and {x,x,y}:',meet([1,2],[1,1,2],B),'| {x,y} and 7x,1y:',meet([1,2],[1]*7+[2],B))
fails=n=0; big=0
for seed in range(400):
    r=random.Random(seed); k=r.choice((2,3,4)); B=chain(k); a=[r.randrange(1,2**k) for _ in range(r.randint(2,6))]; b=[r.randrange(1,2**k) for _ in range(r.randint(2,6))]
    Sa=reach(a,B)
    if Sa!=reach(b,B) or len(Sa)<3 or not all(any(B(u,w) for u in Sa) for w in Sa): continue
    n+=1; m=meet(a,b,B); fails+=m is None; big=max(big,max(m[0]) if m else 0)
print('random pairs of starts with the same reach:',n,'| never met:',fails,'| most acts needed:',big)
