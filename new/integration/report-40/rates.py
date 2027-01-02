"""Unreduced F8 transform and integer checks of the signed obstructions."""
from words import *
from fractions import Fraction as R
from math import lcm,ceil
from bridge import write
H=np.array([[(-1)**B(i,j)for i in V]for j in V],dtype=np.int64)
assert np.array_equal(H@H,256*np.eye(256))
t=np.array([2*q[i]+(not q[i] and i!=0) for i in V],int)
F=np.array([[1,135,120],[1,7,-8],[1,-9,8]])
assert all(np.array_equal(H[:,t==i].sum(axis=1),F[t,i]) for i in range(3))
sg=np.array([(-1)**b for b in q])
def trial(h):
    k=256//h
    c=R(k,12)-R(1,15)-R(3*h,320)
    a=R(128*(k-1)-h,14400)
    b=(128*(k+1)-240*c)/32400
    A=np.array([[h,0,c],[0,0,b],[c,b,a]],dtype=object)
    M=F@A@F.T
    M=np.vectorize(lambda x:R(x,256),otypes=[object])(M)
    assert min(A.flat)==0 and max(A.flat)==h and min(M.flat)>=0 and max(M.flat)==k
    den=lcm(*(x.denominator for x in [*A.flat,*M.flat]))
    x=(den*A).astype(np.int64)[np.ix_(t,t)]
    y=(den*M).astype(np.int64)[np.ix_(t,t)]
    assert 256**2*den*h<2**62
    assert np.array_equal(H@x@H,256*y) and np.array_equal(H@y@H,256*x)
    assert sg@x@sg==-256*den and x.sum()==256*den*k
    assert max(2*x.flat[i] for i in range(256**2)if i and t[i//256]==t[i%256]==2)<57*den
    assert not np.array_equal(H@(x+np.eye(256,dtype=int))@H,256*y)
    return dict(q=h,p=[[str(v) for v in l]for l in A],m=[[str(v)for v in l]for l in M],den=den)
def bound(Q):
    c=R(256,12*Q)-R(1,15)-R(3*Q,320)
    a=128*(R(256,Q)-1)-Q
    err=(64-Q-R(Q*Q,64))/512
    mass=128*(1-2*err);n=mass//Q
    limit=(n*Q**2+(mass-n*Q)**2)/128
    assert 0<err<1
    local=240*c
    # Minimum no. of binary coordinates forced by the sector divisibility test.
    cases=[]
    for w in range(7):
        for z in range(w%2,w+1,2):
            d=1<<((w-z)//2)
            if d*2**z<=Q and Q%d==0:cases.append([w,z,d])
    return dict(q=Q,local=str(local),joint=str(a),lr=ceil(local/Q),jr=ceil(a/Q),error=str(err),cap=str(limit),
                count=ceil(a/limit),cases=cases,h=16-max(x[0]for x in cases))
if __name__=='__main__':
    t0=[trial(x)for x in [16,32]]
    rows=[bound(x)for x in range(26,33)]
    assert rows[-1]['count']==31 and rows[-1]['local']=='72'
    print('q, support, local rank, joint rank, joint words',[(x['q'],x['h'],x['lr'],x['jr'],x['count'])for x in rows])
    write('rates',dict(rows=rows,trials=t0,transform=F.tolist()))
