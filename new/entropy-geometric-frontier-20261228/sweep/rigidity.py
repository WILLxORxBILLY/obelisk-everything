"""Commuting letters, one-bit observations, and a distinct carry controller."""
from pathlib import Path
from collections import Counter
import sys
if not __debug__:
    raise RuntimeError("Assertions required")
print("Python",sys.version.split()[0])
w=[tuple(map(int,row.split())) for row in (Path(__file__).parent/'optimal/commands.txt').read_text().splitlines()]
n,f,m=294,286,512
def product(tape):
    loc=list(range(n))
    r=[0]*n
    for i,j,d in tape:
        loc[i],loc[j]=loc[j],loc[i]
        r[i],r[j]=r[j]^d,r[i]^d
    return [(loc.index(i),r[loc.index(i)]) for i in range(n)]
def colors(tape):
    p=product(tape)
    a=[-1]*n
    for k,i in enumerate([0,3]):
        t=i
        for _ in range(147):
            assert a[t]==-1
            a[t]=k
            t=p[t][0]
        assert t==i
    assert set(a)=={0,1}
    return a
a=colors(w)
def audit(tape):
    h=[0]*n
    k=a.copy()
    for i,j,_ in tape:
        h=[x+y for x,y in zip(h,k)]
        k[i],k[j]=k[j],k[i]
    assert k==a
    return h
assert set(audit(w))=={2048}
occ=Counter(t[0] for t in w)
changes=Counter()
k=a.copy()
direct=0
for t,(i,j,d) in enumerate(w):
    assert j==f+t%8
    if k[i]!=k[j]:
        changes[i]+=1
        if w[t-1][0]!=i or w[(t+1)%len(w)][0]!=i:
            direct+=1
    k[i],k[j]=k[j],k[i]
assert k==a and min(changes[i] for i in range(f))>=2
assert all(c%2==0 for c in changes.values())
print("Minimum and maximum flat occurrences", min(occ.values()),max(occ.values()))
print("Flat color switches",changes.total(),"with a disjoint neighbor",direct)
b=w.copy()
b[0],b[1]=b[1],b[0]
assert product(b)==product(w) and a[87]!=a[286]
diff=[(i,2*x-4096) for i,x in enumerate(audit(b)) if x!=2048]
print("Swapping positions 0,1, count differences for start 3",diff)
assert (87,2) in diff or (87,-2) in diff
# Verify the single-step status detector at one flat at a time.
# Choose an actual incident edge, and evaluate the two status readings.
for i in range(f):
    j=next(v for u,v,d in w if i==u)
    for t in range(n):
        end=j if t==i else i if t==j else t
        assert (end>=f)-(t>=f)==(t==i)-(t==j)
print("Status changes for 286 actual probes on 294 records verified")
# Stronger control: one tree sweep followed by a conditional rank increment.
tree=[(0,j,0) for j in range(f,n)]+[(i,f,0) for i in range(1,f)]
p=product(tree)
def tour(test):
    v=r=0
    seen=set()
    hits=[]
    while (v,r) not in seen:
        seen.add((v,r))
        if v==f: hits.append(r)
        v=p[v][0]
        r=(r+test(v))%m
    assert (v,r)==(0,0)
    return len(seen),hits
total,L=tour(lambda v: 269<=v<286)
assert total==n*m and sorted(L)==list(range(512))
assert all((b-a)%512==17 for a,b in zip(L,L[1:]+L[:1]))
print("Mixed carry visits",total,"distinct states. Status at fixed profile, sequence increment 17")
total2,M=tour(lambda v:v<286)
assert total2==n*256 and len(set(M))==256
print("All-flat carry visits",total2,"distinct states. Profile rank count",len(set(M)))
# Time cost is ignored here. Read high bit at increasing lags.
def query(u,t):return ((u+17*t)%512)//256
def decode(u):
    a,b=0,512
    last=-1
    for _ in range(9):
        pivot=(a+b)//2
        lag=((256-pivot)*pow(17,-1,512))%512
        while lag<=last:lag+=512
        last=lag
        if query(u,lag):a=pivot
        else:b=pivot
    assert a+1==b
    return a
assert all(decode(u)==u for u in range(512))
def responses(k):
    return {bytes(query(u,t) for t in range(k)) for u in range(512)}
assert len(responses(255))==510 and len(responses(256))==512
print("Timed rank recovery, adaptive tests 9, predetermined 256")
print("PASS")
