import itertools
def rankF2(rows):
    rows=list(rows); r=0
    for bit in range(len(rows)):
        piv=next((i for i in range(r,len(rows)) if rows[i]>>bit&1),None)
        if piv is None: continue
        rows[r],rows[piv]=rows[piv],rows[r]
        for i in range(len(rows)):
            if i!=r and rows[i]>>bit&1: rows[i]^=rows[r]
        r+=1
    return r
ok=True; cases=0
for n in range(2,7):
    E=list(itertools.combinations(range(n),2))
    for m in range(1,2**len(E)):
        D=[[0]*n for _ in range(n)]
        for i,(a,b) in enumerate(E):
            if m>>i&1: D[a][b]=D[b][a]=1
        rk=rankF2([sum(D[i][j]<<j for j in range(n)) for i in range(n)])
        for d,p in E:
            if not D[d][p]: continue
            cases+=1
            others=[x for x in range(n) if x not in (d,p)]
            test=any((D[x][y]^(D[x][d]&D[p][y])^(D[x][p]&D[d][y]))==1 for x in others for y in others if x!=y)
            ok&= (rk>=4)==test
kb=all(rankF2([sum((1 if (i<a)!=(j<a) else 0)<<j for j in range(a+b)) for i in range(a+b)])==2 for a in range(1,6) for b in range(1,6))
print("Four-Name test agrees with rank >= 4 on",cases,"(graph, positive edge) cases up to 6 names:",ok,"| complete bipartite graphs have rank 2:",kb)
