import re,json,sys
A={int(x):json.loads(y) for x,y in re.findall(r'read ax(\d+) = (\[.*?\])',open(sys.argv[1]).read())}
L=sorted(set(tuple(x for x,y in A.items() if y[i]!=1) for i in range(4320)))
import itertools as it
def basis(l):
 B={0};v=[]
 for x in l:
    if x not in B:v.append(x);B|={y^x for y in B}
 return v
P=basis(L[0])
def residue(x):
 Z=sorted(set(tuple(sorted(set(min(y,y^x) for y in l if y!=x))) for l in L if x in l))
 Vtx=set().union(*Z)
 T={min(y,y^x) for y in P if y!=x}
 ans=[]
 def go(R,S,N):
    if not R:
        ans.append(({m for y in Vtx-S for m in (y,y^x)},[(y,y^x) for y in S]))
        return
    T=[(l,[s for s in V if not s&N and l&S<=s]) for l,V in R]
    k=min(range(len(T)),key=lambda j:len(T[j][1]))
    l,V=T.pop(k)
    for s in V:go(T,S|s,N|(l-s))
 R=[(set(l),[set((a,b,d)) for a,b,d in it.combinations(l,3) if (a^b^d) not in [0,x]]) for l in Z]
 go(R,T,set())
 return ans
C=list(map(residue,P))
print(P,list(map(len,C)))
counts=[0]*5
def combine(i,S,N,E):
 counts[i]+=1
 if i==4:
    finish(S,N,E);return
 for n,e in C[i]:
    if S&n:continue
    t=S.copy();z=N|n;edges=E+e
    while True:
        prev=len(t)+len(z)
        for a,b in edges:
            if a in z:t.add(b)
            if b in z:t.add(a)
            if a in t:z.add(b)
            if b in t:z.add(a)
        if t&z:break
        if prev==len(t)+len(z):
            combine(i+1,t,z,edges);break
def finish(S,N,E):
 for l in L:
    if len(S.intersection(l))>4 or len(basis(set(l)-N))<4:return
 if len(S)==36:
    raise AssertionError(('possible panel',sorted(S)))
 x=next(iter(A.keys()-N-S))
 for t,z in [(S|{x},N.copy()),(S.copy(),N|{x})]:
    while True:
        prev=len(t)+len(z)
        for a,b in E:
            if a in z:t.add(b)
            if b in z:t.add(a)
            if a in t:z.add(b)
            if b in t:z.add(a)
        if t&z:break
        if prev==len(t)+len(z):
            finish(t,z,E);break
combine(0,set(P),set(L[0])-set(P),[])
print(counts)
assert counts==[1,24,288,1728,5184]
