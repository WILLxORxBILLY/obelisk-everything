"""Audit the complete labelled tripod cone for all inner check sizes up to five."""
from collections import Counter
from itertools import permutations

def rank(words):
    pivots = {}
    for w in words:
        while w:
            k = w.bit_length()
            if k not in pivots:
                pivots[k] = w
                break
            w ^= pivots[k]
    return len(pivots)

def audit(t):
    arms = range(3)
    pairs = [(a,b) for a in arms for b in arms if a < b]
    vertices, edges, faces = {}, {}, set()
    def v(tag,i,a=-1):
        return (tag,i,a)
    def vertex(z,n):
        assert z not in vertices
        vertices[z] = n
    def edge(x,y,n=0):
        key = frozenset((x,y))
        assert len(key) == 2 and key not in edges
        edges[key] = n
    def face(*cycle):
        sides = frozenset(frozenset((x,y)) for x,y in zip(cycle,cycle[1:]+cycle[:1]))
        assert len(sides) == len(cycle) and sides not in faces and sides <= edges.keys()
        faces.add(sides)
    for a in arms:
        for i in range(max(t,2)):
            vertex(v('A',i,a),1)
            if i:
                edge(v('A',i-1,a),v('A',i,a),1)
    if t == 0:
        vertex(v('O',0),0)
        for a in arms:
            edge(v('O',0),v('A',0,a))
    for i in range(t):
        o = v('O',i)
        vertex(o,1)
        for a in arms:
            b,l,c,A = [v(tag,i,a) for tag in 'BLCA']
            vertex(b,1)
            vertex(l,2)
            vertex(c,0)
            edge(o,b,1)
            edge(b,l,1)
            edge(l,A,1)
            edge(b,c)
        for a,r in pairs:
            edge(v('C',i,a),v('C',i,r))
            face(v('C',i,a),v('B',i,a),o,v('B',i,r),v('C',i,r))
        if i:
            for a in arms:
                b,l,c,A = [v(tag,i,a) for tag in 'BLCA']
                b0,l0,c0,A0 = [v(tag,i-1,a) for tag in 'BLCA']
                edge(c0,c)
                edge(b0,l)
                face(b0,l0,A0,A,l)
                face(b0,l,b,c,c0)
            for a,r in pairs:
                face(v('C',i-1,a),v('C',i-1,r),v('C',i,r),v('C',i,a))
    for p in permutations(arms):
        def act(x):
            tag,i,a = x
            return tag,i,a if a == -1 else p[a]
        def map_edge(e):
            return frozenset(map(act,e))
        assert {act(x):n for x,n in vertices.items()} == vertices
        assert {map_edge(e):n for e,n in edges.items()} == edges
        assert {frozenset(map(map_edge,f)) for f in faces} == faces
    vcount = Counter(x for e in edges for x in e)
    ecount = Counter(e for f in faces for e in f)
    check = max([vcount[x]+n for x,n in vertices.items()] + list(map(len,faces)))
    degree = max(2+ecount[e]+n for e,n in edges.items())
    vb = {x:1<<j for j,x in enumerate(vertices)}
    eb = {e:1<<j for j,e in enumerate(edges)}
    r1 = rank(sum(vb[x] for x in e) for e in edges)
    r2 = rank(sum(eb[e] for e in f) for f in faces)
    betti = len(vertices)-r1,len(edges)-r1-r2,len(faces)-r2
    assert check <= 5 and degree <= 6 and betti == (1,0,max(0,t-1))
    print(t,len(vertices),len(edges),len(faces),*betti,check,degree)

if __name__ == '__main__':
    print('t V E F b0 b1 b2 check degree')
    for t in range(6):
        audit(t)
