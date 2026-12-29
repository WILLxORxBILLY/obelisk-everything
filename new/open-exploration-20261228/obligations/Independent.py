"""Direct closure of a proposed merger, independent of the component test."""
from itertools import combinations, product


def merges(x,y,moves):
    # Least equivalence identifying x,y and respecting the moves.
    a=list(range(len(moves[0])))
    def root(x):
        while x!=a[x]:
            a[x]=a[a[x]]
            x=a[x]
        return x
    todo=[(x,y)]
    while todo:
        u,v=todo.pop()
        i,j=root(u),root(v)
        if i!=j:
            a[j]=i
            todo.extend((g[u],g[v]) for g in moves)
    return [root(i) for i in range(len(a))]

def graphs(n):
    edges=list(combinations(range(n),2))
    count=forced=0
    for bits in product((0,1),repeat=len(edges)):
        rows=[0]*n
        for (i,j),b in zip(edges,bits):
            if b:
                rows[i]|=1<<j
                rows[j]|=1<<i
        moves=[[x^(rows[i] if x>>i&1 else 0) for x in range(1<<n)] for i in range(n)]
        active=[x for x in range(1<<n) if any(g[x]!=x for g in moves)]
        # Each orbit of the graph on actors gives one mask.
        masks=set()
        for i in range(n):
            k=1<<i
            while True:
                old=k
                for j in range(n):
                    if k>>j&1:
                        k|=rows[j]
                if k==old:
                    break
            if k!=1<<i:
                masks.add(k)
        for x,y in combinations(active,2):
            labels=merges(x,y,moves)
            possible=all(any(labels[g[z]]!=labels[z] for g in moves) for z in active)
            # A turned component is active iff the contact vector there is nonzero.
            predicted=any(x&m==y&m!=0 for m in masks)
            assert possible==predicted
            count+=1
            forced+=not possible
    print(n,"actors",2**len(edges),"graphs",count,"pairs",forced,"forced")

if __name__=='__main__':
    for n in range(2,6):
        graphs(n)
