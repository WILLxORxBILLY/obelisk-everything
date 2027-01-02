"""Exact replay. Run python3.12 -B check.py [optional-new-results-file]."""
import json
from fractions import Fraction as Q
from itertools import product, permutations, combinations
from math import gcd, perm
from pathlib import Path
from runpy import run_path
import sys

import one_gate as g
from interpolate import compile_map

if not __debug__:
    raise RuntimeError("Assertions must be enabled")
S=run_path(str(Path(__file__).parent/"evidence"/"reference.py"))["S"]


def text(x):
    return str(x) if x is not None else "inf"


def test_table(xs,ys):
    code=compile_map(list(zip(xs,ys)))
    assert len(code)==len(xs)
    def decoder(v):
        for a,b in code[:-2]:
            v=S(a,v,b)
        for a,b in code[-2:]:
            v=S(a,b,v)
        return v
    assert all(decoder(x)==y for x,y in zip(xs,ys))
    return [[text(a),text(b)] for a,b in code]


def cyclic(m,n):
    k=pow(-3,n,m)
    return [k*j%m for j in range(m)]


def evaluate():
    out={}
    print("Exact rational interpolation and independent slope replay",flush=True)
    pool=(None,Q(-1),Q(0),Q(1),Q(2))
    for a,b,c in product(pool,repeat=3):
        assert S(a,b,c)==g.exchange(a,b,c)
    assert g.exchange(None,None,Q(2))==Q(2)
    assert list(g.roots(2,0,-1))==[]
    assert set(g.roots(-1,0,9))=={Q(-1,3),Q(1,3)}
    tables=entries=0
    for m in range(2,6):
        count=0
        for xs in permutations(pool,m):
            for ys in permutations(pool,m):
                test_table(xs,ys)
                count+=1
        assert count==perm(5,m)**2
        print(m,count,"tables passed",flush=True)
        tables+=count
        entries+=m*count
    assert (tables,entries)==(32800,141200)
    print("Tables",tables,"replayed entries",entries,flush=True)
    out["pool"]=[text(x) for x in pool]
    out["tables"]=tables
    out["entries"]=entries
    for bad in [[],[(0,1)],[(1,1),(1,2)],[(1,2),(2,2)]]:
        try:
            compile_map(bad)
        except ValueError:
            continue
        raise AssertionError("Compiler accepted an invalid table")
    ten=[None]+[Q(i) for i in range(-3,6)]
    for t in range(1,6):
        us=[row[0] for row in g.records(ten,t)]
        code=test_table(us,ten)
        if t==1:
            out["ten_gate_witness"]={"inputs":[text(x) for x in us],
                "targets":[text(x) for x in ten],"gates":code}
    print("Ten inverse matches in ten exchanges passed at each of rounds 1..5.",flush=True)

    sets=[("positive",list(range(2,10))),("symmetric",[None,*range(-3,4)]),
          ("cluster",[17*i for i in range(1,11)])]
    cases=[]
    for name,raw in sets:
        xs=[None if x is None else Q(x) for x in raw]
        for n in (1,2):
            rows=g.records(xs,n)
            assert len(set(rows))==len(xs)
            for x,row in zip(xs,rows):
                v=g.state(x)
                for _ in range(n):
                    a,b,c,d=v
                    v=S(c,d,a),S(c,d,b),S(a,b,c),S(a,b,d)
                assert v==row
            def mask(code):
                shape,s,t=code
                def hit(row,y):
                    z=row+(s,t)
                    vals=[z[i] for i in shape]
                    return (S(*vals) if len(vals)>1 else vals[0])==y
                return sum(1<<i for i,(row,y) in enumerate(zip(rows,xs)) if hit(row,y))
            zero=g.covers(xs,n,0)
            bank=g.covers(xs,n,1)
            assert all(mask(code)==m for m,code in bank.items())
            # Independent brute force over actual operand values per wire.
            # Unrestricted rational enumeration must cover every sampled mask.
            for shape in g.shapes():
                for s,t in product(pool,repeat=2):
                    sub=mask((shape,s,t))
                    assert not sub or sub in bank
            amounts=[]
            for b in [zero,bank]:
                solution=g.minimum(b,len(xs))
                amounts.append(len(solution))
                assert all(any(m&(1<<i) for m in solution) for i in range(len(xs)))
                # Independent minimum proof via subset enumeration of maximal sets.
                maxima=[m for m in b if not any(m!=k and m|k==k for k in b)]
                def covers(subfamily):
                    union=0
                    for m in subfamily:
                        union|=m
                    return union==(1<<len(xs))-1
                for k in range(len(solution)):
                    assert not any(covers(q) for q in combinations(maxima,k))
            print(name,n,"labels (0,1 gate)",amounts,"nonempty one-gate masks",len(bank),flush=True)
            cases.append({"name":name,"n":n,"xs":list(map(text,xs)),"labels":amounts,
                "chosen_masks":list(solution),"one_gate_bank":{str(m):[list(a),text(s),text(t)] for m,(a,s,t) in sorted(bank.items())}})
    out["exact_cases"]=cases
    for n in range(25):
        row=cyclic(10,n)
        assert len(set(row))==10
        projections=[[(s*u+h)%10 for u in row] for s in [1,-1] for h in [0,5]]
        if n%2:
            assert {j for j in range(10) if any(p[j]==j for p in projections)}=={0,5}
            assert any(all((s*3*u-j)%10==0 for j,u in enumerate(row)) for s in [-1,1])
        else:
            assert list(range(10)) in projections
    for m in range(2,129):
        for n in range(11):
            row=cyclic(m,n)
            assert len(set(row))*gcd(m,3**n)==m
    print("Modular control passed, m=2..128, n=0..10. Ten directions checked through n=24.")

    D=[1,1,1]
    E=0
    for _ in range(10):
        E+=D[0]+D[1]
        D=[sum(D)]+D[:2]
    assert D==[653,355,193] and E==1198
    T={j:1 for j in range(-4,1)}
    T.update({1:3,2:5,3:8})
    for j in range(4,11):
        T[j]=T[j-1]+T[j-2]+T[j-4]
    charges=[6]+[max(T[j-1]+T[j-2]+T[j-3]+T[j-4],2*(T[j-2]+T[j-3])) for j in range(4,11,2)]
    assert charges==[6,17,52,160,493] and T[10]==416
    for j in range(4,11,2):
        assert T[j-3]+T[j-4]+T[j-5]+T[j-2]<=T[j-1]+T[j-3]
    cap=3*T[10]+1+sum(charges)
    assert cap==1977 and sum(charges)==728
    def w(k):
        ans=k
        while k:
            k//=3
            ans-=k
        return ans
    assert max(w(k) for k in range(834))==420
    assert max(k for k in range(841) if w(k)<=420)==837
    assert 4*837+sum(charges)==4076 < 4096
    print("All rounds arithmetic: maximum weight 420, last eligible index 837, combined cap 4076.")
    N=2**64
    def bits(c):
        return ((N+c-1)//c-1).bit_length()
    assert [bits(c) for c in (3158,cap,19,15,14,10,8)]==[53,54,60,61,61,61,61]
    print("Arithmetic passed. Caps 3158, 1977, 19, 15, 14, 10, 8 give bits 53, 54, 60, 61, 61, 61, 61.")
    out["degree_arithmetic"]={"T":[T[i] for i in range(1,11)],"charges":charges,"cap":cap}
    return out


if __name__=="__main__":
    results=evaluate()
    if len(sys.argv)>1:
        path=Path(sys.argv[1])
        with path.open("x") as f:
            json.dump(results,f,indent=2)
        assert json.loads(path.read_text())==results

