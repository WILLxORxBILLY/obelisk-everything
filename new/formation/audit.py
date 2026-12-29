"""Independent finite checks over generator tables and actual ordered prefixes."""
from itertools import product,combinations
from collections import Counter
import json

def require(value):
    if not value:raise AssertionError('audit mismatch')

def masks():
    # Symmetric four-generator tables with silent diagonal and some positive pair.
    V=range(16)
    c=Counter()
    for code in range(1,64):
        D=[0]*4
        for k,(i,j) in enumerate(combinations(range(4),2)):
            if (code>>k)&1:
                D[i]|=1<<j
                D[j]|=1<<i
        rows=[0]
        for y in D: rows.extend([x^y for x in rows])
        B=[[((rows[x]&y).bit_count()&1) for y in V] for x in V]
        T=[[y^x if e else y for y,e in enumerate(row)] for x,row in enumerate(B)]
        c['tables']+=1
        for u,v in product(V,repeat=2):
            p=u^v
            d=B[u][v]
            require(B[p][u]==B[p][v]==d)
            g=p if d else 0
            require(B[g][u]==B[g][v]==d)
            c['pairs']+=1
            if d:
                c['positive']+=1
                require(T[p][u]==v and T[p][v]==u)
            for a in V:
                seen=B[p][T[a][u]]^B[p][T[a][v]]
                require(seen==B[a][p]==B[a][u]^B[a][v])
                c['triples']+=1
                if seen:c['separating']+=1
    return dict(c)

def histories():
    # Atom names 1 and 2. An ordered pair is also the syntax of its new item.
    levels=Counter()
    extremes={}
    subset_counts=Counter()
    def visit(items,h):
        n=len(h)
        levels[n]+=1
        old=set(h)
        ready={(x,y) for x,y in product(items,repeat=2) if items[x]!=items[y]}
        if old:
            m=len(old)
            children={(p,z) for p in old for z in p}
            pending=children-old
            require(len(children)==2*m and pending<=ready and len(pending)>=m+1)
            require(any(all((p,z) in pending for z in p) for p in old))
            require({items[p]^items[z] for p,z in pending}<=set(items.values()))
            require(all(items[p]^items[z]==items[p[int(z==p[0])]] for p,z in pending))
            bounds=extremes.setdefault(m,[2*m,0])
            bounds[0]=min(bounds[0],len(pending))
            bounds[1]=max(bounds[1],len(pending))
            if n<=3:
                signatures=set()
                for k in range(len(pending)+1):
                    for sample in combinations(sorted(pending,key=repr),k):
                        x=items.copy()
                        for p,z in sample:x[(p,z)]=x[p]^x[z]
                        require(set(items.values())==set(x.values()))
                        exact=frozenset((a,b) for a,b in product(x,repeat=2) if x[a]!=x[b])
                        signatures.add(exact)
                require(len(signatures)==2**len(pending))
                subset_counts[n]+=len(signatures)
        if n==5:return
        for a,b in ready:
            values=items.copy()
            values[(a,b)]=items[a]^items[b]
            visit(values,h+[(a,b)])
    visit({1:1,2:2},[])
    return dict(histories=sum(levels.values()),by_events=dict(levels),
        min_max_pending_by_distinct_acts=extremes,subset_tests_by_prefix_length=dict(subset_counts))

print(json.dumps(dict(algebra=masks(),retained=histories()),indent=2))
