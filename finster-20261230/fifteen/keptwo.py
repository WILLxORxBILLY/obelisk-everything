"""Lincoln's form with the kept J as time.  How many space words (made, each two other, silent to what is kept) are there,
(a) beside J alone, (b) beside J and a second sure thing r?  For all 32 least worlds that keep records, then the form itself in matrices."""
import collections,itertools,sys,numpy as np,networkx as nx
sys.argv=['x']; src=open('kept.py').read(); exec(src[:src.index("T=collections.Counter()\nfor G in graph_atlas_g")])
def biggest(L,w):
    H=nx.Graph(); H.add_nodes_from(L); H.add_edges_from((a,b) for a,b in itertools.combinations(L,2) if w(a,b)); return max((len(c) for c in nx.find_cliques(H)),default=0)
T=collections.Counter(); W=0
for G in graph_atlas_g():
    if len(G)!=6 or not nx.is_connected(G): continue
    made,kinds,w=world(G)
    if not sides(list(made),w): continue
    W+=1
    for J in made:
        A=[v for v in made if v!=J and not w(J,v)]; T['beside J: made things %d, most each two other %d'%(len(A),biggest(A,w))]+=1
        for r in A:
            S={0,J,r,J^r}; B=[v for v in kinds if not w(J,v) and not w(r,v) and v not in S]; cl={min(v^s for s in S) for v in B}
            M=[v for v in made if not w(J,v) and not w(r,v) and v not in S]; T['beside J and r: kinds left %d, each carried by a made thing %s, most each two other %d'%(len(cl),{min(v^s for s in S) for v in M}==cl,biggest(M,w))]+=1
print('worlds',W); [print(k,':',v) for k,v in sorted(T.items())]
I=np.eye(2);X=np.array([[0,1],[1,0]]);Z=np.diag([1.,-1]);Y=1j*X@Z; k=lambda *a:__import__('functools').reduce(np.kron,a)
J=1j*k(Z,I,I); five=[1j*k(I,*p) for p in ((X,I),(Y,I),(Z,X),(Z,Y),(Z,Z))]; g=np.random.default_rng(2)
for n in (3,4,5):
    e=0
    for _ in range(200): t,*x=g.normal(size=n+1); e=max(e,abs(np.linalg.det(t*J+sum(c*a for c,a in zip(x,five)))-(t*t-sum(c*c for c in x))**4))
    print('det = (t^2 - sum of %d squares)^4, error below 1e-8: %s'%(n,e<1e-8))
