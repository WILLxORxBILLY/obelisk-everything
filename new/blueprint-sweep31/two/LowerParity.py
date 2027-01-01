"""A labelled-graph parity lower bound using only fresh draws on TWO sites and taps."""
from itertools import combinations,product

def physical(n,actions):
    # Compile away F as tap offsets. The physical outputs need no extra pins.
    off=0;out=[]
    for k,i in actions:
        if k=='W': # W = Xright * Draw = I + (I+Xleft)(I+Xright) over GF(2)
            out.append(('D',i));off ^= 1<<(i+1)
        else:out.append(('T',i,(off>>i)&1))
    return out,off

def travel(i,j):
    """Blank at j, old data at i. After projecting i to 0, arrives with matrix T."""
    assert abs(i-j)==1
    return [('W',min(i,j)),('Z',i)]

def unary(i,j,e):
    return (travel(i,j)+travel(j,i))*((2*e)%3)

def adjacent(i,swap):
    # Data positions at 2i+1, 2i+3. Move first one site to right and back.
    a=2*i+2;b=a+1
    word=travel(a-1,a)+unary(a,a-1,-1)
    for p in ([1,2,1] if swap else [0]):
        word+=unary(a,a-1,-p)+unary(b,b+1,p)
        word+=[('W',a)]
        word+=unary(a,a-1,p)+unary(b,b+1,-p)
    return word+travel(a,a-1)+unary(a-1,a,-1)

def graph(m,edges):
    a=[]
    for i,j in edges:
        assert 0<=i<j<m
        for x in range(i,j-1):a+=adjacent(x,True)
        a+=adjacent(j-1,False)
        for x in reversed(range(i,j-1)):a+=adjacent(x,True)
    return physical(2*m+1,a)

def run(seq,start=0):
    keys={start}
    for op,i,*b in seq:
        if op=='D':
            keys=keys^{x^(1<<i) for x in keys}^{x^(3<<i) for x in keys}
        else:keys={x for x in keys if (x>>i)&1==b[0]}
    return keys

def audit():
    # Check the elementary normal forms on every two-bit input.
    for sw in (True,False):
        seq,off=physical(5,adjacent(0,sw))
        for a,b in product([0,1],repeat=2):
            s=(a<<1)|(b<<3)
            want={(b<<1)|(a<<3)} if sw else {s^2,s^8,s^10}
            assert {v^off for v in run(seq,s)}==want
        print('swap' if sw else 'edge','draws',sum(k=='D' for k,*_ in seq),'taps',sum(k=='T' for k,*_ in seq))
    for m in range(2,5):
        n=2*m+1; pairs=list(combinations(range(m),2));seen=set()
        for bits in product([0,1],repeat=len(pairs)):
            E=[p for p,b in zip(pairs,bits) if b]
            seq,off=graph(m,E)
            vec=run(seq)
            # GF(2) group algebra, x_i^2=1, t_i=1+x_i. Coeff at t^S.
            coeff=lambda s:sum((x&s)==s for x in vec)%2
            recovered=sum(coeff(1<<i)<<i for i in range(n))
            assert recovered==off
            for (i,j),b in zip(pairs,bits):
                u,v=2*i+1,2*j+1
                assert coeff(1<<u|1<<v)^coeff(1<<u)*coeff(1<<v)==b
            seen.add(frozenset(vec))
        assert len(seen)==2**len(pairs)
        print(n,'sites',len(seen),'distinct parity functions')

if __name__=='__main__':audit()
