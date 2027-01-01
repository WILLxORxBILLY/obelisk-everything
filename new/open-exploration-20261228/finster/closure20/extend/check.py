"""Read both complete streams and check the graft addresses and margin histograms."""
from collections import Counter
from fractions import Fraction as Q
from pathlib import Path
from struct import Struct
import csv, zstandard
assert __debug__
def records(path,fmt):
    s=zstandard.ZstdDecompressor().decompress(Path(path).read_bytes())
    f=Struct(fmt)
    i=0
    while i<len(s):
        *idx,n=f.unpack_from(s,i)
        i+=f.size
        t=s[i:i+n]
        assert len(t)==n and n
        yield idx,t
        i+=n
    assert i==len(s)
a,b=Counter(),Counter()
extra=iter(records('delta.zst','<III'))
count=0
for n,([i],t) in enumerate(records('../../residual/proof/ledger/trees.bin.zst','<II')):
    assert n==i
    a.update(t)
    if max(t)<=40:continue
    for j,tag in enumerate(t):
        if tag<=40:continue
        ij,u=next(extra)
        assert ij==[i,j] and max(u)<=40
        b.update(u)
        count+=1
assert next(extra,None) is None and n==269744
legal=set(range(8))|{9}|set(range(16,52))
assert not (set(a)|set(b))-legal
assert count==sum(a[k] for k in range(41,52))==200484
assert (sum(a[k] for k in range(16,52)),a[6],a[7])==(12081937,667516,34837)
assert (sum(b[k] for k in range(16,41)),b[6],b[7])==(338023,16751,1308)
with open('hist.csv','w') as f:
    w=csv.writer(f,lineterminator='\n')
    w.writerow(['minus_log2','old','new','inserted'])
    for j in range(36):
        w.writerow([j,a[16+j],(a[16+j] if j<=24 else 0)+b[16+j],b[16+j]])
print('computed, excluded, delegated',12081937-count+338023,a[6]+b[6],a[7]+b[7])
k=Q(7,172)
assert 4*(1+4*k)==Q(200,43) and (1+9*k)/80==Q(47,2752)
for start,end,sign in [(Q(1,8),24,-1),(Q(7,50),35,1)]:
    m=Q(1,2**end)
    assert m-14*m/16==m/8 and m/16<Q(1,10**6)
    print('multiplier',start+sign*m/16,'exterior reserve',m/8)
