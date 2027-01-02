"""Compile small center-record tests from the supplied XXIX lifts. Not a device simulation."""
import json, sys, tempfile
from itertools import combinations
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from replay import WORK, CORE, require, result, invert

receipt=json.loads((CORE/'core29-receipt.json').read_text())
pairs=list(combinations(range(16),2))
unit=[int(i==j) for i in range(16) for j in range(16)]
def product(a,b):
    return [sum(a[16*i+k]*b[16*k+j] for k in range(16))%4 for i in range(16) for j in range(16)]

def residue(m):
    require([x%2 for x in m]==unit,'grade action changed')
    def entry(i,j):
        k=16*(i^8)+j
        return ((m[k]-unit[k])%4)//2
    require(all(entry(i,i)==0 for i in range(16)),'diagonal')
    require(all(entry(i,j)==entry(j,i) for i,j in pairs),'asymmetric')
    return sum(entry(i,j)<<n for n,(i,j) in enumerate(pairs))

def fragment(name,bit):
    return f"""model {name} {{ case 2 }}
read grade = [0,0]
read phase = [0,{bit}]
refute covers(grade, phase)
refute derive([grade], phase)
prove force(grade, 0, phase, "free")
prove derive([grade, phase], phase)
prove covers(phase, phase)
"""

cross=[pairs.index((i,i+8)) for i in range(8)]
drop=cross[-1]
keep=[i for i in range(120) if i!=drop]
def restore(m):
    stripped=m & ~(1<<drop)
    return stripped | (sum((stripped>>i)&1 for i in cross)%2)<<drop

with tempfile.TemporaryDirectory(dir=WORK) as tmp:
    path=Path(tmp)/'Center.obl'
    for chart in receipt['spans']:
        label=chart['chart']
        ops=[o['mat'] for o in receipt['matrices'][label]['ops']]
        require(all(product(op,op)==unit for op in ops),'non-involutive lift')
        def conjugate(word):
            m=ops[0]
            for i in word:
                m=product(product(ops[i-1],m),ops[i-1])
            return m
        w=next(x for x in chart['witnesses'] if x['increase'])
        m=residue(product(conjugate(w['pathA']),conjugate(w['pathB'])))
        require(m==int(w['form'],16) and restore(m)==m and m!=0,'residue mismatch')
        pos=next(i for i in keep if m>>i&1)
        path.write_text(fragment('Lift'+label,(m>>pos)&1))
        data=result(path)
        require(data['judgments'][0]['evidence']['supplement_labels']==2,'width')
        print(label,'identity vs loop',hex(m),'coordinate',pairs[pos],'inversions',invert(path,data))
        # Conditional on the full ker(sigma) theorem. Verify on a linear basis,
        # not by enumerating 2^119 states or claiming acquisition of those states.
        for i in keep:
            axis=restore(1<<i)
            require(restore(axis)==axis and sum((axis>>k)&1 for k in cross)%2==0,'parity')
            require(all(not (axis>>k&1) for k in keep if k!=i),'deletion collision')
        print(label,'119 independent deletion controls in the binary model')
    # All 128 inputs to the omitted cross-coordinate parity, split by the
    # seventh bit to stay inside Fundamental's 64-case truth-mask limit.
    for high in (0,1):
        rows=range(64)
        reads=[[(row>>i)&1 for row in rows] for i in range(6)]
        names=[f'x{i}' for i in range(6)]
        y=[(row.bit_count()&1)^high for row in rows]
        path.write_text('model Cross { case 64 }\n'+
            ''.join(f'read {name} = {bits}\n' for name,bits in zip(names,reads))+
            f'read omitted = {y}\nprove derive([{",".join(names)}], omitted)\n'+
            ''.join('refute derive(['+','.join(n for n in names if n!=omit)+'], omitted)\n'
                    for omit in names))
        data=result(path)
        print('cross parity, fixed high bit',high,'inversions',invert(path,data))
