"""Verify the mixed-cover rank matching and the single-turn divisibility obstruction."""
from collections import Counter
from math import gcd

if not __debug__:
    raise RuntimeError("Assertions required")

F,C,R=286,8,512
N=F+C
actors=[(i,F+(i-r)%C) for r in range(C) for i in range(F)]
plan=([(6,0,7)]*3+[(6,1,2)]*3+[(6,2,3)]*2+[(6,4,5)]*2+
       [(6,4,7)]*2+[(6,5,6)]*2+[(7,0,7),(7,2,5)])
for j,(b,r,s) in enumerate(plan):
    for v in (r,s):
        k=F*v+b+16*j
        actors[k],actors[k+1]=actors[k+1],actors[k]

def marked(i,j):
    return i>=269 and j==F

assert sum(marked(*e) for e in actors)==17
def match(x,a,i,j):
    if x==i:
        return j,(a+marked(i,j))%R
    if x==j:
        return i,(a-marked(i,j))%R
    return x,a

# Every individual swap is an involution on every rank in each moved fibre.
for i,j in actors:
    for x in (i,j):
        for a in range(R):
            assert match(*match(x,a,i,j),i,j)==(x,a)
print("Reversible on both endpoints at every rank for all 2288 actors")
def signword(j,a):
    # a carries z0..5 and c0..2. The high z signs are determined by j.
    assert j in range(C)
    z=a&63
    for t in range(3):
        parity=(j>>(2-t))&1
        missing=parity^((z>>t)&1)^((z>>(t+3))&1)
        z|=missing<<(t+6)
    return z|((a>>6)<<9)
assert {signword(j,a) for j in range(C) for a in range(R)}==set(range(4096))
print("8 profiles times 512 ranks reproduce all 4096 sign words")
for origin in [0,1]:
    x,a=origin,0
    visits=Counter()
    hits=Counter()
    drift=0
    for p in range(147):
        for i,j in actors:
            visits[x,a]+=1
            if x==i or x==j:
                hits[i,j]+=1
                if marked(i,j):
                    drift+=1 if x==i else -1
            x,a=match(x,a,i,j)
        assert (x==origin)==(p==146)
    assert len(hits)==len(actors) and set(hits.values())=={1}
    assert a==drift%R and gcd(drift,R)==1
    assert {drift*k%R for k in range(R)}==set(range(R))
    # Additive lifts commute with simultaneous translations, so every base
    # time visits its visible position once at each rank over R tours.
    per_record=Counter()
    for (x,a),multiplicity in visits.items():
        per_record[x]+=multiplicity
    assert per_record=={x:1144 for x in range(N)}
    raw=Counter()
    for x in range(N):
        for a in range(R):
            key=x if x<F else F+signword(x-F,a)
            raw[key]+=per_record[x]
    assert all(raw[i]==585728 for i in range(F))
    assert all(raw[F+j]==1144 for j in range(4096))
    assert sum(raw.values())==len(actors)*147*512
    print("Start",origin,"drift",drift,"return ticks",sum(raw.values()),
          "flat multiplicities",sorted(set(raw[i] for i in range(F))),
          "sign multiplicities",sorted(set(raw[F+j] for j in range(4096))))
assert gcd(1144,512)==8
assert all((1144*k%512==0)==(k%64==0) for k in range(1,513))
print("Single-F18 loop lengths 1 and 2 fail. Rank cycle length must be a multiple of 64.")
assert gcd(2288,N*R)==16 and gcd(2288,256)==16
assert all(2*2288*k%(N*R)!=0 for k in range(1,N+1))
print("All 294 possible visible return lengths excluded for p=2288 under single turns")
print("PASS")
