import itertools
from collections import Counter
n=4; ch=lambda a:sum((a>>2*i&3)!=0 for i in range(n))%2
def B(a,b): return sum(((a>>2*i&1)&(b>>2*i+1&1))^((a>>2*i+1&1)&(b>>2*i&1)) for i in range(n))%2
U=[a for a in range(1,4**n) if not ch(a)]; sets=set(); seen=set()
def rec(sp):
    if len(sp)==16: sets.add(sp); return
    for a in U:
        if a in sp or any(B(a,x) for x in sp): continue
        t=frozenset(sp|{x^a for x in sp})
        if t not in seen: seen.add(t); rec(t)
rec(frozenset([0])); on=lambda a:tuple(i for i in range(n) if a>>2*i&3); K=Counter()
for s in sets:
    j=Counter(on(a) for a in s if len(on(a))==2); full={p for p,c in j.items() if c==3}   # planes joined by all three meanings
    K[{frozenset({(0,2),(1,3)}):'across',frozenset({(0,3),(1,2)}):'crossed',frozenset({(0,1),(2,3)}):'inside'}.get(frozenset(full),'one meaning' if not full and len(j)==6 else 'other')]+=1
print(len(sets),dict(K))
