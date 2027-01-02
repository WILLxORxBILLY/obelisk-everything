"""Finite-window lower certificate. Products are TEST combinations, never new command letters."""
import sys,json,itertools
from pathlib import Path
import numpy as np
sys.path[:0]=['../28','../29']
from timebank import rank
from cells import E,even,A,turn
side=[2,4,16,128]
def tests():
    one=two={0,1}
    for i in range(7):
        if i>=4:yield 1-2*A[np.ix_(sorted(two),even)]
        one=one|{turn(a,x)for a in E for x in one}
        two=two|{turn(a,x)for a in E for x in two}|{x^1 for x in one}
def perm(a):
    return np.array([even.index(turn(a,x))for x in even])
# entries (+j,-k) each name a monomial mask with sign, zero is +constant
polys=[[1,2,3,-4,-8,-12],[0,2,3,6,8,9,10,12],[0,1,4,6,9,-10],
       [4,5,8,9],[0,4,-8,-12],[0,-5,-9,12],[0,-2,8,-10]]
def candidates(n=12):
    # Add the four columns in a fixed order. Only counts of previously equal rows matter.
    def split(m):
        if len(m)==16:
            yield m
        else:
            for l in [2,3]:
                for t in itertools.combinations_with_replacement([i for i,c in enumerate(m)if c],l):
                    b=[t.count(i)for i in range(len(m))]
                    if all(x>=y for x,y in zip(m,b)):
                        yield from split([x-y for x,y in zip(m,b)]+b)
    return np.array(list(split([n])))
def main():
    assert sum((j+1)*8**j for j in range(7))==2054353
    f,g,h=tests()
    dims=[rank(x)for x in [f,g,h]]
    assert dims==[113,131,135]
    assert all([rank(g[:,perm(i)]-g),rank(g[:,perm(i)]+g)]==[34,97]for i in side)
    m=candidates()
    assert len(m)==5505
    n=np.arange(16)
    d=np.array([(m*m[:,n^i]).sum(1) for i in n]).T
    assert (d.sum(1)==144).all()
    permute=[np.arange(135)]
    for i in side:permute += [p[perm(i)]for p in permute]
    rows=[];survive=[len(d)]
    for poly in polys:
        assert all(abs(j).bit_count()<=2 for j in poly)
        y=sum((1 if j>=0 else -1)*f[:,permute[abs(j)]] for j in poly)
        spectrum=[sum((1 if j>=0 else -1)*(-1)**((abs(j)&k).bit_count())for j in poly) for k in n.tolist()]
        S=[i for i,v in enumerate(spectrum)if v]
        r=rank(y);phys=d[:,S].sum(1);ok=phys>=r
        last=m[~ok][-1].tolist()
        rows.append(dict(poly=poly,masks=S,rank=r,example=last,score=int(phys[~ok][-1])))
        m=m[ok];d=d[ok];survive.append(len(d))
    assert [r['rank']for r in rows]==[60,69,75,58,24,25,24]
    assert survive==[5505,1723,608,160,85,25,7,0]
    wrong=set()
    for w in itertools.product(E,repeat=4):
        v=[0,1]
        for i in w:v.append(turn(i,v[-1]))
        wrong.update(x^y for x in v for y in v)
    assert rank(1-2*A[np.ix_(sorted(wrong),even)])==123
    print('Test dimensions',dims,'four signed rank pairs (34,97).')
    print('Quadratic masks',[r['rank']for r in rows], 'remaining',survive)
    Path('data/short.json').write_text(json.dumps(dict(dims=dims,side=side,tests=rows,survive=survive),indent=1)+'\n')
if __name__=='__main__':main()
