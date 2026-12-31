"""Independent high precision illustration. The exact decisions are in path.py."""
import json,sys
from pathlib import Path
import mpmath as m
m.mp.dps=90
raw=json.loads(Path('certificates/coords.json').read_text())
def number(t):
    a,_,b=t.partition('/')
    return m.mpf(a)/m.mpf(b or 1)
def at(key,v):return m.polyval([number(t) for t in raw[key][::-1]],v)
def root(A):
    d,V=m.eigsy(A)
    assert min(d)>-m.mpf('1e-78')
    return V*m.diag([m.sqrt(max(a,0)) for a in d])*V.T
def assemble():
    b=m.findroot(lambda z:at('G',z),('0.80089909','0.80089910'))
    x=at('x',b);k=at('k',b)
    p=b*b;q=1-p;t=2*p-1;u=1-b;w=q-t-x*x
    y=m.sqrt(w)
    sc=m.sqrt((q-w)/(t+w*(1+u*k/2)**2))
    z=sc*y*(1+u*k/2)
    h=sc*m.sqrt(t)
    S=m.matrix([[x,y],[y,z]])
    g=m.matrix([[m.sqrt(t),h]])
    F=root(m.eye(2)-S*S-g.T*g)
    Z=m.matrix(3,2);Z[:2,:]=F;Z[2:,:]=g
    U=m.eye(7)
    U[:3,:3]=root(m.eye(3)-Z*Z.T);U[:3,3:5]=Z
    U[3:5,:3]=Z.T;U[3:5,3:5]=-S
    H=m.eye(7)
    H[2,2]=H[2,5]=H[5,2]=1/m.sqrt(2);H[5,5]=-H[2,2]
    J=m.eye(7)
    J[2,2]=J[2,6]=J[6,2]=1/m.sqrt(2);J[6,6]=-J[2,2]
    K=H*U*J
    masks=[0,0,34,5,17,66,5, 1,1,133,2,8,2,261]
    edges=[([0,1],[0,1]),([0,1],[3,5]),([3,6],[0,1]),([0,1],[4]),([4],[0,1]),
           ([2],[3,5]),([5],[3,5]),([3,6],[2]),([3,6],[6])]
    tags=['LR','LA','RD','L₀','R₀','A₀','A₁','D₀','D₁']
    err=m.norm(K.T*K-m.eye(7))
    out=[]
    for i,(rr,cc) in enumerate(edges):
        A=m.matrix([[K[a,d] for d in cc] for a in rr])
        eig,V=m.eigsy(A.T*A)
        y0=V[:,len(cc)-1]
        v=A*y0
        err=max(err,abs(m.norm(v)-b))
        x0=v/m.norm(v)
        psi=[m.mpf(0)]*14
        for j,v in zip(rr,x0):psi[j]=v/m.sqrt(2)
        for j,v in zip(cc,y0):psi[7+j]=v/m.sqrt(2)
        for a in rr:
            for d in cc:assert masks[a]^masks[7+d]==1<<i
        # All initial bits, all parity classes, actual quadratic form.
        for b0 in [0,1]:
            for word in range(512):
                phi=[(-1)**((word&v).bit_count()+b0*(j>=7))*psi[j] for j,v in enumerate(masks)]
                actual=2*sum(phi[a]*K[a,d]*phi[7+d] for a in rr for d in cc)
                err=max(err,abs(actual-b*(-1)**(b0+(word>>i&1))))
        out.append(dict(key=tags[i],x=rr,y=cc,psi=list(map(float,psi))))
    assert err<m.mpf('1e-70')
    print('Numerical companion at 90 digits, 9216 signed expectations and isometry residuals below 1e-70')
    return dict(edges=out,masks=masks,read=[[float(K[a,d]) for d in range(7)] for a in range(7)],
            p=float(p),b=float(b),center=[float(f) for f in m.eigsy(U[:2,:2],eigvals_only=True)])
if __name__=='__main__':
    text=json.dumps(assemble(),indent=1,ensure_ascii=False)+'\n'
    p=Path('certificates/witness.json')
    if '--write' in sys.argv:p.write_text(text)
    assert p.read_text()==text
