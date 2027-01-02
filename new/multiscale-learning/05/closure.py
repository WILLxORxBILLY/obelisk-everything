"""Minimal signed contact rules and native E realization, using only finite comparison histories."""
from functools import reduce
from operator import xor
from itertools import combinations,product
from pathlib import Path
import json,subprocess
V=(1,2,4,7,8,11)
H=3
def span(s):
    out={0}
    for x in s:out.update([x^a for a in out])
    return out
def circuit(K):
    # In rank 4 a circuit has size at most 5.
    for m in range(3,6):
        for c in combinations(K,m):
            if not reduce(xor,c) and len(span(c))==2**(m-1) and span(c)&set(K)==set(c):
                yield c
def count(checks):
    return sum(len(c)*2**(len(c)-1) for c in checks)
def assignments(checks):
    for c in checks:
        for target in c:
            src=tuple(i for i in c if i!=target)
            for bits in product(range(2),repeat=len(src)):
                yield (target,sum(bits)%2),tuple(zip(src,bits))
def close(rules,s):
    s=dict(s)
    while True:
        size=len(s)
        for (i,b),support in rules:
            if all(s.get(j)==v for j,v in support):
                if i in s:assert s[i]==b
                s[i]=b
        if len(s)==size:return s
def answers(x,K):return {j:(j&x).bit_count()%2 for j in K}
def native():
    lines=Path('Lift.obl').read_text().splitlines()[:4]
    lines+=['zero = other(p0,p0)','read unit = [1]']
    js=ops=0
    export=[]
    def add(ids):
        nonlocal ops
        a,*rest=ids
        for b in rest:
            ops+=1
            lines.append(f'w{ops} = other({a},{b})')
            a='w'+str(ops)
        return a
    def check(profile,val):
        nonlocal js
        js+=1
        lines.extend([f'q{js} = compare([p0],[{profile}])',f'read r{js} = [q{js}]',
                      f'prove force(unit,1,r{js},{val})'])
        return 'q'+str(js)
    for x in range(16):
        base=['p1' if x>>i&1 else 'zero' for i in range(4)]
        cols={j:add([a for i,a in enumerate(base) if j>>i&1]) for j in (*V,H)}
        expected=answers(x,cols)
        export.append({j:check(a,expected[j]) for j,a in cols.items()})
        for K in [V,(*V,H)]:
            for c in circuit(K):
                for i in c:
                    check(add([cols[j] for j in c if j!=i]),expected[i])
    lines.append('refute force(unit,1,r1,1)')
    src='\n'.join(lines)+'\n'
    p=Path("Fusion.obl")
    def run(s):
        p.write_text(s)
        return subprocess.run(['obelisk-lang','run',str(p)],capture_output=True,text=True)
    r=run(src)
    assert r.returncode==0,r.stderr[:400]
    payload=json.loads(r.stdout)['payload']
    data=payload['result']
    assert data['all_satisfied'] and len(data['judgments'])==js+1
    try:
        bad=run(src.replace('refute force','prove force'))
        assert bad.returncode!=0 and not json.loads(bad.stdout)['payload']['result']['all_satisfied']
    finally:p.write_text(src)
    return dict(judgments=js+1,negative=True,**payload['input']),[{j:data['values'][v] for j,v in w.items()} for w in export]
def verify():
    stats,rows=native()
    out=[]
    for K in [V,(*V,H)]:
        checks=list(circuit(K))
        rules=list(assignments(checks))
        assert count(checks)==len(rules)
        # Every deleted signed implication has a concrete witness on its own premise.
        for j,(head,src) in enumerate(rules):
            assert head[0] not in close(rules[:j]+rules[j+1:],src)
        # Compare fixed point with all surviving rows, including all ambiguous contacts.
        histories=0
        for mask in range(1<<len(K)):
            known=[i for k,i in enumerate(K) if mask>>k&1]
            for w in rows:
                s={j:w[j] for j in known}
                possible=[u for u in rows if all(u[j]==b for j,b in s.items())]
                target={j:w[j] for j in K if all(u[j]==w[j] for u in possible)}
                assert close(rules,s)==target
                histories+=1
        out.append(dict(columns=K,checks=checks,truths=histories,rules=len(rules)))
    pool=sorted(set(range(1,16))-set(V))
    costs={}
    for n in range(len(pool)+1):
        vals=[count(circuit((*V,*extra))) for extra in combinations(pool,n)]
        costs[n]=[len(vals),min(vals),vals.count(min(vals))]
    assert costs[1]==[9,36,1] and min(t[1] for t in costs.values())==36
    return dict(native=stats,systems=out,search=costs)
if __name__=='__main__':print(json.dumps(verify(),indent=2))
