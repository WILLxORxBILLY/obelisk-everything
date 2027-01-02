"""In E6: keep J, take each five whose sum is J, and each of its corners w as the sure one.  Are the kinds left beside J and w just the three pairings of the other four?  And how do records mark?"""
import itertools,sys,collections
sys.argv=['x']; src=open('keptwo.py').read(); exec(src[:src.index("def biggest")])
made,kinds,w=world(tree(1,2,2)); T=collections.Counter()
for J in sorted(made):
    A=[v for v in made if v!=J and not w(J,v)]
    F=[f for f in itertools.combinations(A,5) if all(w(a,b) for a,b in itertools.combinations(f,2))]
    for f in F:
        s=0
        for x in f: s^=x
        T['sum of the five is J: %s'%(s==J)]+=1
        for c in f:
            S=(0,J,c,J^c); left={min(v^s for s in S) for v in kinds if not w(J,v) and not w(c,v) and v not in S}
            o=[x for x in f if x!=c]; T['three kinds left = the three pairings: %s'%(left=={min(o[0]^x^s for s in S) for x in o[1:]})]+=1
    L=[(h,r,h^r^J) for h,r in itertools.combinations(A,2) if not w(h,r)]; L={frozenset(x) for x in L}
    for f in F:
        for a,b in itertools.combinations(L,2):
            sure=all(not w(x,y) for x in a for y in b); T['two records, both can be sure: %s, same corner: %s'%(sure,a&set(f)==b&set(f))]+=1
[print(k,':',v) for k,v in sorted(T.items())]
