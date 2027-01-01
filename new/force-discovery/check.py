"""Independent verifier. No imports from the search implementation."""
import hashlib, itertools, json, pathlib, re, subprocess, sys, time
if not __debug__:raise RuntimeError("checks require assertions")
start=time.perf_counter()
d=pathlib.Path(sys.argv[1])
def get(name):return json.loads((d/(name+'.json')).read_bytes())
s=subprocess.check_output(['git','show','5a8f616930531aa8a045c90148ec1ff682c5fbce:new/blueprint-derive/native/DeriveControl.obl'],text=True)
raw={name:json.loads(row) for name,row in re.findall(r'^read ([ra]\d+) = (\[.*\])$',s,re.M)}
def number(row):return int(''.join(map(str,row))[::-1],2)
def vals(letter,n):return map(number,zip(*(raw[letter+str(i)] for i in range(n))))
cases=dict(zip(vals('r',10),vals('a',47)))
keys=sorted(cases)
assert len(keys)==231
first=get('first')
def lin(a):return number((a&x).bit_count()%2 for x in keys)
inputs=[lin(1<<i) for i in range(10)]
targets=[number(cases[x]>>j&1 for x in keys) for j in range(47)]
V=[(1<<231)-1]+inputs
for name in ('universal','reverse'):
    data=get(name)
    assert data['keys']==keys and len(data['trades'])==len(data['net']['nodes'])==220
    wires=[0]+V
    for (i,j,w),node in zip(data['trades'],data['net']['nodes']):
        assert node==['change',min(i,j),max(i,j)]
        mask=int(w,16)
        assert 0<mask<1<<231
        assert all((u&mask).bit_count()%2==0 for u in wires)
        z=wires[i]&wires[j]
        assert (z&mask).bit_count()%2==1
        wires.append(z)
    assert data['net']['roots']==list(range(1,len(wires)))
def projector(cols):
    rows=[]
    def project(x):
        for bit,v in rows:
            if x&bit:x^=v
        return x
    for c in cols:
        z=project(c)
        if z:rows.append((z&-z,z))
    return project,len(rows)
pv,rv=projector(V)
pw,rw=projector(V+targets)
assert (rv,rw)==(11,57)
factors=list(map(lin,range(1024)))
# For each left factor linearity gives all right factors by doubling.
matrices=set()
hits=0
for a in range(1,1024):
    remainders=[0]
    for u in inputs:
        z=pw(factors[a]&u)
        remainders+= [r^z for r in remainders]
    for b in range(a+1,1024):
        if remainders[b]:continue
        residual=pv(factors[a]&factors[b])
        if not residual:continue
        assert residual==pv(targets[1])
        hits+=1
        matrices.add(tuple(sorted((a,b,a^b))))
assert hits==3*len(matrices)==12
assert matrices=={tuple(sorted((a,b,a^b))) for a,b in [r['factors'] for r in first['live']['products']]}
for x,v in cases.items():
    assert (v>>1)&1 == ((x>>9)&(1^(x>>1)^(x>>8))&1)
assert len(first["trade"])%2==0
for i in range(10):
    assert sum((x>>i)&1 for x in first["trade"])%2==0
assert sum(cases[x]>>1&1 for x in first['trade'])%2==1
for f in d.glob('*.obl'):
    receipt=get(f.stem+'.receipt')
    assert receipt['source']==hashlib.sha256(f.read_bytes()).hexdigest()
    wrong=[i for i,z in enumerate(receipt['checks']) if not z[-1]]
    assert (receipt['exit'],wrong)==((2,[2]) if f.stem=='FrameFlip' else (0,[]))
print('Verified 440 cancellations and 522753 unordered pairs,',hits,'nonfree hits in',len(matrices),'planes, seconds',time.perf_counter()-start)
