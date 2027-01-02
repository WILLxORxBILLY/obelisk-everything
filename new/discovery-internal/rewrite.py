"""Search only live grade registers, never import a menu."""
from menu import *
from solve import construct
from audit import execute
import itertools
def edits(roster):
    for src,dst in itertools.permutations(range(8),2):
        v=T(roster[src],roster[dst])
        if v!=roster[dst]:
            nxt=list(roster);nxt[dst]=v
            yield (src,dst),tuple(nxt)
def triples(menu):
    return [w for w in product(menu,repeat=3) if not blind(w)]
if __name__=='__main__':
    seen={tuple(E)};level={tuple(E):[]}
    for d in range(4):
        winners={r:triples(r) for r in level}
        winners={r:w for r,w in winners.items() if w}
        print('cost',d,'distinct',len(level),'pass',len(winners),flush=True)
        if winners:
            save('winning.json',[[r,level[r],w] for r,w in winners.items()])
            first=True
            for r,w in winners.items():
                print('candidate',level[r],r,w[:2])
                tree=construct(list(r),3)
                assert tree
                p,m,_=zip(*(execute(i,tree,r) for i in range(4320)))
                assert len(set(p))==4320 and max(map(len,p))==19 and max(map(len,m))==5
                assert max(len(x)+len(y) for x,y in zip(p,m))==24 and sum(map(len,p))==49680
                print('verified',len(p),sum(map(len,p)),sum(map(len,m)))
                if first:
                    save('inplace.json',dict(roster=r,steps=level[r],tree=tree))
                    first=False
            break
        front={}
        for r in level:
            for ed,new in edits(r):
                if new in seen:continue
                seen.add(new);front[new]=level[r]+[ed]
        level=front
