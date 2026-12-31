"""Report 117. Standard-library exact arithmetic, run here with --write to regenerate."""
from fractions import Fraction as Q
import csv
from pathlib import Path
import sys

assert __debug__
root=Path(__file__).resolve().parent
def ledger(name,header,rows):
    data=[header]+[list(map(str,row)) for row in rows]
    if '--write' in sys.argv:
        with (root/name).open('w', newline='') as f:
            csv.writer(f,lineterminator='\n').writerows(data)
    with (root/name).open(newline='') as f:
        assert list(csv.reader(f))==data
    print(name,len(rows),"exact rows")

lo=Q('-0.045')
hi=Q('0.43')/2+lo
assert (32*lo,32*hi)==(Q('-1.44'),Q('5.44'))
# 6*(u-v)^2 in the unit square and the Haar trace cap.
# Integrate at fixed s=u+v over u in [0,s], then integrate s in [0,1].
assert 6*(Q(4,3)-2+1)/4==Q(1,2)
assert 6*(Q(2,3)-Q(1,2))==1
for r in range(101,104):
    B2=(hi*32)**2*32*r
    coeff4=B2**2*18*r*Q(81,64)**4
    assert 2500**4<coeff4<2600**4
    print("rank",r,"B^2",B2,"deletion coefficient ^4",coeff4)
assert Q(2600)*4/5==2080

rows=[]
for a,b in [(0,0),(2,1)]:
    unit=Q(4,2+a*a+b*b)
    for h in [1,2,4,16,64,1024,65536]:
        c,s=Q(4*h*h-1,4*h*h+1),Q(4*h,4*h*h+1)
        assert c*c+s*s==1
        d2=2*s*s
        T=unit*(2*(c*c-s*s)+a*a+b*b)
        E=Q('.43')*2*(2*unit*c*s)**2+lo*(16-T*T)
        assert 32*lo*d2<=E<=32*hi*d2
        if not a:
            assert E==Q('5.44')*d2*c*c
        rows.append((a,b,h,d2,T,E,E/d2))
ledger('controls.csv',['a','b','h','distance_sq','trace','remainder','ratio'],rows)
def threshold(eta):
    def ok(n):
        return n>=1854 and n**5*eta**4>2080**4
    lo,hi=0,1
    while not ok(hi):
        hi*=2
    while hi-lo>1:
        mid=(hi+lo)//2
        if ok(mid): hi=mid
        else: lo=mid
    return hi
rows=[]
for k in [2,4,6,8,10,12,16,20,24,32,40,60]:
    eta=Q(1,10**k)
    old=2*(Q(68,25)//eta+1)
    n=threshold(eta)
    rows.append((eta,old,n,min(n,old),threshold(eta*Q(7,752))))
ledger('rates.csv',['saving','marked94','compact117','smaller','physical117'],rows)
print("PASS coefficients, cap, pair controls and budget thresholds")
assert (Q(136,25)**4*(32*116)**2*(18*116)**9 < 2875**4*(16*116)**8)
assert 2875*4//5==2300
rows=[]
for t in [2,3,4,5,8,10,16,20,32,50,64,100,256,1000,10000]:
    old=min((t*(17+s)+s)//(s+1)+16+s for s in range(t+17))
    # Larger s cannot win, by comparison with s=16
    assert old<2*t+33
    n=15+t
    rows.append((Q(1,t),old,n,n+16))
ledger("pivots.csv",["relative","priced113","priced117","total117"],rows)
