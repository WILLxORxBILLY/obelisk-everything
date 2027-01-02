# three pairs: for each y, the group made by the start items and y. All must be groups whose even part is simple.
import random, itertools
from sympy.combinatorics import Permutation, PermutationGroup
rnd=random.Random(4); known={5040:'S7',40320:'S8',51840:'O-(6,2)',1451520:'Sp(6,2)'}; n=6; out={}; t=0
def tab(E):
    adj=[0]*n
    for i,j in E: adj[i]|=1<<j; adj[j]|=1<<i
    return adj
def rk(adj):
    b=[]
    for v in adj:
        for x in b: v=min(v,v^x)
        if v: b.append(v)
    return len(b)
def conn(E):
    c=list(range(n))
    for _ in range(n):
        for i,j in E: c[i]=c[j]=min(c[i],c[j])
    return len(set(c))==1
starts=[[(i,i+1) for i in range(5)],list(itertools.combinations(range(6),2)),[(0,1),(1,2),(2,3),(3,4),(2,5)]]
while len(starts)<7:
    E=[e for e in itertools.combinations(range(6),2) if rnd.random()<.45]
    if conn(E) and rk(tab(E))==6: starts.append(E)
for E in starts:
    adj=tab(E)
    if rk(adj)<6 or not conn(E): print('skipped',E); continue
    B=lambda u,v:sum(bin(adj[i]&v).count('1') for i in range(n) if u>>i&1)&1
    T=lambda a:Permutation([(x^(a if B(a,x) else 0))-1 for x in range(1,64)]); st=[T(1<<i) for i in range(6)]
    for y in range(1,64):
        o=PermutationGroup(st+[T(y)]).order(); out[known.get(o,o)]=out.get(known.get(o,o),0)+1
    t+=1
print(t,'joined starts on three pairs, 63 things y each; group sizes:',out)
