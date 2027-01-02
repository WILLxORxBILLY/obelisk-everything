"""All symmetric charge-valued rules on positive pairs in the binary plane."""
from itertools import product,combinations
if not __debug__: raise RuntimeError('Assertions required')
V=range(4)
def B(x,y):return int(bool(x and y and x!=y))
edges=list(combinations([1,2,3],2))
def G(rule,x,y):return rule[edges.index(tuple(sorted((x,y))))]
def local(rule):
    return all(B(y,p)!=B(z,p) or B(G(rule,x,y),p)==B(G(rule,x,z),p)
               for x,y,z,p in product(V,repeat=4) if B(x,y) and B(x,z))
def leaves(rule):
    return any(G(rule,x,y) not in (0,x,y) for x,y in edges)
rules=list(product(V,repeat=3))
L=[r for r in rules if local(r)]
A=[r for r in L if 0 not in r]
U=[r for r in A if len(set(r))>1]
assert set(L)=={(c,c,c) for c in V}|{tuple(c^x^y for x,y in edges) for c in V}
assert len(A)==4 and all(map(leaves,A))
assert U==[(3,2,1)]
print('Edges',edges)
print('Symmetric',len(rules),'local',len(L),'local active',len(A),'also varying',len(U))
for r in L:print(r,'active',0 not in r,'departure',leaves(r))
assert not local((1,1,2)) and not leaves((1,1,2))
assert local((2,3,0)) and not leaves((2,3,0))
print('Only varying active local rule',U[0])
