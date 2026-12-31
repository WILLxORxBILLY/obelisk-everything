"""Independent manifest and grid checks, plus identities used by the new tests."""
from fractions import Fraction as Q
from pathlib import Path
import csv,io
import zstandard as z
if not __debug__: raise RuntimeError('assertions required')
base=Path(__file__).resolve().parent
old=base.parents[1]/'bridge/endpoint/ledger'
new=base/'ledger'
holes=set(map(int,(old/'open.txt').read_text().split()))
assert len(holes)==6283 and not (new/'open.txt').read_text()
def rows(p):
    raw=z.ZstdDecompressor().decompress((p/'summary.csv.zst').read_bytes())
    return csv.DictReader(io.StringIO(raw.decode()))
out={}
seen=set()
stages={}
for key,where in (('previous',old),('additional',new)):
    totals=[0]*6
    for a in rows(where):
        i,j,k,m=(int(a[b]) for b in ('id','left','right','mode'))
        assert 0<=j<=k<734 and i==j*734-j*(j-1)//2+k-j
        assert i not in seen and (i in holes)==(where==new)
        seen.add(i)
        if where==new: assert m//10 in range(9) and m%10 in (1,2)
        margin=Q(float.fromhex(a['margin']))
        assert margin>=Q(1,2**35)
        count=[1,int(j==k)]+[int(a[b]) for b in ('nodes','certified','excluded','local')]
        totals=[x+y for x,y in zip(totals,count)]
        v=stages.setdefault((key,m),[0]*6)
        v[:]=[x+y for x,y in zip(v,count)]
    out[key]=totals
assert seen==set(range(269745))
print("part,mode,pairs,diagonal,nodes,accepted,excluded,local")
for (key,m),v in sorted(stages.items()):print(key,m,*v,sep=',')
for key,v in out.items():print(key,'all',*v,sep=',')
print('combined','all',*(x+y for x,y in zip(*out.values())),sep=',')
# Exact boundaries of the angular subintervals
l,h=Q(39,128),Q(5,128)
assert 1-4*l+2*l*l<0 and l+5*h==Q(1,2)
assert all(Q(float(l+i*h/4))==l+i*h/4 and l+i*h/4!=Q(1,3) for i in range(21))
# The first and second tests below compare independently expanded values at L.
# Taking unit basis vectors checks coefficient identities for arbitrary inputs.
for i in range(6):
    A,B,C,D,E,c=[Q(j==i) for j in range(6)]
    g=A-B+C
    M=2*A-B
    H=2*c-D+E
    K=Q(89,100)*c
    assert D+3*H/8-K==(5*D+3*E)/8+3*c/4-K
    assert A-3*M/8+g/16==(5*A+5*B+C)/16
    assert D+H/3-K==(2*D+E+2*c-3*K)/3
    assert A-M/3+g/27==(10*A+8*B+C)/27
