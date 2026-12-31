"""Latest Blueprint consumer. Compute the cost of suppressing the public site."""
from collections import Counter
from itertools import product
def B(u,v):
    return sum((u>>i&1)*(v>>(i^1)&1)for i in range(8))%2
def T(p,x):return x^(p*B(p,x))
e=64;f=128
def R(x):return T(e^f,T(f,x)^x)
def nextsite(i):
    return i^next(1<<j for j in range(6) if B(i,1<<j)) if i else 0
edges=[nextsite(i)for i in range(64)]
sizes=Counter(Counter(edges).values())
assert sizes=={1:22,2:21}
assert edges[1:4]==[3,3,2]
for i,b,hit in product(range(1,64),[0,1],[0,1]):
    y=i^edges[i];t=i^b*e;s=e*hit
    pulse=T(f^y,s)^s^T(e^f,s)
    assert pulse==y*hit
    restored=T(pulse,T(pulse,t))
    assert restored==t and (T(pulse,t)!=t)==bool(hit)
    tag=T(restored,pulse)^pulse
    assert tag==hit*t and R(tag)==b*hit*e
    assert tag^R(tag)^pulse==edges[i]*hit
for i in range(64):
    if i:assert nextsite(nextsite(nextsite(i)))==nextsite(i)
print('64 address classes, 43 next sites, 22 singleton and 21 double fibres. All pulses and both private replies pass.')
# With arbitrary exact delays as public operations, the class is already a
# function of the signed stream. No constant stream is an active phase.
from pathlib import Path
import json
h=json.loads(Path(__file__).with_name("equilibrium.json").read_text())['minus']
streams={tuple(h[j:]+h[:j])for j in range(512)}|{(0,)*512,(1,)*512}
assert len(streams)==514 and {x[1:]+x[:1] for x in streams}==streams
good=set()
for p,q in product(range(257),repeat=2):
    m,n=119*p-9*q,119*q-9*p
    if min(m,n)>=0 and m%14080==n%14080==0:
        good.add((p,q))
assert good=={(119*i+9*j,9*i+119*j) for i,j in product(range(3),repeat=2)}
assert (128,128) in good and (1,1) not in good
print('514 exact streams including both constants. All 66049 active subcounts give nine completable cells including empty.')
