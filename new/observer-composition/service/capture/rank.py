"""Exact rank-13 product and independently checkable 12-term obstruction."""
from itertools import product,combinations,combinations_with_replacement
def par(x):return x.bit_count()%2
def mul(a,b):
    z=0
    while b:
        if b&1:z^=a
        b>>=1;a<<=1
        if a&64:a^=67
    return z
def R(a,b):return sum(b<<(4*i) for i in range(6) if a>>i&1)
def span(C):
    D={}
    for i,x in enumerate(C):
        y=1<<i
        while x:
            j=x.bit_length()-1
            if j not in D:
                D[j]=x,y;break
            a,b=D[j]
            x^=a;y^=b
    def solve(x):
        y=0
        while x:
            j=x.bit_length()-1
            if j not in D:return None
            a,b=D[j]
            x^=a;y^=b
        return y
    return solve
def weights(d):return [sum((mul(1<<i,1<<j)>>l&1)<<(4*i+j) for i in range(d) for j in range(4)) for l in range(6)]
# Each (a,b) asks (a dot site)(b dot y). The masks below reconstruct
# the six product bits from these thirteen binary products.
P=[(60,1),(19,2),(20,2),(59,3),(14,4),(52,7),(10,7),
   (24,10),(37,11),(26,11),(21,13),(22,14),(6,15)]
G=weights(6)
rows=span([R(a,b) for a,b in P])
decode=[rows(g) for g in G]
assert decode==[6283,247,1314,5084,720,4757]
def reads(i,z):
    taps=sum((par(i&a)&par(z&b))<<j for j,(a,b) in enumerate(P))
    return sum(par(m&taps)<<j for j,m in enumerate(decode))
def rank12():
    # Enumerate multiplicities of the test functionals using their active weights.
    ys=range(1,16);v=range(1,64)
    inv={i:next(y for y in v if mul(i,y)==1) for i in ys}
    out=[0]*4
    for E in combinations_with_replacement(ys,6):
        out[0]+=1
        w=[0]+[6+E.count(y) for y in ys]
        F=[]
        for j in ys:
            eight=sum(w[y]*(2*par(j&y)-1) for y in ys)
            if eight<0 or eight%8:break
            F.extend([j]*(eight//8))
        else:
            assert len(F)==12 and all(sum(par(y&f) for f in F)==w[y] for y in ys)
            out[1]+=1
            def allowed(i,j):
                return [t for t in v if all((mul(t,inv[y])&1)==int(i==j)
                    for y in ys if w[y]==6 and par(y&F[i]) and par(y&F[j]))]
            D=[allowed(i,i) for i in range(12)]
            if all(D):
                out[2]+=1
                for i,j in combinations(range(12),2):
                    cross=allowed(i,j)
                    if {mul(a,b) for a in D[i] for b in D[j]}.isdisjoint({mul(a,b) for a in cross for b in cross}):break
                else:out[3]+=1
    assert out==[38760,35,1,0],out
    return out
def verify():
    for i,y in product(range(64),range(16)):assert reads(i,y)==mul(i,y)
    assert all(len({mul(i,j) for i in range(64)})==64 for j in range(1,64))
    print("12-term exclusion from weights, multiplicities, diagonal, off-diagonal",rank12())
    print("13 rank-one terms",P,"output masks",decode)
if __name__=='__main__':verify()
