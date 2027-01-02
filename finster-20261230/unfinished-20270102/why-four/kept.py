"""Keep one made thing J.  What is left beside it: the made things silent to J, told apart by things silent to J.
For every linked start of up to 6 things (and the trees E6, E7, E8): cells of the world, a thing with three sides in the world, and for every J: kinds left, complete or not, cells, ways, three sides there."""
import networkx as nx, collections, sys; sys.argv=['x']
src=open('places.py').read(); exec(src[:src.index("T=collections.Counter()")])
def world(G):
    V=list(G); n=len(V); A=[sum(1<<j for j in range(n) if G.has_edge(V[i],V[j])) for i in range(n)]
    def row(s):
        r=0
        for i in range(n):
            if s>>i&1: r^=A[i]
        return r
    rep={}
    for s in range(1<<n): rep.setdefault(row(s),s)
    made={A[i] for i in range(n)}; new=list(made); w=lambda x,y:bin(x&rep[y]).count('1')&1       # rows as kinds
    while new:
        x=new.pop()
        for y in list(made):
            if w(x,y) and x^y not in made: made.add(x^y); new.append(x^y)
    return made,set(rep)-{0},w
def sides(L,w):
    for z in L:
        W=[a for a in L if w(z,a)]
        for i,a in enumerate(W):
            S=[b for b in W[i+1:] if not w(a,b)]
            for j,b in enumerate(S):
                if any(not w(b,c) for c in S[j+1:]): return True
    return False
def beside(made,kinds,w,J):
    Q=[v for v in kinds if not w(J,v) and v!=J]; cls={min(v,v^J) for v in Q}; M={min(v,v^J) for v in made if not w(J,v) and v!=J}; k=(len(cls)+1).bit_length()//2; L=list(M)
    H=nx.Graph(); H.add_nodes_from(L); H.add_edges_from((a,b) for a in L for b in L if a<b and w(a,b)); ways=max((len(c) for c in nx.find_cliques(H)),default=0)-1 if len(L)<40 else None
    return len(M),len(M)==len(cls),k,ways,sides(L,w) if len(L)<40 else None
def tree(*arms):
    G=nx.Graph(); n=1
    for a in arms:
        p=0
        for _ in range(a): G.add_edge(p,n); p=n; n+=1
    return G
T=collections.Counter()
for G in graph_atlas_g():
    if not 2<=len(G)<=6 or not nx.is_connected(G): continue
    made,kinds,w=world(G); s=sides(list(made),w); k=(len(kinds)+1).bit_length()//2
    for J in made: m,c,kk,ww,ss=beside(made,kinds,w,J); T[('world: three sides '+('yes' if s else 'no'),'cells %d'%k,'beside J: cells %d'%kk,'complete' if c else 'not complete','ways %s'%ww,'three sides '+('yes' if ss else 'no'))]+=1; 
    T[('STARTS','three sides' if s else 'none','cells %d'%k)]+=1
for key in sorted(T): print(*key,sep=' | ',end=' : %d\n'%T[key])
for n,a in (('E6',(1,2,2)),('E7',(1,2,3)),('E8',(1,2,4))): made,kinds,w=world(tree(*a)); print(n,'made',len(made),'of',len(kinds),' beside each J:',sorted(set(beside(made,kinds,w,J) for J in made),key=str))
