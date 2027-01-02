# Smallest worlds of kinds. U = n kinds; D(a,b) in 0,1, not asked to be the same both ways; t = what a made thing is to w, from its makers.
# Whenever u is other to v some kind c must be there with D(c,w) = t(D(u,w),D(v,w)) for all w.  Demands, each can be left out:
#  self: every kind gives itself the answer 0.   quiet: t(0,0)=0.   tn: c told from nothing by u, v.   tu, tv: c told from u, and from v, by u, v.
import itertools
def search(n,drop,want):
    cells=[(i,j) for i in range(n) for j in range(n)]
    for bits in itertools.product((0,1),repeat=len(cells)):
        D=[list(bits[i*n:(i+1)*n]) for i in range(n)]
        if 'self' not in drop and any(D[i][i] for i in range(n)): continue
        oth=[(u,v) for u in range(n) for v in range(n) if u!=v and D[u][v]]
        if not oth: continue
        for k in range(16):
            t=lambda a,b: k>>(2*a+b)&1
            if 'quiet' not in drop and t(0,0): continue
            m={}; ok=True
            for u,v in oth:
                row=[t(D[u][w],D[v][w]) for w in range(n)]
                me=(row[u],row[v])
                if 'tn' not in drop and me==(0,0): ok=False
                elif 'tu' not in drop and me==(D[u][u],D[u][v]): ok=False
                elif 'tv' not in drop and me==(D[v][u],D[v][v]): ok=False
                elif row not in D: ok=False
                if not ok: break
                m[u,v]=D.index(row)
            if ok:
                sym=all(D[i][j]==D[j][i] for i in range(n) for j in range(n)); xor=(k==6)
                if want(sym,xor,D): return n,D,[[t(a,b) for b in (0,1)] for a in (0,1)],m
    return None
for drop in [(),('quiet',),('self',),('tn',),('tu',),('tv',),('tu','tv')]:
    for name,want in (('not the same both ways',lambda s,x,D: not s),('same both ways, another rule',lambda s,x,D: s and not x),('same both ways, the sum',lambda s,x,D: s and x)):
        r=None
        for n in (2,3,4):
            r=search(n,drop,want)
            if r: break
        print('left out',drop or '(nothing)','|',name,':',r if r else 'none up to 4 kinds')
