# Two toy cells (4 hidden points each): do hidden-point permutations realise EVERY comparison-preserving label map,
# including all 15 turns, with a commuting (sign-free) word product?
import itertools
pts=list(itertools.product((0,1),repeat=4))           # hidden point = (value of X1,Z1,X2,Z2) as bits
labs=[l for l in itertools.product((0,1),repeat=4)]   # word label
B=lambda v,w:(v[0]*w[1]+v[1]*w[0]+v[2]*w[3]+v[3]*w[2])%2
val=lambda l,p:sum(a*b for a,b in zip(l,p))%2         # value of word l at hidden point p; product of words = XOR of values
add=lambda a,b:tuple((x+y)%2 for x,y in zip(a,b))
print('word product is label addition at every hidden point:',all(val(add(a,b),p)==(val(a,p)+val(b,p))%2 for a in labs for b in labs for p in pts))
ok=0
E4=[(1,0,0,0),(0,1,0,0),(0,0,1,0),(0,0,0,1)]
for a in labs[1:]:
    T=lambda x:add(x,a) if B(x,a) else x
    # need a permutation s of hidden points with val(l,s(p)) = val(T l,p)
    s={p:tuple(val(T(e),p) for e in E4) for p in pts}
    ok+= len(set(s.values()))==16 and all(val(l,s[p])==val(T(l),p) for l in labs for p in pts) and all(s[s[p]]==p for p in pts)
print('turns realised as order-2 permutations of the hidden points:',ok,'of 15')
