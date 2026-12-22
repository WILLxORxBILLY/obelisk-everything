"""Actual witness comparisons. The least significant two bits encode phase."""
from itertools import product, combinations, permutations
from collections import Counter
from observe import inspect, obstruction

def turn(a,i=0):
    r=a[i]
    return a[:i]+((r&4)|((r+1)%4),)+a[i+1:]

def B(t,p):
    return ((t^p)>>1&1) ^ ((t>>2)&p&1) ^ ((p>>2)&t&1)

def signed(a,b):
    return sum(B(x,y) for x,y in zip(a,b))%2

def code(a):
    return sum((x>>2)<<i for i,x in enumerate(a)), sum(a)%4

def compare(a,b):
    x,p=a
    z,q=b
    return ((p^q)>>1) ^ (bool(x)&q&1) ^ (bool(z)&p&1) ^ int(bool(x&~z) and bool(z&~x))

def shared(a,b):
    return compare(code(a),code(b))

def audit(n):
    states=list(product(range(8),repeat=n))
    for F in signed,shared:
        rows={a:bytes(F(a,b) for b in states) for a in states}
        assert len(set(rows.values())) == (2*4**n if F is signed else 4*2**n)
        for a in states:
            for i in range(n):
                j=turn(turn(a,i),i)
                assert all(u^v for u,v in zip(rows[a], rows[j]))
                assert (rows[turn(a,i)]==rows[turn(a)])==(i==0 or F is shared)
            for k,b in enumerate(states):
                assert rows[a][k]==F(b,a)==F(a+(0,),b+(0,))==F(a[::-1],b[::-1])
                assert a!=b or rows[a][k]==0
                if F is shared:
                    assert (rows[a]==rows[b])==(code(a)==code(b))
        print(n,F.__name__,len(set(rows.values())),'profiles')
    if n==2:
        for F in signed,shared:
            wrong=sum(F(a,turn(a,i))!=B(a[i],turn(a,i)[i]) for a in states for i in range(2))
            assert wrong == (64 if F is shared else 0)
            print(F.__name__,wrong,'of 128 directed local turn readings changed')
        for b in states:
            for F in (signed,shared):
                question=lambda x,y:F((x,y),b)
                assert (obstruction(range(8),question) is None)==(F is signed)
        for a in states:
            assert sum(signed(turn(a),b)!=signed(turn(a,1),b) for b in states)==32
            for b in states:
                for F in signed,shared:
                    t=turn(a)
                    u=turn(a,1)
                    # One fixed question before and after the same update.
                    first=F(t,b)^F(u,b)
                    after=F(turn(t),b)^F(turn(u),b)
                    step=lambda x:turn((x,))[0]
                    trial=inspect(lambda x,y:F((x,y),b),*a,step,step)
                    assert trial.distinguishes==(first,after)
                    assert trial.detects_sign and trial.mixed==(F is shared)
                    assert (first,after)==(0,0) if F is shared else first^after==1
        print('4096 state/probe trials per rule, two settings each')

