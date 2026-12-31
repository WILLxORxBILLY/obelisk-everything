"""Compare restricted affine/product circuits against zero-preserving ones."""
from itertools import combinations, product
from collections import Counter
from pathlib import Path
import subprocess, json, os, re

def span(bank, g):
    return frozenset(bank | {v ^ g for v in bank})

def banks(n, constants):
    base = frozenset({0})
    for j in range(n):
        base = span(base, sum(((x >> j) & 1) << x for x in range(1 << n)))
    if constants:
        base = span(base, (1 << (1 << n)) - 1)
    todo, seen = [base], {base}
    for state in todo:
        yield state, (len(state) // len(base)).bit_length()-1
        for g in {a & b for a,b in combinations(state, 2)} - state:
            new = span(state, g)
            if new not in seen:
                seen.add(new)
                todo.append(new)

def prices(n, constants, outputs):
    out = {}
    for bank,cost in banks(n, constants):
        for goals in product(bank,repeat=outputs):
            out.setdefault(goals,cost)
        if len(bank) == 1 << ((1 << n) - int(not constants)):
            break
    return out

def project(full, mask):
    table = {}
    for v,c in full.items():
        z = tuple(x & mask for x in v)
        table[z] = min(table.get(z,c),c)
    return table

def audit(n, m):
    affine, bare = [prices(n, a, m) for a in (True, False)]
    forms = [x for (x,),c in prices(n, False, 1).items() if c == 0]
    tested = impossible = 0
    premiums = Counter()
    for mask in range(1, 1 << (1 << n)):
        regular = project(affine,mask)
        strict = project(bare,mask)
        padded = project(affine,mask | 1)
        assert strict == {v:c for v,c in padded.items() if all(t%2==0 for t in v)}
        tested += len(regular)
        impossible += len(regular) - len(strict)
        if mask & 1:
            assert all(c == regular[v] for v,c in strict.items())
            continue
        rho = min(k for k in range(1,n+1) if any(
            all(any(x>>i & 1 for x in probes) for i in range(1<<n) if mask>>i & 1)
            for probes in combinations(forms,k)))
        assert max(c - regular[v] for v,c in strict.items()) == strict[(mask,)*m] == rho-1
        premiums[rho-1] += 1
    return dict(inputs=n, outputs=m, tables=tested, impossible=impossible, premiums=dict(premiums))

def native(src):
    p = subprocess.check_output([os.environ['B'],'emit','lattice',src+'.obl'])
    code = json.loads(p)['payload']['result']['bristol']
    Path(src+'.bristol').write_text(code)
    results=[]
    for block in re.split(r'# --- NEXT_CIRCUIT_BLOCK j\d+ ---\n',code):
        header,ins,outs,*rest=[x for x in block.splitlines() if x.strip()]
        assert ins=='1 2' and outs=='1 1'
        vals=[]
        for x in range(4):
            v=[x&1,x>>1]
            for line in rest:
                ni,no,*a,t,op=line.split()
                assert int(t)==len(v) and int(ni)==len(a) and no=='1'
                z=[v[int(i)] for i in a]
                if op=='INV':v.append(z[0]^1)
                elif op=='AND':v.append(z[0]&z[1])
                else:
                    assert op=='XOR'
                    v.append(z[0]^z[1])
            vals.append(v[-1])
        results.append([vals,block.count('AND'),block.count('INV')])
    return results

data=dict(costs=[audit(2,2),audit(3,1)],raw=native('ThreeRows'),padded=native('Padded'))
assert data['raw']==[[[1]*4,0,1]]
assert data['padded']==[[[0,1,1,1],1,0],[[1]*4,0,1]]
Path('data.json').write_text(json.dumps(data,indent=2)+'\n')
print(data)
