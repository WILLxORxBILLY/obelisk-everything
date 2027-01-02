"""Independent literal F18 BFS, finite minimax and order checks."""
from collections import deque,Counter
from functools import lru_cache
from itertools import permutations,product
from random import Random
import json
from pathlib import Path
import ordered,causal

def dot(a,b):return bin(a&b).count('1')%2
def turn(g,t,n):return t^g if dot(g,(t>>n)|((t%(1<<n))<<n)) else t
def verify(p):
    n,b=p['n'],p['sensor']
    I=[1<<(n+i) for i in range(n)]
    F=I
    assert len(p['masks'])==len(p['blocks'])+1 and p['masks'][0]==p['masks'][-1]==b
    assert p['turns']==2*sum(len(B) for B in p['blocks'])
    for a,block in zip(p['masks'],p['blocks']):
        assert a==sum(dot(b,x>>n)<<i for i,x in enumerate(F))
        for u,v in block:
            F=[turn(u|(v<<n),turn(u,x,n),n) for x in F]
            assert all(x%(1<<n)==0 for x in F)
    assert F==I

def lin(F,x):
    r=0
    for j,f in enumerate(F):
        if x>>j&1:r^=f
    return r

def bfs():
    I=(8,16,32)
    Q=deque([I])
    dist={I:0}
    while Q:
        F=Q.popleft()
        for g in range(1,64):
            G=tuple(turn(g,x,3) for x in F)
            if G not in dist:dist[G]=dist[F]+1;Q.append(G)
    clean={tuple(x>>3 for x in F):d for F,d in dist.items() if all(x%8==0 for x in F)}
    I=(1,2,4)
    frames={i:[] for i in range(1,8)}
    price={}
    for F in clean:
        frames[sum((x&1)<<j for j,x in enumerate(F))].append(F)
        inverse=[next(x for x in range(8) if lin(F,x)==j) for j in I]
        for G in clean:
            d=clean[tuple(lin(G,x) for x in inverse)]
            assert 2**(d//2)==len({lin(G,x)^lin(F,x) for x in range(8)}) and d%2==0
            price[F,G]=d
    # Independent minimax. Max over every legal reveal, min over all clean endpoints.
    values=[]
    for early in (False,True):
        ans=max(min(price[I,F]+(max(min(price[F,G]+price[G,I] for G in frames[z])
            for z in range(2,8) if z not in (x,x^1)) if not early else
            min(price[F,G]+price[G,I] for G in frames[y])) for F in frames[x])
            for x in range(2,8) for y in range(2,8) if y not in (x,x^1))
        values.append(ans)
    assert values==[8,6]
    @lru_cache(None)
    def prefix(seq):
        if not seq:return {I:0}
        prev=prefix(seq[:-1])
        return {G:min(w+price[F,G] for F,w in prev.items()) for G in frames[seq[-1]]}
    # For the larger cases also compare the compiler on one representative
    # of every GL(3,2) orbit fixing mask 1.
    stabilizer=[F for F in clean if F[0]==1]
    cases=Counter()
    tested=0
    for k in range(1,7):
        for seq in permutations(range(2,8),k):
            opt=min(w+price[F,I] for F,w in prefix(seq).items())
            cases[f'{k+1} masks / {opt} turns']+=1
            if k>=5 and any(tuple(lin(F,x) for x in seq)<seq for F in stabilizer):continue
            p=ordered.compile_order(3,1,seq)
            verify(p)
            assert p['turns']==opt
            tested+=1
    for seq in [(2,3),(2,3,4,6),(2,3,4,2,6)]:
        S=[1,*seq]
        opt=min(w+price[F,I] for F,w in prefix(seq).items())
        T=ordered.kernel_search(3,S,1,dict(states=0,systems=0,peak=0))
        assert T and sum(len(ordered.factor(F,G))*2 for F,G in zip(T,T[1:]))==opt
    repeats=0
    for seq in [(2,3,1)*3,(2,3,1)*4,(2,3,1,4,2,3,5,2,3),(2,2,3,3,4,4,2)]:
        opt=min(w+price[F,I] for F,w in prefix(seq).items())
        p=ordered.compile_order(3,1,seq)
        verify(p)
        assert p['turns']==opt
        repeats+=1
    return dict(repeated=repeats,literal_frames=len(dist),clean_distances=len(price),minimax_late_early=values,
                prices=cases,checked=tested)

def calendar_test():
    rng=Random(711)
    count=0
    for m in range(1,7):
        for R in product(*(range(i+1) for i in range(m))):
            n=m+1
            S=[2<<j for j in range(m)]
            z=causal.policy(n,1,S,R)
            verify(z)
            hits=min(H.bit_count() for H in range(1<<m) if all(any(H>>j&1 for j in range(r,i+1)) for i,r in enumerate(R)))
            assert z['turns']==2*(m+hits)
            def controller(i,pub,F):
                # Deliberately arbitrary clean completions, including large prepaid moves.
                out=[pub[i]]
                sp={0,pub[i]}
                while len(out)<n:
                    a=rng.randrange(1,1<<n)
                    if a not in sp:
                        out.append(a)
                        sp|={x^a for x in sp}
                return out
            c=causal.challenge(n,1,R,controller)
            assert c['turns']>=z['turns']
            count+=1
    return count

def defects():
    # Test lifting extra, unobserved directions in ambient dimensions above row rank.
    for n in range(3,13):
        S=[1,2,3,4,6]+[1<<j for j in range(3,n-1)]
        M=ordered.kernel_search(n,S,1,dict(states=0,systems=0,peak=0))
        blocks=[ordered.factor(F,G) for F,G in zip(M,M[1:])]
        verify(dict(n=n,sensor=1,masks=S+[1],blocks=blocks,turns=2*(len(S)+1)))
    return 10

if __name__=='__main__':
    print(json.dumps(dict(exhaustive=bfs(),calendars=calendar_test(),defects=defects()),indent=2))