def classify():
    counts=Counter()
    for mask in range(16):
        def F(p,q):
            return (p//2)^(q//2)^(mask>>((p%2)+2*(q%2))&1)
        flat=all(F(p,q)^F(p,0)^F(0,q)^F(0,0)==0 for p,q in product(range(4),repeat=2))
        same=all(F((p+1)%4,q)==F(p,(q+1)%4) for p,q in product(range(4),repeat=2))
        opp=all(F((p+1)%4,q)==F(p,(q-1)%4) for p,q in product(range(4),repeat=2))
        assert flat+same+opp==1
        counts['flat' if flat else 'sum' if same else 'difference']+=1
    assert counts==dict(flat=8,sum=4,difference=4)
    print('All sign-complementing questions on one orbit pair:',dict(counts))

# A sign-reversing comparison is determined by edges between representatives
# with high sign zero. Use vertices (data mask, total phase parity).
def rank(rows):
    pivots={}
    for r in rows:
        while r:
            if r.bit_length() not in pivots:
                pivots[r.bit_length()]=r
                break
            r^=pivots[r.bit_length()]
    return len(pivots)

def tables():
    V=list(product(range(4),range(2)))
    def swap(t):
        x,p=t
        return ((x%2)*2+x//2,p)
    def edge(a,b):
        return min(tuple(sorted((a,b))),tuple(sorted((swap(a),swap(b)))))
    E=sorted({edge(a,b) for a,b in combinations(V,2)})
    fixed={edge(a,b):B(4*a[0]+a[1],4*b[0]+b[1]) for a,b in combinations(V[:4],2)}
    free=[e for e in E if e not in fixed]
    assert (len(E),len(fixed),len(free))==(18,6,12)
    counts=Counter()
    ranks=Counter()
    for bits in product(range(2),repeat=len(free)):
        v={**fixed,**dict(zip(free,bits))}
        rows=[sum(v.get(edge(a,b),0)<<j for j,b in enumerate(V)) for a in V]
        size=len(set(rows+[r^255 for r in rows]))
        counts[size]+=1
        if size==16:
            # Sign rows differ by all ones. On the second half of each
            # row the answers are the complement of the first half.
            ranks[rank([r|((255^r)<<8) for r in rows]+[65535])]+=1
    assert counts[16]==1808
    print('Complete 16-profile tables by alternating rank:',dict(sorted(ranks.items())))
    assert ranks=={6:144,8:1664}
    assert counts[16]>0 and sum(counts.values())==4096
    print('Shared comparison tables by number of distinct signed profiles:',dict(sorted(counts.items())))

def original():
    from input.directions import Otherness
    M=Otherness((14,13,11,7))
    F=tuple(t for t in range(16) if M.B(15,t))
    P=[{t:sum(1<<p[i] for i in range(4) if (t>>i)&1) for t in F}
       for p in permutations(range(4))]
    for g in P:
        assert all(M.B(g[x],g[y])==M.B(x,y) for x,y in product(F,repeat=2))
    for x in F:
        fixed=[g for g in P if g[x]==x]
        assert {z for z in F if all(g[z]==z for g in fixed)}=={x,x^15}
    roots=[f for f in (dict(zip(F,p)) for p in permutations(F))
           if all(f[f[x]]==x^15 for x in F)]
    for f in roots:
        for x in F:
            assert any(g[x]==x and g[f[x]]!=f[x] for g in P)
    assert len(roots)==12
    print('24 original permutations, 12 arbitrary roots, 96 root/input checks')
    # Independent test on literal one-bit coordinate model. Count which
    # comparison-preserving permutations respect equality on one side.
    isos=[p for p in permutations(range(8))
          if all(B(p[x],p[y])==B(x,y) for x,y in product(range(8),repeat=2))]
    def respects(p,key):
        seen={}
        for x,y in product(range(8),repeat=2):
            v=key(p[x],y)
            if seen.setdefault(key(x,y),v)!=v:
                return False
        return True
    sizes=[sum(respects(g,key) for g in isos)
        for key in (lambda x,y:(x&5,y&5,(x^y)&2),lambda x,y:code((x,y)))]
    assert len(isos)==48 and sizes==[48,4]
    print(len(isos),'local comparison symmetries. Respecting one-sided renaming (signed, shared):',sizes)

def closure():
    states=list(product(range(8),repeat=2))
    for F in signed,shared:
        rows=set(sum(F(a,b)<<i for i,b in enumerate(states)) for a in states)
        sums={a^b^c for a,b,c in product(rows,repeat=3)}
        assert (len(rows),len(sums),rank(rows))==((32,32,6) if F is signed else (16,32,6))
        print(F.__name__,'rows',len(rows),'after triple XOR',len(sums),'rank',rank(rows))

if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Use assertions')
    for n in (1,2,3):
        audit(n)
    original()
    closure()
    classify()
    tables()
    print('PASS')
