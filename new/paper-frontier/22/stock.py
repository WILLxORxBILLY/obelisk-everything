"""Positive product DAGs. Grade indices are zero-based bit positions."""
import itertools as it, json
from functools import reduce
from operator import xor
from pathlib import Path
G=[288,576,1152,768,512,1025,2,1028,9,26,164]
r=1181
W=[ord(t)-48 for t in Path('../20/trees.txt').read_text().splitlines()[2].split()[-1]]
def p(x):return x.bit_count()&1
def bits(x):
    while x:
        t=x&-x
        yield t.bit_length()-1
        x-=t
def dot(g,x,y):return p(reduce(xor,(g[i] for i in bits(x)),0)&y)
def eta(g,x,y):return p(x&y)^reduce(xor,(p(g[i]&y&((1<<i)-1))for i in bits(x)),0)
def q(g,x):return eta(g,x,x)
def span(s):
    v=[0]
    for a in s:v+=[x^a for x in v]
    return v
def rank(S):
    d={}
    for a in S:
        while a:
            i=a.bit_length()
            if i in d:a^=d[i]
            else:d[i]=a;break
    return len(d)
def closure(g):
    tree={1<<i:() for i in range(len(g))}
    dep={x:0 for x in tree}
    while True:
        a=list(tree)
        for x,y in it.combinations(a,2):
            if x^y not in tree and dot(g,x,y):
                tree[x^y]=(x,y)
                dep[x^y]=max(dep[x],dep[y])+1
        if len(a)==len(tree):return tree,dep
def find():
    tree,d=closure(G)
    assert len(tree)==1023 and not r in tree
    best=10**4; out=None
    for a,b,c in it.combinations([x for x in tree if d[x]<=3],3):
        if dot(G,a,b) or dot(G,a,c) or dot(G,b,c):continue
        U=span([a^r,b^r,c^r])
        if len(set(U))!=8:continue
        V=[r^u for u in U[1:]]
        if max(d[v] for v in V)>5:continue
        D={}
        def need(x):
            if x not in D and tree[x]:
                for y in tree[x]:need(y)
                D[x]=tree[x]
        for v in V:need(v)
        cost=10*len(D)+max(d[v]for v in V)
        if cost<best:
            best=cost;out=V,D
    return out
def lift(g,r,V):
    assert rank(V)==4 and len(set(V))==7 and r not in V and q(g,r)
    assert all(q(g,x) and not any(dot(g,x,y) for y in V+[r]) for x in V)
    U=span([V[i]^r for i in [0,1,3]])
    assert V==[r^u for u in U[1:]]
    prod={0:1};actions=[]
    for j,a in enumerate(V,1):
        z=r;flip=1
        for i in bits(j):
            u=U[1<<i];flip^=eta(g,z,u);z^=u
        assert z==a
        actions.append(flip)
        for x,n in list(prod.items()):
            prod[x^a]=prod.get(x^a,0)+(-1)**(flip^eta(g,x,a))*n
    assert {x:n for x,n in prod.items() if n}=={0:8,r:8}
    return actions
def run(g,y,V):
    x=0
    for a in V:
        if p(a&y)^dot(g,a,x):x^=a
    return x
def fixed():
    V,D=find(); F=lift(G,r,V)
    for y in range(2048):
        assert run(G,y,V)==p(r&y)*r
    bad=[sum(run(G,y,V[:j]+V[j+1:])!=p(y&r)*r for y in range(2048))for j in range(7)]
    assert bad==[1024]*7
    return dict(g=G,r=r,word=W,roots=V,dag=[[x,y,z]for z,(x,y)in D.items()],reverse=F,failures=bad)
if __name__=='__main__':print(json.dumps(fixed(),separators=(',',':')))
