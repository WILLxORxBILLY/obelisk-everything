"""Binary masks, least significant coordinate first. Matrices listed by columns."""
from itertools import product,combinations
from functools import reduce
from operator import xor
from collections import Counter
import csv,json,subprocess,hashlib
E='2b2d9ef66a8a87ebc51878d7e3932691e4f7b202:new/entropy-geometric-frontier-20261228/marked/'
D=[32,16,8,52,10,9]
F=[1,1,2,4,8,8]
J=[36,20,11,4,2,1]
H=[2,1,8,4]
five=[140,538,553,708,884]
def add(L):return reduce(xor,L,0)
def dot(x,y):return (x&y).bit_count()&1
def base(n):return [1<<i for i in range(n)]
def lin(C,x):return add(v for i,v in enumerate(C) if x>>i&1)
def transpose(C):return [sum(dot(x,v)<<i for i,x in enumerate(C)) for v in base(len(C))]
def tab(C):return [lin(C,j) for j in range(1<<len(C))]
def rank(C):
    p={}
    for x in C:
        while x and x.bit_length() in p:x^=p[x.bit_length()]
        if x:p[x.bit_length()]=x
    return len(p)
def form(e):return J+[1<<(6+(i^1)) for i in range(e)]
def B(x,y):return dot(lin(J,x&63),y)^dot(((x>>6&0x55555555)<<1)^((x>>7)&0x55555555),y>>6)
def walk(w,x):
    for a in w:x^=B(a,x)*a
    return x
def ej(x):return ((x&0x55555555)<<1)^((x>>1)&0x55555555)
def hit(x,y):return dot(ej(x),y)
def lift(I):return [(a&63)^(lin(I,a>>6)<<6) for a in five]
def gram(Is):
    V=sum(Is,[])
    return [sum(hit(v,w)<<i for i,v in enumerate(V)) for w in V]
def sections(G):
    # Isometric realization of an alternating Gram matrix, retaining its rank exactly.
    n=len(G);L=[0]*n;G=list(G);j=0
    assert G==transpose(G) and not any(x>>i&1 for i,x in enumerate(G))
    while any(G):
        a=next(i for i,x in enumerate(G) if x)
        b=G[a].bit_length()-1
        x,y=G[b],G[a]
        for i in range(n):
            L[i]^=((x>>i&1)+2*(y>>i&1))<<j
            G[i]^=(x>>i&1)*y^(y>>i&1)*x
        j+=2
    return [L[i:i+4] for i in range(0,n,4)]
def stack(n,C):
    W=[[None]*n for _ in range(n)]
    for i in range(n):W[i][i]=H
    for (i,j),c in zip(combinations(range(n),2),C,strict=True):
        W[i][j]=c;W[j][i]=transpose(c)
    return [sum(W[i][j][k]<<(4*i) for i in range(n)) for j in range(n) for k in range(4)]
d,f=tab(D),tab(F)
N=[x^d[x] for x in range(64)]
def get(s):return subprocess.check_output(['git','show',E+s])
def packet():
    file=get('packet.csv')
    assert hashlib.sha256(file).hexdigest()=='109816946c239d831c51d0b16342b1e389bd2607bcdd2091d249f1fddd78c034'
    X=[r for r in csv.DictReader(file.decode().splitlines()) if r['name']=='286']
    s=[int(x['original'])<0 for x in X]
    for i,r in enumerate(X):
        x=sum(s[(i+j)%512]<<k for k,j in enumerate([0,4,2,8,6,10]))
        assert int(r['phase'])==i and int(r['X6'])==x and int(r['weight'])==1
        assert int(r['four_slide'])==(-1)**dot(51,x)
    return [int(r['X6']) for r in X]
def Q(x):return dot(x,51)^dot(x>>4,x&3)^(((x>>2)&1)&(x>>3&1))
def colour(F,x,y,J):
    return add(v for v in F if dot(lin(J,x),v) and dot(lin(J,y),v))
def origin(n,start):
    b=J if n==6 else [22,41,73,134,97,146,148,104]
    worlds=[base(n),[14,13,11,7]+base(n)[4:]]
    cols=[tuple(dot(v,x) for x in start) for T in worlds for v in T]
    rounds=[]
    while True:
        groups=[[i for i,c in enumerate(cols) if c==k] for k in sorted(set(cols)) if any(k)]
        sig=[sum(int(i>=n) for i in G) for G in groups]
        rounds.append([[len(G)-s,s] for G,s in zip(groups,sig)])
        def edge(i,j):return (i//n==j//n) and dot(lin(b,worlds[i//n][i%n]),worlds[j//n][j%n])
        W=[c+tuple(sum(edge(i,j) for j in G)%2 for G in groups) for i,c in enumerate(cols)]
        if len(set(W)-{(0,)*len(W[0])})==len(groups):break
        cols=W
    vals=[]
    for T in worlds:
        x,y=start[:2];s=colour(T,x,x,b);t=colour(T,x,y,b)
        vals.append([s,t,dot(lin(b,s),t)])
    return dict(n=n,start=start,rounds=rounds,visible=any((l+r)%2 for l,r in rounds[-1]),pools=vals)
