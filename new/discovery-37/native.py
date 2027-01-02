"""Build native controls from real record pairs. Source oracle is bank.py."""
from bank import *
from discover import native
from blocks import outer
from collections import Counter
from pathlib import Path
def controls(name,rows,full=False):
    n=len(rows)
    tag=[];side=[];fix=[];ids=[];cols=[[] for _ in rows[0][0]]
    for k,(panel,u,v) in enumerate(rows):
        assert len(set(panel))==len(cols) and u!=v
        assert all(A[x][u]==A[x][v] for x in panel)
        a=next(x for x in sorted(A) if A[x][u]!=A[x][v])
        for r in (u,v):
            tag.append(k);ids.append(r);side.append(int(r==v))
            fix.append(A[a][r]//2)
            for x,c in zip(panel,cols):c.append(A[x][r])
    txt=f'model {name} {{ case {2*n} }}\n'
    for a,c in [('tagid',tag),('goal',ids),('side',side),('fix',fix)]+[(f'v{i}',c) for i,c in enumerate(cols)]:
        txt+=f'read {a} = {c}\n'
    if full:
        for k in range(6):txt+=f'read b{k} = {[(j>>k)&1 for j in tag]}\n'
    for i in range(len(cols)):txt+=f'prove covers([tagid],v{i})\n'
    z=','.join('v'+str(i) for i in range(len(cols)))
    txt+=f'refute covers([tagid,{z}],goal)\nprove covers([tagid,fix],goal)\n'
    if full:
        for k in range(n):
            txt+=f'prove force(tagid,{k},side,"free")\nprove force(tagid,{k},other(side,fix),{fix[2*k]})\n'
        txt+='refute derive([b0,b1,b2,b3,b4,b5],side)\nprove derive([b0,b1,b2,b3,b4,b5,fix],side)\n'
    r=native(name,txt)
    print(name,n,len(r['judgments']))
b=Path('pairs.bin').read_bytes()
assert len(b)==4832*41
controls('Lost',[(list(b[j:j+37]),int.from_bytes(b[j+37:j+39],'big'),int.from_bytes(b[j+39:j+41],'big')) for j in range(0,len(b),41)])
pairs=[]
for seed,rows in zip(json.load(open('seeds.json')),json.load(open('blocks.json'))):
    for m,k,i,j in rows:
        assert sum(1<<l for l,v in enumerate(outer) if A[v][i]!=A[v][j])==m
        pairs.append((seed,i,j))
controls('Forced',pairs,True)
