"""Use binary characters instead of matrix conjugations. Rebuild every scalar ledger row."""
from fractions import Fraction as F
import csv
s=(0,1,1,1,1,1,1,-1,1,1,1,-1,1,-1,-1,1)
def times(a,b):
    # X, negative Y, Z. Values are Gaussian units.
    if not a or not b or a==b:return 1
    return -1j if (b-a)%3==1 else 1j
def phase(i,j):return times(i%4,j%4)*times(i//4,j//4)
A=[[s[i]*int((phase(i,j)**2).real) for i in range(16)] for j in range(16)]
for i,a in enumerate(A):
    for j,b in enumerate(A):assert sum(x*y for x,y in zip(a,b))==(15 if i==j else -1)
    row=[1]+[0]*15
    tr=[]
    for k in range(4):
        row=[sum(a[j]*row[j^i]*phase(j,j^i) for j in range(16)) for i in range(16)]
        tr.append(4*row[0])
    assert tr==[0,60,24,1140],tr
print('Pauli multiplication, power sums and character orthogonality passed')
L=F(829469,100000); l=L-F(1,100000);B=F(13,4);T=F(2117,5000)
def vals(p):
    d=p/25
    r=F(3,10000)+p*(F(1,5)-F(87,500)**2)/20
    u=0
    for i in (1,2):
        for j in (1,2):
            a=F(i*j,25)
            u+=p*p*min(T*a,L*a*a)
    return p,r,u,r-u+(l-B)*d*d/16,r-u+(l-B)*d*d/15
rows=list(csv.reader(open('mixed.csv')))
assert len(rows)==501
for k,r in enumerate(rows[1:],1):
    assert tuple(map(F,r))==vals(F(k,1000))
for j in (8194,8195):
    p,r,u,c,d=vals(F(j,100000))
    assert d>F(18,10**9)>0>c+2*(L-l)*(p/25)**2
print('500 table rows and both sharp-side probes independently replayed')
