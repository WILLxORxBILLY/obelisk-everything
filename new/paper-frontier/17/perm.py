from itertools import permutations,product,combinations
G=[(p,s) for p in permutations(range(4))for s in range(8)]
def mul(x,y):
 p,s=x;q,t=y
 return tuple(p[k]for k in q), t^sum((s>>k&1)<<j for j,k in enumerate(q))
def neg(x):return x[0],x[1]^15
def anti(a,b):return mul(a,b)==neg(mul(b,a))
def chi(x):
 p,s=x
 return sum(p[i]>p[j] for i,j in combinations(range(4),2))%2+2*(s.bit_count()%2)
triads=[(a,b,c)for a in G for b,c in combinations([x for x in G if anti(x,a)],2) if anti(b,c)]
assert all(chi(a)^chi(b)^chi(c)==0 for a,b,c in triads)
print(len(G),'representatives,',len(triads)//3,'unordered anticommuting triples')
