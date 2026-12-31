"""Census of the entire unmarked eight-point fibre, retaining orbit sizes."""
from model import *
from math import factorial
from collections import Counter
from pathlib import Path
import pynauty as nt
import networkx as nx

def graph(E):
    return nt.Graph(8,adjacency_dict={i:list(ones(r)) for i,r in enumerate(rows(E))})
def canon(E):
    perm=nt.canon_label(graph(E))
    order=[perm.index(i) for i in range(8)]
    return mask((order[i],order[j]) for i,j in E)
def aut(E):
    _,a,b,_,_=nt.autgrp(graph(E))
    return int(a)*10**b
def generate():
    roots=[G for G in nx.graph_atlas_g() if len(G)==7]
    assert len(roots)==1044
    out=set()
    for G in roots:
        H=list(G.edges)
        for m in range(128):
            out.add(canon(H+[(i,7) for i in ones(m)]))
    assert len(out)==12346
    return sorted(out,key=lambda z:(z.bit_count(),z))
def census(masks):
    out=[]; cc=Counter();total=0;odd=0
    for m in masks:
        E=edges(m);R=rows(E)
        size=factorial(8)//aut(E)
        total+=size
        if rank(R)!=8:continue
        A=table(R)
        if sum(charge(R))!=120:continue
        odd+=size
        if len(close(A,axes(8)))!=120:continue
        cc[len(E)]+=1
        out.append([m,len(E),aut(E),size,len(local(R))])
    assert total==1<<28
    return out,cc,odd

if __name__=='__main__':
    print('networkx',nx.__version__,'pynauty',nt.__version__)
    ms=generate()
    records,dist,odd=census(ms)
    print('invertible plus tables',odd,'admissible',len(records),'labelled',sum(t[3] for t in records))
    print('unlabelled by edge count',dict(dist))
    print('by size of local library',sorted(Counter(a[-1] for a in records).items()))
    print('examples',[(canon(e),aut(e)) for e in examples])
    with Path('evidence/atlas.tsv').open('w') as f:
        print('edge_mask','links','automorphisms','tables','local_axes',sep='\t',file=f)
        for row in records:print(*row,sep='\t',file=f)
    Path('evidence/graphs.txt').write_text(''.join(f'{x}\n' for x in ms))
