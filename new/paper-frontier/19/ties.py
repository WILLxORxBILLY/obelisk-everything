"""Synthesize one affine tie rule on all possible simultaneous exceptional-square systems."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from functools import cache
from axis import *
from joint import solve
def req(x,exc):
 ar={i:[]for i in active if actor(i)==x}
 for f in F:
    if any(actor(i)in exc-{x}for i,s in f):continue
    u=[(i,s)for i,s in f if actor(i)==x]
    if not u:continue
    (i,s),(j,t)=u
    y=next(actor(h)for h,r in f if actor(h)!=x)
    v=1<<y
    if s==t:v^=(1<<x)|1
    ar[i].append((j,v));ar[j].append((i,v))
 r=min(ar);Q0=[r];D0={r:0};eq=[]
 for i in Q0:
    for j,v in ar[i]:
        if j not in D0:D0[j]=D0[i]^v;Q0.append(j)
        else:eq.append(D0[i]^D0[j]^v)
 assert len(D0)==36
 return eq,D0
def even(P):return [parity(1<<(u^v)for u,v in C(z,2))for z in C(P,3)]
Z=even(BB)+even(HH)
v=BB[0]^BB[1]
z=[int(bool((1<<v)&x))for x in even(BB)]
exc=pencil(BB[0])|pencil(BB[1])
@cache
def data(x):return req(x,exc)
def seq(x,y,f,p,g):
 m=0;u=[]
 for i,s in f:
    h=actor(i);a=1<<h
    if s<0:m^=a
    u.append((p if h==x else g)[i]^m^int(s<0))
    if s>0:m^=a
 return u
edges={}
def test(x,y):
 p1,p=data(x);p2,g=data(y)
 R=p1+p2+[i^j for i,j in zip(Z,z)]
 ss=[seq(x,y,f,p,g) for f in F if {actor(i)for i,s in f}=={x,y}]
 for j,u in enumerate(ss):
    W0=upper(R+[u[0]^u[2],u[1]^u[3]])
    if 0 not in W0:edges[x,y,j]=list(W0.values()),u[0]^u[1]^1
for x in sorted(pencil(BB[0])):
 for y in sorted(pencil(BB[1])):
    if edge(x,y)in Pset:test(x,y)
print('arcs',len(edges),flush=True)
def red(R,x):
 for i in sorted(R,reverse=True):
    if x>>i&1:x^=R[i]
 return x
rows=[]
for (x,y,k),(r0,c) in edges.items():
 r1=upper(r0)
 arr=[red(r1,1<<i)for i in [0]+U]
 u=red(r1,c)
 for j in [0]+U:
    v=sum(((v0>>j)&1)<<k for k,v0 in enumerate(arr))
    rows.append((v<<71*sorted(exc).index(x))^(v<<71*sorted(exc).index(y)))
    rows[-1]=2*rows[-1]+(u>>j&1)
print('rank',len(upper(rows)),0 in upper(rows))
assert len(edges)==600 and len(upper(rows))==805 and 0 not in upper(rows)
solution=solve((r>>1,r&1)for r in rows)
ans={}
for j,x in enumerate(sorted(exc)):
 word=(solution>>(71*j))&((1<<71)-1)
 ans[x]=[([0]+U)[i]for i in bits(word)]
def verify(ans):
 ok=0
 for (x,y,k),(r,c)in edges.items():
    w=c^parity(1<<j for a in (x,y)for j in ans[a])
    # Independent membership test using the opposite pivot order.
    cols={}
    for a in r:
        while a and (a&-a)in cols:a^=cols[a&-a]
        if a:cols[a&-a]=a
    while w and (w&-w)in cols:w^=cols[w&-w]
    ok+=not w
 return ok
assert verify(ans)==600
assert verify({i:[]for i in ans})<600
print('zero selector passes',verify({i:[]for i in ans}))
if __name__=='__main__':
 for x in pencil(BB[0]):req(x,pencil(BB[0]))
 for perm in __import__('itertools').permutations(BB):
    m=elimination(BB+HH)
    p={u:parity((list(perm)+HH)[i]for i in bits(decompose(m,u)))for u in U}
    assert {edge(p[x],p[y])for x,y in P}==Pset
 print('selector, terms',sum(map(len,ans.values())))
 Path('ties.json').write_text(json.dumps(ans,indent=1)+'\n')
