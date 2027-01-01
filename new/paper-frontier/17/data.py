import networkx as nx,json,sys
from itertools import combinations
from functools import reduce
from operator import xor
def bit(x):return x.bit_count()%2
def basis(L):
    B={}
    for x in L:
        while x:
            i=x.bit_length()
            if i in B:x^=B[i]
            else:B[i]=x;break
    return B
def matrix(g):return [sum(1<<i for i in g[j])for j in range(len(g))]
def graph(s):return nx.from_graph6_bytes(s.encode())
def mul(G,x):return sum(bit(x&a)<<i for i,a in enumerate(G))
def orbit(h,G):
    Y={h};L=[h]
    for x in L:
        for i,g in enumerate(G):
            y=x^g
            if x>>i&1 and y not in Y:L.append(y);Y.add(y)
    return L
def run(h,G,w):
    x=b=0;steps=[[0,0,h]]
    for i in map(int,w):
        if (h>>i&1)^bit(x&G[i]):
            x^=1<<i;b^=bit((x&G[i])>>(i+1))
        steps.append([x,b,h^mul(G,x)])
    return steps
def panel(G):
    # Symplectic Gram isometry, found by extending a partial ordered frame.
    Y=sorted(set(mul(G,x)for x in range(512))-{0})
    section={mul(G,x):x for x in range(512)}
    def go(P):
        if len(P)==8:return P+[reduce(xor,P)]
        for y in Y:
            if all(bit(section[y]&z)for z in P) and len(basis(P+[y]))>len(P):
                a=go(P+[y])
                if a:return a
    P=go([])
    assert all(reduce(xor,[x for x in P if x>>i&1],0)==g for i,g in enumerate(G))
    return P
def reps(G):
    def q(x):return bit(x&(x>>5))
    def go(L):
        i=len(L)
        if i==9:return L
        for x in range(1,1024):
            if not q(x) and all(q(x^a)==(G[i]>>j&1)for j,a in enumerate(L)) and len(basis(L+[x]))>i:
                v=go(L+[x])
                if v:return v
    return go([])
def cases():
    for line,name in zip(open('winners.txt'),['first','second']):
        s,w=line.split();G=matrix(graph(s));r,=[x for x in range(1,512)if not mul(G,x)]
        Y=orbit(G[0],G);assert len(Y)==255 and len(w)==75
        P=panel(G);ans=[];signs=[];mass=[]
        for h in range(512):
            path=run(h,G,w);x,b,y=path[-1];assert x==r*bit(r&h) and y==h
            signs.append(b)
            if h in Y:mass.append(b)
        assert set(P)<=set(Y) and sum(signs[h] for h in P)%2==1
        data=[list(map(int,l.split()))for l in open(name+'.txt')]
        assert all(t[3]==0 for t in data[:-1])and data[-1][3]
        yield dict(s=s,g=G,r=r,w=w,p=P,ans=[signs[h]for h in P],minus=sum(mass),signs=signs,frames=data,reps=reps(G))
if __name__=='__main__':print(json.dumps(list(cases()),separators=(',',':')))
