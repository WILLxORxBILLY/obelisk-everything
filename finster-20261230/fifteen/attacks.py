"""The examples of the Ellis and Lincoln sessions (Jan 2), put to the third form.  degree = ways as Lincoln counts them (start things other to a start thing, copies counted);
kinds = start things told apart;  ways = most made things each two other to each other, less one (told apart);  sides = is there a thing with three sides."""
import networkx as nx, sys; sys.argv=['x']
src=open('places.py').read(); exec(src[:src.index("T=collections.Counter()")])
def tree(*arms):
    G=nx.Graph(); c=0; n=1
    for a in arms:
        p=c
        for _ in range(a): G.add_edge(p,n); p=n; n+=1
    return G
ex=[('ring of 4',nx.cycle_graph(4)),('ring of 6',nx.cycle_graph(6)),('two threes, K3,3',nx.complete_bipartite_graph(3,3)),('octahedron',nx.octahedral_graph()),('star of 7',nx.star_graph(7)),('cube',nx.cubical_graph()),
('five, each two other',nx.complete_graph(5)),('seven, each two other',nx.complete_graph(7)),('E6',tree(1,2,2)),('E7',tree(1,2,3)),('E8',tree(1,2,4)),('net 2 x 3',nx.grid_2d_graph(2,3)),('net 3 x 3',nx.grid_2d_graph(3,3))]
print('%-22s %-8s %-7s %-6s %-9s %-7s %-5s %s'%('start','degree','things','kinds','complete','cells','ways','three sides'))
for n,G in ex:
    c,r,w,k,a,q=look(G); rows={frozenset(G[v]) for v in G}; d=sorted({x for _,x in G.degree()})
    print('%-22s %-8s %-7d %-6d %-9s %-7d %-5d %s'%(n,'/'.join(map(str,d)),len(G),len(rows),'yes' if c else 'no',k,w,'yes' if r else 'no'))
