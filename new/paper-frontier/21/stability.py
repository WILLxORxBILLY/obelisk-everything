"""Gauge and shear controls. Store integer exponents of two, never floats."""
from pathlib import Path
import sys,os
root=Path(__file__).resolve().parent
os.chdir(root.parent/'17')
sys.path.insert(0,str(Path.cwd()))
from panels import *
def g(t,p):return 40*int(t==6 and p==0)
def step(t,u,p):
 v,q,s=move(t,t^u,p,0)
 assert v==u and B[t][t^u]
 return q,s,g(u,q)-g(t,p)
edges,_,faces=graph(0)
hit=0
for a,b in edges:
 exps=[]
 for p in range(8):
    q,s,k=step(a,b,p)
    assert step(b,a,q)==(p,s,-k)
    exps.append(k)
 power=max(exps)-min(exps)
 assert power==40*int(6 in (a,b))
 hit+=int(power>0)
assert hit>0
for f in faces:
 for p in range(8):
    q=p;sign=weight=0
    for i,s in f:
        a,b=edges[i] if s==1 else edges[i][::-1]
        q,b0,r=step(a,b,q)
        sign^=b0;weight+=r
    assert (q,sign,weight)==(p,1,0)
print('Edges, distorted, square inputs',len(edges),hit,len(faces)*8)
# Powers and inverse powers of a shear grow with unit diagonal.
for n in range(1,201):
 def mul(X,Y):return [[sum(X[i][k]*Y[k][j]for k in range(2))for j in range(2)]for i in range(2)]
 S=[[1,n],[0,1]]
 assert mul(S,[[1,-n],[0,1]])==[[1,0],[0,1]]
 assert mul(S,[[1,1],[0,1]])==[[1,n+1],[0,1]]
print('Unipotent recurrences and inverses',n)
# Exact data for every odd/even repeat in the reuse plate.
word=[6,56,57,6]
for r in range(65):
 weights=[]
 for p in range(8):
    q=p;k=0
    for i in range(r):
        for t,u in zip(word,word[1:]):
            q,sign,h=step(t,u,q);k+=h
    weights.append(k)
    assert q==p^(7*(r%2))
 assert max(weights)-min(weights)==80*(r%2)
print('Repetition counts 0 through 64 on',word)
