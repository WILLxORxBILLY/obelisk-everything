"""Compose a native exchange with a supplied mixer and check the count frontier."""
from pathlib import Path
import json
import runpy
import subprocess
import tempfile

import sympy as S

from party import CHARTS, WORDS, central, restriction
from replay import CORE, WORK, require


def mixer():
    data = runpy.run_path(str(CORE/'core76-gaussian-mixer.py'))
    c,s = data['c'],data['s']
    rot = S.eye(4)
    rot[0,0] = rot[2,2] = c
    rot[0,2],rot[2,0] = -s,s
    for name,rows in CHARTS.items():
        with tempfile.TemporaryDirectory(dir=WORK) as tmp:
            readings = central(rows,Path(tmp)/'word.obl',WORDS[name])
        # Use two of the three U17 exchanges, in pair order.
        idx = [0,3,1,4]
        swap = restriction(rows,readings,'y').extract(idx,idx)
        require(rot*swap*rot.T == data['T'], 'wrong mixer orientation')
    red = data['red']
    x = s**2
    groups = [[0,1],[2,3,4,5],[6,7]]
    g = data['G']
    sigma = 0
    for k in groups:
        i,j = [b for b in groups if b != k]
        path = g.extract(i,k) * g.extract(k,j)
        sigma += S.trace(path.T*path)
    require(red(sigma-4*x*(1-x)) == 0, 'cross-return')
    target = [S.Rational(1,2),(1+x)**2/4,S.Rational(1,2),S.Rational(1,2)]
    require(all(red(y-z)==0 for y,z in zip(data['E'],target,strict=True)), 'purities')
    require(red(16*data['z']-(1+x**2)**2)==0, 'realignment')
    print('PASS native exchange, external rotation, squared return and trace formulas')


def counts():
    ref = json.loads(subprocess.check_output(['node',CORE/'core77-count-optimum.js']))
    caps = {row['budget']:row for row in ref['results']}
    require(max(caps)==100000, 'cap')
    # At fixed total L the crossing b increases by less than one per step.
    # Track it by monotone advance instead of the source binary search.
    lo,top,bottom = 0,0,1
    for total in range(2,100001):
        while 2*(lo+1)**4 <= (total-lo-1)**4:
            lo += 1
        for b in (lo,lo+1):
            a = total-b
            if not a or not b:
                continue
            n = a*a+b*b
            p,q = (n+b*b)*n,n*n+b**4
            if p*bottom > q*top:
                best,top,bottom = (a,b,a**4-2*b**4),p,q
        if total in caps:
            row = caps[total]
            require(best==(row['a'],row['b'],int(row['res'])),total)
    require(best==(19723,16585,-71201809),'optimum')
    print('PASS',len(caps),'published caps. Best at 100000:',best)


if __name__=='__main__':
    mixer()
    counts()
