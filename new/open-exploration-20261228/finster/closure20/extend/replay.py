"""Independently parse tree grammars by pending-child count and audit all bins."""
import csv,struct,zstandard
from pathlib import Path
assert __debug__
def scan(f,fields):
    with zstandard.ZstdDecompressor().stream_reader(Path(f).open('rb')) as b:
        while r:=b.read(fields*4):
            *ix,size=struct.unpack('<'+'I'*fields,r)
            buf=b.read(size)
            assert len(buf)==size
            left=1
            for p,t in enumerate(buf):
                assert left>0
                left+=1 if t<6 else 0 if t==9 else -1
                if t>=16:yield ix,p,t-16
                else:assert t<=7 or t==9
            assert left==0
            yield ix,size,-1
a=[0]*36
c=[0]*36
added=iter(scan('delta.zst',3))
following=next(added)
for [n],p,t in scan('../../residual/proof/ledger/trees.bin.zst',2):
    if t<0:continue
    a[t]+=1
    if t<=24:continue
    assert following and following[0]==[n,p]
    while following and following[0]==[n,p]:
        assert following[2]<=24
        if following[2]>=0:c[following[2]]+=1
        following=next(added,None)
assert following is None
with open('hist.csv') as f:
    r=csv.reader(f)
    next(r)
    rows=[list(map(int,row)) for row in r]
    assert rows==[[i,a[i],(a[i] if i<25 else 0)+c[i],c[i]] for i in range(36)]
print('complete prefix check',sum(a),sum(c),sum(row[2] for row in rows))
