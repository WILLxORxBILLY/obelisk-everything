"""Compile affine charts, a sharp conditional circuit, and exact real rotations."""
from bank import *
import json
from collections import Counter
from pathlib import Path

def unit(i): return 1<<i
def identity(n): return [unit(i) for i in range(n)]
def apply(rows,x): return sum(parity(r&x)<<i for i,r in enumerate(rows))

def eliminate(rows,offset=0):
    # Left-reduce the map to I. Reverse to synthesize it on wires.
    rows=rows[:]
    ops=[]
    def add(i,j):
        rows[j]^=rows[i]
        ops.append(('CX',i+offset,j+offset))
    for i in range(len(rows)):
        if not rows[i]>>i&1: add(next(j for j in range(i+1,len(rows)) if rows[j]>>i&1),i)
        for j in range(len(rows)):
            if j!=i and rows[j]>>i&1: add(i,j)
    assert rows==identity(len(rows))
    return ops[::-1]

def affine(rows,offset=0):
    return eliminate([v>>1 for v in rows],offset)+[('X',offset+i) for i,v in enumerate(rows) if v&1]

def simulate(ops,x):
    for _,*w in ops:
        if all(x>>i&1 for i in w[:-1]): x^=unit(w[-1])
    return x

def conditioned(rows,flag,offset):
    # Increase dimension of fixed row space one at a time by a left transvection.
    n=len(rows)
    ops=[]
    while rows!=identity(n):
        diff=[r^unit(i) for i,r in enumerate(rows)]
        i=next(i for i,d in enumerate(diff) if d)
        basis=Basis()
        for d in diff: basis.add(d)
        # Right multiply the difference row by M^-1 to get v.
        d=diff[i]
        inv=Basis()
        for r in rows: assert inv.add(r)
        v=inv.coeff(d)
        c=next(c for c in identity(n)+[unit(j)|unit(k) for j,k in combinations(range(n),2)]
               if parity(c&d) and parity(c&v))
        u=sum(parity(c&r)<<j for j,r in enumerate(diff))
        assert not parity(v&u) and u>>i&1
        # F scatters bit i to other u positions, vF has zero in position i
        j=next(bits(v&~unit(i)))
        pre=[('CX',offset+i,offset+k) for k in bits(u^unit(i))]
        pre+=[('CX',offset+k,offset+j) for k in bits(v&~(unit(i)|unit(j)))]
        block=pre+[('CCX',flag,offset+j,offset+i)]+pre[::-1]
        ops.append(block)
        rows=[r^(d if u>>k&1 else 0) for k,r in enumerate(rows)]
        b=Basis()
        for k,r in enumerate(rows): b.add(r^unit(k))
        assert len(b.cols)==len(basis.cols)-1
    return sum(ops[::-1],[])

def chart(states,code):
    words=[code(x) for x in states]
    b=Basis()
    assert b.add((1<<len(states))-1)
    for k in range(37): assert b.add(sum((w>>k&1)<<i for i,w in enumerate(words)))
    return b,words

def ref(g):
    return g+sum(((g>>i)&(g>>j)&1)<<(9+k) for k,(i,j) in enumerate(combinations(range(8),2)))

# p,h,c,w1..w5 form coordinates. q=1 eliminates pc.
R=[32,1,7]
b=Basis()
for v in R: assert b.add(v)
for v in V:
    if not B(v,6) and b.add(v): R.append(v)
assert len(R)==8
pairs=[p for p in combinations(range(8),2) if p!=(0,2)]
def control(g):
    z=[B(i,g&255) for i in R]
    return sum(x<<k for k,x in enumerate(z+[g>>8&1,g>>9]+[z[i]*z[j] for i,j in pairs]))
J=10+pairs.index((1,2))

def controller_K():
    ops=[('CX',0,8),('CCX',J,8,9),('CX',0,8)]
    ops+=[('CCX',J,i,10+pairs.index((0,i))) for i in range(3,8)]
    return ops+[('CX',J,10),('CX',J,0)]

def matrices(b,p): return [b.coeff(pull(v,p)) for v in b.cols[1:]]

def rotation(a):
    # W conjugates one J=XZ to (-1)^phase X^x Z^z. Clear x first, then z.
    x,z=xz(a)
    i=next(bits(x&z))
    ops=[]
    for j in bits(x^unit(i)):
        ops.append(('CX',i,j))
        if z>>j&1: z^=unit(i)
    for j in bits(z^unit(i)): ops.append(('CX',j,i))
    return ops+[('H',i),('Z' if phase(a) else 'X',i)]+ops[::-1]

def compile_all():
    cb,cs=chart(CTRL,control)
    rb,rs=chart(range(512),ref)
    c,cm=tracking('ctrl')
    r,rm=tracking('ref')
    assert len(c.cols)==len(r.cols)==38
    for f,b in ((c,cb),(r,rb)):
        for v in f.cols: b.coeff(v)
    out={}
    for a,cp,rp in zip(A,cm,rm):
        co=affine(matrices(cb,cp))
        ro=affine(matrices(rb,rp),37)
        assert all(simulate(co,x)==cs[i] for x,i in zip(cs,cp))
        assert all(simulate(ro,x<<37)==rs[i]<<37 for x,i in zip(rs,rp))
        out[str(a)]=dict(ctrl=co,ref=ro,data=rotation(a))
    kp=[CTRL.index(K(g)) for g in CTRL]
    for v in cb.cols[:]: cb.add(pull(v,kp))
    assert len(cb.cols)-38==6
    co=controller_K()
    assert all(simulate(co,x)==cs[i] for x,i in zip(cs,kp))
    prod=[P(7,P(1,g)) for g in range(512)]
    M=matrices(rb,prod)
    assert not any(v&1 for v in M)
    rows=[v>>1 for v in M]
    b=Basis()
    for i,v in enumerate(rows): b.add(v^unit(i))
    assert len(b.cols)==13
    ro=conditioned(rows,J,37)
    for flag in (0,1):
        for g,w in enumerate(rs):
            assert simulate(ro,(w<<37)|(flag<<J))==((rs[prod[g]] if flag else w)<<37)|(flag<<J)
    assert sum(o[0]=='CCX' for o in co+ro)==19
    # In the following data-only circuit wire 4 aliases controller flag J.
    # Wire 5 is zero on entry and exit.
    body=[('H',0),('CCX',4,0,5),('CZ',5,3),('CX',5,3),('CX',5,2),('CCX',4,0,5),('H',0)]
    out['K']=dict(ctrl=co,ref=ro,flag=J,controlled_data=[1,7],body=body)
    return out
def counts(item):
    return Counter(o[0] for k in ('ctrl','ref','data') for o in item.get(k,[]))
if __name__=='__main__':
    import sys
    out=compile_all()
    if len(sys.argv)>1: Path(sys.argv[1]).write_text(json.dumps(out,separators=(',',':'))+'\n')
    print("p,h,c,w readers",R,"joint wire",J)
    print("ordinary gate range",min(sum(counts(out[str(a)]).values()) for a in A),max(sum(counts(out[str(a)]).values()) for a in A))
    print("30 pulse roster",sum((counts(out[str(a)]) for loop in LOOPS for a in loop),Counter()))
    print("K excluding two controlled rotations",counts(out['K']))
    print("complete K",counts(out['K'])+Counter(o[0] for o in out['K']['body']))
    print("R1, R7",out['1']['data'],out['7']['data'])
