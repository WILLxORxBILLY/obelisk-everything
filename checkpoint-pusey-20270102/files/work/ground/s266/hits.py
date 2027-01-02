import collections
src=open('/home/user/obelisk-everything/framework-20261223/checks/StillScan.py',encoding='utf8').read(); exec("import numpy as np, itertools, collections\n"+src[src.index("W=[(1,0)"):src.index("ORD=list(")])
B={'pair':{(0,0,0),(0,0,1)},'three':{(0,0,0),(0,0,1),(0,1,1)},'five':{(0,0,0),(0,1,0),(0,1,1),(0,-1,0),(0,-1,1)},'six at rest':{(0,0,3),(0,0,4),(0,1,2),(1,0,5),(1,1,0),(1,1,1)}}
for nm,s0 in B.items():
    c=collections.Counter(); ex={}
    for i in range(6):
        for x in range(-12,13):
            for y in range(-12,13):
                if not 64<=sq(x,y)<=100 or (x,y,i) in s0: continue
                s=set(s0)|{(x,y,i)}
                for n in range(50): s=go(links(s))
                G=groups(s,9); k=tuple(sorted((len(g) if len({z[2] for z in g})>1 else 1 for g in G for _ in ([0] if len({z[2] for z in g})>1 else g)),reverse=True)); c[k]+=1; ex.setdefault(k,(x,y,i))
    print(nm,'hit by one: groups after 50 beats',dict(c.most_common(8)),'e.g.',{k:v for k,v in ex.items() if max(k)==1 or k==min(ex)})
