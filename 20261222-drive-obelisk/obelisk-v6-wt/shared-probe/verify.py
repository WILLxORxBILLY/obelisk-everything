"""Independent finite checks. Needs only the Python standard library."""
from collections import Counter
from itertools import product, combinations, combinations_with_replacement

G=range(4)
pairs=tuple(product(G,repeat=2))
settings=[(x,y) for x,y in pairs if x!=y]
def bit(x,p):
    return int(x!=0 and p!=0 and x!=p)
def read(x,y,p,q):
    return bit(x,p)^bit(y,q)
def hist(rows,x,y):
    return Counter((bit(x,p),bit(y,q)) for p,q in rows)
def score(data,t,n):
    return sum(n-k if read(x,y,t,t) else k for (x,y),k in zip(settings,data))
def check():
    for d in G:
        for x,y in settings:
            assert hist([(p,p^d) for p in G],x,y)==hist([(p,p) for p in G],x,y)
    for k in (1,2,3):
        w=[[(p,q) for p,q in pairs if read(k,k,p,q)==i] for i in (0,1)]
        assert [len(a) for a in w]==[8,8]
        assert [sum(p==q for p,q in a) for a in w]==[4,0]
        assert [(x,y) for x,y in pairs if hist(w[0],x,y)!=hist(w[1],x,y)]==[(k,k)]
    print('3 omitted-diagonal controls and 4 full shifts passed.')
    for y,p,q in product(G,repeat=3):
        r=q if p!=q else q^(y or 1)
        assert p!=r and bit(y,q)==bit(y,r)
    print('64 right-side replacements passed.')
    by_pair={(p,q):tuple(read(x,y,p,q) for x,y in settings) for p,q in pairs}
    count=0
    for n in range(1,7):
        minima={}
        for w in combinations_with_replacement(pairs,n):
            count+=1
            m=sum(p==q for p,q in w)
            data=tuple(map(sum,zip(*(by_pair[pq] for pq in w))))
            minima[data]=min(m,minima.get(data,n+1))
            assert 6*n-6*m<=sum(data)<=6*n+2*m
            for d in (1,2,3):
                h=sum(c for c,(x,y) in zip(data,settings) if x^y==d)
                assert abs(h-2*n)<=2*m
        for data,m in minima.items():
            assert 2*m==max(score(data,t,n) for t in G)-6*n
        print('N =',n,' distinct data patterns =',len(minima),' sharp minima all verified')
    print(count,'multisets tested directly.')
    flat=0
    for mask in range(1<<12):
        sample=[e for j,e in enumerate(settings) if mask>>j&1]
        rates={sum(read(x,y,p,q) for x,y in sample) for p,q in settings}
        balanced=len(rates)==1
        classified=all(len({(x,x^d) in sample for x in G})==1 for d in (1,2,3))
        assert balanced==classified
        if balanced:
            flat+=1
            assert 2*next(iter(rates))==len(sample)
    print('4096 subsets of settings tested.',flat,'give a constant unequal-probe score including the empty subset.')
    cases=0
    for n in (2,3,4):
        letters=range(n)
        nonloops=list(combinations(letters,2))
        nets=[e for e in combinations(G,2) if e!=(0,3)]
        for word in range(1,1<<len(nonloops)):
            d={(x,y):0 for x,y in product(letters,repeat=2)}
            for j,(x,y) in enumerate(nonloops):
                d[x,y]=d[y,x]=word>>j&1
            binary=all(d[x,y]==d[x,0]^d[0,y] for x,y in d)
            for mask in range(1<<len(nets)):
                edges=[e for j,e in enumerate(nets) if mask>>j&1]
                seen={0}
                for _ in G:
                    for x,y in edges:
                        if x in seen or y in seen: seen.update([x,y])
                obs={}
                consistent=True
                for f in product(letters,repeat=4):
                    data=tuple(d[f[x],f[y]] for x,y in edges)
                    out=d[f[0],f[3]]
                    if obs.setdefault(data,out)!=out:
                        consistent=False
                        break
                assert consistent==(3 in seen and binary)
                cases+=1
    print(cases,'indirect recovery problems on four positions passed.')
    print('All controls passed.')
if __name__=='__main__': check()
