"""All arithmetic exact. The level and cap reader below adapts Reports 62 and 122's check.py."""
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
    assert w>0 and j==0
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
    if t!=S:
        assert a==b and f==h and S==a-1 and r==m and x==f
        # Product in one cell of trace K ranges from -2m through 1+2m.
        assert abs(k)<2*m and abs(t-k)<2*n
        e=p+q+k*(t-k)
        C=p*(t-k)+q*k
        A=t**3-2*t*e+C
        B=t*e-C
        D=t*t-e
        E=e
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
    assert U+V*Q(7,172)<-Q(77,10000)
    print("zero price at 1e-12 floor",(-U*10**12)//V)
    for key,Yi in zip([15,20,84,265,300],[Y,B20,Z,B265,B300]):
        m=ld(Yi)
        print('level',key,'size',len(Yi),'all pivots positive, least >=',int(m*10**12),'times 10^-12')
test("dual",Q(47,1000),-1)
d=json.load(open('dual.json'));T=read(d['types']);G=d['cuts']
assert len(G)==7
acc={};mom={}
for j,(i,k,w,*_) in enumerate(G):
    group=G[j]
    if j==5:
        a,f=T[i]
        assert i==k==1 and list(map(Q,group[3:]))==[a-1,(a-1+2*f)/4,f,Q('1.642983'),0,Q('.9')]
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
# Full cubic sphere surrogate and mixed angle independent of residuals
pi=[Q(2,3),Q(1,3)]
C={}
def moment(i,j,k):
 return sum(w*z**k for w,z in mom[i,j])/(pi[i]*pi[j])
c0,c1,k0=(moment(i,j,1) for i,j in [(0,0),(1,1),(0,1)])
assert c1==Q('2.6464915') and k0==Q('-.8363451') and c0*c1>k0*k0
a0,a1=[u[0] for u in T]
assert [(9*w,z) for w,z in mom[1,1]]==[(Q(8,9),c1),(Q(1,18),2*c1-a1),(Q(1,18),a1)]
assert mom[0,1]==[(Q(2,9),k0)]
def rho(n):
 return sum((z-c0)**n*w for w,z in mom[0,0])/(pi[0]**2*(a0-c0)**n)
v,h=rho(2),rho(3)
assert Q(1,4)<v<Q(26,100) and 0<h<Q(3,64)
print('type 0 centred, normalized moments',v,h)
print('type 1 exact signed-basis law in dimension 9')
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
    if i==j:assert x/(pi[i]**2)>Q(4,1000)
print('signed entries, 16 exact harmonic matrices and all later degrees pass')
# Mixed quartic charge. Last d=10 denotes rank >=10.
l,y,theta=Q(23,50),Q(3,5),Q(1,320)
witness=moment(0,0,4)/a0**4-l*moment(0,0,2)/a0**2+y/9
with open('rank.csv','w') as fp:
 w=csv.writer(fp,lineterminator='\n')
 w.writerow(['d','base','floor','witness'])
 for d in range(1,11):
    t=Q(1,16-d)
    assert 2*y*t<=64*theta
    D=Q(6,d+4)
    if d<10:
        assert D>l
        base=(D-l)/d-Q(3,(d+4)*(d+2))+y*t
        slope=y*t*t/theta-D*(2+theta)-2*(D-l)/d
        cost=base+min(0,slope*theta*(15-d))
    else:
        base=cost=-l*l/4+y*t
    assert cost>=Q(11,240) and (d==6)==(cost==Q(11,240))
    w.writerow([d,base,cost,witness])
assert Q(11,240)-witness>Q(9,1000)
print("quartic test lower floor 11/240, dual gap times 10^9 floor", (Q(11,240)-witness)*10**9//1)
# Robust graph on labels, raw trace distances. All thresholds below are rational.
from itertools import combinations_with_replacement,product
A,D=a0,a1
X,B=sorted(z for _,z in mom[0,0] if z!=A)
C,Y=c1,k0
assert [int(t*10**7)%13 for t in [A,X,B,D,C,Y]]==[7,12,12,1,9,8]
assert all((-5*k*k+3*k-4)%13 for k in range(13))
bad=mom[0,0][-1][0]+sum(p for p,z in mom[1,1] if z!=C)
assert bad<Q(1,136)*2 and bad<Q(1,15)/4
print('bad mass',bad,'forbidden expected bad count in 17 slots',136*bad)
L,H=Q(443179,10**9),Q(443180,10**9)
assert (2*(B-H))**2>2*A*(A+X+H) and A+4*(X+H)<0
def bound(m,t):
    n=16-sum(m)
    den=D-C+C*n+t
    Y0=Y/den
    R=sum(Q(i)/(A-B+(B-X)*i+t) for i in m)
    M=-X+Y*Y0*n
    return 1-M*R,R,M,Y0
def signs(m,t):
    n=16-sum(m)
    groups=[(r,A-B,B-X)for r in m]+([(n,D-C,C)] if n else [])
    p,R,M,Y0=bound(m,t)
    assert p>0
    for s in product(*(range(-r,r+1,2) for r,u,q in groups)):
        direct=sum((r-q*g*g/(u+q*r+t))/(u+t) for g,(r,u,q) in zip(s,groups))
        a=sum(g/(A-B+(B-X)*i+t) for i,g in zip(m,s))
        z=s[-1]*Y0 if n else 0
        gain=(M*a*a-2*a*z+R*z*z)/p
        yield t*(direct+gain),s
count=0;near=0
for j in range(5):
 for m in combinations_with_replacement(range(1,17),j):
    if sum(m)>16:continue
    count+=1
    if bound(m,15*H)[0]<0 or bound(m,-15*H)[0]>0: continue
    near+=1
    assert max(signs(m,L))[0]<1
    badsign=[s for score,s in signs(m,H) if score>=1]
    if m==(1,1,10):assert badsign==[(-1,-1,-10,-4),(1,1,10,4)]
    else:assert not badsign
assert near==3
print('sharp graph radius in',L,H,'multiplicities',count,'near',near)
