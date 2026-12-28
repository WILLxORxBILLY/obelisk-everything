"""Build the repeated command list from the fixed half-word, using integer registers."""
from pathlib import Path
import hashlib, sys

if not __debug__:
    raise RuntimeError('Assertions required')
root=Path(__file__).resolve().parent
print("Python",sys.version.split()[0])
half=(root/'flat.txt').read_bytes()
print("flat.txt",hashlib.sha256(half).hexdigest())
f=list(map(int,half.split()))
assert len(f)==2048 and set(f)==set(range(286))
H=range(2048)
V=range(294)
def curve(t):
    return 286+t%8
def sigma(i):
    return {127:168,168:127}.get(i,i)
# P as the forward permutation of starting positions.
arr=list(V)
for t,i in enumerate(f):
    j=curve(t)
    arr[i],arr[j]=arr[j],arr[i]
P=[arr.index(x) for x in V]
col={}
cycles=[]
for i in V:
    if i not in col:
        j=i
        cycle=[]
        while j not in col:
            col[j]=len(cycle)%2
            cycle.append(j)
            j=P[j]
        assert i==j
        cycles.append(cycle)
assert list(map(len,cycles))==[196,98] and all(col[P[i]]==1-col[i] for i in V)
assert 127 in cycles[0] and 168 in cycles[1] and col[127]==col[168]
print("Half cycle lengths",list(map(len,cycles)),"special flats initial colors",col[127],col[168])
colors=[col[i] for i in V]
ticks=[0]*294
cross=[]
for t,i in enumerate(f):
    j=curve(t)
    for k in V:
        ticks[k]+=colors[k]
    if colors[i]!=colors[j]:
        cross.append(t)
    colors[i],colors[j]=colors[j],colors[i]
assert ticks[127]==ticks[168]==306 and cross[0]==0
print("Special flats occupied by color 1",ticks[127],ticks[168],"first opposite colors at",cross[0])
# Low byte of the rank desired at each curve, immediately after its turn.
def syndrome(tags):
    a=[0]*286
    for t,i in enumerate(f):
        a[i] ^= tags[t]^tags[t-8]
    return a[127]^a[168]
tags=[t//8 for t in H]
assert syndrome(tags)==1
tags[563],tags[571]=tags[571],tags[563]
assert syndrome(tags)==0 and all(sorted(tags[j::8])==list(range(256)) for j in range(8))
print("Syndrome before/after exchanging t=563 and 571",1,0)
q=[0]*286
rows=[]
for t,i in enumerate(f+list(map(sigma,f))):
    k=t%2048
    shift=tags[k]^q[i]
    q[i] ^= tags[k]^tags[k-8]
    rows.append((i,curve(t),shift+(256 if t==0 else 0)))
assert not any(q)
text=''.join(f'{i} {j} {delta}\n' for i,j,delta in rows)
out=root/'commands.txt'
out.write_text(text)
print("commands.txt",hashlib.sha256(out.read_bytes()).hexdigest())
print("Command count",len(rows),"distinct visible edges",len({(i,j) for i,j,d in rows}),
      "distinct actors",len(set(rows)))
print("PASS")
