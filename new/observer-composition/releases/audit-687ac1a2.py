"""Standalone audit. Supply the extracted obelisk-certified root."""
import sys, re, json, hashlib
from itertools import combinations
from functools import reduce
from operator import xor
from pathlib import Path
if not __debug__:raise RuntimeError('This audit requires Python assertions')
root=Path(sys.argv[1])/'new/observer-composition/certified/receiver'
E=[1<<i for i in range(6)]
G=[36,20,11,4,2,1]
def vec(v):return reduce(xor,v,0)
def dot(x,y):return (x&y).bit_count()%2
def g(x,y):return dot(vec(u for m,u in zip(E,G) if x&m),y)
def pos(x):
    return (x.bit_count()+sum(g(a,b) for a,b in combinations(E,2) if a&x and b&x))%2
P=[x for x in range(64)if pos(x)]
assert len(P)==36
# Independent parity census by splitting the 36 slots. No elimination.
def moments(v):
    t=sum(v<<(6*i) for i,e in enumerate(E) if e&v)
    return t | (t<<36 if v.bit_count()%2 else 0)
def halves(p):
    t=[0]
    for x in p:
        m=moments(x)
        t.extend([c^m for c in t])
    return t
aim=vec(moments(a)for a in E)
A={}
for i,s in enumerate(halves(P[:18])):A.setdefault(s,[]).append(i)
parities={i|(j<<18)for j,s in enumerate(halves(P[18:]))for i in A.get(s^aim,[])}
assert len(parities)==64
print('Meet in the middle on the full 36-profile bank, 64 feasible parity words.')
ledger=json.loads((root/'full.json').read_bytes())['records']
body=None
for k in ('75','656','-2'):
    buf=(root/('Full'+k+'.obl')).read_bytes()
    assert hashlib.sha256(buf).hexdigest()==ledger[k+'/0']['source']
    lines=buf.decode().splitlines()
    names=json.loads(re.sub(r'([ar]\d+)',r'"\1"',lines[1].split('port ')[1]))
    inputs=E+ledger[k+'/0']['inputs']
    assert json.loads(lines[2].split(' = ')[1])==[[g(a,b) for b in inputs]for a in inputs]
    tape=re.findall(r'^(d\d+) = (other|turn)\((\w+),(\w+)\)$',buf.decode(),re.M)
    assert len(tape)==7724 and (body is None or tape==body)
    body=tape
    final=next(l for l in lines if l.startswith('case history')).split('[')[1].split(']')[0].split(',')[-984:]
assert sum(op=='turn' for _,op,*_ in body)==3106
def check(f):
    env=dict(zip(names,E+f))
    env['nilp']=0
    for d,op,i,j in body:
        u,v=env[i],env[j]
        if op=='turn':
            assert pos(u)
            env[d]=v^g(u,v)*u
        else:env[d]=v^u
    assert [env[k]for k in final]==[0]+E+f+[0]*(984-37)
    return [[env['d'+str(i)] for i in rows] for rows in
        [[3088,3101,3105,3289,3293],[3335],[3363,3369,3375,3381,3387,3391],[3580,3826,3862]]]
saw=set()
for item in ledger.values():
    f=item['inputs']
    w=vec(1<<P.index(x)for x in f)
    if item['id']>=0:
        assert w in parities and w not in saw
        saw.add(w)
    else:assert w not in parities
    code,ok,out,live=check(f)
    assert [32*i for i in item['code']]==code
    assert ok==[32*item['status'][2]] and out==item['output'] and live==item['live']
    assert [code,ok,out,live]==check(f[::-1])
    if w not in parities:continue
    m=[[vec(t for t in f if dot(x,t)*dot(y,t))for y in range(64)]for x in range(64)]
    valid=all(row[z]==z for row in m for z in row)
    assert bool(ok[0])==valid
    if valid:
        assert all(m[x][y]==vec(t for t in out if dot(x,t)*dot(y,t)) for x in range(64)for y in range(64))
    else:assert not any(out)
assert saw==parities
print('Common 7,724-command printed body, 132 evaluations including reversed port order, all live and restored values checked at the indicated boundaries.')
print('All 64 calibrated parities checked on every ordered input. All admissions recover exactly the released product. Both calibration failures refuse.')
