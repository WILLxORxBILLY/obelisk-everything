"""Direct action on the original readers. Actors are fixed in historical coordinates."""
from world import *
from itertools import product
def count(menu,d):
    hist=Counter()
    for w in product(menu,repeat=d):
        f=start;s=allS
        for x in f:s&=~hits[x]
        for a in w:
            f=[T(a,x) for x in f]
            for x in f:s&=~hits[x]
        hist[s.bit_count()]+=1
    return sorted(hist.items())
print('blocks',[[x for x in start if x==v or B(v,x)] for v in start[:2]])
print('through three',count(E,3))
print('through four',count(E,4))
