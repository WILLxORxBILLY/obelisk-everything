"""Independent Pauli word multiplication for every selected Euler rewrite."""
from itertools import combinations
from collections import defaultdict,Counter
def p(x):return x.bit_count()&1
mons=[i for i in range(1024) if i.bit_count()<=3]
word=[sum(1<<j for j,v in enumerate(mons) if v&i==v)for i in range(1024)]
def cross(args):
    a,o=args
    # Explicit Pauli on five qubits. Start with Z^y. G = i^(1+parity) X^a Z^d.
    d=[0]*8
    for j,(h,k) in enumerate(combinations(range(5),2)):
        if o>>j&1:
            for i,x in enumerate(a):d[i]^=(x>>h&1)<<k
    subspace={0};free=[]
    for i,x in enumerate(a):
        if x in subspace:free.append(i)
        subspace|={x^j for j in subspace}
    assert len(free)==3
    group=defaultdict(list)
    for y in range(1,32):
        paths=[(0,y,0,0,0)]
        for i,(x,z) in enumerate(zip(a,d)):
            t=[]
            for h,k,v,b,c in paths:
                if p(x&k)^p(z&h):
                    t.append((h,k,v,b,c+(1<<i)))
                    t.append((h^x,k^z,(v+1+p(x&z)+2*p(z&h))%4,b+(1<<i),c))
                else:t.append((h,k,v,b,c))
            paths=t
        assert sum(9**b.bit_count()*16**c.bit_count()*25**(8-(b|c).bit_count())
                   for h,k,v,b,c in paths)==25**8
        for h,k,v,b,c in paths:group[y+32*h].append((v,b,c))
    ties=0
    for m in range(8):
        flip=sum(1<<i for j,i in enumerate(free)if m>>j&1)
        sets={}
        for x,ts in group.items():
            assert len({v%2 for v,b,c in ts})==1
            sets[x]=[(v//2^p(flip&b),b,c)for v,b,c in ts]
        def ratio(l,r):return tuple(sorted(((l[1]&~r[1],l[2]&~r[2]),(r[1]&~l[1],r[2]&~l[2]))))
        known=set()
        while True:
            rows={}
            def red(z):
                while z and z.bit_length() in rows:z^=rows[z.bit_length()]
                return z
            for x,t in sets.items():
                if len({v for v,b,c in t})==1:
                    w=red(word[x])
                    if w:rows[w.bit_length()]=w
            if not red(1):break
            found={ratio(*t)for x,t in sets.items()if len(t)==2 and red(word[x])==1}
            assert found-known,(a,o,m)
            known.update(found);ties+=1
            for t in sets.values():
                while True:
                    pair=next(((u,v)for u,v in combinations(t,2)if u[0]!=v[0] and ratio(u,v) in known),None)
                    if not pair:break
                    for node in pair:t.remove(node)
    return ties
def check(table):
    from multiprocessing import Pool
    samples=sorted({(tuple(a),o)for x,o,t,a in table})
    with Pool(4) as pool:
        print('independent Euler products',len(samples),'x 8 phases',Counter(pool.map(cross,samples)),flush=True)
