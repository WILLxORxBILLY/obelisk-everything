import sys
from pathlib import Path
sys.path.insert(0,str(Path.cwd()))
from core import *
rays=[x for x in product((-1,0,1),repeat=3) if next((v for v in x if v),0)==1]
labels=[10,32,1,20,16,4,9,36,8,0,52,11,2]
p=[labels.index(d[x]) for x in labels]
edges=[(i,j) for i,j in combinations(range(13),2) if not sum(a*b for a,b in zip(rays[i],rays[j]))]
def color(k,L):
    if len(L)==13:return L
    for t in range(min(k,max(L,default=-1)+2)):
        if all(L[i]!=t for i,j in edges if j==len(L)):
            C=color(k,L+[t])
            if C:return C
col=color(4,[])
assert len(edges)==24 and col and not color(3,[])
assert len({tuple(i in e for e in edges) for i in range(13)})==13
t=[e for e in combinations(range(13),3) if set(combinations(e,2))<=set(edges)]
assert t
depth=[]
for i,j in combinations(range(13),2):
    for k in range(8):
        if tuple(sorted([i,j])) in edges:break
        i,j=p[i],p[j]
    else:raise ValueError
    depth.append(k)
assert [sum(x<=k for x in depth) for k in range(5)]==[24,46,62,72,78]
# C5 obstruction to tractability
G=[(1<<((i+2)%5))^(1<<((i+3)%5)) for i in range(5)]
T=sum(sections(G),[])
assert rank(G)==4
planes=[[x for x in range(64) if not hit(x,T[i-1]) and not hit(x,T[(i+1)%5])] for i in range(5)]
for i,P in enumerate(planes):
    assert T[i] in P and T[i] and rank(P)==rank(gram([P]))==4
    assert all(not hit(x,T[i-1]) and not hit(x,T[(i+1)%5]) for x in P)
print(json.dumps(dict(rays=rays,p=p,labels=labels,depth=depth,color=col,edges=edges,cycle=T),indent=1))
