#!/usr/bin/env python3
"""Is a thing's own past a pick of twins? (framework session, for Ellis run 82). Two linked pairs, things listed by rounds.
Twins: [a, b] and [b, a], the same two makers in the two orders. For each thing of round r, count the made things in its
past whose twin is also in its past, against those whose twin is not."""
J=[2,1,8,4]; st=[1,2,4,8,5]
def lab(x):
    L=0
    for k in range(4):
        if x>>k&1: L^=J[k]
    return L
def other(a,b): return bin(lab(a)&b).count('1')&1
K=[*st]; mk=[None]*5; past=[1<<i for i in range(5)]; rnd=[0]*5; ends=[0,5]; twin={}
for r in range(1,4):
    n=len(K); new0=ends[-2]
    for i in range(n):
        for j in range(n):
            if i!=j and (i>=new0 or j>=new0) and other(K[i],K[j]):
                t=len(K); K.append(K[i]^K[j]); mk.append((i,j)); past.append(past[i]|past[j]|(1<<t)); rnd.append(r); twin[(i,j)]=t
    ends.append(len(K))
    if len(K)>200000: break
tw=[twin.get((m[1],m[0])) if m else None for m in mk]
import random; random.seed(2)
for r in range(1,len(ends)-1):
    ts=[t for t in range(ends[r],ends[r+1])]; ts=ts if len(ts)<=3000 else random.sample(ts,3000)
    both=one=0; fr=[]
    for t in ts:
        p=past[t]; b=o=0
        q=p
        while q:
            u=(q&-q).bit_length()-1; q&=q-1
            if mk[u] is None: continue
            if tw[u] is not None and p>>tw[u]&1: b+=1
            else: o+=1
        both+=b; one+=o; fr.append(b/(b+o))
    print(f'round {r}: {len(ts)} things; made things in their pasts: {one} with the twin absent, {both} with the twin present; share with twin present per thing {min(fr):.3f} to {max(fr):.3f}')
