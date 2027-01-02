"""Two cells beside the kept J (15 kinds, 720 shuffles).  For each record line L and each act u: how many of the three does u leave alone?
Then: what do the shuffles that keep L and u do to the three, and are the three space words of the one left alone just: before, act, after?"""
src=open('corner.py').read(); exec(src[:src.index("fives=")]); T=collections.Counter()
L={frozenset((h,r,h^r)) for h in V for r in V if h!=r and not w(h,r)}; t=lambda a,x:x^a if w(a,x) else x
for l in L:
    for u in V:
        alone=[x for x in l if not w(u,x)]
        if len(alone)==3: T['act touches none']+=1; continue
        c,=alone; x,y=l-{c}; K=[g for g in G if g[u-1]==u and frozenset(g[i-1] for i in l)==l]; ax={frozenset((v,v^c)) for v in V if v!=c and not w(v,c)}
        T['act leaves just one alone; shuffles that keep line and act: %d; they all keep that one: %s; some exchange the two others: %s'%(len(K),all(g[c-1]==c for g in K),any(g[x-1]==y for g in K))]+=1
        T['three space words = before, act, after: %s; old and new line share just the one: %s'%(ax=={frozenset((v,v^c)) for v in (x,u,x^u)},l&{t(u,z) for z in l}=={c})]+=1
print('lines',len(L)); [print(k,':',v) for k,v in T.items()]
