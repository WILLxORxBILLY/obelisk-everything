"""Independent characteristic polynomial, direct rotation and harmonic integral controls.
Adapted from Report 62b. Old tree_replay.py also validates its own unmodified table on import.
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
    T,table=spectral(data)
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
    assert V>0 and U+R(7,172)*V<-R(238,10000)
    assert (-U*10**12)//V==64037727916
    print('direct block inversion, price root, and strict higher levels verified')

data=json.load(open('dual.json'));dual(data,'dual')
assert len(data['cuts'])==7
bins={};obs={}
a,f=map(R,data['types'][1])
for row,src in zip(data['cuts'],[0,1,2,4,5,None,2],strict=True):
    i,j=row[:2];p=R(row[2])
    if src is None:
        S,r,x,t,_,_=map(R,row[3:])
        assert i==j==1 and t==-S
        m,n=(a-1+2*f)/4,(a-1-2*f)/4
        y=s.Symbol('y')
        assert s.expand((y*y-y*(S/2+x)+r*r)*(y*y-y*(S/2-x)+m*m*n*n/(r*r))-(y-m)**2*(y-n)**2)==0
        L=H=R(1)
    else:
        z=[tc(row,c,data['types']) for c in controls[src] or [None]]
        L,H=z[0][1],z[-1][0]
    l,h=bins.get((i,j),(0,0));bins[i,j]=l+p*L,h+p*H
    obs.setdefault((i,j),[]).append((p,R(row[6])-1))
for (i,j),(l,h) in bins.items():
    g=R(data['types'][i][1])*R(data['types'][j][1])
    assert l*g<R(data['Y15'][3*i+1][3*j+1])<h*g
print('seven direct rotation boxes, two diagonals, one opposition and exact R interpolation verified')
a=[R(v[0])for v in data['types']]
w=[R(2,3),R(1,3)]
def A(i,j):
    return sum(p*z for p,z in obs[i,j])/w[i]/w[j]
assert A(0,1)**2<A(0,0)*A(1,1)
assert len(obs[0,1])==1
for i in range(2):
    u=A(i,i)
    V=sum(p*(z-u)**2 for p,z in obs[i,i])/w[i]**2
    m=[4,9][i]
    assert (m-1)*V<(a[i]-u)**2<m*V
    if i:
        gap=u**3+R(3,14)*u*(a[i]-u)**2-sum(p*z**3 for p,z in obs[i,i])/w[i]**2
        assert gap*10**9//1==1014149424
print('mixed dimension and cubic gap verified')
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
for i,m in [(0,4),(1,9)]:
 c=A(i,i);u=A(0,1)**2/A(1,1) if i==0 else c
 h=c-u
 t=sum(p*z*z for p,z in obs[i,i])/w[i]**2
 goal=(t-u*u-2*u*h)/(a[i]-u)**2
 p=(1+s.sqrt((m-1)*(m*goal-1)))/m
 assert 0<p<1 and s.simplify(p*p+(1-p)**2/(m-1)-goal)==0
 assert p*p*(a[i]-u)>h>=0
print('14-dimensional surrogate masses checked')
x=s.symbols('x')
F=x**3+R(3,14)*x*(a[1]-x)**2
limit=1+(a[1]**3-F.subs(x,u)-s.diff(F,x).subs(x,u)*(a[1]-u))/(w[1]*gap)
assert 120<limit<121
print('empirical extension upper limit strictly between 120 and 121')
