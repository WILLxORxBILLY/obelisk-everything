"""Integral presentation of normalized bar chains modulo boundaries. No GAP or CAS."""
from itertools import product
from math import prod
from collections import Counter
assert __debug__

# g1^a g2^b g3^c g5^d, as (a,b,c,d).
G=list(product(range(2),range(8),range(2),range(2)))
def times(x,y):
    a,b,c,d=G[x]
    A,B,C,D=G[y]
    return G.index((a^A,(b*(3**A)+B*(5**c))%8,c^C,d^D^(A*c)))

N=range(64)
M=[[times(x,y) for y in N] for x in N]
assert all(M[M[x][y]][z]==M[x][M[y][z]] for x,y,z in product(N,repeat=3))
inv=[M[x].index(0) for x in N]
g=[None,32,4,2,8,1,16]
squares=[0,0,4,0,6,0,0]
for i in range(1,7):
    assert M[g[i]][g[i]]==(g[squares[i]] or 0)
    for j in range(1,i):
        d={(2,1):4,(3,1):5,(4,1):6,(3,2):6}.get((i,j),0)
        assert M[g[i]][g[j]]==M[M[g[j]][g[i]]][g[d] or 0]

# Kill tree edges [x|g] giving the first word for each new group element.
gens=g[1:4]
tree={0:None}
order=[0]
for x in order:
    for a in gens:
        y=M[x][a]
        if y not in tree:
            tree[y]=(x,a)
            order.append(y)
assert len(order)==64
slots=[(x,a) for x in N if x for a in gens if (x,a) not in tree.values()]
index={s:k for k,s in enumerate(slots)}

def add(v,w,c=1):
    for i,n in w.items():
        v[i]=v.get(i,0)+c*n
        if not v[i]: del v[i]
    return v

T=[[{} for _ in N] for _ in N]
for x,a in slots:T[x][a]={index[x,a]:1}
for y in order[1:]:
    b,a=tree[y]
    if b==0:continue
    for x in N:
        T[x][y]=add(add(T[x][b].copy(),T[M[x][b]][a]),T[b][a],-1)

# Integer echelon by Euclidean pivot exchanges. Each replacement is unimodular.
piv={}
def insert(v):
    while v:
        j=min(v)
        if v[j]<0:v={i:-n for i,n in v.items()}
        if j not in piv:
            piv[j]=v
            return
        w=piv[j]
        if v[j]<w[j]:
            piv[j],v=v,w
            w=piv[j]
        add(v,w,-(v[j]//w[j]))
for x,y,a in product(N,N,gens):
    v=add(T[x][y].copy(),T[M[x][y]][a])
    add(v,T[y][a],-1)
    insert(add(v,T[x][M[y][a]],-1))

def reduce_row(v):
    w=v.copy()
    for j in sorted(piv):
        if j in w:add(w,piv[j],-(w[j]//piv[j][j]))
    return w
def handle(pairs):
    x=0;w={}
    for a,b in pairs:
        for s,sgn in ((a,1),(b,1),(a,-1),(b,-1)):
            if sgn==-1:
                add(w,T[s][inv[s]],-1)
                s=inv[s]
            add(w,T[x][s])
            x=M[x][s]
    return x,w
def surface(pairs):
    x,w=handle(pairs)
    assert x==0
    return w
tau=surface([(g[1],g[5])])
gamma=surface([(g[3],g[2]),(g[4],g[1])])
def key(v):return tuple(sorted(reduce_row(v).items()))
tag={key({}):'0',key(tau):'tau',key(gamma):'gamma',key(add(tau.copy(),gamma)):'both'}
bound=prod(v[j] for j,v in piv.items())
print('presentation',len(slots),'pivots',len(piv),'minor',bound)
print('residues',tag)
assert len(tag)==bound==4 and len(slots)-len(piv)==3
for v in (tau,gamma):assert not key(add(v.copy(),v))
torus=Counter(tag[key(surface([(x,y)]))] for x,y in product(N,N) if M[x][y]==M[y][x])
print('commuting pairs',sorted(torus.items()))
assert set(torus)=={'0','tau'}
print('H2 = C2 x C2, cumulative dimensions 0 1 2, optimal cost 3 + 5 = 8')
# Group open handles by endpoint and reduced chain before gluing.
hist=Counter()
for x,y in product(N,N):
    z,w=handle([(x,y)])
    hist[z,key(w)]+=1
genus2=Counter()
for (a,l),i in hist.items():
    for (b,r),j in hist.items():
        if M[a][b]==0:
            v=add(add(dict(l),dict(r)),T[a][b])
            genus2[tag[key(v)]]+=i*j
assert len(genus2)==4
print('genus 2 labelled backgrounds',sorted(genus2.items()))
assert sum(genus2.values())==2523136
def join(s,t):
    a,l=s;b,r=t
    return M[a][b],key(add(add(dict(l),dict(r)),T[a][b]))
states={(0,())}
for _ in range(64):
    ext=states|{join(x,y) for x in states for y in hist}
    if ext==states:break
    states=ext
assert all(join(x,y) in states for x in states for y in hist)
print('reachable states',len(states),'distinct handle increments',len(hist))
e=(0,())
def power(s,n):
    t=e
    for _ in range(n):t=join(t,s)
    return t
assert all(join(x,y)==join(y,x) for x,y in product(states,repeat=2))
print('kernel sizes for powers 2,4,8', [sum(power(a,n)==e for a in states) for n in (2,4,8)])
for z in (g[4],g[5]):
    n=4 if z==g[4] else 2
    print('lift of',G[z],'power',n,sorted({tag[power(a,n)[1]] for a in states if a[0]==z}))
assert len(states)==32 and len(hist)==28
assert all(power(a,4)==e for a in states)
assert all(tag[power(a,2)[1]]=='tau' for a in states if a[0]==g[5])
def pick(z):
    return min(x for x in states if x[0]==z)
u,v=pick(g[4]),pick(g[5])
coords={}
for a,b,c,d in product(range(4),range(2),range(2),range(2)):
    t=join(power(u,a),power(v,b))
    t=join(t,(0,key(add(tau.copy() if c else {},gamma if d else {}))))
    coords[t]=(a,b,c,d)
assert len(coords)==32
for t,y in product(states,repeat=2):
    a,b,c,d=coords[t];h,i,j,l=coords[y]
    assert coords[join(t,y)]==((a+h)%4,b^i,c^j^(b&i),d^l)
print('law verified on 1024 state pairs. tau carry on second endpoint bit')
if __name__=='__main__' and '--data' in __import__('sys').argv:
    import json
    print(json.dumps(sorted([*coords[s],w] for s,w in hist.items())))
