# a row of n items, each other to the next. Fewest acts until one thing holds both ends
from itertools import count
def run(n):
    vec=[1<<i for i in range(n)]
    def B(u,v): return sum(((u>>i)&1)*((v>>(i+1))&1)+((u>>(i+1))&1)*((v>>i)&1) for i in range(n-1))%2
    # a thing: (meaning, set of start items in it). fewest acts: search over sets of things made (breadth first)
    start=frozenset((vec[i],1<<i) for i in range(n)); goal=1|(1<<(n-1)); seen={start}; level=[start]
    for d in count(1):
        nxt=[]
        for st in level:
            l=list(st)
            for u in l:
                for v in l:
                    if u<v and B(u[0],v[0]):
                        w=(u[0]^v[0],u[1]|v[1])
                        if w[1]&goal==goal: return d
                        t=st|{w}
                        if t not in seen: seen.add(t); nxt.append(t)
        level=nxt
for n in range(2,7): print('row of',n,'items, ends',n-1,'links apart: fewest acts',run(n))
