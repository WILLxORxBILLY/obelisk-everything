"""Independent lower bound. All labelled tables through five. Use sets of edges."""
from itertools import combinations,permutations
for n in range(1,6):
    A=list(combinations(range(n),2))
    def edge(i,j):return (min(i,j),max(i,j))
    def move(H,i,j):
        return H^{edge(j,k)for k in range(n)if k!=j and edge(i,k)in H}
    def group(H):return [p for p in permutations(range(n))if all(edge(p[i],p[j])in H for i,j in H)]
    positive=0
    for m in range(1<<len(A)):
        H={e for k,e in enumerate(A)if m>>k&1}
        G=group(H)
        hits=[]
        for i,j in permutations(range(n),2):
            if edge(i,j)not in H or any(p[i]!=i or p[j]!=j for p in G):continue
            J=move(H,i,j)
            if len(group(J))!=len(G):continue
            if any({edge(p[a],p[b])for a,b in H}==J for p in permutations(range(n))):continue
            hits.append((i,j))
        assert len(hits)<2
        positive+=bool(hits)
    assert positive==(120 if n==5 else 0)
    print('Independent labelled enumeration',n,positive,'tables with one exit, none with two')
