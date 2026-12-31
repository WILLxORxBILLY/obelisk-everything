"""Reconstruct the attainable prefix conflicts from the original sealed walk."""
import os
from pathlib import Path
root=Path(__file__).resolve().parent
os.chdir(root.parent/'report-16')
from fold import *
os.chdir(root)
actual=run(L)[1]
assert np.array_equal(actual,Y)
rows=O[:,I].tolist()
# identify each distinct prefix
parts=[]
for i in range(10):
 p={}; q=defaultdict(set); edges=[]
 for row in rows:
    k=tuple(row[:i+1]); u=p.setdefault(k,len(p))
    if u==len(edges):edges.append((prev[k[:-1]] if i else 0,row[i]))
    q[tuple(row[i+1:])].add(u)
 parts.append((edges,[s for s in q.values() if len(s)>1]));prev=p
def raw(i):
    adj=[0]*len(parts[i][0])
    for g in parts[i][1]:
        m=sum(1<<j for j in g)
        for u in g:adj[u]|=m
    return adj
def members(m):
 while m:
    b=m&-m;yield b.bit_length()-1;m-=b
