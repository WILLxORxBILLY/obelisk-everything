"""Independent exhaustive checks. Integer masks, exact counts, no external packages."""
from collections import Counter
from itertools import combinations, product
from functools import reduce
from operator import xor

def dot(x,y):
    return (x&y).bit_count()%2

def row_table(n,edges):
    return [reduce(xor, ((x>>i&1)<<j ^ (x>>j&1)<<i for i,j in edges),0)
            for x in range(1<<n)]

def group(n,row,menu):
    start=tuple(1<<i for i in range(n))
    actions=[tuple(x^a if dot(row[x],a) else x for x in range(1<<n)) for a in menu]
    q=[start]
    seen={start}
    for state in q:
        for t in actions:
            new=tuple(t[x] for x in state)
            if new not in seen:
                seen.add(new)
                q.append(new)
    return q

def check(n,edges):
    rows=row_table(n,edges)
    seeds=[1<<i for i in range(n)]
    seen={1}
    for _ in seeds:
        seen.update([i for i in seeds if any(i&rows[j] for j in seen)])
    if len(seen)!=n:
        return
    # Close by testing every pair, separately from the word enumeration.
    closure=set(seeds)
    while True:
        more={a^b for a,b in combinations(closure,2) if dot(rows[a],b)}-closure
        if not more:
            break
        closure |= more
    H=[h for h,r in enumerate(rows) if not r and {x^h for x in closure}==closure]
    words=group(n,rows,seeds)
    lifts=Counter(tuple(rows[x] for x in w) for w in words)
    assert set(lifts.values())=={len(H)**(len(set(rows)).bit_length()-1)}
    # Build all predicted pulse sums independently and match full basis images.
    wanted={tuple(seeds)}
    for i in seeds:
        for h in H:
            wanted |= {tuple(v^h if rows[x]&i else v for x,v in zip(seeds,w)) for w in wanted}
    actual={w for w in words if all(rows[x]==rows[y] for x,y in zip(w,seeds))}
    assert actual==wanted
    return (len(set(rows)),len(H),len(actual),len(words))

def census():
    for n in range(2,6):
        edges=list(combinations(range(n),2))
        totals=Counter()
        for mask in range(1<<len(edges)):
            item=check(n,[e for i,e in enumerate(edges) if mask>>i&1])
            if item:
                totals[item]+=1
        print(n,sum(totals.values()),'connected | (#profiles,#H,#kernel,#group): tables',sorted(totals.items()))
    # Restricted menu on the original ambient star. No D firing is possible.
    row=row_table(4,[(0,1),(1,2),(1,3)])
    for menu,expect in [([1,2],1),([1,2,4],4),([1,2,4,8],16)]:
        words=group(4,row,menu)
        count=sum(all(row[x]==row[1<<i] for i,x in enumerate(w)) for w in words)
        assert count==expect
        print('star menu',menu,'kernel',count)
    # Two disjoint planes with twins. A single global translation stabilizer misses both.
    row=row_table(6,[(0,1),(1,2),(3,4),(4,5)])
    words=group(6,row,[1<<i for i in range(6)])
    count=sum(all(row[x]==row[1<<i] for i,x in enumerate(w)) for w in words)
    assert count==16
    print('disconnected twin planes kernel',count)
    # 8-site adjacent swaps, target = 01010101. A closed profile need not be
    # a fixed lift. Disjoint swaps send it to its complement, changing the mark.
    x=0x55
    for a in (3,12,48,192):
        assert dot(x,a)
        x ^= a
    assert x==0xaa
    print('8-site complementary return',hex(x))
    for t,k in [(2,2),(2,3),(3,3),(3,4)]:
        tests={sum((u if v>>i&1 else 0)<<(t*i) for i in range(k))
               for u in range(1,1<<t) for v in range(1,1<<k)}
        full=sum(1<<(i*t+i) for i in range(min(t,k)))
        chars={0}
        dims=[1]
        for j in range(min(t,k)):
            assert full not in chars
            chars |= {a^b for a in tests for b in chars}
            dims.append(len(chars))
        assert len(chars)==1<<(t*k)
        print(t,k,'cumulative character dimensions',dims)
        if (t,k)==(2,2):
            for bias in (0,1):
                # Integer weights 2 or (3,1). Total mass 32 in either case.
                weights=[2+bias*(-1)**dot(x,full) for x in range(16)]
                def mean(a):
                    return sum(w*(-1)**dot(x,a) for x,w in enumerate(weights))
                assert all(mean(a)==0 for a in tests)
                assert mean(full)==16*bias
                print('9 balanced tests, diagonal XOR signed mean',mean(full),'/ 32')
if __name__=='__main__':
    census()
