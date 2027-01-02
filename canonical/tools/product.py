"""Native products on the full rank-eight bank. Host policy reads those outputs only."""
from collections import Counter
from pathlib import Path
import json
import subprocess
import tempfile
from replay import CORE, WORK, require, result, invert
from sectors import CHARTS, charge


def chart(name, rows, spec, tmp):
    hot = spec['hotBasis']
    h, *partners = hot
    fixed = [(u,v) for a,b in spec['fixedPlanes'] for u,v in ((a,b),(a,a^b),(b,a^b))]
    adaptive = [(h,b) for b in partners] + [(h,h^partners[0])] + [(b,b^h) for b in partners]
    pairs = list(dict.fromkeys(fixed+adaptive))
    axes = sorted({a for pair in pairs for a in pair})
    table = {p:[] for p in pairs}
    def bit(a,x):
        return sum((r & x).bit_count() for i,r in enumerate(rows) if (a>>i)&1)%2
    for a,b in pairs:
        require(charge(rows,a)==charge(rows,b)==bit(a,b)==1, 'outside legal menu')
    def term(x):
        expr='other(p0,p0)'
        for i in range(8):
            if (x>>i)&1:
                expr=f'other({expr},p{i})'
        return expr
    matrix=[[(r>>j)&1 for j in range(8)] for r in rows]
    for start in range(0,256,64):
        program=[f'model Panel {{ port [p0,p1,p2,p3,p4,p5,p6,p7] compare = {matrix} }}']
        program += [f'x{i} = {term(i+start)}' for i in range(64)]
        program += ['case points = ['+','.join(f'x{i}' for i in range(64))+']']
        for a in axes:
            program += [f'a{a} = {term(a)}',f'read r{a} = compare(a{a},points)']
        for i,(a,b) in enumerate(pairs):
            program += [f'read f{i} = change(r{a},r{b})']
        # The supplied question has two factors. Verify sufficiency and a lost factor.
        a,b=pairs[0]
        program += [f'prove covers([r{a},r{b}],f0)',f'refute covers([r{a}],f0)']
        path=tmp/f'{name}{start}.obl'
        path.write_text('\n'.join(program)+'\n')
        data=result(path)
        require(invert(path,data)==2,'inversions')
        for i,(a,b) in enumerate(pairs):
            values=data['values'][f'f{i}']
            require(values==[bit(a,x)*bit(b,x) for x in range(start,start+64)],'product')
            table[a,b].extend(values)
    panel=[tuple(table[p][x] for p in fixed) for x in range(256)]
    require(len(set(panel))==256 and sum(map(sum,panel))==768,'fixed panel')
    require(all(len({v[:i]+v[i+1:] for v in panel})<256 for i in range(12)), 'deletions')
    traces=set()
    costs=Counter()
    for x in range(256):
        answers=[]
        def read(a,b):
            answers.append(table[a,b][x])
            return answers[-1]
        first=read(h,partners[0])
        if first or read(h,h^partners[0]):
            bits=[1,first]+[read(h,a) for a in partners[1:]]
        else:
            bits=[0]+[read(a,a^h) for a in partners]
        require(bits==[bit(a,x) for a in hot],'adaptive reconstruction')
        costs[len(answers)]+=1
        traces.add(tuple(answers))
    require(len(traces)==256 and costs=={7:64,8:64,9:128},'adaptive tree')
    print(name,len(pairs),'distinct product columns, 256 fixed classes, 12 failed deletions, depths',dict(costs))


def main():
    orbit=subprocess.check_output(['node',CORE/'core81-dynamic-product-reuse.js'],text=True).splitlines()
    specs=subprocess.check_output(['node',CORE/'core82-product-only-acquisition.js'],text=True).splitlines()
    require(len(orbit)==2 and len(specs)==6,'companion output')
    with tempfile.TemporaryDirectory(dir=WORK) as tmp:
        for i,(name,rows) in enumerate(CHARTS.items()):
            require(json.loads(orbit[i])==dict(name=name,orbit=6720,polynomialSpan=36,
                continuationClasses=256,fibres=[192,64],dynamicActorCases=65536,supplementAlphabet=192),name)
            spec=json.loads(specs[i])
            require(spec['name']==name and spec['fixedClasses']==256,'basis')
            chart(name,rows,spec,Path(tmp))
    require(json.loads(specs[4])==dict(m=11,leastWeight=712,available=704),'fixed lower bound')


if __name__=='__main__':
    main()
