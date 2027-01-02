"""Compile the joint affine chart. Each reference function is a packed list
of 120 ANF coefficients, each on 8 linear + 28 quadratic monomials."""
from group import *
from compiler import eliminate
pairs=list(combinations(E,2))
mon=list(E)+[i+j for i,j in pairs]
def ev(y):return sum((y&v==v)<<i for i,v in enumerate(mon))
tau=0
for a,b in HYP:tau^=ev(a)^ev(b)^ev(a^b)
assert tau and tau&255==0
def form(fn):
    l=sum(fn(e)<<i for i,e in enumerate(E))
    return l+sum((fn(a^b)^parity(l&(a^b)))<<(8+i) for i,(a,b) in enumerate(pairs))
def act(w,y):
    for a in w:y=P(a,y)
    return y
def mix(cols,v):
    out=0
    for i in bits(v):out^=cols[i]
    return out
@cache
def local(w):
    # Möbius inversion and direct comparison on the whole reference.
    columns=[form(lambda y:int(act(w,y)&m==m)) for m in mon]
    sign=form(lambda y:act(w,y)>>8)
    assert parity(sign&tau)==len(w)%2
    for y in V:
        v=ev(y)
        r=act(w,y)
        assert parity(sign&v)==r>>8
        assert sum(parity(c&v)<<i for i,c in enumerate(columns))==ev(r&255)
    return columns,sign
def lower():
    for x in A:
        h=[a for a in A if not B(x,a)]
        pol=Basis()
        for a in h:
            m,s=local((a,))
            pol.add((s^mix(m,local((x,))[1]))>>8)
        start=len(pol.cols)
        for v in pol.cols:
            assert not parity(tau&(v<<8))
            u=mix(local((x,))[0],v<<8)
            for a in h:pol.add(mix(local((a,))[0],u)>>8)
        assert len(pol.cols)==27
        if x==1:print('polar dimension at 1',start,'closed',len(pol.cols))
    print('polar rank 27 checked at all 120 addresses by even pullbacks')
def at(x,v):return v<<(36*idx[x])
def chart():
    b=Basis()
    p=tau&-tau
    h=0
    for x in A:
        l=x&-x
        v=ev(x)
        r=p^(l*parity(v&p))
        h^=at(x,r)
        for i in range(36):
            a=1<<i
            if a in (p,l):continue
            a^=l*parity(v&a)^r*parity(tau&a)
            assert not parity(a&v) and not parity(a&tau)
            assert b.add(at(x,a))
    for x in A[1:]:assert b.add(at(x,x&-x)^at(1,1))
    assert b.add(h)
    assert len(b.cols)==4200
    return b
def rows(a,b):
    dest={}
    sign=0
    for x in A:
        m,s=local(branch(a,x))
        sign^=at(x,s)
        dest[move(a,x,0)[0]]=x,m
    # Last output wire is s. Other rows have no s term.
    images=[at(x,m) for y in A for x,matrix in [dest[y]] for m in matrix]
    return [b.coeff(mix(images,v)) for v in b.cols]+[b.coeff(sign)^(1<<4200)]
def full(a,b,c,m):
    cr=[c.coeff(pull(v,m)) for v in c.cols[1:]]
    rr=rows(a,b)
    return cr+[v<<240 for v in rr]
def main():
    lower()
    b=chart()
    c,maps=tracking('joint')
    assert len(c.cols)==240
    # Recovery of compact coordinates. No nonlinear decoding.
    dec=[c.coeff(sum(bool(x&e)<<i for i,x in enumerate(CTRL))) for e in [*E,256,512]]
    dec+=[b.coeff(sum(at(x,e) for x in A))<<240 for e in E]+[1<<4440]
    print('compact erase CX,X',sum((v>>1).bit_count() for v in dec),sum(v&1 for v in dec))
    for a,m in zip([*A,0],maps,strict=True):
        r=full(a,b,c,m)
        assert len(r)==4440
        d=Basis()
        for row in r:assert d.add(row>>1)
        if not a:
            # Exact gate count by the same row-addition compiler as the 74-wire release.
            print('K wide CX,X',len(eliminate([v>>1 for v in r])),sum(v&1 for v in r))
    print('121 full 4440-wire invertible substitutions verified')
    # Out-of-place load. Compute 120 indicator bits, 28 y products, 120 t
    # products and 120*36 masked monomials. XOR into the chart then undo.
    # For the controller use d_x + t u_x + e b (b common).
    n=0
    for v in c.cols[1:]:
        b0=(v^(v>>2))&1
        n+=b0
        for i in range(120):
            t=(v>>(4*i))&15
            u=(t^(t>>1))&1
            assert t==((15*(t&1))^(10*u)^(12*b0))
            n+=(t&1)+u
    print('load CX',n+1+sum(v.bit_count() for v in b.cols),'X',4*sum(8-x.bit_count() for x in A),'CCX',2*(120*13+28+120+4320))
if __name__=='__main__':main()
