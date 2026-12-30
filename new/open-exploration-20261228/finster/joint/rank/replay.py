"""Independent standard-library exact replay of the two-chart obstruction."""
from fractions import Fraction as F
from pathlib import Path
import csv
if not __debug__:
    raise SystemExit("enable assertions")
roots=Path(__file__).with_name('sextic.csv')
table=list(csv.reader(roots.open()))
assert [line[0] for line in table]==['left','right']
for name,*line in table:
    poly=list(map(int,line))
    assert len(poly)==7 and min(poly)>0
    for z in range(7):
        den=16*(1+z) if name=='left' else 16
        h=F(19*z if name=='left' else 19+z,den)
        # Derive the first slot variance lower bound by minimizing its
        # coefficient in y, then taking the extremal y=h*h.
        v=4*(1+h)**2-F(5,2)*h*h
        slope=2*(1+h)*((h-1)**2+1)
        expected=2*((1+slope*h)*v-32*(1+h)*h*h)
        assert sum(a*z**j for j,a in enumerate(poly))==expected*den**6
print('PASS exact sextic by independent rational interpolation on two charts')
# Table covers base index density and the new split premium. Each chart row
# on an admissible tuple has its own sensitivity; the table uses a common lower slope.
rows=[]
for i in range(259):
    G=F(i,100)
    u=F(7,50)
    target=F(47,50)
    density=4*(1+G)/(target-u*G*G)
    assert (density<10)==(G<1)
    assert (density<16)==(G<F(3,2))
    rows.append([G,density,F(1852,625)/target,density.numerator//density.denominator+1])
with Path(__file__).with_name('density.csv').open('w') as out:
    w=csv.writer(out,lineterminator='\n')
    w.writerow(['G','index_bound','split_coefficient','minimum_N_if_strict'])
    w.writerows(rows)
print('PASS 259 rational thresholds, including W and D')

# Balanced a=2 with two oriented rays in a star at mutual cosine 1/2.
def H(i,j):
    m=F(1) if i==j else F(1,2)
    return (1+2*m)**2-1
Z=lambda i: sum(H(i,j) for j in range(2))/2
assert H(0,1)==3 and Z(1)==F(11,2)
tr=sum(H(i,i)/Z(i) for i in range(2))/2
psi=sum(H(i,j)/Z(k)*(H(i,k)/Z(i)-H(j,k)/Z(j))**2
        for i in range(2) for j in range(2) for k in range(2))/32
lam=tr-1
assert tr==F(16,11) and psi==lam*lam*(1-lam)/2==F(75,1331)
print("PASS iid triple charge on two actual planes, trace",tr,"charge",psi)

# Bracket u_n with certified rationals, by sign on the increasing branch.
with Path(__file__).with_name('indices.csv').open('w') as out:
    w=csv.writer(out,lineterminator='\n')
    w.writerow(['index','s_floor_low','s_floor_high','crossing_floor_low','crossing_floor_high'])
    for n in range(10,101):
        def f(u):return 3*u+(n*u/4-1)**2-F(17,5)
        def price(u):return F(29,50)*u+F(119,250)
        a,b=F(8,n),F(4,5)
        assert f(a)<=0<=f(b)
        for k in range(72):
            z=(a+b)/2
            if f(z)>0:b=z
            else:a=z
        assert f(a)<=0<=f(b) and b-a<F(1,2**72)
        if n==10:assert price(a)==price(b)==F(47,50)
        if n==11:assert a>F(3,4) and price(a)>F(911,1000)
        if n==16:assert a>F(57,100)
        w.writerow([n,a,b,price(a),price(b)])
print('PASS certified index brackets for 10 through 100')
