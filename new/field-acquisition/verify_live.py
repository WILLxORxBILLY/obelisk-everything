"""Independent prefix completeness by small residues and exhaustive subsets."""
import json,math,hashlib
from itertools import combinations
from pathlib import Path
R=json.load(open("live.json"))
P=R["primes"]
src=Path("native/Live.obl").read_bytes()
assert hashlib.sha256(src).hexdigest()==R['native']['sha256']
raw=Path('blueprint.bin').read_bytes()
Y=[int.from_bytes(raw[i:i+8],"little") for i in range(0,len(raw),8)]
T={k:tuple(w^(k<<48) for w in Y[8*k:8*k+8]) for k in range(1024)}
K=[k for k in T if any(T[k])]
D=sorted({x^y for x in K for y in K if T[x]!=T[y]})
assert set(range(1,512))<=set(D) and len(K)==231 and len(D)==919
cap=8125129
# Every composite minimal partner through cap has its larger prime <= cap/17.
# At the same limit we have found every singleton.
limit=cap//17
sieve=bytearray([1])*(limit+1)
for q in range(2,math.isqrt(limit)+1):
    if sieve[q]:
        for i in range(q*q,limit+1,q):sieve[i]=0
masks={}
res=[{i*i%p for i in range(1,p)} for p in P]
for q in range(17,limit+1,8):
    if sieve[q]:
        a=sum(1<<j for j,p in enumerate(P) if q%p not in res[j])
        masks.setdefault(a,[]).append(q)
assert all(1<<j in masks for j in range(10))
cheap={}
for a,qs in masks.items():
    if not a:continue
    f=qs[:1 if a.bit_count()==1 else 2]
    if len(f)==1 and a.bit_count()>1:continue
    if math.prod(f)<=cap:cheap[a]=[math.prod(f),1,f]
assert cheap=={int(i):v for i,v in R['prices'].items()}
def bit(d,a):return bin(a&d).count('1')%2
for field,threshold,m in [('clean',750649,9),('protected',cap,13)]:
    rows=R[field]
    assert max(cheap[a][0] for a in rows)==threshold
    assert min(sum(bit(d,a) for a in rows) for d in D)==(1 if m==9 else 3)
    dec={}
    for k in K:
        w=sum(bit(k,a)<<j for j,a in enumerate(rows))
        for j in range(-1,0 if m==9 else m):
            v=w if j<0 else w^(1<<j)
            assert dec.setdefault(v,k)==k
    # Enumerate distinct subsets. Check singletons as well as composite rows.
    columns=[sum(bit(d,a)<<d for d in D) for a,(h,v,f) in cheap.items()
             if h<threshold and (m==9 or a&511)]
    full=sum(1<<d for d in D)
    total=0
    for sub in combinations(columns,m):
        total+=1
        hit=two=three=0
        for col in sub:
            three|=two&col
            two|=hit&col
            hit|=col
        assert (hit if m==9 else three)!=full
    assert total==math.comb(len(columns),m)
    print(field,len(dec),'unique received words, rejected',total,'subsets')
