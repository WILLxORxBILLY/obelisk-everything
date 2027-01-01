from data import *
from collections import Counter
from pathlib import Path
sys.path.insert(0,str(Path.cwd().parent/'16'))
import scan
def Q(G,x):return bit(x)^reduce(xor,[bit((x&G[i])>>i) for i in range(len(G)) if x>>i&1],0)
def roots(G):
    L=[1<<i for i in range(len(G))]
    for x in L:
        for i,g in enumerate(G):
            y=x^(1<<i)
            if bit(x&g) and y not in L:L.append(y)
    return L
def contains(G,H):
    L=roots(G)
    def go(A):
        j=len(A)
        if j==len(H):return A
        for x in L:
            if all(bit(mul(G,x)&v)==(H[j]>>i&1) for i,v in enumerate(A)):
                y=go(A+[x])
                if y:return y
    return go([])
E=matrix(nx.Graph([(0,1),(1,2),(2,3),(3,4),(2,5)]))
P=matrix(nx.path_graph(6))
assert len(roots(E))==36 and len(roots(P))==21 and len(basis(E))==6
assert set(roots(E))=={x for x in range(64) if Q(E,x)}
for h in range(1,64):
    assert any(x and not bit(x&h) for x in scan.generators(E,h)[0])
G=[16,28,98,2,3,68,36];print('E6 in CP16',contains(G,E));assert contains(G,E)
cnt=Counter();small=[]
for g in nx.graph_atlas_g():
    if len(g)!=6 or not nx.is_connected(g):continue
    G=matrix(g)
    if len(basis(G))==6:
        t=len(roots(G));cnt[t]+=1
        assert contains(G,{21:P,36:E}[t])
    if len(basis(G))==2 and not nx.is_bipartite(g):
        for h in scan.orbits(G):
            size,L=scan.spectrum(G,h)
            small.append((G,h,size,L))
print('six',cnt)
print('six rank two',len(small),max(max(x[-1]or[0])for x in small))
for line in open('res.txt'):
    if line.startswith('line '):
        g=graph(line.split()[1]);T=nx.inverse_line_graph(g)
        assert nx.is_tree(T) and len(T)==10 and nx.is_isomorphic(g,nx.line_graph(T))
print('all tree tests passed')
