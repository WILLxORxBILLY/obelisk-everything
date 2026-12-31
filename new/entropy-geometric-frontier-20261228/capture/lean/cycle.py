"""The second capture can preserve the peak. Check it on the original trace."""
from collections import Counter
from pathlib import Path
import hashlib,json
if not __debug__:raise RuntimeError('assertions required')
f=Path(__file__).resolve().parents[2]/'receipt/equilibrium.json'
assert hashlib.sha256(f.read_bytes()).hexdigest()=='bae78be863c43c82426b7076dd4cf6f5cda9d33414d15684850bb8b2c83740de'
D=json.loads(f.read_text())
x=D['minus']
I=range(512)
def mask(z):return sum(bit<<i for i,bit in enumerate(z))
def rotate(s):return s//2 | (s%2)<<511
def rank(s):
    n=0
    while s:n+=1;s^=rotate(s)
    return n
def bank(s):
    rows={}
    for j in I:
        t=s;r=1<<j
        while t:
            i=t.bit_length()
            if i not in rows:rows[i]=t,r;break
            y,k=rows[i];t^=y;r^=k
        s=rotate(s)
    return rows
def pull(rows,s):
    r=0
    while s:
        y,k=rows[s.bit_length()];s^=y;r^=k
    return r
assert [sum(x[k::4]) for k in range(4)]==[64,64,74,54]
assert sum(x)==256
mark={16,52,80,97,113,137,140,141,144,149,176,177,216,220,233,237,248,252}
z=[x[i]^(i%256 in mark) for i in I]
rows=bank(mask(x))
assert len(rows)==rank(mask(z))==rank(mask(x))==259
r=pull(rows,mask(z))
lags=[j for j in I if r>>j&1]
assert all(z[i]==sum(x[(i+j)%512]for j in lags)%2 for i in I)
def profile(z,n,h=1):
    return Counter((tuple(z[(i+h*j)%512]for j in range(n)),x[i])for i in I)
for code in [D['receipt'],z]:
    for n in [1,2,3]:
        c=profile(code,n)
        print('Old' if code!=z else 'Two-use','captures',n,sorted(c.values()))
        if n==1:assert sorted(c.values())==[18,18,238,238]
        if n==2 and code==z:
            assert all(v==(119 if bits[0]==f else 9) for (bits,f),v in c.items())
            assert len(c)==8
        if n==2 and code!=z:assert sorted(c.values())==[8,9,9,10,114,115,123,124]
        if n==3:assert len(c)==16
print('XOR of original four-slide replies at offsets',lags)
print('PASS')
