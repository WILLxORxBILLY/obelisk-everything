"""Blind terminal observations, without port names. Exact eight vertex isomorphism."""
from read import *
from collections import Counter,defaultdict
def canon(g,marks=()):
    mat=[[B(x,y) for y in g]for x in g]
    cols=[(int(i in marks),sum(row))for i,row in enumerate(mat)]
    blocks=[[i for i in range(8) if cols[i]==c]for c in sorted(set(cols))]
    z=max(tuple(mat[i][j] for i,j in comb(sum(p,()),2))
       for p in product(*(itertools.permutations(block)for block in blocks)))
    return tuple(sorted(cols)),z
def aut(g):
    mat=[[B(x,y) for y in g] for x in g]
    return [p for p in itertools.permutations(range(8)) if all(mat[p[i]][p[j]]==mat[i][j]for i,j in comb(range(8),2))]
def parity(s):
    a,b=s[0]>>6,s[0]>>2&3
    return int((a,b) not in [(1,2),(2,3),(3,1)])
def grade(s,b):
    g=decode(s,b)
    return sum(B(g[i],g[j])for i,j in comb(range(8),2))
def anonymity():
    d,codes,ans=targets()
    for n,b in banks.items():
        a=aut(b)
        print(n,'initial symmetry',len(a),'oriented hit orbit',len(set((p[2],p[3]) for p in a)))
        buckets=defaultdict(list)
        for s in d:
            x,y,f=cut(s);buckets[x,y,parity(s)].append(s)
        for cost in range(3):
            works=[]
            for mark in comb(range(8),cost):
                counts=Counter(len(set(canon(decode(s,b),mark)for s in group))for group in buckets.values())
                if not mark:print('Unmarked split',dict(counts));assert counts=={2:8,3:8}
                if counts=={3:16}:works.append(mark)
            if works:print('minimum marked subset',works);break
        for cost in range(5):
            works=[]
            for mark in comb(range(8),cost):
                dd=defaultdict(set)
                for s in d:dd[canon(decode(s,b),mark)].add(cut(s))
                if all(len(r)==1 for r in dd.values()):works.append(mark)
            if works:print('no colour promise, minimum marked subset',works);break
if __name__=='__main__':anonymity()
