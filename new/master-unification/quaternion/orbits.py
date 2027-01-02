"""Enumerate each possible projected stabilizer once, then close the small surviving list."""
from pathlib import Path
import json
from collections import Counter
assert __debug__
M=json.loads(Path('data/machine.json').read_text())
G=M['G']
Q=sum(1<<j for j in G)
odd=set(G)
hot=[sum(1<<j for j in G if (i^j) in odd) if i in odd else 0 for i in range(256)]
T=[[i^(k if ((i^k) in odd)==(i in odd) else 0) for i in range(256)] for k in [1<<j for j in range(8)]]
def push(s,f):
    z=0
    while s:
        k=s&-s
        z|=1<<f[k.bit_length()-1]
        s^=k
    return z
def admissible(s):
    x=s&Q
    while x:
        l=x&-x
        x^=l
        if hot[l.bit_length()-1]&x:return False
    return True
def enum(mask):
    u=[i for i in range(8) if mask>>i&1]
    rows=[2**i for i in u]
    free=[(j,2**k) for j,i in enumerate(u) for k in range(i+1,8) if not (mask>>k)&1]
    for i in range(1<<len(free)):
        if i:
            j,k=free[(i&-i).bit_length()-1]
            rows[j]^=k
        w=[0]
        for a in rows:w+=[x^a for x in w]
        yield sum(1<<v for v in w)
print('dimension,spaces,admissible,min_orbit,min_frames')
total=0
for d in range(9):
    n=0;good=set()
    for mask in range(256):
        if mask.bit_count()==d:
            for s in enum(mask):
                n+=1
                if admissible(s):good.add(s)
    total+=n;cnt=len(good)
    sizes=[]
    while good:
        root=min(good);good.remove(root);queue=[root];visited={root}
        for s in queue:
            for f in T:
                z=push(s,f)
                if z in visited:continue
                good.remove(z);visited.add(z);queue.append(z)
        sizes.append(len(queue))
    m=min(sizes,default=0)
    print(d,n,cnt,m,m<<(8-d),sep=',')
    assert bool(cnt)==(d<=5) and (d==0 or not m or (m<<(8-d))>512)
assert total==417199
