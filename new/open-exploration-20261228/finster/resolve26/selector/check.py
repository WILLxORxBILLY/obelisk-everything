"""Exact end-to-end scalar margins for Report 172, using the December m=2 law."""
from fractions import Fraction as F
from math import comb
from pathlib import Path
from csv import writer
assert __debug__
N0=7**15
c=F(47,50)
assert N0>4*10**12 and 200/(2*c)<110
assert 110*1000**2<N0
assert F(999,1000)**2/(1+F(110,N0**2))>F(99,100)
assert F(99,100)*F(1,2)*N0>6250*200
assert 6250*200*100**2<F(99,100)*N0
assert 1120**2>=6250*200
assert F(200,N0**2)+F(500*1120,N0)<8*F(1,1000)**2
assert (F(101,100)**4)*(F(67,150)+F(2,5))<1
assert (F(100,99)**2 < 2 and F(5,2)*2-1<=4)
# H= kx²+hy²+2oxy-hk+o² with h=k ≤5/2. Bound of derivative of H/(x²y²).
assert F(45)*(F(100,99)**5)<100
for k,h,o,m,t in [(10,F(2),0,8,F(17,40)),(16,F(5,2),F(1,2),10,F(67,150))]:
    assert -2*F(7,50)*h*(h-1)-4*h/k+2*(h+o)*m*t/k==0
    assert F(2,5)*2*(h+o)*F(98,100)**2*F(2,3)*m/k>F(1,2)
    assert 2*(4*h+2*(h+o)*t*m)/1000<F(1,10)
    assert 10*c/(c+F(20,k))>2
    assert k*(F(1,k)-F(1,1000))>F(98,100)
    assert (F(1,k)-F(1,1000))/F(1001,1000)**2>F(1,20)
    assert F(1,k)+F(1,1000)<F(11,100)
    assert 4*h/(c+8*h/k)<5
assert 16*10*14000*250+2*16*110*2500+110**2<10**9
assert 10**9/N0<F(1,1000)
with Path('period.csv').open('w') as f:
 out=writer(f,lineterminator='\n')
 out.writerow('h N W D Wtrace Dtrace'.split())
 for h in range(15,35):
    N=7**h
    row=[]
    for k,alpha in [(10,8),(16,10)]:
        b,r=divmod((N-1)//3,k)
        targets=[3*b+3]*r+[3*b+1]+[3*b]*(k-r-1)
        assert sum(targets)==N
        for j in range(1,h+1):
            assert sum(i%3**j for i in targets)<=sum(comb(h,u)*6**u for u in range(j))
        cost=alpha*sum((i-F(N,k))**2 for i in targets)
        assert cost==alpha*(9*r+1-F((3*r+1)**2,k))<200
        row.extend([cost,c*cost/(c+F(2*alpha,k))])
        assert (7**(h+4)-N)%(3*k)==0
    W,Wt,D,Dt=row
    assert (D<W)==(h%4 in [2,3]) and (Dt<Wt)==(h%4==2)
    assert min(abs(D-W),abs(Dt-Wt))>1
    out.writerow([h,N,W,D,Wt,Dt])
    if h<19:print('residue',h%4,'fixed and variable D-W',D-W,Dt-Wt)
print('All four residues and 20 explicit capacity controls verified')
