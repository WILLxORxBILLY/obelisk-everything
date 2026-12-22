"""Deterministic generated values checked against independent expected tags."""
import random, json
from toml_parser import loads
r=random.Random(1729)

def pair(depth=0):
    kind=r.randrange(7 if depth<4 else 5)
    if kind==0:
        v=r.randint(-(2**63),2**63-1)
        if v>=0:
            source=r.choice([str(v),hex(v),oct(v),bin(v)])
        else: source=str(v)
        return source,{'type':'integer','value':str(v)}
    if kind==1:
        v=''.join(r.choice('ab .#"\\\n\r\t\0é😀') for _ in range(r.randrange(20)))
        return json.dumps(v,ensure_ascii=False),{'type':'string','value':v}
    if kind==2:
        v=r.choice(['true','false'])
        return v,{'type':'bool','value':v}
    if kind==3:
        v=r.uniform(-1e100,1e100)
        return repr(v),{'type':'float','value':str(v)}
    if kind==4:
        v='2024-02-%02dT%02d:%02d:%02dZ' % (r.randint(1,29),r.randrange(24),r.randrange(60),r.randrange(60))
        return v,{'type':'datetime','value':v}
    if kind==5:
        items=[pair(depth+1) for _ in range(r.randrange(5))]
        return '['+', # element\n'.join(x[0] for x in items)+']',[x[1] for x in items]
    items=[pair(depth+1) for _ in range(r.randrange(5))]
    return '{'+', '.join('k%d = %s'%(i,x[0]) for i,x in enumerate(items))+'}',{'k%d'%i:x[1] for i,x in enumerate(items)}

for i in range(1000):
    src,expected=pair()
    assert loads('value = '+src)=={'value':expected},src

# Generated independent table-array instances must not share declaration state.
for n in range(1,51):
    source='\n'.join('[[items]]\nid=%d\n[items.detail]\nx=%d'%(i,i*i) for i in range(n))
    expected={'items':[{'id':{'type':'integer','value':str(i)},'detail':{'x':{'type':'integer','value':str(i*i)}}} for i in range(n)]}
    assert loads(source)==expected
print('Passed 1000 generated value roundtrips and 50 table-array checks')
