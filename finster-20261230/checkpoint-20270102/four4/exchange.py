"""Worlds that keep records.  For a kept J, a thing h, its record r and a c other to all three: is there a made u whose four-act move exchanges two of the sure things h, r, h+r+J and keeps the third, J and c?"""
import collections,itertools,random,sys
sys.argv=['x']; src=open('kept.py').read(); exec(src[:src.index("T=collections.Counter()\nfor G in graph_atlas_g")]); rnd=random.Random(7); T=collections.Counter()
def run(G,name,cap):
    made,kinds,w=world(G); M=sorted(made); turn=lambda a,x:x^a if w(a,x) else x; P=[]
    if not sides(M,w): return
    for J in M:
        A=[v for v in M if v!=J and not w(J,v)]
        for h,r in itertools.combinations(A,2):
            if w(h,r) or h^r^J not in made: continue
            P+= [(J,h,r,c) for c in M if w(c,J) and w(c,h) and w(c,r)]
    if len(P)>cap: P=rnd.sample(P,cap)
    for J,h,r,c in P:
        g=h^r^J; res=[]
        for x,y,z in ((h,r,g),(h,g,r),(r,g,h)):
            ok=False
            for u in M:
                if w(u,x) and w(u,y) and not w(u,J) and w(u,c):
                    f=lambda v:turn(u,turn(x,turn(y,turn(u,v)))); ok=f(x)==y and f(y)==x and f(z)==z and f(J)==J and f(c)==c; break
            res.append(ok)
        T[(name,'exchange thing-record, thing-agree, record-agree: %s'%res)]+=1
for G in graph_atlas_g():
    if len(G)==6 and nx.is_connected(G): run(G,'six things',400)
for n,a in (('E7',(1,2,3)),('E8',(1,2,4))): run(tree(*a),n,400)
[print(*k,':',v) for k,v in T.items()]
