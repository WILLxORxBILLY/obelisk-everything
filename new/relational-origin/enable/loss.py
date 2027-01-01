from closure import *
def losses(X):
    W=(7,3,32,64)
    def classes(items,cols):
        d=defaultdict(list)
        for x in items:d[tuple(B[x][i]for i in cols)].append(x)
        return d
    def score(items,cols):
        return sum(min(sum(B[x][204]==v for x in group) for v in range(2))for group in classes(items,cols).values())
    assert len(set(X))==195 and len(span(X))==256
    assert score(X,[96])==236 and score(X,W)==230
    print('Minimum mistakes over 512 rows with 96 alone, W, W and an adaptive extra, two extras')
    costs=[]
    for F in bank(8)[1:]:
        by=classes(X,W)
        assert len(by)==16
        fixed={u:score(X,W+(u,))for u in F}
        local=[(key,len(G),score(G,[]),min(score(G,[u]) for u in F))for key,G in sorted(by.items())]
        adaptive=sum(m for key,n,b,m in local)
        correct=[p for p in combinations(F,2)if not score(X,W+p)]
        assert adaptive==min(fixed.values())==fixed[128]==96 and [u for u in F if fixed[u]==96]==[128]
        assert correct==[(8,128) if F[0]==1 else (11,128)]
        print(236,230,adaptive,0,'fixed',fixed,'perfect pairs',correct)
        costs.append(local)
    assert costs[0]==costs[1]
    save('loss.json',json.dumps(costs[0],separators=(',',':'))+'\n')
