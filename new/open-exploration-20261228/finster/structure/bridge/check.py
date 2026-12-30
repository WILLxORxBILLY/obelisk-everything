"""Read all original dyadic margins, pin both streams and test the new transfer."""
import csv,hashlib,io
from fractions import Fraction as Q
from itertools import combinations_with_replacement as pairs
from pathlib import Path
import zstandard as z
if not __debug__:raise SystemExit(2)
def get(name,digest):
    b=z.ZstdDecompressor().decompress((Path('../../residual/proof/ledger')/(name+'.zst')).read_bytes())
    assert hashlib.sha256(b).hexdigest()==digest
    print(name,len(b),digest)
    return b
get('trees.bin','15ab2aa02413c9e885dd7807f645aca7490348a9cf3e6dc1b1f15321b1146564')
b=get('summary.csv','7a345ad1885cd731b2f93102a4a1ed71fa98996388b66bf1e88c7511689e30d2')
data=csv.DictReader(io.StringIO(b.decode()))
totals=[0,0,0]
least=(Q(10),-1)
for i,((x,y),row) in enumerate(zip(pairs(range(734),2),data,strict=True)):
    assert [i,x,y]==[int(row[k]) for k in ['id','left','right']]
    for j,key in enumerate(['certified','excluded','local']):
        totals[j]+=int(row[key])
    if int(row['certified']):
        m=Q(float.fromhex(row['margin']))
        assert m-14*Q(1,2**39)>=Q(1,2**38)
        least=min(least,(m,i))
assert (i+1,totals,least[1])==(269745,[12081937,667516,34837],267404)
print(i+1,'closed pairs',totals,'least',least[0],'at',least[1])
assert 4*Q(1,2**38)/256==Q(1,2**44)
print('Every computed bound remains at least 2^-38 at |epsilon| <= 2^-39')
for m in range(2,17):
    D=2**m;K=2*m+1
    g=Q(D**2,2)-D**3//2+Q(D**2*(D**2-1),2*(D+1))
    # On the constant eigenspace A has eigenvalue D^2/2.
    assert g==0
    norm=Q((D+2)*(D-K+1),2*D*K*(D+1))
    assert norm*D**2==Q(D*(D+2)*(D+1-K),2*K*(D+1))
    assert (norm==0)==(m==2)
assert 256*(Q(11,400)+Q(1,20)/8)==18*Q(12,25)
print('Gram identity and mismatch coefficient PASS')
