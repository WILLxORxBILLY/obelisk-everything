"""Analyze visible coefficient tags. No receipt order or parent pointers in the decoder."""
from itertools import combinations
from collections import Counter
from functools import lru_cache

def parity(x):
    return x.bit_count()&1

@lru_cache(None)
def chart(n):
    pairs=list(combinations(range(n),2))
    L=1<<n
    moment=[sum(1<<k for k,(i,j) in enumerate(pairs) if x>>i&x>>j&1) for x in range(L)]
    rows=[[moment[x^y]^moment[x]^moment[y] for y in range(L)] for x in range(L)]
    return pairs,moment,rows

def reduce_rows(rows):
    pivots={}
    for a,b in rows:
        for k in sorted(pivots,reverse=True):
            if a>>k&1:
                x,y=pivots[k]
                a^=x
                b^=y
        if not a:
            if b:
                raise ValueError('inconsistent')
            continue
        i=a.bit_length()-1
        for k,(x,y) in list(pivots.items()):
            if x>>i&1:
                pivots[k]=(x^a,y^b)
        pivots[i]=a,b
    return tuple(pivots[k] for k in sorted(pivots))

def reachable(n,H):
    # Static closure inside the offered bank, without knowing B.
    done={1<<i for i in range(n)}
    if not done<=H:
        return False
    while True:
        new={x^y for x,y in combinations(done,2)} & (H-done)
        if not new:
            return done==H
        done.update(new)

def decode(n,H):
    if not reachable(n,H):
        raise ValueError('not internally generable')
    _,M,_=chart(n)
    return reduce_rows((M[x],1^parity(x)) for x in H)

def single(n,table):
    # Existence construction. Choosing the operands uses the true pair relation.
    # Only H and its local summaries will be used for decoding.
    pairs,M,W=chart(n)
    def hit(x,y):
        return parity(W[x][y]&table)
    bank=[1<<i for i in range(n)]
    tagged={s:0 for s in bank}
    calls=[]
    rem=bank[:]
    components=[]
    roots=[]
    while rem:
        z=rem.pop(0)
        starts=[z]
        old=[z]
        while True:
            x=next((v for v in rem if any(hit(v,u) for u in starts)),0)
            if not x:
                break
            rem.remove(x)
            current=x
            span={0}
            new=[]
            for j in range(len(starts)):
                if j<=1 and hit(z,current) and z not in span:
                    u=z
                elif j==0:
                    u=next(v for v in old if hit(current,v) and hit(z,v))
                else:
                    u=next(v for v in old if v not in span and hit(current,v))
                assert hit(current,u) and u not in span
                span|={v^u for v in span}
                y=current^u
                assert y not in tagged
                # A bitset of reached monomials is an independent ancestry audit,
                # never input to the decoder.
                tagged[y]=tagged[current]|tagged[u]|(1<<len(calls))
                calls.append((current,u,y))
                new.append(y)
                current=y
            old.append(x)
            old.extend(new)
            starts.append(x)
            z=current
        roots.append(z)
        components.append(starts)
    d=sum(len(C)*(len(C)-1)//2 for C in components)
    assert len(calls)==d and sum(tagged[z] for z in roots)==(1<<d)-1
    if len(roots)==1:
        assert tagged[roots[0]]==(1<<d)-1
    H=set(tagged)
    R=reduce_rows((M[v],1^parity(v)) for v in H)
    assert len(R)==d and all(a.bit_count()==1 and parity(a&table)==b for a,b in R)
    return H,calls,roots

def blind(n):
    # Independent enumeration of all success-only banks for every nonzero table.
    pairs,M,W=chart(n)
    worlds={}
    start=frozenset(1<<i for i in range(n))
    for b in range(1,1<<len(pairs)):
        stack=[start]
        seen={start}
        for h in stack:
            worlds.setdefault(h,set()).add(b)
            for x,y in combinations(h,2):
                if x^y not in h and parity(W[x][y]&b):
                    g=h|{x^y}
                    if g not in seen:
                        seen.add(g)
                        stack.append(g)
    answers=set()
    for h,actual in worlds.items():
        r=decode(n,h)
        candidates={b for b in range(1,1<<len(pairs)) if all(parity(a&b)==v for a,v in r)}
        assert candidates==actual
        answers.add(frozenset(actual))
        if h!=start:
            assert len(candidates)==2**(len(pairs)-len(r))
    print(n,'starts, complete success-only bank fibres',len(worlds),'world-bank pairs',sum(map(len,worlds.values())),'distinct answer sets',len(answers))

def run():
    for n in range(2,5):
        blind(n)
    for n in range(2,7):
        p,M,W=chart(n)
        sizes=Counter()
        for b in range(1,1<<len(p)):
            H,calls,roots=single(n,b)
            assert reachable(n,H)
            sizes[len(roots)]+=1
        print(n,'starts. All nonempty graphs by component count',sorted(sizes.items()))
    for b in (3,5,6,7):
        H,calls,roots=single(3,b)
        print('3 starts, table',b,'selected events',calls,'blind solution',decode(3,H))
    # Erasing an intermediate tag can break internal generability.
    assert not reachable(3,{1,2,4,7})
    assert decode(3,{1,2,4,3,7})==((1,1),(6,1))
if __name__=='__main__':
    run()
