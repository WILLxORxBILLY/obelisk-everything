"""Verify mask reduction by a second shortest-path calculation on actual X/Z labels."""
from collections import deque,defaultdict
from itertools import combinations,product
from compose import rank,reduce,xor
if not __debug__:raise RuntimeError("Assertions required")
def sub(s):
    x=s
    while x:
        yield x
        x=(x-1)&s
    yield 0
def bfs(steps):
    d={0:0};q=deque([0])
    while q:
        x=q.popleft()
        for v in steps:
            y=x^v
            if y not in d:
                d[y]=d[x]+1;q.append(y)
    return d
def inspect_menu(t,M):
    full=(1<<t)-1
    h=rank(M)
    # Exact labels coded as local X and Z exponents (low and high halves).
    dist=bfs([(m^y)|(y<<t) for m in M for y in sub(m)])
    C=set(bfs(M))
    assert len(dist)==2**(h+t)
    # Independent walk with one OR component and one XOR component.
    D={(0,0):0}; q=deque(D)
    while q:
        p,k=q.popleft()
        for m in M:
            v=p^m,k|m
            if v not in D:
                q.append(v);D[v]=D[p,k]+1
    R={}
    for (p,k),d in D.items():
        for b in sub(k):
            R.setdefault((p,b),d)
    for (p,b),d in R.items():assert dist[(p^b)|(b<<t)]==d
    W=max(dist.values())
    assert max(D[p,full] for p in C)==W and 2<=W<=2*h
    F=[m^full for m in M]
    assert (W==2)==(full in M and C-{full}<={x|y for x in F for y in F if not x&y})
    return h,W
def all_menus(t):
    full=(1<<t)-1;bins=defaultdict(list)
    for mask in range(1,1<<full):
        M=[i+1 for i in range(full) if mask>>i&1]
        if reduce(int.__or__,M)!=full:continue
        h,W=inspect_menu(t,M)
        bins[h].append((W,len(M)))
    for h,arr in sorted(bins.items()):
        assert min(arr)[0]==2 and max(arr)[0]==2*h
        print('t',t,'h',h,'covering menus',len(arr),'min/max W',min(arr)[0],max(arr)[0],'fewest masks W=2', min(arr)[1])
def proper_min(h):
    # Exact decision search on complements, h>=2. Singletons are forced.
    full=(1<<h)-1
    bound=(1<<(h//2))+(1<<(h-h//2))-2
    halves=[(1<<(h//2))-1,full^((1<<(h//2))-1)]
    F={s for m in halves for s in sub(m)}
    assert len(F)-1==bound and len({x|y for x in F for y in F if not x&y})==full+1
    targets=sorted(range(1,full),key=lambda u:(bin(u).count('1'),u))
    # Branch on each split of the first uncovered set. All smaller sets retained as candidates.
    splits={p:[(s,p^s) for s in sub(p) if s>p^s] for p in targets}
    nodes=0
    def solve(f):
        nonlocal nodes
        nodes+=1
        if len(f)-1>=bound:return None
        for p in targets:
            if any(a in f and b in f for a,b in splits[p]):continue
            for a,b in splits[p]:
                candidate=solve(f|{a,b})
                if candidate:return candidate
            return False
        return f
    while True:
        solution=solve({0}|{1<<k for k in range(h)})
        if not solution:break
        F=solution;bound=len(F)-1
    assert len({x|y for x in F for y in F if not x&y} | {full})==full+1
    assert rank([x^full for x in F])==h
    print('attaining omissions incl. empty',sorted(F))
    print('h',h,'minimum mask count',bound+1,'nodes excluding cheaper solutions',nodes)
if __name__=='__main__':
    for t in range(1,5):all_menus(t)
    for h in range(2,7):proper_min(h)
