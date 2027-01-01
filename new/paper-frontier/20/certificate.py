"""Independent noncrossing parse of the submitted tree words and all-column checks."""
from functools import lru_cache,reduce
from operator import xor
import networkx as nx,json
def graph(s):
    graph=nx.from_graph6_bytes(s.encode())
    return [sum(1<<i for i in graph[j]) for j in range(len(graph))]
def check(s,r,w):
    G=graph(s);W=[ord(a)-48 for a in w]
    assert all(0<=i<len(G)for i in W)
    X=[0]*len(G)
    for i in W:X[i]^=(1<<i)^reduce(xor,(v for j,v in enumerate(X)if G[i]>>j&1),0)
    assert X==[(r>>i&1)*r for i in range(len(G))]
    return G,W
def parse(s,r,w):
    G,W=check(s,r,w)
    @lru_cache(None)
    def go(i,j):
        if i==j:return 0,[]
        d,L=go(i+1,j)
        best=(d+1,[(i,i)]+L)
        for k in range(i+1,j):
            if W[i]!=W[k]:continue
            a,A=go(i+1,k);b,B=go(k+1,j)
            if a+b<best[0]:best=a+b,[(i,k)]+A+B
        return best
    d,T=go(0,len(W))
    assert d==7
    V=[];starts=[]
    for i,j in T:
        if i!=j:continue
        v=1<<W[i]
        for a,b in reversed(T):
            if a<i<b:v^=((v&G[W[a]]).bit_count()%2)<<W[a]
        V.append(v);starts.append(i)
    def mul(v):return reduce(xor,(g for i,g in enumerate(G)if v>>i&1),0)
    assert all((mul(v)&u).bit_count()%2==0 for v in V for u in V)
    assert len(set(V+[r]))==8
    assert all((x^y^r)in V+[r]for x in V for y in V)
    assert [reduce(xor,(v for v in V if v>>i&1),0)for i in range(len(G))]==[(r>>i&1)*r for i in range(len(G))]
    return dict(G=G,r=r,W=W,matches=T,V=V,leaves=starts)
if __name__=='__main__':
    def rows(f):return [line.split() for line in open(f)]
    items={s:parse(s,int(r),w) for s,r,_,k,w in rows('trees.txt')}
    rare={}
    for s,r,k,w in rows('rare20'):
        assert len(w)==int(k)
        check(s,int(r),w);rare[s]=len(w)
    assert len(rare)==2962 and sum(k>169 for k in rare.values())==156
    for f in ['top.txt','slides.txt','paired.txt']:
        for s,r,k,w in rows(f):
            assert len(w)==int(k)
            check(s,int(r),w)
            if f=='top.txt':rare[s]=min(rare[s],len(w))
    assert [s for s,k in rare.items()if k>169]==['J?AA@AOU@I?']
    assert len(items['J?AA@AOU@I?']['W'])==169
    for s,_,l,*words in rows('powers.txt'):
        if words:
            assert len(words[0])==int(l)
            check(s,items[s]['r'],words[0])
    print(json.dumps(list(items.values()),separators=(',',':')))

