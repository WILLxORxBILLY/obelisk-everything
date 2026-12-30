"""Transport the marked rows by the actual sixteen transvections."""
from pathlib import Path
import json,sys
import sympy as s
if not __debug__:raise SystemExit(2)
Q=s.Rational
U=s.Matrix(json.load(open('../wide/modes.json'))['signs'])
f=s.Matrix([(a-c)*(b-d)/4 for a,b,c,d,_ in U.tolist()])
assert sorted(f)==[-1]*2+[0]*12+[1]*2
M=U*U.T/5;K=M.applyfunc(lambda h:h**3-3*h/7)/16
a,b=Q(16,875),Q(6,125)
assert K*f==b*f
def step(v,u):
    h=sum((v>>i&1)*(u>>(i^1)&1) for i in range(4))%2
    return v^(h*u)
walk=s.zeros(16)
for v in range(16):
    for u in range(16):walk[step(v,u),v]+=Q(1,16)
x,y,z,t=Q(3,8),Q(-1,8),Q(5,8),Q(9,64)
assert walk*f==x*f
def avg(g):return b-(b-a)*(1-g)/3
# Six cosets suffice for the expected action on the cubic kernel.
orbit={s.ImmutableMatrix(K)}
def act(k,u):
    h=[step(v,u) for v in range(16)]
    return s.ImmutableMatrix(k.extract(h,h))
ks={act(K,i) for i in range(16)}
assert len(ks)==6 and all(act(k,i) in ks for i in range(16) for k in ks)
assert all(sum(act(k,i)==v for i in range(16))==1+10*(v==k) for k in ks for v in ks)
assert (f.T*sum(ks,s.zeros(16))*f)[0]/24==avg(0)
print('16 native labels. Mark norm 1/4. Eigenvalue 3/8. Six retained kernels, diagonal 11, off diagonal 1.')
def fit(t,h):
    ids=[0,2,h]
    V=s.Matrix([[1,x**n,y**n] for n in ids])
    p=V.T.inv()*s.Matrix([1,Q(3,28),Q(1,28)])
    assert min(p)>0
    r,u,v=V.inv()*s.Matrix([t**n for n in ids])
    sign=1 if h==3 else -1
    for n in range(8):
        g=sign*(r+u*x**n+v*y**n-t**n)
        assert g>=0 and (g==0)==(n in ids)
    assert r*sign > abs(u)*x**8+abs(v)*abs(y)**8+t**8
    print('closed',t,ids,'weights',list(p),'dual',r,u,v)
    return r+u*Q(3,28)+v*Q(1,28)
def edge(t):return (3+8*t)/56
lo=fit(t,4);hi=fit(z,3)
assert lo==Q(121539,3211264) and hi==Q(4,13)
assert edge(z)==Q(1,7)
d=[b*Q(3,28)**2,Q(1,1300),b*lo,b*edge(t),avg(edge(z)),avg(hi)]
assert all(i<j for i,j in zip(d,d[1:]))
print('ordered',d)
data='key,value,endpoint\n'+'\n'.join(f'{key},{value},{kind}' for key,value,kind in zip(['independent','test','count_low','count_high','retained_low','retained_high'],d,['closed','closed','closed','open','open','closed']))+'\n'
if '--write' in sys.argv:Path('ranges.csv').write_text(data)
assert Path('ranges.csv').read_text()==data
