"""Check grade-pair splits using prefix permutations, without enumerating the signed group."""
import sys
from math import comb
from collections import Counter
import json
from pathlib import Path
assert __debug__
data=[]
for p in range(2,9):
    N=2*p;L=1<<N;allmask=L-1
    H=sum(1<<i for i in range(1,N-1,2))
    grades=[s for s in range(L)if s.bit_count()==p]
    cuts=[i for i in range(L)if i.bit_count()==p-1]
    # Swapping star and each actor, in turn, changes odd occupation only for odd actors.
    hard=[s for s in grades if all((s>>i&1)==(s>>(N-1))for i in range(1,N-1,2))]
    assert hard==[sum(1<<i for i in range(0,N-1,2)),H|(1<<(N-1))]
    def hit(s,i):return (s>>i&1)^(s>>(N-1))
    assert all(hit(s,0)==1 and hit(s^1^(1<<(N-1)),1)==1 for s in hard)
    if p%2:
        # Make three other images of H. Their joint XOR with H is the full set.
        a=H^(1<<1);v=[i for i in range(N)if not(H>>i&1)]
        tr=[a|(1<<v[0]),a|(1<<v[1]),sum(1<<i for i in v[2:])]
        assert all(t in cuts for t in tr)
        assert H^tr[0]^tr[1]^tr[2]==allmask
        assert all(any(((H^t)&s).bit_count()%2 for t in tr)for s in grades)
        # Every two-prefix obstruction checked by category sizes.
        budget=0
        for n0 in range(N+1):
            for n1 in range(N+1-n0):
                for n2 in range(N+1-n0-n1):
                    n3=N-n0-n1-n2
                    C=[n0,n1,n2,n3]
                    if any(w%2 or w>N-2 for w in (n1+n3,n2+n3,n1+n2)):continue
                    takes=[1,0,0,0] if n0>0 else [0,1,1,1]
                    assert all(u>=v for u,v in zip(C,takes))
                    assert 2*sum((u-v)//2 for u,v in zip(C,takes))>=p-sum(takes)
                    budget+=1
        counts=Counter(((s^((1<<p)-1))&H).bit_count()%2 for s in grades)
        k=(p-1)//2
        assert counts[0]-counts[1]==2*comb(p-1,k)
        print('N, p, complement signs, extra odd-coordinate images, possible category checks',N,p,dict(counts),tr,budget)
        data.append(dict(N=N,p=p,orientations=counts,prefixImages=tr,categoryTests=budget))
    else:print('N, p, remaining grade pair after all one-step prefixes',N,p,hard)
txt=json.dumps(data,separators=(',',':'))+'\n'
if sys.argv[1:]==['--build']:Path('prefix.json').write_text(txt)
assert txt==Path('prefix.json').read_text()
