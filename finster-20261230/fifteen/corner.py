"""Two cells, 15 kinds, beside the kept J.  All shuffles that keep the comparing (made by turns).  For each record (h, r): which sure thing does each five mark,
what does a shuffle that keeps the record do to the fives, and what stays if thing and record may also be exchanged?"""
import itertools,collections
w=lambda a,b:sum(((a>>2*i&1)*(b>>2*i+1&1)+(a>>2*i+1&1)*(b>>2*i&1)) for i in range(2))&1; V=range(1,16)
gens=[tuple((x^a if w(a,x) else x) for x in V) for a in V]; G={tuple(V)}; new=list(G)
while new:
    g=new.pop()
    for k in gens:
        n=tuple(k[y-1] for y in g)
        if n not in G: G.add(n); new.append(n)
fives=[frozenset(f) for f in itertools.combinations(V,5) if all(w(a,b) for a,b in itertools.combinations(f,2))]
im=lambda g,f:frozenset(g[x-1] for x in f); T=collections.Counter()
axes=lambda f,c:frozenset(frozenset((u^v,u^v^c)) for u,v in itertools.combinations(f-{c},2))
for h in V:
    for r in V:
        if h==r or w(h,r): continue
        m={c:[f for f in fives if c in f] for c in (h,r,h^r)}; T['fives that mark thing, record, agree: %d %d %d'%tuple(len(m[c]) for c in (h,r,h^r))]+=1
        K=[g for g in G if g[h-1]==h and g[r-1]==r]; X=[g for g in G if g[h-1]==r and g[r-1]==h]
        T['shuffles that keep the record: %d, that exchange thing and record: %d, and these keep "agree": %s'%(len(K),len(X),all(g[(h^r)-1]==h^r for g in X))]+=1
        for c,n in ((h,'thing'),(r,'record'),(h^r,'agree')):
            a,b=m[c]; T['the two fives that mark %s: exchanged by a shuffle that keeps the record %s, same three axes %s'%(n,any(im(g,a)==b for g in K),axes(a,c)==axes(b,c))]+=1
print('all shuffles',len(G),' fives',len(fives)); [print(k,':',v) for k,v in sorted(T.items())]
