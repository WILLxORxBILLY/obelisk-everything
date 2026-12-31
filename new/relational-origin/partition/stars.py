"""Count compatible polar laws and plus refinements with authenticated fresh pairs."""
from itertools import combinations,product
from collections import Counter
from model import Q,B,spans
from law import support

def all_four():
    V=list(range(16))
    pairs=list(combinations([1,2,4,8],2))
    forms=[]
    for bank in range(64):
        r=[sum(int(bool(x&a and x&b))*(bank>>i&1) for i,(a,b) in enumerate(pairs))%2 for x in V]
        if any(all(r[x]^r[y]==r[x^y] for y in V) for x in V[1:]):
            continue
        for u in V:
            q=[r[x]^((x&u).bit_count()%2) for x in V]
            if sum(q)==6:
                forms.append(tuple(q))
    assert len(set(forms))==len(forms)==280
    ids={f:i for i,f in enumerate(forms)}
    hits={(a,b):sum(1<<i for i,f in enumerate(forms) if not f[a] and not f[b] and f[a^b])
          for a,b in combinations(V[1:],2)}
    same=Counter()
    single=Counter()
    for f in forms:
        stars={}
        for z in V:
            if not f[z]:
                continue
            pairs=[(a,a^z) for a in V if a<a^z and not f[a] and not f[a^z]]
            assert len(pairs)==3
            choices=(1<<280)-1
            for p in pairs:
                choices &= hits[p]
            assert choices.bit_count()==4
            # All shears, as actual truth tables.
            alt=set()
            for t in V:
                if (z&t).bit_count()%2==0:
                    alt.add(tuple(f[x^z] if (t&x).bit_count()%2 else f[x] for x in V))
            assert choices==sum(1<<ids[g] for g in alt)
            stars[z]=choices
            for p,mask in hits.items():
                if mask>>ids[f]&1:
                    single[(f[p[0]^p[1]]^f[z]^f[z^p[0]^p[1]],(mask&choices).bit_count())]+=1
        for a,b in combinations(stars,2):
            assert (stars[a]&stars[b])==1<<ids[f]
            same[f[a]^f[b]^f[a^b]]+=1
    print('Rank four | all 280 tables with charts | 1680 stars leave four alternatives each')
    print('Two distinct stars, silent / hitting roots, each unique',same[0],same[1])
    print('One extra pair by (root hit, remaining choices)',sorted(single.items()))
    example=[(1,2),(5,6),(9,10)]
    for extra in ([],[(4,8)],[(4,9)],[(4,9),(5,8)]):
        h=(1<<280)-1
        for p in example+extra:
            h&=hits[p]
        print('Mark 3 plus',extra,'remaining',h.bit_count())

def general(r):
    X,Y,E=support(r)
    V=list(range(1<<r))
    z=3
    H={x for x in V if not B(z,x)}
    assert spans([x^E[z][0] for x in E[z]])==H
    # Quotient representatives in H mod <z> by erasing the low two bits.
    res={x:x^z if x&3 else x for x in H}
    assert len(set(res.values()))==1<<(r-2)
    assert all(spans(res[x] for x in E[w] if x in H)==set(res.values()) for w in Y if w!=z)
    # Unconstrained extension with two independent restrictions per fresh pair.
    extra=[(1<<i,2<<i) for i in range(2,r,2)]
    assert all(a in X and b in X and B(a,b) for a,b in extra)
    assert spans(res[x] for p in extra for x in p)==set(res.values())
    # All shears h on the quotient tested against every point and star member.
    alternatives=set()
    for v in range(0,1<<r,4):
        q=tuple(Q(x^z) if B(v,x) else Q(x) for x in V)
        assert sum(q)==len(Y) and q[z] and all(not q[x] for x in E[z])
        assert all(q[x]==(Q(x)^((1-B(z,x))&B(v,x))) for x in V)
        alternatives.add(q)
    assert len(alternatives)==1<<(r-2)
    print('Rank',r,'| unordered receipts',len(E[z])//2,'| choices',len(alternatives),
          '| attaining extra hits',len(extra),'| all distinct second roots checked',len(Y)-1)

if __name__=='__main__':
    all_four()
    for r in (2,4,6,8,10):
        general(r)
