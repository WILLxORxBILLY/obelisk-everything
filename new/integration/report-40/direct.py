"""Direct 256-column controls. Gaussian integer entries before normalization."""
from rates import *
from bridge import write
def mul(n,i,j):
    if n==1:return 1
    h=n//2;u,v=i%h,j%h
    if i<h and j<h:return mul(h,u,v)
    if i<h:return mul(h,v,u)
    if j<h:return (-1 if v else 1)*mul(h,u,v)
    return (1 if v else -1)*mul(h,v,u)
I=np.eye(8,dtype=int)
L=np.array([[mul(8,i,j)*I[i^j] for j in range(8)]for i in range(8)]).transpose(0,2,1)
def octets(n):
    U=np.diag([1j]*n+[1]*(8-n))
    x=np.zeros((256,32,8),complex)
    for i,j in product(range(16),repeat=2):
        d=16*(i//8)+8*(j//8)
        x[i*16+j,d:d+8]=L[i%8]@U@L[j%8]
    return x,8
def quaternion():
    A=np.zeros((16,8,2),complex)
    for i in range(16):
        A[i,i%8,0]=1 if i<8 else 1j
        A[i,(i%8)^1,1]=(-1 if i%2 else 1)*(1 if i<8 else -1j)
    return np.einsum('abc,def->adbecf',A,A).reshape(256,64,4),4
def test(pair,n=None):
    x,s=pair(n) if n is not None else pair()
    assert abs(x).max()==1
    u=x.reshape(256,-1);g=u.conj()@u.T
    loss=np.sum((g.real-s*np.eye(256))**2+g.imag**2)
    assert loss==(192+16*(n-4)**2 if s==8 else 0)*s*s
    for r in (g.reshape(16,16,16,16),):
        for i in range(2):assert np.array_equal(r+r.swapaxes(i,i+2),2*s*np.eye(256).reshape(r.shape))
    flip=np.argmax(abs(G[:,:,0]),axis=1)
    a=16*flip[:,None]+flip[None,:]
    p=np.zeros_like(H)
    # For each shift, evaluate the 256 signs by Walsh multiplication.
    for d in range(256):
        i,j=np.where(a==d)
        rx=G[i[:,None],flip[i,None]^np.arange(16),np.arange(16)]
        ry=G[j[:,None],flip[j,None]^np.arange(16),np.arange(16)]
        Z=(rx[:,:,None]*ry[:,None,:]).reshape(256,256)
        out=Z@(x.conj().transpose(0,2,1)@x[np.arange(256)^d]).reshape(256,-1)
        p[i,j]=np.sum(out.real**2+out.imag**2,axis=1)
    w=H@p@H
    assert not (w%256).any()
    m=w//256
    den=s*s*256
    for i,j in [(0,0),(1,0),(0,2),(6,3),(255,255),(97,113),(120,10)]:
        z=np.kron(G[i],G[j])@u
        t=z.reshape(x.shape)
        y=np.einsum('abc,adc->bd',t,x.conj())
        assert m[i,j]==np.sum(y.real**2+y.imag**2)
    assert p[np.ix_(cold,cold)].sum()==p[0,0]
    sig=np.einsum('iab,icd->abcd',x,x)
    assert int(sg@p@sg)==256*int(np.vdot(sig,sig.swapaxes(1,3)).real)
    assert int(np.vdot(sig,sig).real)==256*s*s+loss
    sym=sig+sig.swapaxes(1,3)
    assert int(np.vdot(sym,sym).real)==2*(int(loss)+256*s*s+int(sg@p@sg)//256)
    if s==8:assert int(np.vdot(sym,sym).real)==64*s*s*(n-4)**2
    rec=[p[0,0],m[0,0],p[0,hot].sum()+p[hot,0].sum(),p[np.ix_(hot,hot)].sum()]
    data=dict(n=n,name=pair.__name__,defect=int(loss)//s**2,values=[str(R(int(j),den))for j in rec],signed=str(R(int(sg@p@sg),256*den)))
    print(data)
    return data
cold=[i for i in V if q[i]==0]
write('direct',[test(quaternion)]+[test(octets,n)for n in range(9)])
