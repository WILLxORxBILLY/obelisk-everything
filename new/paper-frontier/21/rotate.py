"""Search for an optimal separating subset of cyclic starts on the live panel."""
from flux import *
from panel import probes,reps,run
from itertools import combinations
G=[288,576,1152,768,512,1025,2,1028,9,26,164]
Y=probes(G);c={'R':reps(G)}
_,r,_,_,word=Path('../20/trees.txt').read_text().splitlines()[2].split()
r=int(r);W=[ord(x)-48 for x in word]
check(G,r,W)
def population():
    V=[1<<i ^ (4 if r>>i&1 else 0) for i in range(11) if i!=2]
    return V+[x^y for x,y in combinations(V,2)]
def catalogue():
    lookup={};signatures=[];lift=[]
    for t in range(len(W)):
        A=W[t:]+W[:t];check(G,r,A)
        def col(H):
            z=[run(G,h,A)[:2] for h in H]
            assert all(x==0 for x,b in z)
            return sum(b<<i for i,(x,b)in enumerate(z))
        v=col(Y);assert v.bit_count()%2
        lookup.setdefault(v,t)
        signatures.append(v);lift.append(col(population()))
    def separates(v):return len({tuple(x>>i&1 for x in v)for i in range(11)})==11
    chosen=next(a for a in combinations(lookup,4)if separates(a))
    ix=[lookup[v]for v in chosen]
    codes=[sum((v>>i&1)<<j for j,v in enumerate(chosen))for i in range(11)]
    return dict(guard=Y,starts=ix,codes=codes,panel=signatures,distinct=len(lookup),panelRank=rank(signatures),liveRank=rank(lift))
if __name__=='__main__':print(json.dumps(catalogue(),separators=(',',':')))
