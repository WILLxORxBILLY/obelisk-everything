"""Independent verifier. Uniform mesh, integer cross-products, no imports from prove.py."""
from fractions import Fraction as F
from csv import reader

def clipped(q,delta,grid):
    # (1-r*R)_+²/R where R = 1 + (delta/grid)^2 / L and L = 1-q/2
    a = (2*q.denominator-q.numerator)*grid**2
    b = a + 2*q.denominator*delta**2
    return max(0,54*a-7*b)**2, 54**2*a*b

word_count=cube_count=0
last=F(1,36)
min_ratio=F(1)
with open("slabs.csv",newline='') as src:
    rows=reader(src);next(rows)
    for row in rows:
        lo,hi,d,price=map(F,row[:4])
        assert last==lo<hi<=2 and d>0 and price>0
        last=hi
        n=2**int(row[5]);h=2*n
        target=F(2000,729)-d*hi-price
        for j in range(n):
            a=3*j
            u,v=clipped(lo,max(a-h,h-(a+3),0),h)
            p,q=clipped(lo,h+a,h)
            gap=target+5*d*F(a*a,h*h)-F(5*(u*q+p*v),v*q)
            if gap<min_ratio*hi: min_ratio=gap/hi
            word_count+=1
        if lo>=F(193,100):
            assert 8*100**2 < 283**2 and 6*4<25
            a,b=clipped(lo,0,1)
            c,e=clipped(lo,17,100)
            assert F(a,b)+F(c,e)<price and clipped(lo,1,2)[0]==0
        else:
            h=2**int(row[7])
            coef=F(3856,25)*hi**3
            for j in range(h):
                a=3*j
                if a*a>=5*hi*h*h: break
                u,v=clipped(lo,3*h-a-3,h)
                assert coef*u*h**6 <= price*v*a**6
                cube_count+=1
assert last==2 and min_ratio>F(1,1600)
print("uniform audit",word_count,"word cells,",cube_count,"cube cells")
print("minimum certified word slack / slab upper radius squared",min_ratio)
print("floor to 1e-9",min_ratio*10**9//1)
