"""Joint optimization without a chart selector, exact Pareto labels."""
from geometry import cuts, literal_eval, rank, Path
def shared(g,h):
    n=len(g)
    table=[{(0,0):()}]
    peak=[0]
    for m in range(1,1<<n):
        I=[j for j in range(n) if m>>j&1]
        u,v=(rank([G[j]&~m for j in I]) for G in (g,h))
        J=[m^(1<<i) for i in I]
        peak.append(max(u,v,min(peak[k] for k in J)))
        pool={(a+u,b+v):word+(i,) for i,k in zip(I,J) for (a,b),word in table[k].items()}
        best=10**6
        D={}
        for a,b in sorted(pool):
            if b<best:
                D[a,b]=pool[a,b]
                best=b
        table.append(D)
    key=min(table[-1],key=lambda t:(max(t),sum(t),t))
    order=table[-1][key]
    assert tuple(sum(cuts(G,order)) for G in (g,h))==key
    print(n,'frontier',list(table[-1]),'minimax',key,'order',order,'least common peak',peak[-1])
    print('profiles',cuts(g,order),cuts(h,order))
if __name__=='__main__':
    G=[literal_eval(Path(t+'8.obl').read_text().splitlines()[0].split('compare = ')[1].split('}')[0]) for t in 'EU']
    shared(*G)
    shared(*[[r<<8 for r in g]+g for g in G])
