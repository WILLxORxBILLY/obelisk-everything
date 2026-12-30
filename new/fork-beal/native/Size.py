"""Matched cardinality example. Bit order is d,c,extra...,b,a from MSB to LSB."""


def sums(values,n):
    # Upper subset sums. After step j, free choices among the first j bits.
    out = values.copy()
    for i in range(n):
        b = 1 << i
        for m in range(1 << n):
            if not m & b:
                out[m] ^= out[m|b]
    return out


def check(n):
    N = 1 << (n-2)
    labels = range(1 << n)
    J,K,Y = [],[],[]
    for mask in labels:
        a,b = mask&1,(mask>>1)&1
        c,d = (mask>>(n-2))&1,(mask>>(n-1))&1
        u,v = a*b,(1-c)*(1-d)
        e = u if n>4 else 0
        for j in range(2,n-2):
            e &= (mask >> j)&1
        r = a^b^u
        J.append(r ^ ((r^e)&v))
        K.append(J[-1]^1^u)
        Y.append(2*a+b)
    assert sum(J)==sum(K) and sum(J)%2==1
    counts=[[sum(t==y and r==1 for t,r in zip(Y,g,strict=True))
             for y in range(4)] for g in (J,K)]
    m = 3*N//4 + int(n>4)
    assert counts==[[0,3*N//4,3*N//4,m],[N,N//4,N//4,m]]
    for y in range(4):
        diff = [(t==y) & (a^b) for t,a,b in zip(Y,J,K,strict=True)]
        parities = sums(diff,n)
        if n==4:
            assert parities==[sum(diff[i] for i in labels if i & mask==mask)%2 for mask in labels]
        lowest = min((i.bit_count() for i,h in enumerate(parities) if h),default=None)
        assert lowest==(n-2 if y!=3 else None)
    print("n",n,"both sizes",sum(J),"first difference",n-2,"counts",counts)


for dimension in range(4,13):
    check(dimension)
print("PASS")
