"""Small full Euler replay, exact fractional counts, no old checker imported."""
from itertools import product
from collections import Counter
from fractions import Fraction as Q
import sys
if not __debug__:
    raise RuntimeError("Use assertions")
print('Python',sys.version.split()[0])
# Three flats, two curves, one hidden bit. 0 and 1 are merged only
# for idle-boundary tests. Slots 2..4 do not touch either flat.
M = [(0,3,0),(1,3,0),(2,3,0),(2,4,0),(2,4,1)]
A=range(len(M))
S=range(10)
def action(x,w):
    i,b=divmod(x,2)
    f,v,d=M[w]
    return 2*(v if i==f else f)+(b^d) if i in (f,v) else x
T=[tuple(action(x,w) for x in S) for w in A]
identity=tuple(S)
G=[identity]
idx={identity:0}
move=[]
for g in G:
    row=[]
    for t in T:
        h=tuple(t[z] for z in g)
        if h not in idx:
            idx[h]=len(G)
            G.append(h)
        row.append(idx[h])
    move.append(row)
assert len(G)==1920
print('Order',len(G),'letters',M)
def sign(g):
    e=(G[g][0]//2==0)-(G[g][0]//2==1)
    if not refined:return e
    return 3*e if e else (G[g][2]//2==0)-(G[g][2]//2==1)

for k,refined in [(1,False),(2,False),(3,False),(1,True),(2,True)]:
    scale=6 if refined else 2
    W=list(product(A,repeat=k))
    V=list(product(A,repeat=k-1))
    tails={w:j for j,w in enumerate(V)}
    def vertex(g,v):return g*len(V)+tails[v]
    def weight(g,w,d):return scale+(d*sign(g) if min(w)>=2 else 0)
    def circuit(d):
        adj=[[] for _ in range(len(G)*len(V))]
        for g in range(len(G)):
            for w in W:
                a=w[0]
                neighbor=vertex(move[g][a],w[1:])
                adj[vertex(g,w[:-1])].extend([(a,neighbor)]*weight(g,w,d))
        path=[(-1,0)]
        answer=[]
        while path:
            p=adj[path[-1][1]]
            if p:path.append(p.pop())
            else:answer.append(path.pop()[0])
        assert answer.pop()==-1 and all(not p for p in adj)
        answer.reverse()
        length=len(answer)
        assert length==len(G)*len(W)*scale
        counts=[Counter() for _ in S]
        g=0
        doubled=answer+answer[:k-1]
        for j,a in enumerate(answer):
            w=tuple(doubled[j:j+k])
            for x,y in enumerate(G[g]):
                counts[x][y,w]+=1
            g=move[g][a]
        assert g==0
        return counts,length
    r,L=circuit(0)
    b,L2=circuit(1)
    assert L2==L
    if refined: assert r[2]==b[2]
    for x in S:
        assert set(r[x].values())=={L//(len(W)*10)}
        assert len(r[x])==len(W)*10 and r[x].keys()==b[x].keys()
        for w in W:
            # If an action can disambiguate flat 0 vs 1 then the full
            # distribution is exactly the same. Otherwise only their
            # aggregate need coincide. All later states and hits follow.
            diff=[b[x][y,w]-r[x][y,w] for y in S]
            assert sum(diff)==0 and min(b[x][y,w] for y in S)>0
            assert all(y<4 and min(w)>=2 for y,z in enumerate(diff) if z)
            assert all(diff[j]+diff[j+2]==0 for j in (0,1))
    delta=Q(sum(b[0][y,w]-r[0][y,w] for y in (0,1) for w in W),L)
    assert delta==Q(3,5)**k/10
    print('k',k,'one tape refinement',refined,'ticks in each cycle',L,'word count each',L//len(W),
          'flat 0 frequency gain at start zero',delta)
print('PASS')
# Recoverability and output table on the raw quotient. Each of the
# three flat names has two completions, curves retain all bits.
D=(0,0,1,1,2,2,3,4,5,6)
def view(g):
    v=[int(y>6) for y in g]
    return None if v[:6:2]!=v[1:6:2] else tuple(v[:6:2]+v[6:])
def numbers(keys):
    d={}
    return [d.setdefault(x,len(d)) for x in keys]
b=numbers(map(view,G))
sizes=[len(set(b))]
while True:
    e=numbers((b[i],tuple(b[j] for j in row)) for i,row in enumerate(move))
    if b==e:break
    b=e
    sizes.append(len(set(b)))
H=[i for i,g in enumerate(G) if all(D[x]==D[g[x]] for x in S)]
assert len(H)==4 and len(set(b))==480
for i,g in enumerate(G):
    for j in H: assert b[i]==b[idx[tuple(g[y] for y in G[j])]]
edges={b[i]:tuple(b[j] for j in row) for i,row in enumerate(move)}
assert all(edges[b[i]]==tuple(b[j] for j in row) for i,row in enumerate(move))
remaining=[list(A) for _ in edges]
stack=[(-1,b[0])]
word=[]
while stack:
    i=stack[-1][1]
    if remaining[i]:
        a=remaining[i].pop()
        stack.append((a,edges[i][a]))
    else:word.append(stack.pop()[0])
assert word.pop()==-1
g=0
used=set()
counts=[Counter() for _ in S]
for a in reversed(word):
    used.add((b[g],a))
    for x,y in enumerate(G[g]):counts[x][D[y]]+=1
    g=move[g][a]
assert g in H and len(used)==len(word)==len(edges)*len(A)
assert g==0
goal=[480,480,480,240,240,240,240]
def exact(c):return [c[j] for j in range(7)]==goal
assert all(exact(c) for c in counts[6:])
assert not all(exact(c) for c in counts)
print('Predictive class sizes by horizon',sizes,'H size',len(H))
print('Unprepared minimum transition test',len(word),'flat-start failure',next(sorted(c.items()) for c in counts if not exact(c)))
print('Curved starts exact')
u=next(g for g in G if {g[6]//2,g[8]//2}=={0,1})
seen=numbers((b[i],b[idx[tuple(g[y] for y in u)]]) for i,g in enumerate(G))
assert len(set(seen))==len(G)
print('With two preparations, predictive classes',len(set(seen)))
print('PASS')
