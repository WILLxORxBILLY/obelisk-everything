from panels import *
from itertools import permutations,product
BB=[v^96 for v in L[0][:5]]
HH=[55,86,239,105,231]
def pair(x,y):return dot(x&3,y>>2)^dot(y&3,x>>2)
pairs=list(C(range(5),2));tri=list(C(range(5),3))
def patterns(plane,core):
 sig=set()
 for v in product([1,4] if plane else [5,7,13,15],repeat=6):
    if not (pair(v[0],v[5])^pair(v[1],v[4])^pair(v[2],v[3])):continue
    tags=dict(zip(pairs,(0,0,0,0)+v))
    T={t:parity(tags[e]for e in C(t,2))for t in tri}
    def canon(V):
        seen=[5] if not plane else []
        for x in V:
            if x not in seen:seen.append(x)
        return tuple(seen.index(x) for x in V)
    if canon(T.values()) in sig:continue
    for perm in permutations(range(5)):
        if not core and set(perm[:3])!={0,1,2}:continue
        sig.add(canon([T[tuple(sorted(perm[i]for i in t))]for t in tri]))
    yield tags
def tries():
 for x in (True,False):
    for B0 in patterns(x,True):
        for H0 in patterns(not x,False):
            yield {A[i]^A[j]:T[i,j] for A,T in [(BB,B0),(HH,H0)]for i,j in pairs}
def gaussian(rows,N):
 w={}
 for t in rows:
    while t and (j:=t.bit_length()-1) in w:t^=w[j]
    if t:w[j]=t
 if 0 in w:return
 R=[1];d=0
 for j in range(1,N+1):
    if j not in w:d+=1;R.append(1<<d)
    else:R.append(parity(R[i] for i in bits(w[j]^(1<<j))))
 return R,d
