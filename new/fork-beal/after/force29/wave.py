"""Run a tight six-product sign witness and its failed mask deletion."""
import sys,os
sys.path.insert(0,os.getcwd())
from program import *
from spectral import signed,pairs,bit,rank
from itertools import product
def transform(f):
    a=f[:]
    d=1
    while d<len(a):
        for i in range(len(a)):
            if i&d:a[i^d],a[i]=a[i^d]+a[i],a[i^d]-a[i]
        d*=2
    return a
# Verify against the actual star extracted by the earlier four-turn reduction.
sys.path.insert(0,str(Path('../price25').resolve()))
from price import star,cell
assert tuple(star)==(0,5,13,12,14,10)
assert sum(cell['signs'][i]for i in star)%2
G=[0,1,2,4,8,15]
assert {x^y for x in G for y in G}==set(range(16))
for x,y in product(G,repeat=2):
    assert int((x^y)in G[1:])==int((x==0)^(y==0))
raw=[4,8,5,14,14,6]+[1<<i for i in range(4,10)]
M=[0,0,1,0,1,2]+[0]*6
m=Model('Tight',[row(i,10) for i in range(1024)])
terms=[m.linear(m.raw,w)for w in raw]
for j in (0,1,3):terms[j]=m.add(terms[j],m.const)
g=[]
for j in range(12):
    if M[j]:terms[j]=m.add(terms[j],m.linear(g,M[j]))
    if j%2:g.append(m.mul(*terms[j-1:j+1]))
out=m.add(m.linear(m.raw,11),m.linear(g,62))
# Toggle one terminal coefficient at the output.
broken=m.add(out,g[1])
y=[int((x&15) in G[1:])^pairs(x>>4)for x in range(1024)]
assert m.V[out]==pack(y)
d=row(m.V[broken]^m.V[out],1024)
assert sum(d)>0
m.table('truth',y)
m.src+=['prove force(unit,1,other('+out+',truth),0)',
        'prove force(unit,1,other('+broken+',truth),"free")',
        'refute covers('+broken+',truth)','prove derive(['+out+'],truth)']
W=transform(list(map(signed,y)))
assert all(u%16==0 for u in W)
H=[x//16 for x in W]
assert H==[signed(pairs(x>>4))*(8*int(x&15==0)+1-sum(signed(bit(x&v))for v in G))for x in range(1024)]
# Inspect every possible complement of an affine odd spectrum on six bits.
# Its inverse transform must be the original signed row masked by a subset.
from refine import spaces
g0=[signed(pairs(x))for x in range(64)]
w=[x//8 for x in transform(g0)]
assert w==g0
valid=[]
for k in range(7):
    for L in spaces(6,k):
        seen=set()
        for j in range(64):
            if j in seen:continue
            seen.update(x^j for x in L)
            vals=[0]*64
            for x in L:vals[x^j]=w[x^j]
            B=transform(vals)
            if not all(x in [0,s*8]for x,s in zip(B,g0)):continue
            misses=[x for x in range(64)if B[x]==0]
            rigid=[i for i in range(3)if all((x>>(2*i))&3 for x in misses)]
            if misses:assert len(rigid)<2
            valid.append([j,k,sum(1<<x for x in L),len(misses),rigid])
print('valid nonempty affine supports',len(valid),'nontrivial allowing one active',sum(bool(r[-1])and r[-2]>0 for r in valid))
print('deleted coefficient changes',sum(d))
save('wave.json',dict(star=star,labels=G,raw=raw,masks=M,f=y,d=d,W=H,
                       counts=[sum(t[1]==k for t in valid)for k in range(7)],**m.check()))
