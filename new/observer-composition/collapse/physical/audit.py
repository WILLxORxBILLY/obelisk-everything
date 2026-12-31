"""Independent orbit test over every nontrivial proper comparison span in rank four."""
from synth import *
def audit():
    subspaces={tuple(sorted(span(s))) for r in range(1,4) for s in combinations(range(1,16),r)}
    subspaces.discard((0,))
    total=gap=0
    for sub in sorted(subspaces):
        W=basis(sub);w=len(W)
        active=[a for a in sub if syndrome(a,W)]
        r=w-len(basis(gram(W)))
        for m in range(1<<len(active)):
            A=[a for j,a in enumerate(active) if m>>j&1]
            states=literal(4,W,A)
            # Every invariant set is a union of orbits. Optimize the cover of syndromes.
            dp={0:0};left=set(range(16))
            while left:
                orbit=[left.pop()]
                for x in orbit:
                    for a in A:
                        y=turn(x,a)
                        if y in left:left.remove(y);orbit.append(y)
                cover=sum(1<<s for s in {syndrome(x,W) for x in orbit})
                for prior,cost in list(dp.items()):
                    dp[prior|cover]=min(dp.get(prior|cover,100),cost+len(orbit))
            assert dp[(1<<(1<<w))-1]==states['states']
            feasible=states['states']==1<<w
            best=min(costs(4,W,A))
            assert (best[0]==w)==(feasible and w%2==0)
            if best[0]==w:assert best[1]==r
            total+=1
            if not feasible:gap+=1
    print('Rank four, all nonzero proper spans and active menus',len(subspaces),total,'with literal gap',gap)
if __name__=='__main__':audit()
