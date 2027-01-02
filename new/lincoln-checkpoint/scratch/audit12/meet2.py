# Auditor's own search for M3: exhaustive small starts, three forms of an act, shortest meetings, limits
import itertools
from collections import Counter, deque
def chain(n): return lambda u,v:sum((u>>i&1)&(v>>j&1) for i in range(n) for j in range(n) if abs(i-j)==1)&1
def split(u,v):
    f=lambda a,b:((a&1)&(b>>1&1))^((a>>1&1)&(b&1))
    return f(u&3,v&3)^f(u>>2&3,v>>2&3)
def reach(st,B):
    S=set(st)
    while True:
        n={u^v for u in S for v in S if B(u,v)}-S
        if not n: return tuple(sorted(S))
        S|=n
# state: amounts + how many pairs that make w are used; form: 'ord' one act = one ordered pair, 'un' one act = one unordered pair, 'both' one act = both orders
def moves(S,P,x,m,form):
    for i,w in enumerate(S):
        tot=sum(x[a]*x[b] for a,b in P[i])       # ordered pairs
        if form=='ord' and tot>m[i]: yield i,1
        if form=='un' and tot//2>m[i]: yield i,1
        if form=='both' and tot//2>m[i]: yield i,2
def level(S,P,x0,K,form):
    x=list(x0); m=[0]*len(S); acts=0
    # first make everything present, always the least amount that can be raised
    while True:
        can={i:s for i,s in moves(S,P,x,m,form)}
        low=[i for i in can if x[i]+can[i]<=K[i]]
        if x==K: return acts
        if not low: return None
        i=min(low,key=lambda i:x[i]); x[i]+=can[i]; m[i]+=1; acts+=1
def test(name,B,gens,cap,forms=('ord','un','both')):
    S=reach(gens,B); ix={w:i for i,w in enumerate(S)}; P=[[(ix[u],ix[w^u]) for u in S if B(u,w)] for w in S]
    starts=[]
    for c in itertools.product(range(cap+1),repeat=len(S)):
        st=[w for w,k in zip(S,c) if k]
        if len(st)>=2 and reach(st,B)==S: starts.append(c)
    for form in forms:
        bad=[];k0=0
        for c in starts:
            ok=None
            for K in range(max(c),max(c)+40):
                kk=[K+((K+a)%2) if form=='both' else K for a in c]
                if level(S,P,c,kk,form) is not None: ok=K; break
            if ok is None: bad.append(c)
            else: k0=max(k0,ok-max(c))
        print(f'{name}: {len(S)} meanings, {len(starts)} starts with amounts 0..{cap}, act={form}: starts that cannot be levelled: {len(bad)}, extra height needed at most {k0}', bad[:3])
test('one pair',chain(2),[1,2],5)
test('ten (chain of 4)',chain(4),[1,2,4,8],1)
test('two silent triangles',split,[1,2,4,8],2)
# shortest meeting of two given starts, one pair, breadth first over (amounts,used)
def reachset(x0,depth):
    S=(1,2,3); P=[[(1,2),(2,1)],[(0,2),(2,0)],[(0,1),(1,0)]]
    seen={(tuple(x0),(0,0,0)):0}; q=deque(seen); best={tuple(x0):0}
    while q:
        s=q.popleft(); x,m=s; d=seen[s]
        if d==depth: continue
        for i,k in moves(S,P,x,m,'ord'):
            y=list(x);y[i]+=1;n=list(m);n[i]+=1;t=(tuple(y),tuple(n))
            if t not in seen: seen[t]=d+1;q.append(t);best.setdefault(tuple(y),d+1)
    return best
def shortest(a,b,depth=8):
    A,Bb=reachset(a,depth),reachset(b,depth); c=[(A[s]+Bb[s],A[s],Bb[s],s) for s in A if s in Bb]
    return min(c)
print('shortest meeting {x,y} & {x,x,y}: total, acts, acts, amounts:',shortest((1,1,0),(2,1,0)))
print('shortest meeting {x,y} & {x,y,x+y}:',shortest((1,1,0),(1,1,1)))
# what the present amounts say about the start: all starts that can show (n,1,1) at some moment
for target in ((1,1,1),(5,1,1),(100,1,1),(5,5,2)):
    T=target; S=(1,2,3); P=[[(1,2),(2,1)],[(0,2),(2,0)],[(0,1),(1,0)]]
    # go backwards by count: a start s<=T works iff T is reachable from s; search forward from each s in a box
    found=[]
    for s in itertools.product(*[range(max(0,t-8),t+1) for t in T]):
        if sum(1 for k in s if k)<2: continue
        seen={s};q=[s];ok=False
        while q:
            x=q.pop()
            if x==T: ok=True;break
            for i in range(3):
                a,b=P[i][0]
                if x[i]<T[i] and 2*x[a]*x[b]>x[i]-s[i]:
                    y=x[:i]+(x[i]+1,)+x[i+1:]
                    if y not in seen: seen.add(y);q.append(y)
        if ok: found.append(s)
    print('present',T,': possible starts',len(found),' least x',min(f[0] for f in found),' largest x',max(f[0] for f in found), found if len(found)<8 else '')
