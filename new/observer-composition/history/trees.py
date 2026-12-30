"""Full retesting of arbitrary partial involutions at rank four, length eight."""
from collections import Counter
from pathlib import Path
from math import sqrt
from liftcounts.audit import moves, last, full, ends
import json

def run():
    # Each peer row lists total spellings, reduced paths, singleton reduced classes and largest.
    peer={1:(991872,427609,418176,18816),2:(1053864,439856,430728,7872),4:(1075200,442788,433664,7872)}
    records={e:Counter() for e in ends}
    passive={e:Counter() for e in ends}
    # Each actor name is a nonzero nibble. The current vertex is its reduced list.
    def dfs(depth,x,s,r,D):
        for a,y,b,_ in (last if depth==7 else moves)[x]:
            z=r>>4 if r&15==a else r*16+a
            if depth<7:
                dfs(depth+1,y,s|b,z,D|{z})
            elif full[s|b]:
                passive[y][z]+=1
                # Fully reduced words are singleton classes with no further refinement.
                if z<16**7:
                    records[y][z,tuple(sorted(D|{z}))]+=1
    dfs(0,1,0,0,{0})
    def paths(D,t):
        # Independent multiplicity using walks on just this tree which hit every vertex.
        D=set(D)
        nb={x:[] for x in D}
        for x in D-{0}:
            nb[x].append(x>>4)
            nb[x>>4].append(x)
        states={(0,frozenset([0])):1}
        for _ in range(8):
            future=Counter()
            for (x,S),n in states.items():
                for y in nb[x]:
                    future[y,S|{y}]+=n
            states=future
        return states[t,frozenset(D)]
    out=[]
    for y in ends:
        p=passive[y]
        assert (sum(p.values()),len(p),sum(v==1 for v in p.values()),max(p.values()))==peer[y]
        hist=Counter(records[y].values())
        hist[1]+=sum(1 for r in p if r>=16**7)
        assert sum(n*k for n,k in hist.items())==sum(p.values())
        assert sum(hist.values())>len(p)
        r,D=max(records[y],key=records[y].get)
        assert paths(D,r)==max(hist)
        z=dict(y=y,passive=len(p),classes=sum(hist.values()),largest=max(hist),singles=hist[1],
               histogram=dict(sorted(hist.items())),terminal=hex(r),visited=[hex(x) for x in D])
        print('Retest',z)
        out.append(z)
    Path("trees.json").write_text(json.dumps(out,indent=2)+'\n')
    G=1.
    for _ in range(30): G=1+1/(49*G**5)
    print('Degree eight, class growth',7*G**6,'worst ambiguity',2*sqrt(7))
if __name__=='__main__':
    run()
