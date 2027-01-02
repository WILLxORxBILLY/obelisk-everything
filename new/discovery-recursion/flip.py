from guard import *
A=[0,0,0,19,0,59,19,8,0,19,8,36,19,8,36,0]
U=[65535]+[pack(x>>i&1 for x in range(16)) for i in range(4)]
def solve(f):
 H=[a if not(f>>i&1) else 64-a for i,a in enumerate(A)]
 T=[pack(a>>i&1 for a in H) for i in range(6)]+[f]
 V=addspace(U+T)
 if len(V)>512:return None
 L=U.copy()
 while True:
    S=addspace(L)
    if len(S)==len(V):return len(L)-5,L,[S[t] for t in T]
    z=next((x&y for x,y in itertools.combinations(S,2) if x&y in V and x&y not in S),None)
    if z==None:return None
    L.append(z)
B=collections.Counter()
for f in addspace([1<<j for j,a in enumerate(A) if a]):
 p=solve(f)
 if p:
    if not B[p[0]]:print(f,p)
    B[p[0]]+=1
print(B)
