"""All linked starts of 2 to 7 things (graph atlas). Made = all that acts make, as far as comparing tells (the row of answers).
carried: every question (every sum of rows, not 0) is the row of a made thing.  record: a made thing other to three made things that are silent to each other and told apart (Ellis run 94, Pusey 438).
ways: the most made things that are each two other to each other, less one.  cells: half the rank."""
import networkx as nx, collections
from networkx.generators.atlas import graph_atlas_g
def look(G):
    V=list(G); n=len(V); A=[sum(1<<j for j in range(n) if G.has_edge(V[i],V[j])) for i in range(n)]
    def row(s):
        r=0
        for i in range(n):
            if s>>i&1: r^=A[i]
        return r
    B=lambda a,b:bin(row(a)&b).count('1')&1
    rep={}                                   # one sum for each row
    for s in range(1<<n): rep.setdefault(row(s),s)
    made={A[i] for i in range(n)}; new=list(made)
    while new:
        x=new.pop()
        for y in list(made):
            if B(rep[x],rep[y]) and x^y not in made: made.add(x^y); new.append(x^y)
    carried=len(made)==len(rep)-1; L=[rep[x] for x in made]; N={a:{b for b in L if B(a,b)} for a in L}
    rec=False
    for z in L:
        W=list(N[z])
        for i,a in enumerate(W):
            S=[b for b in W[i+1:] if b not in N[a]]
            if any(c not in N[b] for k,b in enumerate(S) for c in S[k+1:]): rec=True; break
        if rec: break
    H=nx.Graph(); H.add_nodes_from(L); H.add_edges_from((a,b) for a in L for b in N[a]); best=max(len(c) for c in nx.find_cliques(H)) if len(L)<130 else -1
    return carried,rec,best-1,(len(rep).bit_length()-1)//2,len(made),len(rep)-1
T=collections.Counter(); tot=collections.Counter(); trees=collections.Counter()
for G in graph_atlas_g():
    n=len(G)
    if n<2 or not nx.is_connected(G): continue
    c,r,w,k,a,q=look(G); tot[n]+=1
    if c: T[(n,'keeps a record' if r else 'no record','cells %d'%k,'ways %d'%w)]+=1
    if n==7 and nx.is_tree(G): trees['trees of 7']+=1; trees['pass']+=c; trees['pass and keep a record']+=c and r
print('linked starts:',dict(tot)); print('carried, 2 to 6 things:',sum(v for (n,*_),v in T.items() if n<7),' of these with a record:',sum(v for (n,r,*_),v in T.items() if n<7 and r[0]=='k'))
for key in sorted(T): print('  things',*key,':',T[key])
print(dict(trees))
