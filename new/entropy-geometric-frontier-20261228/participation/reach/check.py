"""Exhaustive controls on the four-dimensional binary alternating space.
No graph routine is used in the measurement search or action-distance BFS.
"""
from collections import Counter, deque
from functools import lru_cache
from itertools import product
import sys

if not __debug__:
    raise RuntimeError("enable assertions")
print("Python",sys.version.split()[0])
# Standard alternating form on two binary planes. Vertex 0 is omitted as
# an actor since it fixes everything. The zero input remains in the audit.
xs=tuple(range(16))
actors=xs[1:]
def form(x,y):
    return (((x & 5) & (y>>1)).bit_count() ^ ((y & 5) & (x>>1)).bit_count())&1

B=[[form(x,y) for y in xs] for x in xs]
T=[[x^a if B[a][x] else x for x in xs] for a in xs]
S=1
invisible=sum(1<<x for x in xs if not B[x][S])
allx=(1<<16)-1

@lru_cache(None)
def push(a,u):
    return sum(1<<T[a][x] for x in xs if (u>>x)&1)&invisible

@lru_cache(None)
def diagnose(menu):
    # U is the set of residual input differences that have been silent
    # so far, transported into the current coordinates. At the next
    # observation cut, U becomes T_a(U) intersect the sensor's kernel.
    # Exhaust all reachable U and minimize their size, then elapsed time.
    queue=deque([invisible])
    dist={invisible:0}
    while queue:
        u=queue.popleft()
        for a in menu:
            v=push(a,u)
            if v not in dist:
                queue.append(v)
                dist[v]=dist[u]+1
    return min((u.bit_count(),d) for u,d in dist.items())

@lru_cache(None)
def observe(menu):
    # Direct action on the difference, worked backwards from all states
    # currently visible. Nonnegative entries are first witness times.
    ds=[0 if B[x][S] else -1 for x in xs]
    queue=deque(x for x in xs if ds[x]==0)
    while queue:
        x=queue.popleft()
        for a in menu:
            y=T[a][x]
            if ds[y]<0:
                ds[y]=ds[x]+1
                queue.append(y)
    return tuple(ds)

def by_graph(menu):
    # Search in the actor graph starting next to the sensor.
    ds=[0 if B[x][S] else -1 for x in xs]
    layer={a for a in menu if B[S][a]}
    done=set()
    h=0
    increments=[]
    previous=invisible.bit_count()
    while layer:
        h+=1
        done|=layer
        for x in xs:
            if ds[x]<0 and any(B[x][a] for a in layer):
                ds[x]=h
        left=ds.count(-1)
        assert left and not left&(left-1)
        increments.append(previous.bit_length()-left.bit_length())
        previous=left
        layer={a for a in menu if a not in done and any(B[a][z] for z in layer)}
    return tuple(ds),increments

def close(menu):
    return tuple(sorted(set(menu)|{a^b for a in menu for b in menu if B[a][b]}))

def ceil_cost(i,d):
    return (i+(1<<d)-1)>>d

totals=Counter()
for bits in range(1<<len(actors)):
    menu=tuple(x for x in actors if (bits>>(x-1))&1)
    times,inc=by_graph(menu)
    for depth in range(3):
        actual=observe(menu)
        assert actual==tuple(-1 if j<0 else ceil_cost(j,depth) for j in times)
        least=sum(ceil_cost(i,depth)*delta for i,delta in enumerate(inc,1))
        assert diagnose(menu)==(times.count(-1),least)
        if depth==0:totals[least]+=1
        menu=close(menu)
print("Menus",sum(totals.values()),"cost distribution",sorted(totals.items()))
print("Depths 0,1,2 pairs checked",16*3*sum(totals.values()))
print("In-place diagnosis comparisons",3*sum(totals.values()))

# For each word keep subsets of all sixteen possible differences that
# reach the sensor, or are first vertices of a chain along this word.
# The union over all deletions must match, not the exact word in general.
witness={}; chain={}; direct={}; mismatch=0
visible=allx^invisible
for n in range(5):
    for w in product(actors,repeat=n):
        if not w:
            direct[w]=witness[w]=chain[w]=visible
            continue
        a,tail=w[0],w[1:]
        exposed=sum(1<<x for x in xs if direct[tail]>>T[a][x]&1)
        direct[w]=exposed
        linked=sum(1<<x for x in xs if B[x][a]) if all(
            B[x][y] for x,y in zip(w,w[1:]+(S,))) else 0
        mismatch+=int(exposed!=linked)
        e,p=exposed,linked
        for j in range(n):
            v=w[:j]+w[j+1:]
            e|=witness[v]
            p|=chain[v]
        assert p==e
        witness[w]=e
        chain[w]=p
print("Deletion test",len(witness),"words",len(witness)*16,"word/difference checks")
print("Words with exact-word mismatch for some difference",mismatch)
# Chordless shortest four-vertex row: B is the standard alternating form.
path=(1,2,5,8)
assert all(B[x][y]==int(abs(i-j)==1) for i,x in enumerate(path) for j,y in enumerate(path))
menu=tuple(sorted(path[1:]))
assert observe(menu)[4]==3 and diagnose(menu)==(1,6)
for d in range(3):
    print("Path depth",d,"last-bit time",observe(menu)[4],"diagnostic cost",diagnose(menu)[1])
    menu=close(menu)
print("PASS")
