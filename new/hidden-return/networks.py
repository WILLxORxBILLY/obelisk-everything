"""Compare a linear oracle on tables with a combinatorial oracle on the expanded graph."""
from collections import defaultdict, Counter
from itertools import product, combinations
from fractions import Fraction as F
from experiment import save


def rank(rows):
    # Fraction-free elimination over Q
    base={}
    for r in rows:
        for i in range(len(r)):
            v=r[i]
            if v:
                if i not in base:
                    base[i]=r
                    break
                r=[x*base[i][i]-y*v for x,y in zip(r,base[i])]
    return len(base)


def system(E, g):
    fns=[lambda a,k,i=i: a==i for i in range(3)]+[lambda a,k,i=i:k==i for i in range(3)]
    # Raw site probes, not pre-differenced bins. Tail at 0 follows from row totals.
    fns += [lambda a,k,i=i: g[a] and k>i for i in range(2)]
    return [[int(f(a,k)) for a,k in E] for f in fns]


def expanded(E,g):
    # 0..2 are pasts. 3..8 are (stop, gate). 9..11 are stop totals.
    adj=defaultdict(set)
    for a,k in E:
        b=3+2*k+g[a]
        for i,j in [(a,b),(b,9+k)]:
            adj[i].add(j)
            adj[j].add(i)
    seen=set()
    def trace(i,vs):
        for j in adj[i]:
            if j==vs[0] and len(vs)>2 and vs[1]<i:
                # Each past touched accounts for two table edges, each stop hub two meter edges.
                numer=sum(v<3 for v in vs)
                denom=sum(v>=9 for v in vs)
                yield F(numer,denom) if denom else 'inf'
            if j>vs[0] and j not in vs:
                yield from trace(j,vs+[j])
    parts=0
    for i in adj:
        if i<9 and i not in seen:
            parts+=1
            # monochromatic subgraph only
            stack=[i]
            while stack:
                j=stack.pop()
                if j not in seen:
                    seen.add(j)
                    stack.extend(x for x in adj[j] if x<9)
    null=len(E)-sum(i<9 for i in adj)+parts
    ratios=[r for i in adj for r in trace(i,[i])]
    return null,'inf' if 'inf' in ratios else max(ratios,default=0)


def controls():
    # Independent sharpness test. Choose the four free entries of a 3x3
    # integer zero-margin perturbation, then impose |delta| <= 1.
    universe=list(product(range(3),repeat=2))
    flows=[]
    for a,b,c,d in product((-1,0,1),repeat=4):
        f=[a,b,-a-b,c,d,-c-d,-a-c,-b-d,a+b+c+d]
        if max(map(abs,f))==1:
            flows.append({x:y for x,y in zip(universe,f) if y})
    stats=Counter()
    sample=[]
    for mask in range(1,512):
        E=[x for j,x in enumerate(universe) if mask>>j&1]
        possible=[f for f in flows if set(f)<=set(E)]
        for g in product(range(2),repeat=3):
            null,ratio=expanded(E,g)
            assert null==len(E)-rank(system(E,g)),(E,g,null,system(E,g))
            worst=0
            for f in possible:
                # Construct positive input tables 2 and 2+f. Independent direct bin error.
                den=sum(abs(sum(g[i]*f.get((i,j),0) for i in range(3))) for j in range(3))
                if den==0:
                    worst='inf'
                    break
                worst=max(worst,F(len(f),2*den))
            assert worst==ratio,(E,g,worst,ratio)
            stats[str(ratio)]+=1
            sample.append(dict(support=mask,gate=''.join(map(str,g)),nullity=null,amplification=ratio))
    print("binary joint readouts on 3 x 3 supports",sum(stats.values()),dict(stats))
    save("networks",sample)
    cube=list(product(range(2),repeat=4))
    for triple in combinations(cube,3):
        assert rank([[1,*x] for x in triple])==3
    rectangles=0
    for quad in combinations(cube,4):
        dependent=rank([[1,*x] for x in quad])<4
        ab=[tuple(x+y for x,y in zip(u,v)) for u,v in combinations(quad,2)]
        assert dependent==(len(set(ab))<6)
        rectangles+=dependent
    print("4-bit cube, 560 triples, 1820 quadruples, dependent quadruples",rectangles)
    # Four pasts with all four two-bit codes, two stops. Each separate bit query
    # sees a balanced perturbation. Reading both as a tuple detects it.
    delta=(1,-1,-1,1)
    assert sum(delta)==0
    for bit in (1,2):
        assert sum(delta[i] for i in range(4) if i&bit)==0
    assert delta[3]!=0
    # K2,2 with doubled edges: a parallel pair detects every same-color collision.
    # Odd / even rings, and direct-separation vs single cut pair.
    rows=[]
    for n in range(3,17):
        for label,cuts in [('one vertex',2),('alternating',n-n%2),('constant',0)]:
            rows.append(dict(n=n,policy=label,cuts=cuts,amplification=F(n,cuts) if cuts else 'inf'))
    save('rings',rows)
    print('two separate gates can miss a checkerboard on 4 x 2')


if __name__=='__main__':
    controls()
