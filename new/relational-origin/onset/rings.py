"""All labelled complete-menu comparison tables. Delete every transient SCC.
The state (g,i,j) records a hit due to be tried, not a mark in the table."""
from itertools import combinations, permutations
from collections import Counter
from math import comb, factorial
import sys
sys.setrecursionlimit(100000)

def enumerate_graph(n):
    V=range(n)
    edges=list(combinations(V,2))
    bits={p:1<<k for k,p in enumerate(edges)}
    bits.update({(b,a):b0 for (a,b),b0 in list(bits.items())})
    arcs=list(permutations(V,2))
    def node(g,i,j):return (g*n+i)*n+j
    def decode(q):return q//n//n,q//n%n,q%n
    # Include unbalanced and transient hits too.
    adj={}
    for g in range(1<<len(edges)):
        nb=[[k for k in V if k!=i and g&bits[i,k]] for i in V]
        for i in V:
            for j in nb[i]:
                delta=sum(bits[j,k] for k in nb[i] if k!=j)
                new=delta&~g
                if new.bit_count()!=1:continue
                a,b=edges[new.bit_length()-1]
                adj[node(g,i,j)]=(node(g^delta,a,b),node(g^delta,b,a))
    # Tarjan. All edges inside a nontrivial SCC lie on a directed cycle.
    index={};low={};stack=[];live=set();sizes=Counter();cores=set()
    def visit(u):
        index[u]=low[u]=len(index)
        stack.append(u);live.add(u)
        for v in adj[u]:
            if v not in adj:continue
            if v not in index:
                visit(v);low[u]=min(low[u],low[v])
            elif v in live:low[u]=min(low[u],index[v])
        if low[u]==index[u]:
            cc=set()
            while True:
                v=stack.pop();live.remove(v);cc.add(v)
                if v==u:break
            if len(cc)==1:
                assert u not in adj[u]
                return
            sizes[len(cc)]+=1
            for p in cc:
                q,=cc.intersection(adj[p])
                assert q%n==p%n
            cores.update(cc)
    for u in adj:
        if u not in index:visit(u)
    # Independently synthesize every oriented ring and every spectator table.
    predicted=set()
    for x in V:
        for m in range(3,n):
            for ring in permutations([i for i in V if i!=x],m):
                free=[bits[e] for e in edges if not set(e).intersection(ring)]
                g=sum(bits[i,j] for i,j in zip(ring,ring[1:]+ring[:1]))
                g+=bits[x,ring[0]]+bits[x,ring[-1]]
                for s in range(1<<len(free)):
                    u=node(g+sum(b for k,b in enumerate(free)if s>>k&1),ring[0],x)
                    assert u not in predicted
                    predicted.add(u)
    assert cores==predicted
    assert sum(sizes.values())==sum(n*comb(n-1,m)*factorial(m-1)*2**comb(n-m,2)for m in range(3,n))
    print(n,'tables',1<<len(edges),'one-rise hits',len(adj),'recurrent',len(cores),'cycle count by length',sorted(sizes.items()))

def parity(m):
    # Independent central extension on a free cycle. Impose the all-ones relation by
    # identifying the ordered lap with either scalar. It is central and squares to +.
    allbits=(1<<m)-1
    nb=[(1<<((i-1)%m))|(1<<((i+1)%m)) for i in range(m)]
    def coc(a,b):
        return sum((a&((i0-1)^allbits)&(nb[i]|i0)).bit_count()for i in range(m)
                   if b&(i0:=1<<i))%2
    assert coc(allbits,allbits)==0
    assert all(coc(allbits,1<<i)==coc(1<<i,allbits) for i in range(m))
    for sign in range(2):
        for direction in (1,-1):
            for start in range(m):
                s=mask=0;hot=(1<<start)|(1<<((start-direction)%m))
                initial=hot
                for k in range(m):
                    i=(start+direction*k)%m
                    assert (hot>>i)&1 and (nb[i]&hot).bit_count()==1
                    hot^=nb[i]
                    s^=coc(mask,1<<i);mask^=1<<i
                assert hot==initial and mask==allbits
                assert s^sign==sign^((m%2)*int(direction<0))

if __name__=='__main__':
    for n in range(2,7):enumerate_graph(n)
    for m in range(3,41):parity(m)
    print('Lap signs 3..40, both scalar closures, every starting vertex and direction OK')
