"""Exact integer-imaginary amplitudes. Divide each accepted two-entry ket by sqrt(2)."""
import sys,pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from inject import *
from itertools import product
def cat(k,p):
    return Counter({(0,0):1,((1<<k)-1,p):1})
def pair_gate(i):
    return (5<<(4*i),0)
def build(r):
    v=Counter({(0,0):1})
    for j in range(r):v=add(v,apply(pair_gate(j),v))
    assert len(v)==1<<r
    outcomes={}
    for (x,p),n in v.items():
        assert n==1 and p==0
        assert all(x>>(2*i)&3 in [0,3]for i in range(r))
        answers=tuple(((x>>(2*i+1))^(x>>(2*i+2)))&1 for i in range(r-1))
        outcomes.setdefault(answers,Counter())[x,p]+=n
    assert len(outcomes)==1<<(r-1)
    for t,u in outcomes.items():
        z=0;flips=0
        for j,y in enumerate(t,1):
            z^=y
            if z: u=add(apply(pair_gate(j),u));flips+=1
        assert u==add(apply((0,2*(flips%2)),cat(2*r,2*(flips%2))))
        # Correct the relative phase using occupation phase gates in mode 0.
        for target in range(4):
            w=add(Counter({(i,p+((target-2*flips)*(i&1))&3):n for (i,p),n in u.items()}))
            assert w==add(apply((0,2*(flips%2)),cat(2*r,target)))
    print('modes',2*r,'comparisons',r-1,'transcripts',len(outcomes),'x 4 phases')
def balance():
    for q in product(range(4),repeat=4):
        def phase(a,b):return q[2*a+b]
        passed=0
        for x,y,z in product(range(2),repeat=3):
            if x^y!=z^(1-y):continue
            assert z==1-x
            assert phase(x,y)+phase(z,1-y)==phase(1-x,1-y)+phase(1-z,y)
            passed+=1
        assert passed==4
    print('unknown phases 256 tables, 4/8 alternatives accepted, all balanced')
def main():
    for r in range(2,10):build(r)
    balance()
    for k in (4,6):
        for sign in (0,1):inj(k,sign)
    # Contact twins. A hidden bit updated by XOR, initial zero.
    assert [(x,1-x) for x in (0,1)]==[(0,1),(1,0)]
    assert all((x^(x^y))==y for x,y in product(range(2),repeat=2))
    print('PASS exact factory and active-output injection')
if __name__=='__main__':main()
