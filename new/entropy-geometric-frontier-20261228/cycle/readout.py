"""Exact phase tests for separated probes and destructive production readers."""
import os,json
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
if not __debug__:raise RuntimeError('Enable assertions')
def rank(v):
    B={}
    for x in v:
        while x:
            k=x.bit_length()
            if k not in B:B[k]=x;break
            x^=B[k]
    return len(B)
def row(i):
    x=1
    for j in range(i.bit_length()):
        if i>>j&1:x^=x<<(1<<j)
    return x
def read(x,y):return (x&y).bit_count()%2
def probe(b):
    n=len(b)
    return sum((sum(b[i]*read(row(j),1<<i) for i in range(j+1))%2)<<j for j in range(n))
def check(s):
    m=len(s)//2
    P=[u for u in range(m) if s[u]==s[u+m]==1]
    Z=[u for u in range(m) if s[u]==s[u+m]==0]
    S=[u for u in range(m) if s[u]!=s[u+m]]
    F=probe(s[:m]);G=probe([x^y for x,y in zip(s[:m],s[m:])])
    for i,b in enumerate(s):
        x=row(i)&((1<<(m+1))-1)
        assert read(x,F)^(read(x,1<<m)&read(x,G))==b
    pos=[sum(u%8==a for u in P) for a in range(8)]
    neg=[sum(u%8==a for u in Z) for a in range(8)]
    assert pos==neg==[8]*8 and len(S)==128
    passed=[]
    for j in range(1,10):
        mask=(1<<j)-1
        rows=[row(u)&mask for u in P]
        r=rank(rows)
        surviving=sum(rank(rows+[row(u)&mask])>r for u in S)
        # Enumerate all possible coefficients as a separate functional test.
        valid=[g for g in range(1<<j) if not any(read(y,g) for y in rows)]
        assert surviving==sum(any(read(row(u),g) for g in valid) for u in S)
        passed.append(surviving)
    assert passed==[0]*8+[128]
    print('P per residue mod 8',pos,'split residues separated at j=1..9',passed)
    print('257-dimensional one-product probes',hex(F),hex(1<<m),hex(G))
s=list(map(int,Path('winner.txt').read_text().strip()))
for signs in [s,[b^1 for b in s]]:check(signs)
for r in json.load(open('actors.json')):
    starts=[int(i,16) for i in r['starts']]
    offsets=[i^starts[0] for i in starts]
    assert rank(offsets)==3
    for i,x in enumerate(offsets):
        assert (x^x>>3^x>>6)&7==i and x==offsets[i&1]^offsets[i&2]^offsets[i&4]
print('Six joint active spans 265+3=268')
print('PASS')
