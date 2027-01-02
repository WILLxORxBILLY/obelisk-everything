"""Complete places and the unit i.  charge q: each start thing 1, q(a+b) = q(a)+q(b)+B(a,b).  An i: a sum silent to everything with charge 1 (its word commutes with all and squares to -1).
If the start things depend on each other only through silent sums, q is read on sums of start things, as here.  All linked starts of 2 to 7 things."""
import networkx as nx, collections
src=open('places.py').read(); exec(src[:src.index("T=collections.Counter()")])
T=collections.Counter()
for G in graph_atlas_g():
    n=len(G)
    if n<2 or not nx.is_connected(G): continue
    c,r,w,k,a,q=look(G); V=list(G); A=[sum(1<<j for j in range(n) if G.has_edge(V[i],V[j])) for i in range(n)]
    def ch(s): return (bin(s).count('1')+sum(1 for i in range(n) for j in range(i) if s>>i&1 and s>>j&1 and A[i]>>j&1))&1
    def row(s):
        x=0
        for i in range(n):
            if s>>i&1: x^=A[i]
        return x
    i=any(row(s)==0 and ch(s) for s in range(1,1<<n)); T[('one cell' if k==1 else 'two cells or more','has an i' if i else 'no i','branch (three sides)' if r else 'links only','complete' if c else 'not complete')]+=1
for k in sorted(T): print('%-18s %-10s %-22s %-13s %d'%(*k,T[k]))
