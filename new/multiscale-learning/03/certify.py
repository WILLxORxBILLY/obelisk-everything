"""Real-ball proof for the declared real calibration. No engine or trajectory inputs."""
import itertools, json, math
from pathlib import Path
from flint import arb as R, acb as C, arb_mat, acb_mat, ctx
ctx.prec=160
data=json.loads(Path('matrices.json').read_text())
U=arb_mat(data['U'])
H=arb_mat(data['H'])
N=18
I=arb_mat([[int(i==j) for j in range(N)] for i in range(N)])
Ac=acb_mat(I)*(-6)-acb_mat(H)*C(0,1)
V=acb_mat(U.transpose())
B=[arb_mat([[U[j,i]] for j in range(N)]) for i in range(6)]
S=[acb_mat(a*b.transpose()+b*a.transpose()) for a,b in zip(B[::2],B[1::2])]
def mag(m):return sum(abs(a)**2 for a in m.entries()).sqrt()
def sup(x):return x.upper()
def hull(a,b):return a.union(b)
def center(m):return acb_mat([[a.mid()] for a in m.entries()])
def nb(m):return sum(abs(a).upper()**2 for a in m.entries()).upper().sqrt().upper()
def signs(x,y):return [x*y,x,y]
def bound0():
    assert H==H.transpose()
    G=U.transpose()*U
    assert all(sum(abs(G[i,j]) for j in range(6))<R('1.8') for i in range(6))
    assert all(mag(b)<R('1.000001') for b in B)
    # Positivity by unpivoted LDL, proven for both signs.
    for s in [1,-1]:
        M=I*619+H*s
        for i in range(N):
            assert M[i,i]>0
            for j in range(i+1,N):
                for k in range(i+1,N):
                    M[j,k]-=M[j,i]*M[i,k]/M[i,i]
    h=R(1)/500
    w=(-6*h).exp()
    assert 1/(1+w*w+2*w*(619*h).cos()).sqrt()<R('.618')
    assert R('.618')/(1-R('.618')*h*R('1.8'))<R('.621')
    assert (-R('4.2')*h).exp()<R('.99164')

def ramps():
    E=(Ac/500).exp()
    J=(acb_mat(I)+E).inv()
    out=[]
    for x,y in itertools.product([1,-1],repeat=2):
        f=sum(((B[i]+B[i+1]*a)*(R('1.4') if a==1 else R('9.6'))
               for i,a in [(2,x),(4,y)]),arb_mat(N,1))
        assert mag(f)<R('8.77')
        p=J*acb_mat(f)*2
        assert mag(p)<R('10.77')
        r=acb_mat(N,1)
        up=down=R(0)
        for i in range(12):
            r=acb_mat(f)*R(sum(math.comb(12,j) for j in range(i+1)))/2048-E*r
            up+=mag(r)
            down+=mag(p-r)
            for u in (r,p-r,p):
                assert mag(u)<11
                for d in (u,E*u):
                    a=(V*d).entries()
                    assert all(abs(t)<R('2.58') for t in a)
                    assert all(abs(t)<R('.005') for t in a[:2])
                    assert all((a[j].conjugate()*a[j+1]).real*s>R('-.001') for j,s in [(2,x),(4,y)])
        for d in (p,E*p):
            a=(V*d).entries()
            for j,s in [(2,x),(4,y)]:
                assert (a[j].conjugate()*a[j+1]).real*s>R('5.87')
        assert up<71 and down<60 and mag(p-r)<R('.014')
        out.append([x,y,float(mag(f)),float(mag(p)),float(up),float(down)])
    return out

# Stage enclosure. Evaluate the state dependence at the endpoints by monotonicity.
def stage(z,q,h):
    t=[x.tanh() for x in z]
    u=[]
    for i,x in enumerate(z):
        d=2*t[i-1]*t[i-2]+q[i]
        assert abs(x)<R('2.01') and h*(R('11.2')+R('.77')*abs(d))<1,(x,d,h)
        def e(w,D):return w+h*(w-w**3+D/w.cosh()**2)
        u.append(hull(e(x.lower(),d.lower()),e(x.upper(),d.upper())))
    return u
def avg(a,b):return [(x+y)/2 for x,y in zip(a,b)]
def heun(z,q,t):return avg(z,stage(stage(z,q,t),q,t))
def quiet(z,r,n):
    t=R('.04')
    for _ in range(n):
        q=[R(0,(r*R('1.000001'))**2)]*3
        z=heun(z,q,t)
        r=(r*(-R('4.2')*t).exp()).upper()
    return z,r

