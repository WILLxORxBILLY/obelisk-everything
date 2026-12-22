"""Transport the actual Ladder array into the paired coordinates, retaining orientation."""
from tower import B,J,pack
from field import mul,OMEGA
from pathlib import Path
import json,os
if not __debug__:raise RuntimeError("assertions required")
os.chdir(Path(__file__).resolve().parent)
read=lambda s:json.loads(Path(s).read_text())
E=read('../inputs/clock/Menus.json')['exp']
assert E==read('../inputs/strength/Menus.json')['exp']
assert E[0]==1 and sorted(E)==list(range(1,256))
assert all(E[(i+1)%255]==((x<<1)^(285 if x&128 else 0)) for i,x in enumerate(E))
L={a:i for i,a in enumerate(E)}
def prod(x,y):return E[(L[x]+L[y])%255] if x*y else 0
def power(x,k):return E[L[x]*k%255] if x else 0
def tr(z):return z^power(z,2)^power(z,4)^power(z,8)
def pairing(x,y):return tr(prod(x,power(y,16))^prod(power(x,16),y))
t=next(x for x in range(256) if power(x,4)^x^1==0 and power(x,5)==E[85])
u=next(x for x in range(256) if power(x,16)^x==1)
def embed(x):
    z=0
    for k in range(4):
        if x>>k&1:z^=power(t,k)
    return z
assert embed(OMEGA)==E[85]
assert all(prod(embed(x),embed(y))==embed(mul(x,y)) for x in range(16) for y in range(16))
def m(i):
    a,b=pack(i);return embed(a)^prod(u,embed(b))
P=[m(i) for i in range(256)]
assert sorted(P)==list(range(256))
for x in range(256):
    assert P[J(x)]==prod(P[x],E[85])
    for y in range(256):
        assert P[x^y]==P[x]^P[y]
        assert B(x,y)==pairing(P[x],P[y])
g=read('groups.json')
slope=[];idx=[]
for band in g:
    row=[]
    for a,b,c in band:
        j=L[P[a]]%85
        row.append(j)
        assert {P[a],P[b],P[c]}=={E[j],E[j+85],E[j+170]}
    s=row[0]%17
    assert sorted(row)==[s+17*j for j in range(5)]
    idx.append(row);slope.append(s)
assert sorted(slope)==list(range(17))
cols=[P[1<<j] for j in range(8)]
print('t, u, order-three multiplier',t,u,E[85])
print('Binary columns',cols)
print('Outer classes in original exponent order by paired slope',slope)
print('PASS 65536 addition and pairing checks, 256 oriented images, 85 triples, 17 classes')
Path('labels.json').write_text(json.dumps(dict(t=t,u=u,columns=cols,paired_to_original=P,exponent_class=slope,exponent_triple=idx),indent=1)+'\n')
