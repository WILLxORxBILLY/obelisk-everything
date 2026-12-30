"""Exercise both cut arguments on raw gates and their tagged formulas."""
from pathlib import Path
from itertools import product
import json,sys
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root.parent/'replace'))
from examples import Bank,sizes


def counts(k):
    v=1<<k
    w=k+2
    adders=8*v-w-2
    xor=3*adders+9*v+1
    paid=2*adders+w+5*v
    return dict(k=k,Vtx=v,r=v//(64*k),paid=paid,
                **sizes(4*v+1,3*xor+paid,4*xor+3*w+3*v))


def predecessors(v,i):
    return [i//2,i//2+v//2]


def compile_bank(k):
    v=1<<k
    n=4*v+1
    bank=Bank(n)
    gate,xor=bank.gate,bank.xor
    lines=[[j] for j in range(n-1)]
    while len(lines)>1:
        reduced=[]
        for a,b in zip(lines[::2],lines[1::2]):
            total=[]
            c=n
            for x,y in zip(a,b):
                p=xor(x,y)
                total.append(xor(p,c))
                c=xor(gate(x,y),gate(p,c))
            reduced.append(total+[c])
        lines=reduced
    z=lines[0]
    low=n-1
    for b in z[:-2]:
        low=bank.either(low,b)
    high=bank.either(z[-1],gate(z[-2],low))
    data=[xor(i,high) for i in range(n-1)]
    tests=[]
    for i in range(v):
        val,f0,f1,p=data[4*i:4*i+4]
        tests.append(gate(xor(xor(val,f0),xor(f1,p))))
        for f,j in zip([f0,f1],predecessors(v,i)):
            tests.append(gate(gate(f,xor(val,data[4*j]))))
    ok=tests[0]
    for b in tests[1:]:
        ok=gate(ok,b)
    return bank,xor(ok,high)


def reference(seed):
    v=(len(seed)-1)//4
    high=int(sum(seed)>2*v)
    data=[b^high for b in seed]
    for i in range(v):
        val,f0,f1,p=data[4*i:4*i+4]
        if val^f0^f1^p:return high
        for f,j in zip([f0,f1],predecessors(v,i)):
            if f and data[4*j]!=val:return high
    return 1-high


def word(x):
    return ''.join(map(str,x))


def cut(name,bank,en):
    assert bank.n==33
    matched=name=='matched'
    prefix=([*range(8,16)] if matched else [4*i for i in range(8)])+[32]
    suffix=[i for i in range(33) if i not in prefix]
    seeds=[]
    labels=[]
    for bits in product([0,1],repeat=2):
        labels.append(word(bits))
        x=[0]*33
        for i,a in enumerate(bits):
            if matched:
                u=i+2
                v=2*u
                x[4*u:4*u+4]=[a,0,0,a]
                x[4*v:4*v+4]=[a,1,0,1-a]
            else:
                x[4*i:4*i+4]=[a,0,0,a]
        assert reference(x)==1
        seeds.append(word(x))
    rows=[word(x[i] for i in prefix) for x in seeds]
    columns=[word(x[i] for i in suffix) for x in seeds]
    supports=[]
    tests=[]
    for col in columns:
        live=set()
        for candidate in product([0,1],repeat=len(prefix)):
            x=[0]*33
            for j,a in zip(prefix,candidate):x[j]=a
            for j,a in zip(suffix,col):x[j]=int(a)
            assert sum(x)<=16
            v=x+[0,1]
            for op in bank.ops:
                v.append((1-v[op[0]]) if len(op)==1 else v[op[0]]&v[op[1]])
            actual=v[en]
            assert actual==reference(x)
            if actual:live.add(word(candidate))
            if word(candidate) in rows:
                tests.append((x,actual))
        assert live and all(live.isdisjoint(s) for s in supports)
        supports.append(live)
    matrix=[[int(row in support) for support in supports] for row in rows]
    assert matrix==[[int(i==j) for j in range(4)] for i in range(4)]
    counts=[len(s) for s in supports]
    print(name,'prefix scans',4*(1<<len(prefix)),'nonempty disjoint fibre sizes',counts)
    return dict(name=name,prefix=prefix,labels=labels,seeds=seeds,rows=rows,
                columns=columns,counts=counts,matrix=matrix),tests


def main():
    for k in range(1,7):
        z=counts(k)
        bank,en=compile_bank(k)
        assert bank.n==z['N']
        assert sum(len(g)==2 for g in bank.ops)==z['A']
        assert sum(len(g)==1 for g in bank.ops)==z['T']
    bank,en=compile_bank(1)
    little=bank.encode(en,[(x,reference(x)) for x in product(range(2),repeat=9)])
    assert sum(t['enabled'] for t in little['cases'])==256
    print('k=1 exhaustive tagged model checks 512 seeds, 256 enabled')
    bank,en=compile_bank(3)
    cuts,probes=[],[]
    for kind in ('split','matched'):
        record,tests=cut(kind,bank,en)
        cuts.append(record)
        probes.extend(tests)
    for x,v in list(probes):
        y=[1-b for b in x]
        assert reference(y)==1-v
        probes.append((y,1-v))
    probes.extend([([0]*33,1),([1]*33,0)])
    unique={tuple(x):v for x,v in probes}
    source=bank.encode(en,sorted(unique.items()))
    assert all(source[col]==counts(3)[col] for col in ('A','T','N','V','H','L','c'))
    print('k=3 circuit CNF clauses paid',source['H'],source['L'],source['c'],counts(3)['paid'])
    print('tagged seed fixtures',len(unique),'enabled',sum(unique.values()))
    scale=[counts(k) for k in [1,2,3,4,6,8,10,12,14,16,18,20,24,28,32]]
    path=root/'shift.json'
    blob=json.dumps(dict(source=source,cuts=cuts,scale=scale),separators=(',',':'))+'\n'
    if '--write' in sys.argv:path.write_text(blob)
    assert path.read_text()==blob
    print('PASS',len(scale),'scale rows')


if __name__=='__main__':
    main()
