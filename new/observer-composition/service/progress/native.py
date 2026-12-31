"""Compile a common local guard and involution, then audit every input literally."""
from pathlib import Path
from collections import Counter
from functools import reduce
import sys,subprocess,hashlib,tempfile,json
X=range(256)
def B(x,y):return ((x&y>>4)^(y&x>>4)).bit_count()%2
table=[0]*256
panel=json.loads(Path('panel.json').read_text())
for pair in panel:
    for p,a,q in pair:
        table[p]=a+256;table[q]=a
m=table.copy()
for bit in range(8):
    for j in X:
        if j>>bit&1:m[j]^=m[j^(1<<bit)]
A=[1<<i for i in range(8)]
ops=[]
def gate(kind,x,y):
    ops.append((kind,x,y));return -len(ops)
def turn(a,x):return gate("turn",a,x)
def plus(a,x):return gate("other",a,x)
def convert(w,u,v):
    if u==v:return w
    if not B(u,v):
        t=next(k for k in X if B(k,u) and B(k,v))
        if t not in A:
            assert t.bit_count()==2
            t=plus(t&-t,t^(t&-t))
        w=plus(turn(t,w),w)
    return plus(turn(v,w),w)
# Positive slots are fixed basis actors, slot zero the input, negative slots temporaries.
mon={0:1};rhs={}
for j in range(8):
    u=1<<(j^4);mon[1<<j]=convert(plus(turn(u,0),0),u,1)
    rhs[1<<j]=convert(mon[1<<j],1,16)
for j in range(1,256):
    if j in mon:continue
    t=j&-j
    mon[j]=plus(turn(mon[j^t],rhs[t]),rhs[t])
def sumall(lst):return reduce(plus,lst)
outputs=[sumall([mon[j] for j in X if m[j]>>i&1]) for i in range(9)]
arm=outputs[8]
actor=sumall([convert(f,1,a) for f,a in zip(outputs,A)])
target=turn(actor,0)
def check(x):
    D={a:a for a in A}
    D[0]=x
    for i,(op,a,b) in enumerate(ops,1):
        u,v=D[a],D[b]
        D[-i]=v^u if op=='other' or B(u,v) else v
    assert D[arm]==table[x]>>8 and D[actor]==table[x]%256
    assert D[target]==x^(table[x]%256)
    return D[target]
assert all(check(check(x))==x for x in X)
def name(x):return 'u'+str(x)
def source(samples):
    cols=['model Guard {',' port ['+','.join(map(name,A))+']',' compare = '+json.dumps([[B(a,b) for a in A] for b in A]),'}']
    for t in X:
        if t in A:continue
        x=t&-t if t else 1
        cols.append(f'u{t} = other(u{x},u{x^t})')
    out=[];arms=[];ags=[]
    for x in samples:
        def lit(i):return name(i) if i>0 else name(x) if not i else f'x{x}v{-i}'
        for j,(op,u,v) in enumerate(ops,1):
            cols.append(f'{lit(-j)} = {op}({lit(u)},{lit(v)})')
        out.append(lit(target));arms.append(lit(arm));ags.append(lit(actor))
    cases=out+arms+ags
    expected=[check(x) for x in samples]+[table[x]>>8 for x in samples]+[table[x]%256 for x in samples]
    cols+=['case got = ['+','.join(cases)+']','case want = ['+','.join(map(name,expected))+']','read nil = '+json.dumps([0]*len(cases))]
    for a in A:cols.append(f'prove force(nil,0,other(compare(u{a},got),compare(u{a},want)),0)')
    return '\n'.join(cols)+'\n'
samples=[0,21,140,153,3,22,151,216]
body=source(samples)
if len(sys.argv)>1:Path(sys.argv[1]).write_text(body)
print('Common local network',dict(Counter(t for t,_,_ in ops)),len(ops),'gates. All input profiles and reverses passed.')
print('Native sample',samples,'sha256',hashlib.sha256(body.encode()).hexdigest(),flush=True)
with tempfile.TemporaryDirectory() as td:
    Path(td,'Guard.obl').write_text(body)
    subprocess.run([sys.executable,'-B',str(Path('../../boundary/native.py').resolve()),'Guard.obl'],cwd=td,check=True)
