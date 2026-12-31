"""Independent bitset search from the parent Gram masks. Count addresses and captures separately."""
from itertools import combinations,permutations,product
from collections import Counter
from pathlib import Path
import json
def dot(x,y):return (x&y).bit_count()%2
def span(H):
    v={0}
    for h in H:v|={h^x for x in v}
    return frozenset(v)
def go():
    rows=[int(x.split()[0]) for x in Path('source/pins.tsv').read_text().splitlines()[1:]]
    pairs=list(combinations(range(8),2))
    def cols(m):
        return tuple(sum(((m>>pairs.index((k,i)))&1)<<k for k in range(5)) for i in range(5,8))
    F=sorted({cols(m) for m in rows})
    c=(10,17,21)
    assert sum(cols(m)==c for m in rows)==1 and len(F)==3722
    F.remove(c)
    allrows=(1<<len(F))-1
    masks=range(1,32)
    positive=sorted({((1<<i)-1)<<j for i in range(1,6) for j in range(6-i)})
    E={};P={}
    for m in masks:
        count=lambda u:sum(dot(m,v) for v in u)
        E[m]=sum(1<<i for i,r in enumerate(F) if (count(c)==1)==(count(r)==1))
        P[m]=sum(1<<i for i,r in enumerate(F) if (count(c)^count(r))%2==0)
    def meet(dic,choice,start=allrows):
        for m in choice:start&=dic[m]
        return start
    def feasible(n,menu,e=E):
        for L in combinations(menu,n):
            g=meet(e,L)
            if meet(P,L,g):continue
            for k in range(n+1):
                found=next((v for v in combinations(L,k) if not meet(P,v,g)),None)
                if found is not None:
                    yield k,L,found
                    break
    # No parity needed for E-certification in 7. No 6 intervals, even with parity.
    assert not any(feasible(6,positive))
    assert not any(feasible(4,masks))
    six=list(feasible(6,masks))
    assert min(six)[0]>0
    assert sum(not meet(E,L) for L in combinations(positive,7))==2
    # f hits masks with odd intersection with 2+4+8. The sweep uses the fixed f read.
    trials={}
    for n in [5,6]:
        for label,menu in [('all',masks),('f',[i for i in masks if dot(i,14)])]:
            best=min(feasible(n,menu))
            print(n,label,'additional parity bits, E panel, tapped masks',best)
            trials[str(n)+label]=best
    # If E may be omitted on selected calls, retain a minimum size subpanel
    # from the two possible bits per actor, while using each queried mask.
    for n in (5,6):
        optimum=8
        for _,L,_ in feasible(n,masks):
            if optimum==n:break
            def branch(k,g,w,rec):
                nonlocal optimum,sample
                if w+n-k>=optimum:return
                if k==n:
                    if not g:optimum=w;sample=rec
                    return
                m=L[k]
                for nm,r in [('E',E[m]),('P',P[m]),('EP',E[m]&P[m])]:
                    if g&r!=g:branch(k+1,g&r,w+len(nm),rec+[(m,nm)])
            sample=trials.get('mixed'+str(n),[0,None])[1]
            branch(0,allrows,0,[])
            trials['mixed'+str(n)]=[optimum,sample]
        print('Free choice of E, P, EP',n,'masks',trials['mixed'+str(n)])
    # Exact cost with individual labelled readings. Kernels determine arbitrary
    # intersections with each column. Enumerate all dual row spaces once.
    legal={r for u in F+[c] for r in permutations(u)}
    spaces={span([]):()}
    for i in masks:
        for s,bs in list(spaces.items()):
            if i not in s:spaces.setdefault(span(bs+(i,)),bs+(i,))
    assert len(spaces)==374
    valid=[]
    for j in range(3):
        choices=[]
        for s,L in spaces.items():
            R=[y for y in range(32) if all(not dot(y^c[j],u) for u in L)]
            if any(y!=c[j] and c[:j]+(y,)+c[j+1:] in legal for y in R):continue
            choices.append((R,L))
        valid.append(choices)
    cost=16
    for sol in product(*valid):
        L=[list(u[1]) for u in sol]
        n=sum(map(len,L))
        if n>=cost:continue
        if all(z==c or z not in legal for z in product(*(u[0] for u in sol))):cost=n;ex=L
    print('Known labelled candidate, single-lane optimum',cost,ex)
    trials['scalar']=[cost,ex]
    Path('data/extra.json').write_text(json.dumps(trials)+'\n')
if __name__=='__main__':go()
