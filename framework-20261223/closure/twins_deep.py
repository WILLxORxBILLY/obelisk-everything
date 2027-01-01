#!/usr/bin/env python3
"""Is a thing's past a pick of twins, deeper? (framework session). Two linked pairs. Rounds 1 to 3 are built in full
(3,653 things). Things of round 4 and 5 are drawn by lot, with a fixed seed: a thing of round 4 is an ordered pair of
others from rounds 0 to 3 with at least one of round 3; a thing of round 5 is an ordered pair of others drawn from round 4.
A past is kept as a set of keys; the twin of the made thing (a, b) is (b, a)."""
import random
J=[2,1,8,4]; st=[1,2,4,8,5]
def lab(x):
    L=0
    for k in range(4):
        if x>>k&1: L^=J[k]
    return L
def other(a,b): return bin(lab(a)&b).count('1')&1
K=[*st]; mk=[None]*5; rnd=[0]*5; ends=[0,5]
for r in range(1,4):
    n=len(K); new0=ends[-2]
    for i in range(n):
        for j in range(n):
            if i!=j and (i>=new0 or j>=new0) and other(K[i],K[j]):
                K.append(K[i]^K[j]); mk.append((i,j)); rnd.append(r)
    ends.append(len(K))
past=[]
for t in range(len(K)):
    past.append(frozenset([t]) if mk[t] is None else past[mk[t][0]]|past[mk[t][1]]|{t})
key=lambda t: ('s',t) if mk[t] is None else (key(mk[t][0]),key(mk[t][1]))
KEY=[key(t) for t in range(len(K))]
def keys_of(p): return {KEY[u] for u in p}
def count(P):
    b=o=0
    for k in P:
        if k[0]=='s': continue
        if (k[1],k[0]) in P: b+=1
        else: o+=1
    return b,o
random.seed(7)
def draw4():
    while True:
        i=random.randrange(len(K)); j=random.randrange(len(K))
        if i!=j and (rnd[i]==3 or rnd[j]==3) and other(K[i],K[j]):
            k=(KEY[i],KEY[j]); return (K[i]^K[j], keys_of(past[i])|keys_of(past[j])|{k}, k)
def report(name, things):
    B=O=0; fr=[]
    for _,P,_ in things:
        b,o=count(P); B+=b; O+=o; fr.append(b/(b+o))
    fr.sort()
    print(f'{name}: {len(things)} things; made things in their pasts {O} without the twin, {B} with it ({100*B/(B+O):.1f} %); per thing median {fr[len(fr)//2]:.3f}, largest {fr[-1]:.3f}')
r3=[(K[t],keys_of(past[t]),KEY[t]) for t in random.sample(range(ends[3],ends[4]),1500)]
report('round 3',r3)
r4=[draw4() for _ in range(1500)]
report('round 4',r4)
pool=[draw4() for _ in range(4000)]
r5=[]
while len(r5)<600:
    a=random.choice(pool); b=random.choice(pool)
    if a is not b and other(a[0],b[0]): r5.append((a[0]^b[0], a[1]|b[1]|{(a[2],b[2])}, (a[2],b[2])))
report('round 5',r5)
