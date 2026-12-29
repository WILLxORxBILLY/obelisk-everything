"""Direct search on trajectory states, recomputing firings from F18.
Full input, forward crossings only. No shortest-path formulas in BFS."""
import sys
from collections import deque
from itertools import permutations
if not __debug__:
    raise RuntimeError("Enable assertions")

print('Python',sys.version.split()[0])
def b(x,y):
    return ((((x>>1)&y)^((y>>1)&x))&0x55).bit_count()%2
def turn(x,y):
    return y^(b(x,y)*x)
def pattern(w,x):
    out=0
    for u in reversed(w):
        out=2*out+b(u,x)
        x=turn(u,x)
    return out
def step(w,i):
    x,y=w[i:i+2]
    return w[:i]+(turn(x,y),x)+w[i+2:]

def search(initial,s):
    n=len(initial)
    # A bit per nonzero possible target difference.
    full=(1<<(2**n-1))-1
    row={w:[pattern(w,x) for x in range(1,2**n)] for w in [initial]}
    def invisible(w):
        if w not in row:row[w]=[pattern(w,x) for x in range(1,2**n)]
        return sum(1<<i for i,p in enumerate(row[w]) if not p&s)
    q=deque([(initial,0)])
    times={initial:0}
    seen=full
    result=[None]*len(row[initial])
    while q:
        w,t=q.popleft()
        hit=seen&~invisible(w)
        for i in range(len(result)):
            if hit>>i&1:result[i]=t
        seen^=hit
        if not seen:break
        for i in range(n-1):
            u=step(w,i)
            if u not in times:
                times[u]=t+1
                q.append((u,t+1))
    # On an actual trajectory each new observation further restricts
    # the current set of invisible initial differences.
    root=(initial,invisible(initial))
    q=deque([root])
    cost={root:0}
    while q:
        w,d=q.popleft()
        t=cost[w,d]
        if not d:return row[initial],result,t
        for i in range(n-1):
            u=step(w,i)
            node=u,d&invisible(u)
            if node not in cost:
                cost[node]=t+1
                q.append(node)
    raise AssertionError('No diagnosis')

for n in [2,4]:
    def span(w):
        v={0}
        for x in w:v|={x^y for y in v}
        return len(v)
    classes=set()
    cases=0
    for w in permutations(range(1,2**n),n):
        if span(w)!=2**n:continue
        key=tuple(b(w[i],w[j]) for i in range(n) for j in range(i))
        if key in classes:continue
        classes.add(key)
        for sensors in range(1,2**n):
            f,t,c=search(w,sensors)
            assert sorted(f)==list(range(1,2**n))
            distances=[min(abs(i-j) for j in range(n) if sensors>>j&1) for i in range(n)]
            assert c==sum(distances)
            assert t==[min(distances[i] for i in range(n) if p>>i&1) for p in f]
            cases+=1
    print(n,'slots, labeled nonsingular alternating matrices',len(classes),
          'view menus',cases,'differences',cases*(2**n-1))
