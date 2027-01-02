"""Independent integer audit of every normalized strategy leaf and a literal small game."""
from pathlib import Path
from random import Random
from itertools import product,permutations
from functools import lru_cache
from collections import Counter
import json
from check_order import verify
import pattern, hidden
from live_pattern import execute

def xor_rows(w,rows):
    out=0
    for i,a in enumerate(rows):
        if w>>i&1:out^=a
    return out

def span(rows):
    L=[0]
    for a in rows:L.extend([i^a for i in L])
    return L

def independent(Z):
    piv=[]
    for a in Z:
        for b in piv:a=min(a,a^b)
        if not a:return False
        piv.append(a)
    return True

def verify_bank(b):
    # In slot order these are the request labels in an abstract basis
    # starting with b, fixed independently of the coefficient search.
    A={2:[1,2,1,4,8,16,32,27,46,13,48,1],
       63:[1,2,4,8,16,32,63,54,37,28,31,1]}[b]
    known={2:[2,2,3,4,5],63:[2,3,4,5,6]}[b]
    cache={}
    buf=Path('policy'+str(b)+'.bin').read_bytes()
    assert len(buf)==8*32768
    histogram=Counter()
    for key in range(32768):
        rec=buf[8*key:8*key+8]
        K=[1]
        x=key
        for j in range(1,6):
            K.append(2**j+x%2**j)
            x>>=j
        S=[xor_rows(i,K) for i in A]
        # Store columns, operate on all six singleton inputs simultaneously.
        I=[1,2,4,8,16,32]
        F=I[:]
        D=[a^c for a,c in zip(S,S[1:])]
        for i,v in enumerate(rec[:5]):
            f=known[i]
            k=i,tuple(K[:f])
            assert cache.setdefault(k,v)==v and 0<v<2**f
            F=[r^(v if D[i]&bit else 0) for r,bit in zip(F,I)]
            assert independent(F)
            assert sum(bit for bit,r in zip(I,F) if r&1)==S[i+1]
        # Solve the six independent row equations by direct subset enumeration.
        ds=D[5:]
        subsets=span(ds)
        assert len(set(subsets))==64
        idx={a:j for j,a in enumerate(subsets)}
        correction=[0]*6
        for bit in I:
            mask=sum(j for j,z in zip(I,F) if bit&z)^bit
            u=idx[mask]
            for k in range(6):
                if u>>k&1:correction[k]|=bit
        w,j,f=rec[5:]
        assert w<64 and not (w&1) and j<6 and f<64
        price=10
        for k,d in enumerate(ds):
            v=correction[k]^(w if f>>k&1 else 0)
            G=[z^(v if d&t else 0)^(w if j==k and subsets[f]&t else 0) for t,z in zip(I,F)]
            assert independent(G)
            assert sum(bit for bit,r in zip(I,G) if r&1)==S[k+6]
            price+=2*(len(set(span([x^y for x,y in zip(G,F)]))).bit_length()-1)
            F=G
        assert F==I and price<=(24 if b==2 else 22)
        histogram[price]+=1
    return dict(histogram=histogram,prefixes=len(cache))

def physical():
    rng=Random(91)
    cases=0
    for b in (2,63):
        for _ in range(200):
            T=[b]
            while len(T)<6:
                q=rng.randrange(1,64)
                if q not in span(T):T.append(q)
            A=([2,1,4,8,16,32,27,46,13,48] if b==2 else [2,4,8,16,32,63,54,37,28,31])
            p=execute(b,[xor_rows(x,T) for x in A])
            verify(p)
            cases+=1
    return cases

def small():
    # Exhaust matrix completions and all possible embeddings fixing mask 1.
    I=(1,2,4)
    GL=[p for p in permutations(range(1,8),3) if len(set(span(p)))==8]
    choices={a:[F for F in GL if F[0]==a] for a in range(1,8)}
    def distance(F,G):
        return 2*(len(set(span([x^y for x,y in zip(F,G)]))).bit_length()-1)
    dist={(F,G):distance(F,G) for F in GL for G in GL}
    emb=choices[1]
    def literal(S,flags):
        @lru_cache(None)
        def value(i,indices,F):
            if i==len(flags):return dist[F,I]
            groups={}
            for j in indices:
                k=tuple(xor_rows(x,emb[j]) for x in flags[i])
                groups.setdefault(k,[]).append(j)
            return max(min(dist[F,G]+value(i+1,tuple(L),G)
                           for G in choices[xor_rows(S[i+1],emb[L[0]])])
                       for L in groups.values())
        return value(0,tuple(range(len(emb))),I)
    def check(S,flags):
        z=pattern.specification(S,flags=flags)
        expect=literal(S,flags)
        g,_=pattern.optimize(3,z,prune=False)
        assert 2*g.budget==expect,(S,flags,g.budget,expect)
        assert max(len(S)+int(bool(z['locked'])),z['rho']+len(z['groups']))<=g.budget
        return expect
    cnt=Counter()
    for m in range(1,5):
        for s in permutations(range(2,8),m):
            if any(tuple(xor_rows(x,F) for x in s)<s for F in emb):continue
            for R in product(*[range(i+1) for i in range(m)]):
                flags=[[a for a,t in zip(s,R) if t==i] for i in range(m)]
                cnt[check([1,*s],flags)]+=1
    for s in ([1,2,3,4],[1,2,4,3],[1,2,4,7],[1,2,4,5,6]):
        for x in range(1,8):
            f=[[a] for a in s[1:]]
            f[0].append(x)
            cnt[check(s,f)]+=1
    # Opponent picks any legal transcript before the game. Public histories
    # partition transcripts into units on which a single response must work.
    @lru_cache(None)
    def mixed(L,F):
        if not L[0]:return dist[F,I]
        groups={}
        for word in L:groups.setdefault(word[0],set()).add(word[1:])
        return max(min(dist[F,G]+mixed(tuple(sorted(R)),G) for G in choices[a])
                   for a,R in groups.items())
    def mixture(W):
        L=tuple(sorted({tuple(xor_rows(x,T) for x in S[1:]) for S in W for T in emb}))
        best=mixed(L,I)
        assert hidden.price(3,W)['turns']==best
        return best
    pairs=Counter()
    from itertools import combinations
    for m in range(2,5):
        reps=[[1,*s] for s in permutations(range(2,8),m)
              if all(tuple(xor_rows(x,F) for x in s)>=s for F in emb)]
        for W in combinations(reps,2):
            best=mixture(W)
            single=max(mixture([w]) for w in W)
            pairs[best-single]+=1
    assert [mixture([s]) for s in hidden.PAIR]==[12,12] and mixture(hidden.PAIR)==14
    return dict(known=cnt,two_world_premium=pairs,example=[12,12,14])

if __name__=='__main__':
    print(json.dumps(dict(small=small(),physical=physical(),banks=[verify_bank(b) for b in (2,63)]),indent=2))
