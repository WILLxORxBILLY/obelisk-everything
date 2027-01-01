"""Exact sharp recurrence, deduplicated by graph, affine orbit and grade map."""
from pathlib import Path
import sys,json
from collections import Counter
sys.path.insert(0,str(Path.cwd().parent/'15'))
from group import *
import networkx as nx
def spectrum(G,h,witness=False):
    Q,S=generators(G,h)
    # Each byte gives the current location of an input row.
    # Sign lifts are bit columns indexed by inputs.
    T=[]
    for s in S:
        m=bytes(v>>1 for v in s);b=bytes((v&1) for v in s)
        T.append((bytes.maketrans(bytes(range(len(s))),m),bytes.maketrans(bytes(range(len(s))),b)))
    unit=bytes(range(len(Q)))
    paths={unit:(0,0)}
    if witness:W={unit:''}
    front=[unit]
    B={};L=[]
    while front:
        nxt=[];pairs=[[],[]]
        for u in front:
            a,x=paths[u]
            for i,(m,b) in enumerate(T):
                v=u.translate(m)
                z=x^int.from_bytes(u.translate(b),'little')
                if v not in paths:
                    paths[v]=a+1,z
                    nxt.append(v)
                    if witness:W[v]=W[u]+str(i)
                else:
                    k,y=paths[v]
                    if y!=z and k>=a:pairs[k-a].append((z^y,u,i,v))
        for P in pairs:
            for z,u,i,v in P:
                if take(B,z):
                    cost=a+1+paths[v][0]
                    L.append((cost,W[u]+str(i)+W[v][::-1],sum(((z>>(j*8))&1)<<j for j in range(len(Q)))) if witness else cost)
        front=nxt
    return len(paths),L
def orbits(G):
    seen={0}
    for h in range(1,1<<len(G)):
        if h in seen:continue
        Q,S=generators(G,h)
        for x in Q:seen.add(h^sum(((g&x).bit_count()%2)<<i for i,g in enumerate(G)))
        yield h
def main():
    summary={}
    for n in range(3,7):
        for a in nx.graph_atlas_g():
            if len(a)!=n or not nx.is_connected(a) or nx.is_bipartite(a):continue
            G=graph(n,a.edges);d=2*n-rank(G)
            if d>8:continue
            for h in orbits(G):
                order,L=spectrum(G,h)
                summary.setdefault((n,d),[]).append([G,h,order,L])
    obj={}
    for (n,d),rows in sorted(summary.items()):
        obj[f'{n}/{d}']={'hist':dict(sorted(Counter(max(L or [0]) for G,h,k,L in rows).items())),'rows':rows}
    print(json.dumps(obj,separators=(',',':')))
if __name__=='__main__':main()
