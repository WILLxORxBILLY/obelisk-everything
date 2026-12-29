"""Enumerate all orders once per named seed. Compare actions on a spanning list."""
from itertools import combinations, permutations
from census import row_table,dot

def rank(rows):
    pivots={}
    for x in rows:
        while x:
            i=x.bit_length()
            if i not in pivots:
                pivots[i]=x
                break
            x ^= pivots[i]
    return len(pivots)

def compare(n,edges):
    rows=row_table(n,edges)
    seeds=[1<<i for i in range(n)]
    seen={1}
    for _ in seeds:
        seen.update([i for i in seeds if any(i&rows[j] for j in seen)])
    if len(seen)!=n:
        return
    S=set(seeds)
    while True:
        new={x^y for x,y in combinations(S,2) if dot(rows[x],y)}-S
        if not new:
            break
        S.update(new)
    H={h for h,row in enumerate(rows) if not row and {x^h for x in S}==S}
    groups={}
    for order in permutations(seeds):
        ans=[]
        lower=[0]*n
        old=0
        for a in order:
            lower[a.bit_length()-1]=rows[a]&old
            old |= a
        for x in seeds:
            y=x
            for a in order:
                if rows[y]&a:
                    y ^= a
            ans.append(y^x)
        key=tuple(rows[v] for v in ans)
        groups.setdefault(key,set()).add((tuple(ans),tuple(lower)))
    collisions=ties=0
    for group in groups.values():
        for (a,m),(b,l) in combinations(group,2):
            collisions+=1
            ties+=a==b
            delta=[x^y for x,y in zip(m,l)]
            assert rank(delta)>=2
            assert all((x^y) in H for x,y in zip(a,b))
            assert rank(delta)<=n-rank(rows)+rank(H)
            assert all(sum(dot(row,x)<<i for i,row in enumerate(delta)) ==
                       (z ^ sum(dot(row,z)<<i for i,row in enumerate(l)))
                       for x,y in zip(a,b) for z in [x^y])
    return len(groups),collisions,ties

for n in range(2,6):
    edges=list(combinations(range(n),2))
    results=[z for m in range(1<<len(edges))
             if (z:=compare(n,[e for j,e in enumerate(edges) if m>>j&1]))]
    print(n,len(results),'tables, totals for distinct actions, different orientations sharing action, also sharing lift:',
          [sum(column) for column in zip(*results)])
print('path 3',compare(3,[(0,1),(1,2)]))
print('path 5',compare(5,[(i,i+1) for i in range(4)]))
print('path 7',compare(7,[(i,i+1) for i in range(6)]))
