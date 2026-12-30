"""Finite controls of the positive-wire and local-population identities."""
from itertools import combinations, product
from math import prod
from sympy import nextprime
from json import dumps


def up(y, d):
    return (y+d-1)//d


def realize(z, p, m):
    # Use pairwise coprime public test moduli.
    period = m * prod(p)
    y = 0
    for s, a in zip(z, p, strict=True):
        u = period // a
        y -= s * u * pow(u, -1, a)
    y = y % period or period
    assert y % m == 0 and all((-y)%a == s for s,a in zip(z,p))
    return y, period


def signed(y, p, m, eq, unit=0):
    direct = 0
    selected = unit
    for i, sign in eq:
        part = sign * p[i] % m
        x = up(y, p[i])
        selected += part*x
        direct += (p[i]-part)*x
    cost = direct + m * up(selected, m) - y*len(eq)
    early = sum((-y)%p[i] for i,_ in eq)
    final = (-selected)%m
    assert cost == early + unit + final
    return cost,final


def check_local():
    p,m = [17,19,23],16
    eq = [(0,1),(1,1),(2,-1)]
    count = 0
    for z in product(range(8),repeat=3):
        y,_ = realize(z,p,m)
        a,b = signed(y,p,m,eq)
        c,d = signed(y,p,m,[(i,-v) for i,v in eq])
        ok = z[0]+z[1]==z[2]
        assert b+d == (0 if ok else m)
        assert a+c==2*sum(z)+b+d
        assert signed(y,p,m,[(0,-1)],1)[0]==(2*z[0] if z[0] else m)
        count+=ok
    return dict(groups=512, satisfied=count, failed=512-count)


def build_table(n, depth, assignment):
    cells={}
    for k in range(min(n,depth)+1):
        for s in combinations(range(n), k):
            for x in product(range(2),repeat=k):
                cells[tuple(zip(s,x))]=len(cells)
    z=[int(all(assignment[j]==b for j,b in c)) for c in cells]
    eqs=[]
    for c,i in cells.items():
        if len(c)<depth:
            for j in set(range(n))-set(dict(c)):
                eqs.append([(i,1)]+[(cells[tuple(sorted((*c,(j,b))))],-1) for b in (0,1)])
    return cells,z,eqs


def witness():
    # Four-variable fixture. Explicit satisfying tuple supplied as data.
    c,z,eqs = build_table(4,5,[1,0,1,0])
    for clause in [((0,0),(1,1),(2,0)), ((1,0),(2,0),(3,1))]:
        eqs.append([(c[clause],1)])
    v,r = len(c),sum(map(len,eqs))
    K = 4
    H = 1<<(((64+K+v+r)**4-1).bit_length())
    M = 16*K*H
    p=[]
    for _ in z:
        p.append(int(nextprime(p[-1] if p else M)))
    y0,period=realize(z,p,M)
    b=period.bit_length()
    B=1<<b
    assert b+2*r+v+2 <= H//8
    start=7*B*H//8
    y=start+(y0-start)%period
    assert start<=y<start+B and y%M==0
    cost=0
    for eq in eqs:
        for sign in [-1,1]:
            a,d=signed(y,p,M,[(i,s*sign) for i,s in eq])
            assert d==0
            cost+=a
    cost+=signed(y,p,M,[(0,-1)],1)[0]+sum(z)+(3*H//4)*z[0]
    J=sum(up(y,1<<j) for j in range(1,b+1))
    assert cost <= y-J and y-J<=y//B
    return dict(variables=4,entries=v,equations=len(eqs),terms=r,K=K,H=H,M=M,
                p=p,loss_depth=b,hub_leaf_hex=hex(y),excess=cost,available=y-J)


def extraction():
    # All four occurrence multisets on six binary variables from eight fixed rows.
    from itertools import combinations_with_replacement
    rows=[(a,b,c,a^b,a^c,b^c) for a,b,c in product(range(2), repeat=3)]
    peak=cases=0
    for sample in combinations_with_replacement(rows,4):
        pins={}
        def count(cell):
            return sum(all(x[j]==v for j,v in cell.items()) for x in sample)
        for j in range(6):
            totals=[count({**pins,j:w}) for w in (0,1)]
            assert sum(totals)==count(pins)
            if min(totals)>0:
                pins[j]=totals.index(min(totals))
        assert len(pins)<=2
        values=tuple(pins[j] if j in pins else int(count({**pins,j:1})>0)
                     for j in range(6))
        for t in combinations(range(6),3):
            cell={**pins,**{j:values[j] for j in t}}
            assert len(cell)<=5 and count(cell)==count(pins)>0
        peak=max(peak,len(pins))
        cases+=1
    return dict(samples=cases, max_pins=peak)


if __name__=='__main__':
    print(dumps(dict(local=check_local(), extraction=extraction(), witness=witness()),
                indent=2,sort_keys=True))
