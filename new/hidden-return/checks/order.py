from collections import defaultdict
from itertools import product
import csv
from fractions import Fraction as F
from pathlib import Path

out=[]
total=0
for n in range(3,11):
    groups=defaultdict(list)
    for w in product((-1,0,1),repeat=n):
        if sum(w) or not any(w): continue
        m=w.count(1)
        # A binary gate on the n-ring flips value on the first 2m edges in ring order.
        # Assign distinct lengths so the signed mass gains are w in length order.
        g=[min(i,2*m)%2 for i in range(n)]
        slots={s:[i for i,x in enumerate(w) if x==s] for s in (-1,0,1)}
        k=[slots[g[(i+1)%n]-g[i]].pop() for i in range(n)]
        assert sorted(k)==list(range(n))
        # Move one unit from each tail to its head. All margins survive.
        # In the reference table both endpoints have mass 2.
        delta=[]
        for site in range(n-1):
            y=site%2
            def act(a,i):
                return int((y ^ (g[a] & (site<k[i])))!=y)
            delta.append(sum(act((i+1)%n,i)-act(i,i) for i in range(n)))
        assert delta==[-sum(w[:j]) for j in range(1,n)]
        groups[m].append((max(map(abs,delta)),sum(map(abs,delta))))
        total+=1
    for m,pairs in groups.items():
        pk,area=zip(*pairs)
        assert (min(pk),max(pk),min(area),max(area))==(1,m,m,m*(n-m))
        out.append([n,m,len(pairs),F(n,2*m),F(n,max(pk)),F(n,min(pk)),F(n,max(area)),F(n,min(area))])
with Path('data/ordering.csv').open('w',newline='') as f:
    c=csv.writer(f,lineterminator='\n')
    c.writerow('n m words binTV best_one worst_one best_sum worst_sum'.split())
    c.writerows(sorted(out))
print('balanced nonzero ring words length 3..10', total)
