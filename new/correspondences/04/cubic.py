from itertools import combinations,permutations,product
from functools import reduce
from operator import xor
from collections import Counter,defaultdict
def add(xs):return reduce(xor,xs,0)
def p(x):return x.bit_count()%2
def dot(x,y):return p(x&y)
def pack(xs):return sum(b<<i for i,b in enumerate(xs))
def act(rows,x):return pack(dot(x,r) for r in rows)
E=[1<<i for i in range(6)]
T=list(combinations(E[:5],3))
def q(x):return (x&31)^(31 if x&32 else 0)
def row(x,y,z):
    a,b,c=map(q,(x,y,z))
    return pack(add(dot(a,i)*dot(b,j)*dot(c,k) for i,j,k in permutations(t)) for t in T)
queries={row(*t):t for t in combinations(range(1,32),3)}
del queries[0]
Q=[(1,2,4),(3,5,8),(3,5,16),(3,9,17),(5,9,17)]
R=[row(*t) for t in Q]
coeff={(i,j):[row(i,j,k) for k in E] for i in E for j in E}
def maps(d):
    b={i:[act(coeff[i,j],d)^(i&j) for j in E] for i in E}
    def reuse(x):
        a=[add(b[i][j] for i in E if x&i) for j in range(6)]
        return all(act(a,c)==c for c in a)
    return reuse
G=[];F=[]
for d in range(1024):
    ok=maps(d)
    if all(map(ok,E)):
        (G if all(ok(i+j) for i,j in combinations(E,2)) else F).append(d)
index={act(R,d):d for d in G}
D=[d^index[act(R,d)] for d in F]
from functools import lru_cache
S=R+[62]
def span(i):return add(r for j,r in enumerate(S) if i>>j&1)
rows=sorted(set(queries)&set(map(span,range(64))))
w=sorted(G+list({next(x for x in F if act(R,x)==i) for i in [0,7]}))
masks={r:pack(dot(x,r) for x in w) for r in rows}
N=(1<<34)-1
@lru_cache(None)
def solve(a,b,n,used=tuple(R)):
    if (a|b).bit_count()<=1:return -(a|b).bit_length()  # -1..-34 labels, 0 impossible
    if (n+1)*a.bit_count()+b.bit_count()>1<<n or not n:return None
    for r,m in masks.items():
        if r in used:continue
        z=[]
        for t in [N^m,m]:
            c=solve(a&t,(b&t)|(a&~t),n-1,used+(r,))
            if c is None:break
            z.append(c)
        else:return [r,*z]
tree=[]
for i in range(32):
    a=pack(act(R,d)==i for d in w)
    b=pack((act(R,d)^i).bit_count()==1 for d in w)
    tree.append(solve(a,b,4))
def decode(ask):
    node=tree[pack(ask(r) for r in R)]
    while isinstance(node,list):
        node=node[1+ask(node[0])]
    if not node:raise ValueError('inconsistent replies')
    return w[-1-node]
B=[36,20,11,4,2,1]
def dual(i):return next(x for x in range(64) if act(B,x)==i)
def echo(frame,r):
    x,y,z=map(dual,queries[r])
    def turn(v,u):return u^(v*dot(act(B,v),u))
    L=act(B,x)
    Y=add(turn(v,turn(x,turn(v,y)))^y for v in frame)^(x*dot(act(B,L),y))^(L*dot(act(B,x),y))
    return dot(act(B,z),Y)^p(act(B,x)&act(B,y)&act(B,z))
def atoms(d):
    def mul(x,y):return add((i&j)^act(coeff[i,j],d) for i in E if x&i for j in E if y&j)
    return [x for x in range(1,64) if all(mul(x,y) in (0,x) for y in E)]
