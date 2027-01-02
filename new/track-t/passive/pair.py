"""Check the interpolation and remaining comparison in SEMIPRIME §4."""
from transfer import path, mul, rem, inverse, times

def trace_poly(d):
    a,b=0,2
    for _ in range(d):
        a,b=b,(b<<1)^a
    return a

def check(p,q):
    s,t=p//2,q//2
    g,h=path(s),path(t)
    # Unreduced interpolation numerator on the q nodes.
    num=times(g,path(t-1)<<2,h)
    assert num==rem(trace_poly(t-s)<<2,h)
    sq=times(num,inverse(rem(h,g),g),g)
    P=times(sq,sq,g)
    assert P==rem(32^int(p==5),g)
    # sum of lambda^3 P(lambda) via Lagrange
    assert rem(mul(P,path(s-1)<<1),g)>>(s-1)==1
    cols=[]
    for j in range(t):
        b=times(path((p*(2*j+1)-1)//2),inverse(rem(g,h),h),h)
        y=trace_poly(p)
        val=0
        for bit in bin(path(j))[2:]:
            val=times(val,y,h)^int(bit)
        assert b==val
        cols.append(b)
    from transfer import solve
    assert not solve(cols)
    weights=times(g,inverse(2,h),h)
    assert all(times(b,weights,h)>>(t-1)==1 for b in cols)

if __name__=='__main__':
    for q in (7,11,13,17,19,23,29,31,37,41,43):
        for p in (5,7,11,13,17,19,23,29,31,37,41):
            if p<q:check(p,q)
    print('Semiprime interpolation, double pole cancellation and final bit passed')
