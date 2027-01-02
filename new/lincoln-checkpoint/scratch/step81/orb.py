# four counts, checked by orbits: records up to 5 items, one marked ordered pair
import itertools, collections
B=lambda x,y:int(x and y and x!=y); T=lambda a,x:x^a if B(x,a) else x
def orbit(R,u,v):
    s=(tuple(sorted(R)),u,v); seen={s}; fr=[s]
    while fr:
        R,u,v=fr.pop()
        for a in (1,2,3):
            t=(tuple(sorted(T(a,x) for x in R)),T(a,u),T(a,v))
            if t not in seen: seen.add(t); fr.append(t)
    return min(seen)
c=collections.defaultdict(set); o=collections.defaultdict(set); sil=set()
for n in range(6):
    for R in itertools.combinations_with_replacement(range(4),n):
        for u in range(4):
            for v in range(4):
                if B(u,v): k=(R.count(0),R.count(u),R.count(v),R.count(u^v)); w=orbit(R,u,v); c[k].add(w); o[w].add(k)
                elif n==0: sil.add(orbit(R,u,v))
print('other pairs: counts <-> orbits one to one:',all(len(x)==1 for x in c.values()) and all(len(x)==1 for x in o.values()),len(c),'| kinds of silent pair a blind law can treat differently:',len(sil),'so blind choice-free laws:',2**(len(sil)+1))
