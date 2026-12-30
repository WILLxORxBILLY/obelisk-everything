"""Compare free receipts with strict, involutive exterior action on the packet subalphabet."""
from collections import defaultdict
from itertools import product
from math import ceil,log2
for n in range(2,15,2):
    C=defaultdict(list);l=n//2
    for u in product(range(2),repeat=n):
        if not 0<sum(u)<n:continue
        reduced=[];j=0
        for v in u:
            if reduced and reduced[-1]==v:reduced.pop()
            else:reduced.append(v)
            j=v-j
        assert tuple(reduced)==((0,1) if j>0 else (1,0))*abs(j)
        assert j%2==sum(u)%2
        C[j%2].append(j)
    for d in [0,1]:
        assert len(C[d])==2**(n-1)-2*(1-d)
        if not C[d]:continue
        assert set(C[d])=={j for j in range(-l,l+1)if j%2==d}
        assert len(set(C[d]))==l+int(l%2==d)
        print(n,'AB' if d else 'I',len(C[d]),'histories',len(set(C[d])),'strict classes','max multiplicity',max(C[d].count(j)for j in set(C[d])))
print('PASS')
