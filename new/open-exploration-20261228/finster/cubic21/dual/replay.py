"""Independent characteristic polynomial, direct rotation and harmonic integral controls.
Adapted from Reports 62b and 122. Old tree_replay.py also validates its own unmodified table on import.
"""
import sys,os,csv,contextlib,io
from pathlib import Path
if not __debug__:raise SystemExit(2)
cwd=Path.cwd()
old=Path('../../bridge/wall').resolve()
sys.path.insert(0,str(old))
try:
    os.chdir(old)
    with contextlib.redirect_stdout(io.StringIO()):
        from tree_replay import tc,controls,spectral,blocks,lin,R,M,s,json
finally:os.chdir(cwd)
def dual(data,file):
    rows=data['cuts']
    T,table=spectral(dict(types=data['types'],cuts=rows[:5]+rows[6:]))
    i,j,weight,S,r,x,t,mode,l=map(R,rows[5])
    assert i==j==mode+1==1 and weight>0
    # Direct two-by-two products. The squared cosine is (trace+2m)/(1+4m).
    a,f=T[1]
    m,n=(a-1+2*f)/4,(a-1-2*f)/4
    assert (S,r,x)==(2*(m+n),m,m-n)
    products=[]
    mod2=0
    for u,v in [(m,l),(n,t-l)]:
        q=(v+2*u)/(1+4*u)
        assert 0<q<1
        c,sn=s.sqrt(q),s.sqrt(1-q)
        X=s.diag((1+s.sqrt(1+4*u))/2,(1-s.sqrt(1+4*u))/2)
        U=M([[c,-sn],[sn,c]])
        Y=U*X*U.T
        assert s.simplify((X-s.eye(2)/2)**2-(Y-s.eye(2)/2)**2)==s.zeros(2)
        Z=X*Y
        assert s.simplify(Z.trace())==v and s.simplify(Z.det())==u**2
        assert v*v<4*u*u
        products.append(Z)
        mod2+=2*u*u
    Z=s.diag(*products)
    P=[s.simplify((Z**k).trace()) for k in [1,2,3]]
    u,v,h=P
    assert u==t
    vals=[(u**3+3*u*v+2*h)/6,(u**3-h)/3,(u**3-3*u*v+2*h)/6,
        (u*u+v)/2,(u*u-v)/2,u-1,1,mod2-S*S/4-R(1,5),S*S-R(9,5)]
    for z,e in zip(table,vals,strict=True):z[1,1]+=weight*e
    N=len(T)
    raw=lambda key:M([[R(x) for x in row] for row in data[key]])
    Y=raw("Y15"); Z=raw("Y84")
    G=table[6]
    H,V,W=s.zeros(N),s.zeros(N),s.zeros(N)
    gram=M([[428,-126,8],[-126,147,-84],[8,-84,176]])/1344
    for i,(a,f) in enumerate(T):
        for j,(b,g) in enumerate(T):
            p,x=blocks(a);q,y=blocks(b)
            residual=M([A[i,j] for A in table[:7]])-M([G[i,j]*u*v/d for u,v,d in zip(p,q,[20,20,4,10,6,1,1])])
            assert residual[6]==0
            # Switch back from the e3-adjoint coordinate to E3.
            ii=slice(3*i,3*i+3);jj=slice(3*j,3*j+3)
            assert abs(Y[3*i+1,3*j+1])<=f*g*G[i,j]
            Y[3*i,3*j]=residual[5]
            Y[3*i+2,3*j+2]=residual[2]
            def C(z):return M([[1,0,0],[0,1,0],z[1]])
            U=C(x).inv()*Y[ii,jj]*C(y).inv().T
            mat=M(x)*U*M(y).T
            J=sum(a*b for a,b in zip(mat[2:,2:],gram))
            residual-=M([mat[0,0]/21,J-mat[0,0]/21,mat[1,1],
                         lin([3,1,0],U,[3,1,0])/6,lin([1,-1,0],U,[1,-1,0])/2,U[0,0],0])
            Z[2*i,2*j]=residual[3]
            R84=Z[2*i:2*i+2,2*j:2*j+2]
            residual-=M([lin([2,1],R84,[2,1])/2,lin([1,-1],R84,[1,-1])/2,0,R84[0,0],0,0,0])
            W[i,j]=residual[4]
            residual-=M([0,3*W[i,j]/2,0,0,W[i,j],0,0])
            H[i,j],V[i,j]=residual[:2]
            assert list(residual[2:])==[0]*5
    pi=M([2,1])/3
    assert G==pi*pi.T
    for X in [Y,Z,W,H,V]:
        assert X==X.T
        # Alternating characteristic coefficients certify positive spectrum.
        for j,c in enumerate(X.charpoly().all_coeffs()):assert (-1)**j*c>0
    U=sum(table[7]);V=sum(table[8])
    assert V>0 and U+R(7,172)*V<-R(77,10000)
    assert (-U*10**12)//V==47819534643
    print('direct block inversion, price root, and strict higher levels verified')

