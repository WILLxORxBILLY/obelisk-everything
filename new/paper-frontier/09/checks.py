from pathlib import Path
from itertools import product,combinations_with_replacement as mult
from collections import Counter
import json,sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'08'))
from orders import test,z,four,order
from fractions import Fraction as F
assert __debug__
def witness(n):
    seen={}
    for w in mult([(j,i) for j in range(n) for i in range(j+1)],5):
        d=[(a,b,1)for a,b in w]
        k=(tuple(a for a,b in w),tuple(sorted(b for a,b in w)),
           *(test(d,i,j)for i,j in [(1,1),(2,2),(1,3),(2,4)]))
        if k in seen:return d+[(a,b,-1)for a,b in seen[k]]
        seen[k]=w
assert witness(4) is None and order(witness(5))==8
print('smallest attaining max offset at five = 4')
A=list(range(1,8))
B=[1]*2+[2]*3+[4]*5+[6]*3+[7]*2
av=lambda u,d:F(sum(x**d for x in u),len(u))

print('mean differences',*[av(A,d)-av(B,d) for d in range(7)])
assert [av(A,d)-av(B,d) for d in range(7)]==[0]*6+[F(48,7)]
m=Counter(A*15)
m.subtract(B*7)
D=[(2*i+4,j,w*(-1)**j)for i,w in m.items() for j in (0,1)]
print(m, sum(max(w,0) for a,b,w in D),order(D),test(D,2,6))
assert order(D)==8
from orders import cycle
control=cycle([5,10,13],[0,3,5])
assert [test(control,i,j)for i,j in [(2,4),(1,1),(2,2)]]==[0,-1024,18432]
print("Cubic-only false positive", control)
f=lambda a:int(a==7)
c=lambda a,b:f(a)^f(b)^f(a^b)
assert all(c(a,b)^c(a^b,d)==c(b,d)^c(a,b^d) for a,b,d in product(range(8),repeat=3))
for perm in [list(range(8)),[0,3,2,1,4,5,6,7]]:
    print(perm,sum(w*c(perm[a],perm[b])for a,b,w in four())%2)
for q in range(7,10000,2):
    assert ((q**3-q)%32==0)==(q%16 in (1,15))
for v in [F(3,2),F(2)]:
    assert all((v-1)*j+j.bit_count()>3*v-1 for j in range(5,1000))
print('local arithmetic controls passed')
# Explicit signed moments and spectral edge samples at k=n/2.
import mpmath as mp
mp.mp.dps=70
def spectral(n,j,l,t):
    a,b=mp.pi*j/n,mp.pi*l/n
    def term(u,p):
        return mp.cos((n-u-mp.mpf('0.5'))*p)*mp.sin(n//2*p)/(n*mp.sin(p/2))
    return sum(w*term(u,a)*term(v,b)for u,v,w in four())*((mp.cos(a)+mp.cos(b))/2)**t/5
s={}
for j,l in [(1,3),(1,5),(3,5)]:
    points=[]
    for n in [16,24,32,48,64,96,128,192,256,384,512]:
        t=n*n//32
        def mode(x,y):
            return sum(spectral(n,a,b,t)for a,b in sorted({(x,y),(y,x)}))
        x,y=mp.pi*j/n,mp.pi*l/n
        lam=(mp.cos(x)+mp.cos(y))/2
        predicted=8*mp.sin(x)*mp.sin(y)*(mp.cos(x)-mp.cos(y))**2*(mp.cos(x)+mp.cos(y))
        predicted*=4*mp.sin(x*n/2)*mp.sin(y*n/2)*lam**t/(5*n*n)
        assert abs(mode(j,l)-predicted)<1e-65
        assert abs(mode(n-j,n-l)+predicted)<1e-65
        points.append([n,float(mode(j,l)),float(mode(n-j,n-l)),float(2*lam*predicted)])
    s[f'{j},{l}']=points
print('spectra at n=512',*[v[-1]for v in s.values()])
print(json.dumps(s,separators=(',',':')))
