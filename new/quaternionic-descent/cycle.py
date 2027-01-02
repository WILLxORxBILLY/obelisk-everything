"""Ordered quantum group bar tests. Emit native readouts from the produced actor expressions."""
import json, re, subprocess, sys, tempfile
from hashlib import sha256
from pathlib import Path
from collections import Counter
from itertools import permutations
from bank import V, B, eta, planes, axes, here, span
from native import lst

source = (here.parent/'joint-acquisition-frontier/quaternionic-global-anomaly-check.js').read_text()
cycle = json.loads(re.search('const cycle=(.*);',source)[1])
bars = [(n,g,h,k) for n,g,h,k in cycle if g*h*k]
def mul(g,h):
    return g^h^(((g&h&1)^((g&h)>>1&1)^((g>>1)&h&1))<<2)
def boundary(g,h,k):
    c = Counter()
    for u,v,m in [(h,k,1),(mul(g,h),k,-1),(g,mul(h,k),1),(g,h,-1)]:
        if u and v:
            c[u,v]+=m
    return c
assert len(bars)==9
faces = [boundary(*t[1:]) for t in bars]
assert all(sum(t[0]*f[u,v] for t,f in zip(bars,faces))==0 for u in range(8) for v in range(8))
basis = []
pivots = []
for u in range(1,8):
    for v in range(1,8):
        column = sum((f[u,v]%2)<<i for i,f in enumerate(faces))
        if column not in span(basis):
            basis.append(column)
            pivots.append((u,v))
even = span(basis)
assert len(even)==256 and all(x.bit_count()%2==0 for x in even)
print('normalized bars',bars,'gauge pivots',pivots)
pairs = [(a,b) for p in planes for a,b in permutations(p,2)]
def mask(a,b,g):
    return (a if g&1 else 0)^(b if g&2 else 0)
def xor(xs):
    acc,*rest=xs
    for y in rest:
        acc=f'other({acc}, {y})'
    return acc
def dual(fn):
    return next(x for x in V if all(B(x,i)==fn(i) for i in axes))
def program(pairs):
    src = (here/'native-bank.obl').read_text().split('case bank =')[0].splitlines()
    for g in range(4):
        src.append(f'case c{g} = '+lst(f'g{mask(a,b,g)}' for a,b in pairs))
        for i in axes:
            bit = dual(lambda x: int(x==i))
            row = dual(lambda x: eta(x,i))
            src.extend([f'read x{g}b{i} = compare(g{bit}, c{g})',
                        f'read y{g}b{i} = compare(g{row}, c{g})'])
    for j,(_,g,h,k) in enumerate(bars):
        value = xor([f'change(change(x{g%4}b{i}, x{h%4}b{i}), y{k%4}b{i})' for i in axes])
        src.append(f'read bar{j} = '+value)
    src.append('read holonomy = '+xor([f'bar{i}' for i in range(9)]))
    src.extend(['read trivial = other(holonomy, holonomy)','prove force(trivial, 0, holonomy, 1)'])
    return src

def execute(src):
    with tempfile.TemporaryDirectory() as d:
        path=Path(d)/'test.obl'
        path.write_text('\n'.join(src)+'\n')
        data=json.loads(subprocess.check_output([sys.argv[1],'run',path]))
        p=data['payload']
        assert sha256(json.dumps(p,sort_keys=True,separators=(',',':'),ensure_ascii=False).encode()).hexdigest()==data['sha256']
        assert p['input']['source_sha256']==sha256(path.read_bytes()).hexdigest()
        assert p['result']['all_satisfied']
        return p['result']['values']
if __name__=='__main__':
    hist = Counter()
    for off in range(0,len(pairs),420):
        chunk = pairs[off:off+420]
        result = execute(program(chunk))
        for l,(a,b) in enumerate(chunk):
            total = 0
            for j,(n,g,h,k) in enumerate(bars):
                f = result[f'bar{j}'][l]
                assert f==eta(mask(a,b,k),mask(a,b,g)&mask(a,b,h))
                total+=n*f
            assert result['holonomy'][l]==1
            hist[total]+=1
    assert hist=={1:2056,-1:2608,-3:2056}
    print('Native numerators on 6720 ordered planes',hist)
    src=program([(1,2)])
    src.append('read truth = '+lst([x.bit_count()%2 for x in range(512)]))
    for j in range(9):
        src.append(f'read query{j} = '+lst([(x>>j)&1 for x in range(512)]))
    for drop in range(-1,9):
        src.append(f'read record{drop+1} = '+lst([f'query{j}' for j in range(9) if j!=drop]))
        src.append(('prove' if drop<0 else 'refute')+f' covers(record{drop+1}, truth)')
    execute(src)
    print('all 9 omissions fail, joint panel passes')
    artifact=here/'cycle.obl'
    code='\n'.join(src)+'\n'
    if artifact.exists():
        assert artifact.read_text()==code
    else:
        artifact.write_text(code)
