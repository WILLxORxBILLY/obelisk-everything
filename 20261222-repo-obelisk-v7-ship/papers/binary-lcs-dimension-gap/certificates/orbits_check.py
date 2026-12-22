# Independent enumeration of all even-margin R supported on disjoint pairs
# (the bipartite double of the Petersen graph), and check that the 31
# representatives in the orbits file meet every orbit of S5 x transposition.
import sys
from itertools import combinations, permutations, product
E=list(combinations(range(5),2))
D=[sum(1<<j for j,f in enumerate(E) if not set(e)&set(f)) for e in E]
def bits(s): return [k for k in range(10) if s>>k&1]
def par(v): return bin(v).count('1')&1
rowopts=[[t for t in range(1024) if t&~D[k]==0 and not par(t)] for k in range(10)]
allR=[]
for R in product(*rowopts):
    cols=[0]*10
    for a in range(10):
        for b in bits(R[a]): cols[b]^=1
    if not any(cols): allR.append(R)
print("even-margin matrices:",len(allR))
S=set(allR)
def act(R,p,tr):
    t=[E.index(tuple(sorted((p[a],p[b])))) for a,b in E]
    M=[0]*10
    for k in range(10):
        for j in bits(R[k]):
            if tr: M[t[j]]|=1<<t[k]
            else: M[t[k]]|=1<<t[j]
    return tuple(M)
seen={}
orb=0
for R in allR:
    if R in seen: continue
    orb+=1
    for p in permutations(range(5)):
        for tr in (0,1): seen[act(R,p,tr)]=orb
assert set(seen)==S
print("orbits:",orb)
vals=list(map(int,open(sys.argv[1]).read().split()))
reps=[tuple(vals[26+10*t:36+10*t]) for t in range((len(vals)-26)//10)]
print("representatives in file:",len(reps))
assert all(r in S for r in reps)
print("orbits hit:",len(set(seen[r] for r in reps)))
assert len(set(seen[r] for r in reps))==orb==len(reps)
print("OK")
