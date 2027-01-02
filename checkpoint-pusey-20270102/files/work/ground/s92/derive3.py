# From only: (s c)(t c) = s t and (c s)(c t) = s t for s, t, c mutually other. Find a derivation of  s (t c) = (s t) c  for c silent to s, and the like. Terms up to n leaves; proof kept.
import sys,itertools
from collections import deque
n=int(sys.argv[1]); goal=sys.argv[2]
ADJ={('s','t'),('t','s'),('t','c'),('c','t')}
M={'s':1,'t':2,'c':4}
def B(a,b): return sum((a>>i&1)&(b>>j&1) for i,j in((0,1),(1,0),(1,2),(2,1)))%2
T={1:['s','t','c']}; mean={x:M[x] for x in 'stc'}
for k in range(2,n+1):
    T[k]=[]
    for i in range(1,k):
        for a in T[i]:
            for b in T[k-i]:
                if B(mean[a],mean[b]): d=(a,b); mean[d]=mean[a]^mean[b]; T[k].append(d)
allT=[d for k in T for d in T[k]]; S=set(allT); print('terms',len(allT),flush=True)
P={d:d for d in allT}; edge={d:[] for d in allT}   # proof graph
def f(a):
    while P[a]!=a: P[a]=P[P[a]]; a=P[a]
    return a
use={d:[] for d in allT}; sig={}; todo=deque(); size={d:1 for d in allT}; mem={d:[d] for d in allT}
def add(a,b,why): todo.append((a,b,why))
for d in allT:
    if isinstance(d,tuple): use[d[0]].append(d); use[d[1]].append(d); sig[(d[0],d[1])]=d
for d in allT:
    if isinstance(d,tuple) and isinstance(d[0],tuple) and isinstance(d[1],tuple):
        (a,b),(e,g)=d
        if b==g and B(mean[a],mean[e]) and B(mean[a],mean[b]) and B(mean[e],mean[b]): add(d,(a,e),'C')
        if a==e and B(mean[b],mean[g]) and B(mean[a],mean[b]) and B(mean[a],mean[g]): add(d,(b,g),"C'")
def o(a,b): return (a,b)
def rule(l,r,why):
    if l in S and r in S: add(l,r,why)
small=[d for k in T for d in T[k] if k<=max(2,n-4)]
for a in small:
    for b in small:
        if not B(mean[a],mean[b]): continue
        z,w=(a,b),(b,a)
        rule(((b,a),b),(b,(a,b)),'round'); rule((a,(a,b)),((b,a),a),'neg'); rule(((a,b),b),(b,(b,a)),'neg2')
        rule((((a,b),b),(a,(a,b))),z,'cyc'); rule(((a,(a,b)),(a,b)),((a,b),b),'F2'); rule(((a,b),((a,b),b)),(a,(a,b)),'F1')
        # what fires like a: b(ab)
        for r in small:
            if B(mean[r],mean[a]): rule((r,(b,(a,b))),(r,a),'like'); rule(((b,(a,b)),r),(a,r),'like')
for d in allT:   # A: s(tc) = (st)c for s silent to c
    if isinstance(d,tuple) and isinstance(d[1],tuple):
        x,(y,z)=d
        if B(mean[x],mean[y]) and not B(mean[x],mean[z]): rule(d,((x,y),z),'A')
while todo:
    a,b,why=todo.popleft(); ra,rb=f(a),f(b)
    if ra==rb: continue
    edge[a].append((b,why)); edge[b].append((a,why))
    if size[ra]<size[rb]: ra,rb=rb,ra
    P[rb]=ra; size[ra]+=size[rb]
    for d in use[rb]:
        k=(f(d[0]),f(d[1]))
        if k in sig and f(sig[k])!=f(d): add(sig[k],d,'cong')
        else: sig.setdefault(k,d)
        use[ra].append(d)
def show(d): return d if isinstance(d,str) else '('+show(d[0])+show(d[1])+')'
def path(a,b):
    prev={a:None}; q=deque([a])
    while q:
        x=q.popleft()
        if x==b: break
        for y,w in edge[x]:
            if y not in prev: prev[y]=(x,w); q.append(y)
    out=[]; x=b
    while prev[x]: out.append((prev[x][0],x,prev[x][1])); x=prev[x][0]
    return out[::-1]
def explain(a,b,ind=0,seen=None):
    for x,y,w in path(a,b):
        if w=='cong':
            print(' '*ind+f'{show(x)} = {show(y)}   parts:')
            for u,v in zip(x,y):
                if u!=v: explain(u,v,ind+4)
        else: print(' '*ind+f'{show(x)} = {show(y)}   {w}')
G={'B':((('t','s'),'c'),(('t','c'),'s')),'A':(('s',('t','c')),(('s','t'),'c')),"round":(('s','t'),('s',(('t','s'),'s')) if False else ('s','t')),'R1':((('t','s'),'t'),('t',('s','t'))),'R2':(('c','t'),('c',(( 's','t'),'s'))),'R3':(('t','c'),((('s','t'),'s'),'c'))}
a,b=G[goal]
print(show(a),'=',show(b),':',f(a)==f(b))
if f(a)==f(b): explain(a,b)