latch=R('1.17114618371457')
def close(z,r,sg):
    assert r<R('1e-8'),r
    assert all(abs(a*s-latch)<R('1e-7') for a,s in zip(z,sg)),z
    return [float(r),max(float(abs(a*s-latch).upper()) for a,s in zip(z,sg))]

def write():
    h=R(1)/500
    e=R('.35')
    path=[]
    # Error relative to instantaneous alternating fixed point. First plateau
    # step costs a further nominal propagation after the ramp.
    eps=R('.0036')
    D=R('.621')*eps*R('10.77')
    assert D<R('.025')
    assert R('.014')+R('1e-8')+eps*(71+11)+D<e
    drift=R('.621')*eps*R('10.8')*h*18
    rho=R('.99164')
    assert rho*e+drift<e
    for i in range(2400):
        if i%50==0:path.append([i,float(e)])
        e=(rho*e+drift).upper()
        if i==149:assert e<R('.2')
    assert e<R('.11')
    def lower(a,b):
        P=b.tanh()**2 if b>0 else R(-1)
        def ev(x,d):return (x+h*(x-x**3+d/x.cosh()**2)).lower()
        return ev(a,2*P-R('.1')),ev(b,R(2))
    a=b=R(-2)
    for _ in range(2250):
        u,v=lower(*lower(a,b))
        a,b=((a+u)/2).lower(),((b+v)/2).lower()
    assert a>R('.9') and b>1
    # Signed coactivity during ramp down is >= -2.2 on the driven pairs.
    z=[hull(R('.9'),R(2)),hull(R(1),R(2)),hull(R(1),R(2))]
    for _ in range(12):
        z=heun(z,[R(0,'.18')]+[hull(R('-2.2'),R(10))]*2,h)
    assert all(t>R('.8') for t in z)
    assert e+D+eps*(11+60)+R('.014')<R('.42')
    z,r=quiet([hull(R('.8'),R(2))]*3,R('.42'),150)
    return dict(tracking=path,lower=[float(a),float(b)],return_bounds=close(z,r,[1]*3))

def qball(m,r):
    a=(V*m).entries()
    b=r*R('1.000001')
    return [(u.conjugate()*v).real+R(0,(abs(u)+abs(v)+b)*b) for u,v in zip(a[::2],a[1::2])]
def prop(z,m,r,h):
    u=stage(z,qball(m,r),h)
    g=[x.tanh() for x in avg(z,u)]
    A=Ac
    for t,s in zip(g,S): A=A+s*t.mid()
    w=(A*h).exp()*m
    n=center(w)
    rad=max(t.rad() for t in g)
    r=(nb(w-n)+(-R('4.2')*h).exp()*(r+h*R('1.8')*rad*nb(m))).upper()
    return avg(z,stage(u,qball(n,r),h)),n,r

def read(x,y,amp='4.5'):
    sg=signs(x,y)
    z=[latch*s+R(0,'1e-7') for s in sg]
    v=acb_mat((B[0]+B[1])*R(amp))
    m=center(v)
    r=(R('1e-8')+nb(v-m)).upper()
    for _ in range(11):z,m,r=prop(z,m,r,R('.01'))
    b=acb_mat(B[1]/mag(B[1]))
    w=(b.transpose()*m)[0,0]
    level=w.real+R('3.035')+R(0,r)
    target=z[0]
    # A collinear reference pulse immediately before the full tap vanishes
    # under I-bb*. It never participates in a memory step.
    post=m-b*w
    m=center(post)
    r=(r+nb(post-m)).upper()
    for _ in range(15):z,m,r=prop(z,m,r,R('.04'))
    z,r=quiet(z,nb(m)+r,135)
    if amp=='4.5':
        assert level*(-x*y)>R('.28'),level
        assert target>R('.1'),target
        ret=close(z,r,sg)
    else:
        assert x*y==-1 and z[0]>1 and target>1,(z,target)
        ret=[float(r),float(z[0])]
    return dict(x=x,y=y,tap=[float(level.lower()),float(level.upper())],
                receiver=[float(target.lower()),float(target.upper())],final=ret)
if __name__=='__main__':
    bound0()
    print(json.dumps(dict(ramps=ramps(),write=write(),read=[read(x,y) for x,y in itertools.product([1,-1],repeat=2)],
                          overload=read(-1,1,'6')),indent=2))
