"""Compile squarefree monomials as native reads, then solve the linear interpolation problem."""
from pathlib import Path
import json
import subprocess
import tempfile
from replay import CORE, WORK, require, result, invert

CHARTS = {'E': [22,41,73,134,97,146,148,104], 'U': [230,217,185,118,110,157,155,103]}

def companions():
    def lines(name):
        out = subprocess.check_output(['node', CORE/name], timeout=90)
        return [json.loads(line) for line in out.splitlines()]
    def report(name):
        return json.loads(subprocess.check_output(['node', CORE/name], timeout=90))
    contradictions = report('core64-contradictions.js')
    require([(r['name'],r['size'],r['check']) for r in contradictions] ==
            [('E',13,True),('U',35,True)], 'contradictions')
    failures = report('core64-equivariance.js')
    require({(r['name'],r['d']) for r in failures if r['inconsistent']} ==
            {(k,d) for k in CHARTS for d in range(2,9)}, 'splittings')
    ranks = report('core64-rank-controls.js')
    require(len(ranks)==8 and all(r['split']==(r['n']<=4) for r in ranks), 'small ranks')
    cov = lines('core65-reciprocity.js')
    for r in cov:
        w = r['witness']
        require(r['orthogonalSpanRank']=={'7':255} and r['nonCovariantSwap']==[3,5]
                and (w['a'],w['x'],w['y'])==(1,2,32),r)
    require([r['name'] for r in cov]==list(CHARTS),'covariance')
    diagonal = lines('core67-charge-diagonal.js')
    require([r['name'] for r in diagonal]==list(CHARTS) and
            all((r['orbit'],r['wedgeRank'],r['tensorRank'],r['pureTensorChecks'],
                 r['diagonalObstructions'],r['extendedMarkedChargeChecks'])==
                (6720,28,64,65536,8,2048) for r in diagonal),'diagonal')
    raw = subprocess.check_output(['node', CORE/'core68-unknown-charge.js'], timeout=90)
    profiles = json.loads('['+raw.decode().strip().replace('}\n{','},{')+']')
    require([p['name'] for p in profiles]==list(CHARTS),'profiles')
    for profile in profiles:
        require([(r['M'],r['ambiguousPairs'],r['fixedExtra']) for r in profile['results']]==
                [(63,0,0),(64,255,7),(70,255,7),(71,390,7),(72,510,8),
                 (134,510,8),(135,511,9)],'cap profile')
    all_ranks = lines('core69-all-rank-charge.js')
    require({(r['n'],r['type']) for r in all_ranks}==
            {(n,t) for n in (4,6,8,10) for t in (0,1)},'quadratic controls')
    degree = lines('core70-degree-law.js')
    require(len(degree)==8 and all(len(r['results'])==r['n']-1 for r in degree),'degree')
    lift = lines('core71-shared-charge-plane.js')
    require([r['name'] for r in lift]==list(CHARTS) and all(
            (r['markedLiftChecks'],r['completeChargeAndInvolutionChecks'],r['neutralWitnessAxis'],
             r['hotPartner'],r['crossSectorPairs'])==(130560,261120,6,32,64)
            for r in lift),'plane')
    central = lines('core72-central-return.js')
    require([r['name'] for r in central]==list(CHARTS) and all(
            r['sevenRelation']==[1,6,7,8,9,14,15] and
            r['centralMap']==[1,2,4,8,16,32,64,128,256,768] and
            (r['rankStepChecks'],r['canonicalWords'])==(126890,4096)
            for r in central),'central return')
    sectors = lines('core66-charge-sector-degree.js')
    require(len(sectors)==10, 'sector fixtures')
    return {r['name']:r['results'] for r in sectors if 'name' in r}

def charge(rows, x):
    # Add one axis at a time, using q(e_i)=1.
    q = 0
    while x:
        a = x & -x
        x ^= a
        q ^= 1 ^ ((rows[a.bit_length()-1] & x).bit_count() & 1)
    return q

def program(points):
    lines = ['model Sector { port [A = [1,0], B = [0,1]] compare([[A,B]]) }']
    for mask in range(1,256):
        bit = mask & -mask
        term = (str([int(bool(x & bit)) for x in points]) if bit==mask
                else f'change(m{bit},m{mask-bit})')
        lines.append(f'read m{mask} = {term}')
    # A singleton test via an unrestricted Boolean decoder is already possible
    # from eight coordinates. Its *polynomial degree* is a different question.
    lines.append(f'read singleton = {[int(x==points[0]) for x in points]}')
    lines.append('prove derive([m1,m2,m4,m8,m16,m32,m64,m128],singleton)')
    return '\n'.join(lines)+'\n'

def filtration(values, points):
    basis, ranks = {}, []
    for d in range(1,9):
        for m in range(1,256):
            if m.bit_count()!=d:
                continue
            v = values[f'm{m}']
            require(v==[int(x&m==m) for x in points],m)
            row = sum(bit<<i for i,bit in enumerate(v))
            if d<=5:
                require(row.bit_count()%2==0,'parity obstruction')
            expression = 1<<m
            while row:
                i = row.bit_length()-1
                if i not in basis:
                    basis[i] = (row,expression)
                    break
                pivot,terms = basis[i]
                row ^= pivot
                expression ^= terms
        ranks.append(len(basis))
    # Check all delta functions by substitution into the native table.
    for j in range(len(points)):
        row, expr = 1<<j, 0
        while row:
            pivot,terms = basis[row.bit_length()-1]
            row ^= pivot
            expr ^= terms
        masks = [m for m in range(1,256) if (expr>>m)&1]
        require(max(m.bit_count() for m in masks)==6,'singleton degree')
        for i in range(len(points)):
            require(sum(values[f'm{m}'][i] for m in masks)%2==(i==j),'interpolation')
    return ranks

def main():
    expected = companions()
    with tempfile.TemporaryDirectory(dir=WORK) as tmp:
        for name,rows in CHARTS.items():
            for c in (0,1):
                points = [x for x in range(1,256) if charge(rows,x)==c]
                path = Path(tmp)/f'{name}{c}.obl'
                path.write_text(program(points))
                data = result(path)
                require(invert(path,data)==1,'negative control')
                ranks = filtration(data['values'],points)
                require(ranks==expected[name][c]['ranks'],ranks)
                print(name,c,ranks)
    print('PASS eleven companions, 510 singleton interpolants, four native derivations and inversions')

if __name__=='__main__':
    main()
