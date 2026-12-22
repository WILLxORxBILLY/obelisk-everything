from itertools import product,chain,combinations
from collections import defaultdict,Counter
# Load just the independently implemented reference recursion
exec(open('check_graph.py').read().split('checks=pairs=0')[0])
def fast(H,cmd,T):
    A=defaultdict(set)
    for i,c in enumerate(H):
        A[tuple(H[s[i]] for s in cmd)].add(c)
    p=Counter()
    m=[Counter() for s in cmd]
    for f,a in A.items():
        b=set(f)
        P=list(product(a,*([b]*(T-1))))
        for i in range(1,T):
            P.extend(product(a-b,*([b]*(i-1))))
        p.update(h[-1] for h in P)
        for i,c in enumerate(f): m[i][c]+=len(P)
    return sum(max(t[c] for t in [p]+m) for c in set(H))
tri=[0,1,1,2,2,0]
cmd=[tuple(s[i] for i in tri) for s in product([0,5],[1,2],[3,4])]
N=0
for r in [3]:
 for H in labels((),r,6):
    for k in range(1,9):
        for sel in combinations(cmd,k):
            for t in [1,2,3,4]:
                assert fast(H,sel,t)==cost(H,list(sel),t)
                N+=1
print('triangle, 2 or 3 labels, all 255 nonempty menus, T=1..4, passed',N)
