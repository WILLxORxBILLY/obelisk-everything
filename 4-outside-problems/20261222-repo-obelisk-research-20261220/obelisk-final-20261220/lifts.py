from itertools import product
G=list(range(4))
def w(a,b,c): return (a&1)&(b>>1)&(c>>1)
assert all(not (w(b,c,d)^w(a^b,c,d)^w(a,b^c,d)^w(a,b,c^d)^w(a,b,c)) for a,b,c,d in product(G,repeat=4))
for s in (1,2,3):
 assert all(w(a,b,c)==int(s==3 and a==b==c==3) for a,b,c in product([0,s],repeat=3))
print('256 pentagons and three restrictions pass. H trivial, section trivial, diagonal triple -1.')
