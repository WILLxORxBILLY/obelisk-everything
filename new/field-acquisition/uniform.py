"""Uniform clean / SEC compiler. Compile a batch of explicit states, not a truth table.
Usage: B=... python uniform.py example.json out.obl
"""
import sys
from replay import Program, run
from bridge import *
from pathlib import Path

def legendre(g,x,p):
    # Euler's criterion using modular square and multiply, no O(p) lookup.
    base=g.mod(x,p)
    acc=g.const(1,p.bit_length())
    for bit in bin(p//2)[2:]:
        acc=g.mod(g.product(acc,acc),p)
        if bit=='1':
            acc=g.mod(g.product(acc,base),p)
    g.assert0(g.eq(acc,0))
    return g.eq(acc,p-1)

def dependencies(rows,t):
    piv={}
    for i,x in enumerate(rows):
        u=1<<i
        while x:
            j=x.bit_length()
            if j not in piv:
                piv[j]=(x,u)
                break
            z,b=piv[j]
            x,u=x^z,u^b
    u=0
    while t:
        z,b=piv[t.bit_length()]
        t,u=t^z,u^b
    return u

def compile_batch(spec):
    P=spec['primes']
    n=len(P)
    R,T=spec['record'],spec['targets']
    assert n and T and all(0<=x<1<<n for x in R+T)
    trace=repair(n,R,T)
    installed=[a for a,d in trace]
    rows,cols=hamming(installed) if spec['sec'] else (installed,[])
    bank,scan=menu(P,rows)
    cases=spec['cases']
    assert cases and all(0<=s<1<<n and (e==-1 or (cols and 0<=e<len(rows))) for s,e in cases)
    g=Program(len(cases))
    state=g.inputs([s for s,e in cases],n)
    def linear(bits,a):
        return g.parity([x for i,x in enumerate(bits) if a>>i&1])
    def constant(x):
        return g.inputs([x]*len(cases),x.bit_length())
    clean=[]
    for a in rows:
        # Prime inputs are public settings obtained by the scan, not residue bits.
        fs=bank[a][2]
        leaves=[constant(q) for q in fs]
        if not leaves:
            clean.append(g.z)
            continue
        Q=leaves[0] if len(fs)==1 else g.product(*leaves)
        local=[g.mul(x,legendre(g,Q,p)) for x,p in zip(state,P)]
        for q in leaves:
            local.append(g.parity([g.mul(x,legendre(g,q,p)) for x,p in zip(state,P)]))
        clean.append(g.tree(g.either,local,g.z))
    raw=[g.xor(x,g.read([int(e==j) for s,e in cases])) for j,x in enumerate(clean)]
    if cols:
        syn=[g.parity([x for x,c in zip(raw,cols) if c>>j&1]) for j in range(len(rows)-len(installed))]
        recovered=[g.xor(x,g.eq(syn,c)) for x,c in zip(raw,cols[:len(installed)])]
    else:recovered=raw
    known=[linear(state,r) for r in R]+recovered
    outputs=[]
    for t in T:
        outputs.append(linear(known,dependencies(R+installed,t)))
        g.assert0(g.xor(outputs[-1],linear(state,t)))
    return g.text(),dict(trace=trace,rows=rows,checks=cols,settings=bank,search=scan,
                         outputs=outputs,changes=g.text().count("change("),
                         others=g.text().count("other("),depth=max(g.depth.values()))

if __name__=='__main__':
    spec=json.load(open(sys.argv[1]))
    src,meta=compile_batch(spec)
    path=Path(sys.argv[2])
    path.write_text(src)
    v=run(path)['values']
    for y,t in zip(meta['outputs'],spec['targets']):
        assert v[y]==[dot(s,t) for s,e in spec['cases']]
    print(json.dumps(meta,indent=2))