data=json.load(open('dual.json'));dual(data,'dual')
assert len(data['cuts'])==7
bins={};obs={}
a,f=map(R,data['types'][1])
for row,src in zip(data['cuts'],[0,1,2,4,5,None,2],strict=True):
    i,j=row[:2];p=R(row[2])
    if src is None:
        L=H=R(1)
    else:
        z=[tc(row,c,data['types']) for c in controls[src] or [None]]
        L,H=z[0][1],z[-1][0]
    l,h=bins.get((i,j),(0,0));bins[i,j]=l+p*L,h+p*H
    obs.setdefault((i,j),[]).append((p,R(row[6])-1))
for (i,j),(l,h) in bins.items():
    g=R(data['types'][i][1])*R(data['types'][j][1])
    assert l*g<R(data['Y15'][3*i+1][3*j+1])<h*g
print('seven direct rotation boxes, two diagonals, one double rotation and exact R interpolation verified')
a=[R(v[0])for v in data['types']]
w=[R(2,3),R(1,3)]
def A(i,j):
    return sum(p*z for p,z in obs[i,j])/w[i]/w[j]
assert A(0,1)**2<A(0,0)*A(1,1)
assert len(obs[0,1])==1
def poly(k,x):
    L=s.gegenbauer(k,R(13,2),x)
    return L/s.gegenbauer(k,R(13,2),1)
def Y(i,j,k):
    d=s.sqrt(a[i]*a[j])
    return sum(p*poly(k,z/d)for p,z in obs[i,j])/w[i]/w[j]
rows=list(csv.reader(open('angles.csv')))[1:]
assert len(rows)==16
for k,row in enumerate(rows):
    x,y,h=Y(0,0,k),Y(1,1,k),Y(0,1,k)**2
    assert list(map(R,row))==[k,x,y,h,x*y-h]
    if k:assert x>0 and x*y>h
def bound(l):
    return sum(s.binomial(8,j)*l**(8-j)*(1-l)**j*s.rf(R(1,2),j)/s.rf(7,j) for j in range(9))
res=[]
for (i,j),r in obs.items():
    d=a[i]*a[j]
    v=sum(p*((1 if z>0 else -1)if z*z==d else -bound(z*z/d))for p,z in r)/w[i]/w[j]
    if i==j:assert v>R(2,1000)
    else:assert -v<R(2,1000)
print('Gegenbauer evaluation, weighted absolute-value tail verified')

u=A(0,0)
def mom(k):
    return sum(p*((z-u)/(a[0]-u))**k for p,z in obs[0,0])/w[0]**2
