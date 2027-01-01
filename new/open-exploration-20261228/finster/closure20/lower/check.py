"""All arithmetic exact. The level and cap reader below adapts Report 62's check.py."""
import csv,sys
from pathlib import Path
sys.path.insert(0,str(Path('../../bridge/wall').resolve()))
from tree import controls,verify
from fractions import Fraction as Q
from math import isqrt
import json
from pathlib import Path
if not __debug__: raise SystemExit("assertions disabled")
def lower(y):
    return Q(isqrt((y.numerator*10**48)//y.denominator),10**24)
def dot(u,Z,v):return sum(p*q*z for p,r in zip(u,Z) for q,z in zip(v,r))
def block(Y,m,i,j):
    return [r[m*j:m*(j+1)] for r in Y[m*i:m*(i+1)]]
def matrix(n):return [[Q(0) for _ in range(n)] for _ in range(n)]
def read(D):return [[Q(x) for x in r] for r in D]
def ld(A):
    A=[r[:] for r in A]
    assert list(map(list,zip(*A)))==A
    p=[]
    for k in range(len(A)):
        z=A[k][k]
        p.append(z)
        assert z>0, (k,float(z))
        for i in range(k+1,len(A)):
            for j in range(k+1,len(A)):
                A[i][j]-=A[i][k]*A[k][j]/z
    return min(p)
def caps(a,x):
    m=(a-1)/4+x/2
    n=(a-1)/4-x/2
    assert m>n>0
    return m,n
def rows(pair,entry):
    (a,f),(b,h)=pair
    (m,n),(M,N)=map(lambda p:caps(*p),pair)
    w,S,r,x,t,j,k=map(Q,entry)
    assert S>0 and S*S<=(1+a)*(1+b) and -S<=t<=S and (t-1)**2<=a*b
    p=r*r
    assert r>0 and p<=m*M
    q=m*M*n*N/p
    assert p>=q>=0 and S/2+x>=2*r and S/2-x>=0 and (S/2-x)**2>=4*q
    assert j in (0,1) and k in (-1,1) and w>0
    u=m*M*(1+lower((1+4*n)*(1+4*N)))/2+n*N*(1+lower((1+4*m)*(1+4*M)))/2
    v=u-m*M-n*N
    e2=p+q+S*S/4-x*x
    e3=(p+q)*S/2-x*(p-q)
    assert e3<=min(u+p*(S-t),v+p*(S+t))
    b2=S*S-t*t
    H=j*k*(p-q)*b2/(2*S)
    A=t/S*(S**3-2*S*e2+e3)-(1-j)*b2*t+H
    B=t/S*(S*e2-e3)-j*b2*t/2-H
    C=t/S*e3+H
    D=S*S-e2-b2*(1-j/2)
    E=e2-j*b2/2
    return [w*z for z in (A,B,C,D,E,t-1,1, Q(3,4)*S*S-2*e2-Q(1,5),S*S-Q(9,5))]
def test(file,bound,direction):
    data=json.loads(Path(file+'.json').read_text())
    types=read(data['types'])
    n=len(types)
    U,V=Q(0),Q(0)
    C=[[[Q(0)]*9 for _ in range(n)] for i in range(n)]
    for i,j,*r in data['cuts']:
        assert 0<=i<=j<n
        zz=rows((types[i],types[j]),r)
        C[i][j]=C[j][i]=[a+b for a,b in zip(C[i][j],zz)]
        U+=(1+(j!=i))*zz[-2]
        V+=(1+(j!=i))*zz[-1]
    assert U+V*bound<0 and V*direction<0
    print(file,len(data["cuts"]),"slices",n,"types. Upper residual <=", (U+V*bound)*10**12//1+1, "times 10^-12 at",bound,"slope",V)
    Y=read(data["Y15"])
    Z=read(data["Y84"])
    assert len(Y)==3*n and len(Z)==2*n
    B0,B20,B300,B265=[matrix(n) for _ in range(4)]
    for i,(a,f) in enumerate(types):
        for j,(b,h) in enumerate(types):
            A,B,c,D,E,F,G,*_=C[i][j]
            B0[i][j]=G
            Y[3*i][3*j]=F
            Y[3*i+2][3*j+2]=c-G*(1-a)*(1-b)/16
            assert abs(Y[3*i+1][3*j+1])<=f*h*G
            Yij=block(Y,3,i,j)
            Z[2*i][2*j]=D-G*(a+5)*(b+5)/40-dot([3,1,0],Yij,[3,1,0])/6
            Zij=block(Z,2,i,j)
            B20[i][j]=E-G*(3-a)*(3-b)/24-dot([1,-1,0],Yij,[1,-1,0])/2
            H=lambda z:[z+5,4,1]
            T=lambda z:[[(z+5)/2,0,0],[6,2,0],[(z+5)/2,4,1]]
            J=read([['107/336','-3/32','1/168'],['-3/32','7/64','-1/16'],['1/168','-1/16','11/84']])
            P=dot(H(a),Yij,H(b))/21
            L=sum(J[u][v]*dot(x,Yij,y) for u,x in enumerate(T(a)) for v,y in enumerate(T(b)))
            B300[i][j]=A-G*(3*a+5)*(3*b+5)/80-P-dot([2,1],Zij,[2,1])/2
            B265[i][j]=B-G*(5-a)*(5-b)/80-L+P-dot([1,-1],Zij,[1,-1])/2-Q(3,2)*B20[i][j]
    pi=[Q(2,3),Q(1,3)]
    assert B0==[[x*y for y in pi] for x in pi]
    assert U+V*Q(7,172)<-Q(238,10000)
    print("zero price at 1e-12 floor",(-U*10**12)//V)
    for key,Yi in zip([15,20,84,265,300],[Y,B20,Z,B265,B300]):
        m=ld(Yi)
        print('level',key,'size',len(Yi),'all pivots positive, least >=',int(m*10**12),'times 10^-12')
test("dual",Q(64,1000),-1)
d=json.load(open('dual.json'));T=read(d['types']);G=d['cuts']
assert len(G)==7
acc={};mom={}
for j,(i,k,w,*_) in enumerate(G):
    group=G[j]
    if j==5:
        a,f=T[i]
        assert i==k==1 and list(map(Q,group[3:]))==[a-1,(a-1+2*f)/4,f,1-a,0,1]
        L=H=Q(1)
    else:
        calls=controls[[0,1,2,4,5,0,2][j]]
        vals=[verify(group,c,d)for c in calls or [None]]
        L,H=vals[0].hi,vals[-1].lo
    lo,hi=acc.get((i,k),(0,0));acc[i,k]=lo+Q(w)*L,hi+Q(w)*H
    mom.setdefault((i,k),[]).append((Q(w),Q(group[6])-1))
for (i,k),(lo,hi) in acc.items():
    fg=T[i][1]*T[k][1]
    y=Q(d['Y15'][3*i+1][3*k+1])
    assert lo*fg<y<hi*fg
    print('signed bracket',i,k,'slack times 1e10 floor',min(y-lo*fg,hi*fg-y)*10**10//1)
# Conditional moments and exact minimum dimension
pi=[Q(2,3),Q(1,3)]
C={}
for (i,k),rows0 in mom.items():
    p=pi[i]*pi[k]
    c,t,w=[sum(l*z**j for l,z in rows0)/p for j in [1,2,3]]
    C[i,k]=c
    if i==k:
        a=T[i][0];D=(a-c)**2/(t-c*c)
        r=[4,9][i]
        assert r-1<D<r
        print('dimension',i,r)
        if i==1:
            assert c>=a/4
            g=c**3+3*c*(a-c)**2/14
            assert g-w>1
            print('cubic shortfall times 1e9 floor',(g-w)*10**9//1)
    else:assert t==c*c
assert C[0,0]*C[1,1]>C[0,1]**2
# Sphere, polynomials with argument z/sqrt(D) scaled by sqrt(D)^n.
def kernel(z,D,n):
    p,q=Q(1),z
    for j in range(1,n+1):
        p,q=q,((2*j+13)*z*q-j*D*p)/(j+13)
    return p
def value(i,j,n):
    return sum(f*kernel(z,T[i][0]*T[j][0],n) for f,z in mom[i,j])/(pi[i]*pi[j])
with open('angles.csv','w') as fp:
    w=csv.writer(fp,lineterminator='\n');w.writerow(['degree','aa','bb','ab_squared','determinant'])
    for n in range(16):
        x=value(0,0,n)/T[0][0]**n
        y=value(1,1,n)/T[1][0]**n
        z2=value(0,1,n)**2/(T[0][0]*T[1][0])**n
        assert x>0 and y>0 and (n==0 and x*y==z2 or n and x*y>z2)
        w.writerow([n,x,y,z2,x*y-z2])
# Uniform tail
from math import comb
e=1;F=Q(0);u=Q(61,100)**2
for j in range(9):
    F+=comb(8,j)*u**(8-j)*(1-u)**j*e
    e*=Q(2*j+1,14+2*j)
assert F<Q(2,1000)
for (i,j),rows0 in mom.items():
    x=0
    for w,z in rows0:
        d=T[i][0]*T[j][0]
        if z*z==d:
            assert i==j
            x+=w*(1 if z>0 else -1)
        else: assert z*z<=u*d
    if i==j:assert x/(pi[i]**2)>Q(6,1000)
print('signed entries, 16 exact harmonic matrices and all later degrees pass')
for i,m in [(0,4),(1,9)]:
 c=C[i,i]
 u=C[0,1]**2/C[1,1] if not i else c
 h=c-u
 a=T[i][0]
 v=sum(w*(z-c)**2 for w,z in mom[i,i])/pi[i]**2
 assert h>=0 and h*m*m<a-u and Q(1,m)<(v+h*h)/(a-u)**2<1
 print('rank',m,'mean offset',h*10**9//1,'times 1e-9')
i=1;c=C[i,i];a=T[i][0]
tangent=lambda z:z**3-g-(3*c*c+Q(3,14)*(a-c)*(a-3*c))*(z-c)
gap=-sum(p*tangent(z) for p,z in mom[i,i])
bound=1+pi[i]*tangent(a)/gap
print("finite exchange cutoff floor",bound//1)
