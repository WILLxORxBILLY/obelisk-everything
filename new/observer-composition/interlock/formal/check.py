"""Rebuild both ordered trees from the published constants. Exhaust forced identifications."""
from collections import Counter
from itertools import permutations
from pathlib import Path
import json

root = Path(__file__).resolve().parents[2]
db = json.loads((root/'encounter/evidence/edge.json').read_text())
allow = {(a,b) for k in ('forward','reverse') for a,b,c in db[k]}
assert len(allow) == 73
I = range(8)
offers = tuple(permutations(I,2))
banks = {'E': tuple(1 << i for i in I), 'U': (14,13,11,7,16,32,64,128)}
def B(x,y):
    return sum((a&y).bit_count() for i,a in enumerate((22,41,73,134,97,146,148,104))
               if (x>>i)&1)%2

def tree(start):
    q = [start]
    ids = {start:0}
    paths = [()]
    adj = []
    for s in q:
        rows = [[u for u in I if B(x,s[u])] for x in s]
        w = [1]*8
        for _ in range(4):
            w = [sum(w[i] for i in row) for row in rows]
        r = {}
        for i,j in offers:
            if j not in rows[i] or (w[i],w[j]) not in allow:
                continue
            v = s[:j] + (s[i]^s[j],) + s[j+1:]
            if v not in ids:
                ids[v] = len(q)
                q.append(v)
                paths.append(paths[ids[s]]+((i,j),))
            r[i,j] = ids[v]
        adj.append(r)
    assert sum(map(len,adj)) == 2*len(q)-2
    assert all(adj[y][a]==x and x!=y for x,r in enumerate(adj) for a,y in r.items())
    return paths,adj

def closure(adj,x,y):
    p = list(range(len(adj)))
    def find(i):
        while p[i]!=i:
            p[i]=p[p[i]]
            i=p[i]
        return i
    todo=[(x,y)]
    count=len(adj)
    for i,j in todo:
        i,j=find(i),find(j)
        if i==j:continue
        p[i]=j
        count-=1
        for a in adj[i].keys()|adj[j].keys():
            todo.append((adj[i].get(a,i),adj[j].get(a,j)))
    return count

def fmt(w):return ' '.join(str(i)+str(j) for i,j in w)
for name,start in banks.items():
    paths,adj=tree(start)
    assert len(adj)=={'E':553,'U':2793}[name]
    print(name,len(adj),'states')
    for a,b in [(0,1),(0,2)]:
        assert (a,b) in adj[0]
    edges = {a:[] for a in offers}
    for x,r in enumerate(adj):
        for a,y in r.items():
            edges[a].append((x,y))
    def isolated(a,b):
        return next((x,y) for x,y in edges[a] if b not in adj[x] and b not in adj[y])
    depths = Counter()
    collapses = set()
    for a,b in permutations(offers,2):
        x,y=isolated(a,b)
        depths[len(paths[x])]+=1
        if a in ((0,1),(0,2)):
            collapses.add((x,y))
        if a==(0,1) and b==(1,0):
            print('  01,10 obstruction after',fmt(paths[x]),'versus',fmt(paths[y]))
    assert sum(depths.values())==3080
    print('  3080 ordered pairs, isolated-edge depths',sorted(depths.items()))
    for a in [(0,1),(0,2)]:
        collapses.add(isolated(a,None))  # opposite direction stutters
    assert all(closure(adj,x,y)==1 for x,y in collapses)
    print('  each of',len(collapses),'distinct opposite-direction witnesses forces one class')
    i,j=adj[0][0,1],adj[0][0,2]
    assert (0,1) not in adj[j] and (0,2) not in adj[i]
    assert i!=j and closure(adj,i,j)==1
    print('  forced commutation at launch also gives one class')
    assert all(sum(B(x,y) for y in start)>1 for x in start)
print('Checked both guarded trees and all fixed-label cases.')
