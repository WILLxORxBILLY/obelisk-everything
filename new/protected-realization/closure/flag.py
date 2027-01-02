"""One shared persistent flag. Exhaust the schedules and propagate actual faults."""
from itertools import product,permutations
from collections import Counter
from pathlib import Path
import json,sys
order=((7,5,1,3),(6,2,7,3),(7,6,4,5))
opts=[list(permutations(i for i in range(1,8) if i&k)) for k in (1,2,4)]
def constraints(p,z):
    a,b,c,d=p
    r={(0,0),(a,0),(d,0),(c^d,0),(a,b),(c^d,b),(d,c),(c^d,c)}
    # Each bit indicates deviation from the separate single-site CSS decoder.
    return {(j,i):int(i==c^d)*2 for i,j in r} if z else {(i,j):int(i==c^d) for i,j in r}
def compatible(u,v):return all(u[k]==v[k] for k in u.keys()&v.keys())
def schedules(z):
    count=Counter()
    for P in product(*opts):
        u={}
        for p in P:
            r=constraints(p,z)
            if not compatible(u,r):break
            u.update(r)
        else:count[frozenset(u.items())]+=1
    return [(dict(k),n) for k,n in count.items()]
def census():
    X,Z=map(schedules,(False,True))
    valid=sum(n*m for a,n in X for b,m in Z if compatible(a,b))
    symmetric=sum(n for a,n in X if compatible(a,{(j,i):2*v for (i,j),v in a.items()}))
    assert len(X)==len(Z)==148 and sum(compatible(a,b) for a,n in X for b,m in Z)==788
    assert (valid,symmetric)==(68096,128)
    print('orders',valid,'of',24**6,'identical halves',symmetric,'of',24**3)
    # Control experiment with sorted rows.
    u={}
    for p in [row[0] for row in opts]:
        r=constraints(p,False)
        if not compatible(u,r):
            print('sorted-order collision',sorted(k for k in u.keys()&r.keys() if u[k]!=r[k]))
            break
        u.update(r)
    else:raise AssertionError
def site(i):return 1<<(i-1) if i else 0
def syndrome(x):
    v=0
    for i in range(1,8):
        if x&site(i):v^=i
    return v
def equiv(x):return syndrome(x)==0 and x.bit_count()%2==0
def faulty(z,p):
    # Meter m is |+>, flag f is |0>. Pauli bits X=1 Z=2.
    # Include idle/initial/read errors by all single-site insertions at boundaries.
    seq=[p[0],8,p[1],p[2],8,p[3]]
    def propagate(i,a,v,b):
        t=[0]*9
        t[0]=a
        t[v]^=b
        for w in seq[i:]:
            if z and w!=8: # CZ
                t[0]^=(t[w]&1)*2
                t[w]^=(t[0]&1)*2
            else: # CX
                t[0]^=t[w]&2
                t[w]^=t[0]&1
        x,r=(sum(site(j) for j in range(1,8) if t[j]&k) for k in (1,2))
        return t[8]&1,x,r
    for i in range(7):
        for v,b in product(range(9),range(1,4)):yield propagate(i,0,v,b)
        if i:
            for a,b in product(range(4),repeat=2):
                if a or b:yield propagate(i,a,seq[i-1],b)
def certify():
    table={}
    n=0
    for z,p in product((False,True),order):
        predicted=constraints(p,z)
        seen={}
        for f,x,r in faulty(z,p):
            n+=1
            i,j=syndrome(x),syndrome(r)
            d=int(not equiv(x^site(i)))+2*int(not equiv(r^site(j)))
            if not f:
                assert not d and (not i or not j or i==j)
            else:
                assert predicted[i,j]==d
                assert table.setdefault((i,j),d)==d
                seen[i,j]=d
        assert seen==predicted
    assert n==1674
    print('propagated',n,'cases, flagged syndromes',len(table),'deviations',sorted((i,j,v) for (i,j),v in table.items() if v))
    # Decoder corrects first by separate Hamming lookup; 127 denotes logical.
    for z,p in product((False,True),order):
        for f,x,r in faulty(z,p):
            i,j=syndrome(x),syndrome(r)
            d=table[i,j] if f else 0
            assert equiv(x^site(i)^(127*(d&1))) and equiv(r^site(j)^(127*(d>>1)))
    if len(sys.argv)>1:
        Path(sys.argv[1]).write_text(json.dumps([[i,j,v] for (i,j),v in sorted(table.items())])+'\n')
if __name__=='__main__':certify();census()
