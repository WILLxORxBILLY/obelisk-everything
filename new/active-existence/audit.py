"""Independent finite audits. Python 3.12, no external packages."""
from itertools import combinations,product
from collections import Counter
import json

def test(b,message):
    if not b: raise AssertionError(message)

def all_tables():
    sizes=Counter()
    counts=Counter()
    V=range(16)
    for code in range(1,64):
        D=[0]*4
        for b,(i,j) in enumerate(combinations(range(4),2)):
            if (code>>b)&1:
                D[i]|=1<<j
                D[j]|=1<<i
        row=[0]
        for a in D:row.extend([x^a for x in row])
        B=[[((row[x]&y).bit_count()&1) for y in V] for x in V]
        T=[[x^a if B[a][x] else x for x in V] for a in V]
        rank=len(set(row)).bit_length()-1
        sizes[rank]+=1
        active=[x for x in V if row[x]]
        for p in V:
            pairs={(x,y) for x,y in product(V,repeat=2) if B[x][y] and x^y==p}
            test(pairs=={(x,T[p][x]) for x in V if B[p][x]},'parent theorem')
            test(bool(pairs)==bool(row[p]),'activity')
            if pairs:
                test(len({(row[x],row[y]) for x,y in pairs})==2**(rank-1),'ordered count')
                test(len({frozenset((row[x],row[y])) for x,y in pairs})==2**(rank-2),'unordered count')
            counts['profile_masks']+=1
        for r in active:
            one={T[a][r] for a in V if B[a][r]}
            two={T[a][y] for y in one for a in V if B[a][y]}
            test(two==set(active),'two-step preparation')
            test(one=={x for x in V if B[r][x]},'positive one-step')
            # A single view and every turn. Compare induced equivalence to rows.
            groups=[B[r][x] for x in V]
            for _ in range(2):
                keys=[(groups[x],tuple(groups[T[a][x]] for a in V)) for x in V]
                ids={}
                groups=[ids.setdefault(k,len(ids)) for k in keys]
            test(all((groups[x]==groups[y])==(row[x]==row[y]) for x,y in product(V,repeat=2)),'F22')
            counts['active_starts']+=1
            reach={r}
            for n in range(10):
                test((r in reach)==(n!=1),'returns')
                counts['return_tests']+=1
                reach={T[a][x] for x in reach for a in V if B[a][x]}
    return dict(tables_by_rank=dict(sizes),**counts)

def bank():
    # Tuples are exact ordered constructions. The two atomic names are 1 and 2.
    levels=Counter()
    classes={}
    coarse={}
    types=Counter()
    def visit(values,h):
        seen=frozenset(h)
        levels[len(h)]+=1
        ready=frozenset((x,y) for x,y in product(values,repeat=2) if values[x]!=values[y])
        test({p for x,p in ready if isinstance(p,tuple) and x==p[0]}==seen,'recover')
        test(classes.setdefault(ready,seen)==seen,'states')
        meanings=frozenset(values.values())
        labels=frozenset((values[x],values[y]) for x,y in ready)
        test(coarse.setdefault(meanings,labels)==labels,'projected labels')
        test(seen<=ready and ready-seen,'new and old')
        if len(h)==5:return
        for x,y in ready:
            p=(x,y)
            copy=values.copy()
            copy[p]=values[x]^values[y]
            types['repeat' if p in seen else 'fresh']+=1
            test((p in seen)==(copy==values),'repeat iff preserved')
            visit(copy,h+[p])
    visit({1:1,2:2},[])
    return dict(histories_by_length=dict(levels),histories=sum(levels.values()),
        exact_permission_sets=len(classes),meaning_sets=len(coarse),**types)

def planes():
    def B(x,y):return ((((x&5)<<1)^((x&10)>>1))&y).bit_count()%2
    def T(a,x):return x^a if B(a,x) else x
    S={1,2,4,8}
    while True:
        V=S|{a^b for a,b in product(S,repeat=2) if B(a,b)}
        if S==V:break
        S=V
    test(S=={1,2,3,4,8,12},'closure')
    x=5
    test(all(B(y,T(4,T(1,y)))==B(x,y) for y in range(16)),'two-turn reading')
    return dict(positive_closure=sorted(S),excluded=x,probe_masks=16,
      possible_parents=[[u,u^x] for u in range(16) if B(x,u)])
if __name__=='__main__':
    print(json.dumps(dict(profiles=all_tables(),retained=bank(),separate=planes()),indent=2))
