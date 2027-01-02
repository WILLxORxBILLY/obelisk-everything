import itertools
def relation(edges, internal):
    # vertices: 'x','b','p0','p1','p2' plus internal names; palette fixed 0,1,2; x any, b any (constraints decide)
    out=set()
    for x in range(3):
        for b in range(3):
            for cols in itertools.product(range(3),repeat=len(internal)):
                col={'x':x,'b':b,'p0':0,'p1':1,'p2':2}; col.update(zip(internal,cols))
                if all(col[u]!=col[v] for u,v in edges): out.add((x,b)); break
    return out
G={
 0:(['w1','w2'],[('b','p2'),('w1','x'),('w1','b'),('w1','p2'),('w2','x'),('w2','b'),('w2','p1')]),
 1:(['y','w1','w2'],[('y','p2'),('w1','x'),('w1','y'),('w1','p2'),('w2','x'),('w2','y'),('w2','p0'),('b','y'),('b','p2')]),
 2:(['y','w1','w2','w3','w4'],[('y','p0'),('w1','x'),('w1','y'),('w1','p0'),('w2','x'),('w2','y'),('w2','p1'),
     ('b','p2'),('w3','y'),('w3','b'),('w3','p2'),('w4','y'),('w4','b'),('w4','p0')]),
}
for a,(internal,edges) in G.items():
    want={(x,0 if x==a else 1) for x in range(3)}
    print("a =",a,"relation:",sorted(relation(edges,internal)),"== wanted:",relation(edges,internal)==want)
