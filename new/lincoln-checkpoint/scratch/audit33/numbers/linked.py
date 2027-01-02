# Is "in every start" needed? Three answers 0,1,2, same both ways, a silent maker changes nothing. ONE start: x,y,w with x-y = 1, y-w = 2, x-w = s. Is there any table that works in it alone?
import itertools
def build(s,depth,cap,t):
    D0={(0,0):0,(1,1):0,(2,2):0,(0,1):1,(1,0):1,(1,2):2,(2,1):2,(0,2):s,(2,0):s}
    memo={}
    def d(a,b):
        if isinstance(a,int) and isinstance(b,int): return D0[a,b]
        k=(a,b)
        if k not in memo: memo[k]=t[d(a[0],b)][d(a[1],b)] if not isinstance(a,int) else t[d(b[0],a)][d(b[1],a)]
        return memo[k]
    T=[0,1,2]
    for _ in range(depth):
        T+= [(u,v) for u in T for v in T if d(u,v)!=0 and (u,v) not in T]
        T=T[:cap]
        for a in T:
            if d(a,a)!=0: return (a,a)
            for b in T:
                if d(a,b)!=d(b,a): return (a,b)
    return None
for s in (0,1,2):
    alive=[]; worst=None; used=set()
    for v in itertools.product(range(3),repeat=4):
        t=[[0,1,2],[1,v[0],v[1]],[2,v[2],v[3]]]
        r=build(s,2,80,t)
        if r is None: alive.append(v)
        else: used.add(r)
    print('s =',s,': tables that work in this one start (two steps):',alive,' witnesses',len(used))
    print('   ',sorted(used,key=str)[:12])
