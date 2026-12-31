"""Exact support by Gaussian elimination. Rows are (binary linear mask, RHS bit)."""
from itertools import permutations

def linear(rows,d):
    table={}
    for x,a in rows:
        while x:
            j=x.bit_length()-1
            if j not in table:
                table[j]=x,a
                break
            z,c=table[j]
            x^=z
            a^=c
        if not x and a:
            return 0,None
    sol=0
    for j,(v,b) in sorted(table.items()):
        sol|=(b^((v&sol).bit_count()&1))<<j
    return 1<<(d-len(table)),sol

def support(cols,d,pins):
    # Full source rank is checked by caller, making code port assignments injective.
    total=0
    first=None
    for a,b,_ in permutations(range(3)):
        if pins.get(0,a)!=a or pins.get(1,b)!=b:continue
        rows=[]
        for i,z in pins.items():
            if i<2:continue
            if z not in (a,b):break
            rows.append((cols[i-2],int(z==b)))
        else:
            count,sol=linear(rows,d)
            total+=count
            if count and first is None:first=[a,b,sol]
    return total,first

def path(cols,d,expected):
    steps=[]
    pins={}
    for i,v in enumerate(expected):
        count,w=support(cols,d,pins)
        assert count and w is not None
        a,b,sol=w
        assert all(([a,b][(cols[u-2]&sol).bit_count()%2] if u>=2 else [a,b][u])==z
                   for u,z in pins.items())
        children=[support(cols,d,pins|{i:x})[0] for x in range(3)]
        assert count==sum(children)
        steps.append(dict(i=i,parent=count,children=children,accept=v))
        pins[i]=v
    count,w=support(cols,d,pins)
    assert count==1
    assert support(cols,d,{0:0,1:0})==(0,None)
    return steps,w

def exhaustive():
    cols=[1,2,3,0]
    words=[(a,b,*([a,b][(c&z).bit_count()%2] for c in cols))
           for a,b,_ in permutations(range(3)) for z in range(4)]
    tested=0
    from itertools import product
    for code in product(range(4),repeat=6):
        pins={i:v for i,v in enumerate(code) if v!=3}
        count,w=support(cols,2,pins)
        assert count==sum(all(x[i]==v for i,v in pins.items()) for x in words)
        assert (count==0)==(w is None)
        tested+=1
    return tested
