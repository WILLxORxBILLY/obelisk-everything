"""A disjoint cover search on native pullbacks. Break ties by first access depth, then axis number."""
import re,json,itertools,collections,sys
from pathlib import Path
from history import H,native,dump
def identify(src):
 A={int(x):json.loads(y) for x,y in re.findall(r'read ax(\d+) = (\[.*?\])',src)}
 panels=[list(map(int,re.findall(r'ax(\d+)',s))) for s in src.splitlines() if 'covers([ax' in s]
 G=collections.defaultdict(list)
 for i in range(4320):G[tuple(x for x,v in A.items() if v[i]!=1)].append(i)
 assert len(G)==270 and all(len(k)==15 and len(v)==16 for k,v in G.items())
 M={x:sum(1<<i for i,s in enumerate(G) if x in s) for x in A}
 assert len(A)==len(M)==135
 S=(1<<270)-1
 supports=list(map(set,G))
 neighbors=[]
 for i,s in enumerate(supports):
    N=[j for j,t in enumerate(supports) if len(s&t)==7]
    assert len(N)==15
    for x in A.keys()-s:assert sum(x in supports[j] for j in N)==1
    neighbors.append(N)
    # exactly two supports per rank-three intersection, each sign restriction occurs twice
    for j in N:
        U=s&supports[j]
        V={k:collections.Counter(tuple(A[x][i] for x in sorted(U)) for i in G[k]) for k in [list(G)[i],list(G)[j]]}
        a,b=V.values();assert a==b and len(a)==8 and set(a.values())=={2}
 def dim(L):
    B={0}
    for x in L:B|={y^x for y in B}
    return B
 for s,states in G.items():
    assert dim(s)==set(s)|{0}
    ref=states[0]
    for i in states:
        neg={x:A[x][i]!=A[x][ref] for x in s}|{0:False}
        assert all(neg[x^y]==(neg[x]^neg[y]) for x in s for y in s)
    assert len({tuple(A[x][i] for x in s) for i in states})==16
 heights={x:next(j for j,p in enumerate(panels) if x in p) for x in A}
 assert [len(p) for p in panels]==[10,34,85,129,135]
 for p in panels:
    print('panel',len(p),len({bytes(A[x][i] for x in p) for i in range(4320)}))
 # Choose pairwise disjoint equal blocks among the supports still possible.
 calls=0
 def tree(s,B,r):
    nonlocal calls
    if r==0:return []
    opts={}
    for x in sorted(panels[3],key=lambda a:(heights[a],a)):
        if x in B:continue
        t=s&M[x]
        if t:opts.setdefault(t,x)
    assert len({t.bit_count() for t in opts})==1
    def cover(todo):
        nonlocal calls
        calls+=1
        if not todo:return []
        a=todo&-todo
        for t,x in opts.items():
            if t&a and t&todo==t:
                z=cover(todo^t)
                if z is not None:return [x]+z
        return None
    xs=cover(s);assert xs is not None
    xs.sort(key=lambda a:(heights[a],a))
    return [[x,tree(s&M[x],B|{x^y for y in B},r-1)] for x in xs]
 T=tree(S,{0},4)
 paths=[];rounds=collections.Counter();turns=[];used=set()
 for i in range(4320):
    q=T;P=[];J=[];length=0
    while q:
        assert sum(A[x][i]!=1 for x,b in q)==1
        for x,b in q:
            P.append(A[x][i]);length+=heights[x];used.add(x)
            if P[-1]!=1:J.append(x);q=b;break
    assert len(J)==4 and dim(J)=={x for x in A if A[x][i]!=1}|{0}
    paths.append(P);rounds[len(P)]+=1;turns.append(length)
 assert len(set(map(bytes,paths)))==4320
 assert max(rounds)==19 and sum(map(len,paths))==49680
 print('width cost',len(used),calls,rounds,sum(turns),max(turns))
 dump('policy.json',dict(tree=T,uses=len(used),cost=sum(turns),peak=max(turns),hist=rounds))
 # True explicit adaptive transcripts. The trajectory determines the next axis without side bits.
 txt='model AdaptiveBank { case 4320 }\nread identity = '+str(list(range(4320)))+'\n'
 for j in range(19):txt+=f'read r{j} = {[(p+[3]*19)[j] for p in paths]}\n'
 for j in [18,19]:
    txt+=('prove' if j==19 else 'refute')+' covers(['+','.join('r'+str(i) for i in range(j))+'],identity)\n'
 native('Adaptive',txt)
if __name__=='__main__':identify(Path(sys.argv[1]).read_text())
