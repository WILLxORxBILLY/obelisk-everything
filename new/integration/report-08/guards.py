"""Materialize the partial graphs of 06 and exhaustively pull back sampled side witnesses."""
from collections import deque
from itertools import product
from pathlib import Path
import json,sys
bits=(0,1)
def base():
    return {i:{('g',b):b for b in bits} for i in (0,1,2)}, {0:0,1:1}, 2
def wrap(kind,H):
    C,want,r=H
    G={}; stop={}
    for b in bits:
        G[b]={('a',i):i for i in bits}
        G[b]['exit']=(b,0,r) if kind=='F' else (b,0)
    for b in bits:
        if kind=='F':
            for i,k in product(bits,C):
                u=(b,i,k)
                G[u]={('c',j):(b,j,k) for j in bits}
                if i==b:G[u].update({('child',a):(b,0,t) for a,t in C[k].items()})
                if want.get(k)==b:stop[u]=b
        else:
            for i in bits:
                u=(b,i)
                G[u]={('c',j):(b,j) for j in bits}
                if i==b:G[u]['launch']=(b,'in',r)
            for k in C:
                u=(b,'in',k)
                G[u]={('child',a):(b,'in',t) for a,t in C[k].items()}
                G[u]['return']=(b,0)
                if want.get(k)==b:stop[u]=b
    return G,stop,0
def explore(H):
    G,stop,r=H
    words={r:()}
    queue=deque([r])
    while queue:
        u=queue.popleft()
        for a,v in G[u].items():
            if v not in words:
                words[v]=words[u]+(a,); queue.append(v)
    assert len(words)==len(G) and set(stop.values())==set(bits)
    return words
def view(op,s,H,w):
    G,stop,r=H
    u=G[G[r][('a',s)]]['exit']
    hist=[0];seen=[]
    script=[]
    for a in w:
        if op=='F' or not script:
            script.extend([('c',s),('child',a) if op=='F' else 'launch'])
        if op=='J':script.append(('child',a))
    if op=='J' and not script:script.extend([('c',s),'launch'])
    for a in script:
        if a=='launch' or (op=='F' and a[0]=='child'):
            assert u[1]==s==hist[-1]
            seen.append(len(hist)-1)
        u=G[u][a]
        hist.append(a[1] if a[0]=='c' else 0 if op=='F' else None)
    assert len(seen)==len(set(seen))
    if op=='J':assert G[u]['return']==(s,0)
    return u,stop.get(u)
out={}
for path in ['F','FF','FJ','FJF','FFJ','FJJ','FJFJ']:
    H=base()
    for op in path:
        W=explore(H)
        C=wrap(op,H)
        for v,word in W.items():
            answers=[]
            for s in bits:
                u,answer=view(op,s,C,word)
                assert u[-1]==v and answer in [s,None]
                if answer is not None:answers.append(answer)
            assert answers==([H[1][v]] if v in H[1] else [])
        H=C
    W=explore(H)
    out[path]=dict(vertices=len(W),edges=sum(map(len,H[0].values())),stops=len(H[1]),depth=max(map(len,W.values())))
p=Path('certificates/guards.json')
s=json.dumps(out,sort_keys=True,separators=(',',':'))+'\n'
if '--write' in sys.argv:p.write_text(s)
assert p.read_text()==s
print(len(out),'guarded presentations,',sum(k['vertices'] for k in out.values()),'reachable vertices, every child menu and both side lifts checked')
