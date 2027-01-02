"""Check two tiny Core LXXXIII instances in Fundamental, including every grade."""
from pathlib import Path
import json
import subprocess
import tempfile
from replay import CORE, WORK, require, result, invert


def instance(signs,tmp):
    # One variable. Each clause repeats the same literal three times.
    m=2+len(signs)
    n=2*m+4
    a,b,c,d=[1<<i for i in range(2*m,n)]
    mates=[(i+m)%(2*m) for i in range(2*m)]+[i^1 for i in range(2*m,n)]
    matrix=[[int(j==k) for j in range(n)] for k in mates]
    def bit(left,x):
        return sum(x>>j&1 for i,j in enumerate(mates) if left>>i&1)%2
    def q(x):
        return (sum((x>>i&1)*(x>>j&1) for i,j in enumerate(mates) if i<j)
                +(x>>(2*m)).bit_count())%2
    pairs=[(u,v) for r,s in [(a,b),(c,d)] for u,v in [(r,s),(r,r^s),(s,r^s)]]
    pairs.extend((a^(1<<i),b^(1<<i)) for i in range(m))
    forms=[(1<<i,(1<<i)^1) for i in range(1,m)]
    for i,positive in enumerate(signs):
        f=2^positive
        z=4<<i
        forms.extend([(z,f^1),(z,f^1),(f^z,f^z),(z,f)])
    pairs.extend((a^(u<<m),b^(v<<m)) for u,v in forms)
    require(len(pairs)==9+6*len(signs),'query count')
    require(all(bit(u,v)==q(u)==q(v)==1 for u,v in pairs),'illegal pair')
    def term(x):
        t='other(p0,p0)'
        for i in range(n):
            if x>>i&1:t=f'other({t},p{i})'
        return t
    path=tmp/'Clause.obl'
    ports=','.join(f'p{i}' for i in range(n))
    tail=['case points = ['+','.join(f'x{i}' for i in range(64))+']']
    for u in sorted({u for pair in pairs for u in pair}):
        tail.extend([f'a{u} = {term(u)}',f'read r{u} = compare(a{u},points)'])
    tail.extend(f'read f{i} = change(r{u},r{v})' for i,(u,v) in enumerate(pairs))
    tail.append(f'prove covers([r{a},r{b}],f0)')
    zeros=[]
    for start in range(0,1<<n,64):
        program=[f'model Clause {{ port [{ports}] compare = {matrix} }}']
        program.extend(f'x{i} = {term(i+start)}' for i in range(64))
        path.write_text('\n'.join(program+tail)+'\n')
        receipt=result(path)
        require(invert(path,receipt)==1,'control')
        cols=[receipt['values'][f'f{i}'] for i in range(len(pairs))]
        for i,x in enumerate(range(start,start+64)):
            actual=[col[i] for col in cols]
            require(actual==[bit(u,x)*bit(v,x) for u,v in pairs],'native comparison')
            if not any(actual):zeros.append(x)
    require(zeros==([0,3] if signs==[1] else [0]),'attained fibre')
    print(signs,1<<n,'grades,',len(pairs),'queries, zero record at',zeros)


if __name__=='__main__':
    lines=subprocess.check_output(['node',CORE/'core83-positive-product-force-complexity.js'],text=True).splitlines()
    require(len(lines)==15 and json.loads(lines[-1])==dict(cases=14,gradesChecked=186368),'peer replay')
    with tempfile.TemporaryDirectory(dir=WORK) as directory:
        for signs in ([1],[1,0]):instance(signs,Path(directory))
