"""Exact binary chain and incidence checks for the ordinary layer filler."""
from itertools import combinations
from collections import Counter
from random import Random

def verify(n, edges):
    adj = [[] for _ in range(n)]
    chords = []
    def path(u, prev, v):
        if u == v:
            return []
        for i, w in adj[u]:
            if w != prev:
                p = path(w, u, v)
                if p is not None:
                    return [i] + p
    for i,(u,v) in enumerate(edges):
        p = path(u,-1,v)
        if p is not None:
            chords.append([i]+p)
        else:
            adj[u].append((i,v))
            adj[v].append((i,u))
    components = []
    for x in range(n):
        if all(path(x,-1,y) is None for y in components):
            components.append(x)
    labels, links, faces = {}, {}, []
    def vertex(x):
        if x not in labels:
            labels[x]=len(labels)
        return labels[x]
    def edge(a,b):
        k = tuple(sorted((vertex(a),vertex(b))))
        if k not in links:
            links[k]=len(links)
        return links[k]
    def face(*vs):
        assert 3 <= len(vs) <= 5 and len(set(vs))==len(vs)
        es=[edge(a,b) for a,b in zip(vs,vs[1:]+vs[:1])]
        faces.append(es)
    m = len(edges)
    for i,(u,v) in enumerate(edges):
        edge((0,u),(0,v))
        face((0,u),(0,v),(1,v),(1,n+i),(1,u))
    for t,cy in enumerate(chords,1):
        nxt=t+1
        for i,(u,v) in enumerate(edges):
            for x in (u,v):
                face((t,x),(t,n+i),(nxt,n+i),(nxt,x))
        ring=[('c',t,i) for i in cy]
        for j,i in enumerate(cy):
            k=cy[j-1]
            x, = set(edges[k]) & set(edges[i])
            face((t,n+k),(t,x),(t,n+i),ring[j],ring[j-1])
        left=True
        while len(ring)>3:
            face(ring[-1],ring[0],ring[1]) if left else face(ring[-2],ring[-1],ring[0])
            ring.pop(0 if left else -1)
            left=not left
        face(*ring)
    ends=[(1+len(chords),n+next(i for i,e in enumerate(edges) if x in e))
          for x in components]
    for x,y in zip(ends,ends[1:]):
        edge(x,y)
    assert len(components)==n-m+len(chords)
    degree=Counter(x for e in links for x in e)
    incid=Counter(e for row in faces for e in row)
    assert max(degree.values()) <= 5 and max(incid.values()) <= 3
    for x in range(n):
        assert degree[vertex((0,x))] == 1+sum(x in e for e in edges)
    assert all(incid[edge((0,u),(0,v))]==1 for u,v in edges)
    ends=list(links)
    def rank(rows):
        piv={}
        for z in rows:
            while z:
                k=z.bit_length()
                if k not in piv:
                    piv[k]=z
                    break
                z ^= piv[k]
        return len(piv)
    assert rank((1<<u)^(1<<v) for u,v in ends)==len(labels)-1
    assert rank(sum(1<<e for e in row) for row in faces)==len(faces)
    assert len(labels)-len(links)+len(faces)==1
    assert len(links) <= 20*m*m
    return len(labels),len(links),len(faces),max(degree.values()),max(incid.values())

for n in range(2,7):
    count=0
    for m in range((n+1)//2,3*n//2+1):
        for edges in combinations(combinations(range(n),2),m):
            deg=Counter(x for e in edges for x in e)
            if len(deg)!=n or max(deg.values())>3:
                continue
            verify(n,edges)
            count+=1
    print('labeled graphs',n,count,flush=True)
rng=Random(20261220)
for n in [8,16,32,64]:
    edges=[(i,(i+1)%n) for i in range(n)]+[(i,i+n//2) for i in range(n//2)]
    rng.shuffle(edges)
    print('cubic',n,verify(n,edges),flush=True)
