"""Report 62. Certificate reader in the rescaled variables of THIRTEEN, using rational LDL."""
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
    for key,Yi in zip([0,15,20,84,265,300],[B0,Y,B20,Z,B265,B300]):
        m=ld(Yi)
        print('level',key,'size',len(Yi),'all pivots positive, least >=',int(m*10**12),'times 10^-12')
if __name__=="__main__":
    test("high",Q(323,2000),1)
    test("low",Q(79,1000),-1)