# Mix tetra-dimensional signed orthogonal axes with the five vertices of a regular simplex.
r=s.sqrt(mom(3)/(R(1,5)-R(4,5)/4**3))
assert 0<r<R(1,2)
mass=(mom(2)-R(1,4))/(1-r)**2+R(1,4)
b=(1+s.sqrt(3*(4*mass-1)))/4
assert R(1,4)<b<1
assert s.simplify(b**2+(1-b)**2/3-mass)==0
assert s.simplify((1-r)**2*(mass-R(1,4))+R(1,4)-mom(2))==0
assert s.simplify(r*r*R(3,16)-mom(3))==0
u=A(1,1)
assert sorted((p/w[1]**2,z)for p,z in obs[1,1])==[(R(1,18),2*u-a[1]),(R(1,18),a[1]),(R(8,9),u)]
print('mixed means, residual simplex and signed axes reconstruction verified')
# Independent endpoint checks of the affine loss functions
def mean(i,j,h):
    return sum(p*h(z) for p,z in obs[i,j])/w[i]/w[j]
cost=mean(0,0,lambda x:(x/a[0])**4-R(23,50)*(x/a[0])**2)+R(3,5)*mean(1,1,lambda x:((x-u)/(a[1]-u))**2)+64*mean(0,1,lambda x:(x-A(0,1))**2)/(a[0]*(a[1]-u))
assert (R(11,240)-cost)*10**9//1==9927709
assert R(3,48)-R(23,300)+R(3,50)==R(11,240)
with open('rank.csv') as file:
    rows=list(csv.reader(file))[1:]
    assert len(rows)==10
    for d,row in enumerate(rows,1):
        t=R(1,16-d)
        assert R(6,5)*t<=R(64,320)
        def charge(v):
            dual=R(3,5)*t*(1+320*t*v)
            if d==10:return dual-R(23,100)**2
            h=R(6,d+4)
            return dual+(h-R(23,50))*(1-2*v)/d-h*R(641,320)*v-R(3,(d+4)*(d+2))
        low=min(charge(0),charge(R(15-d,320)))
        assert list(map(R,row))==[d,charge(0),low,cost]
        assert low>=R(11,240) and (d==6)==(low==R(11,240))
print('ten rank branches and strict quartic separation verified')
# Independent proof with quotient diagonal blocks and exact sign energies.
from itertools import product
lo,hi=R(443179,10**9),R(44318,10**8)
A,D=a
X,B=[v[1] for v in obs[0,0][:2]]
C=A1=u
Y=obs[0,1][0][1]
assert 2*(B-hi)**2>A*(A+X+hi) and A+4*(X+hi)<0
assert 136*sum(p for i in [0,1] for p,x in obs[i,i] if x==a[i] or (i==1 and x!=C))<2
assert all(int(10**7*v)==10**7*v for v in [A,X,B,C,D,Y])
assert int(10**7*(X-B))%13==0
for d in range(17):
 T=M([[A-B+d*B,Y*(16-d)],[Y*d,D-C+(16-d)*C]])*10**7
 assert int(T.det())%13!=0
def psd(A):return all(A[:k,:k].det()>0 for k in range(1,A.rows+1))
def groups(n,k,m):
    yield m
    if len(m)<4:
        for r in range(k,n+1):yield from groups(n-r,r,m+[r])
N=S=0
for m in groups(16,1,[]):
    N+=1
    b=16-sum(m)
    g=m+([b]if b else [])
    v=[A-B]*len(m)+([D-C]if b else [])
    T=M(len(g),len(g),lambda i,j: (C if i>=len(m) else B) if i==j else (Y if max(i,j)>=len(m) else X))
    assert min(v)>15*hi
    def quotient(x):return T+s.diag(*[(q+x)/r for r,q in zip(g,v)])
    if psd(quotient(-15*hi)) or quotient(15*hi).det()<0:continue
    S+=1
    assert psd(quotient(0))
    for x in [lo,hi]:
        J=quotient(x).inv()
        unsafe=[]
        for signs in product(*(range(-r,r+1,2) for r in g)):
            z=M([R(k,r) for k,r in zip(signs,g)])
            score=(z.T*J*z)[0]+sum((r-R(k*k,r))/(q+x) for r,k,q in zip(g,signs,v))
            if x*score>=1:unsafe.append(signs)
        assert unsafe==([(-1,-1,-10,-4),(1,1,10,4)] if x==hi and m==[1,1,10] else [])
assert (N,S)==(359,3)
print('modular test, exact reduced Gram determinants and all three exceptional sign tests checked')
