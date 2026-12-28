"""Build actual words testing one Boolean read. Indices are command offsets."""
from pathlib import Path
from collections import deque,Counter
import sys
if not __debug__:
    raise RuntimeError('Use assertions')
w=[tuple(map(int,s.split())) for s in (Path(__file__).parent/'optimal/commands.txt').read_text().splitlines()]
print('Python',sys.version.split()[0])
f,n,m=286,294,512
nodes=range(n)
# A shortest path tree rooted at the all-positive word's visible record.
adj=[[] for _ in nodes]
for t,(i,j,h) in enumerate(w):
    adj[i].append((j,t))
    adj[j].append((i,t))
q=deque([f])
path={f:[]}
pot={f:0}
while q:
    i=q.popleft()
    for j,t in adj[i]:
        if j not in path:
            path[j]=path[i]+[t]
            pot[j]=pot[i]^w[t][2]
            q.append(j)
assert len(path)==n
def swap(i,j):
    if i==j:return []
    a,b=path[i],path[j]
    k=0
    while k<min(len(a),len(b)) and a[k]==b[k]: k+=1
    p=a[k:][::-1]+b[k:]
    return p+p[:-1][::-1]

# Products via the inverse preimage of each output record and its XOR offset.
def product(L):
    loc=list(nodes)
    r=[0]*n
    for t in L:
        i,j,h=w[t]
        loc[i],loc[j]=loc[j],loc[i]
        r[i],r[j]=r[j]^h,r[i]^h
    return loc,r
# A chord and a path swap give a pure pair translation.
# Conjugate so one shifted input is the exceptional profile.
translate={0:[]}
basis=[]
for t,(i,j,h) in enumerate(w):
    d=h^pot[i]^pot[j]
    if d in translate:continue
    c=swap(j,f)
    u=c+[t]+swap(i,j)+c
    p,r=product(u)
    assert p==list(nodes) and r==[d if x in (f,i) else 0 for x in nodes]
    basis.append((t,d))
    translate.update({k^d:L+u for k,L in translate.items()})
    if len(translate)==m:break
assert len(translate)==512 and len(basis)==9
print('Independent (offset, displacement) pairs',basis)
def query(L):
    p,r=product(L)
    # q after L = status on the preimage of the curved set minus this one atom.
    return set(p[f:]), (p[f], r[f])
C=set(range(f,n))
sizes=[]
for v in range(f,n):
    for a in range(m):
        L=swap(v,f)+translate[a^pot[v]]
        assert query(L)==(C,(v,a))
        if L:sizes.append(len(L))
assert len(sizes)==4095
print('Sign tests',len(sizes),'length range',min(sizes),max(sizes))
flat=[]
for i in range(f):
    L=swap(i,f+1)
    assert query(L)==((C-{f+1})|{i},(f,0))
    flat.append(len(L))
print('Flat tests',len(flat),'length range',min(flat),max(flat))
assert query(swap(0,f))[1][0]==0
print('Exchanging the exceptional record with flat zero fails recovery')
# Show guard necessity from a single short word, on the selected trajectory.
p,r=product(swap(0,f))
x=a=0
count=Counter()
for _ in range(n):
    for i,j,d in w:
        if x==0:count[a]+=1
        if x==i:x,a=j,a^d
        elif x==j:x,a=i,a^d
assert sum(count.values())==4096
print('Excluded flat rank',r[f],'visits',count[r[f]],'versus 8 at the reference')
print('Nonzero counts on flat zero',sorted(count.items()))
a=next(a for a in range(m) if count[a]==0)
L=swap(0,f)+translate[a^pot[0]]
assert query(L)==((C-{f})|{0},(0,a))
print('Without recovery, gain 8 ticks by excluding flat-zero rank',a,'using',len(L),'turns')
# Controls. Realized signal differences for the commuted schedule, on start zero.
L=swap(168,f+1)
assert query(L)==((C-{f+1})|{168},(f,0))
print('Commuted control, flat 168, gain 2 ticks on start zero with positions',L)
print('PASS')
