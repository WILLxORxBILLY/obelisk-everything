"""Rational pair certificate. Positive-level contraction adapted from Report 62."""
from fractions import Fraction as Q
from math import isqrt
import csv
import json
from pathlib import Path
if not __debug__: raise SystemExit("assertions disabled")
def enclosure(t):
    assert t>=0
    h=isqrt((t.numerator*10**60)//t.denominator)
    return Q(h,10**30),Q(h+1,10**30)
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
def shape(b,d):
    m=b*(1+b);n=d*(1+d)
    assert m>n>0
    return 1+2*(m+n),m-n,[1+b,1+d,-b,-d]
def readpair(X,Y,cut):
    i,j,W,a,b,d,s,t=cut
    W,s,t=map(Q,(W,s,t))
    assert W>0 and 0<=s<=1 and 0<=t<=1
    assert a in (1,2,3) and 0<=b<d<4
    parts=[(0,a,b,d,s),(*sorted({1,2,3}-{a}),*sorted(set(range(4))-{b,d}),t)]
    D=[1,-1,1,-1];rho=Q(0);cross=Q(0)
    def J(z):
        from math import prod
        v=[prod(z[:h]+z[h+1:])for h in range(4)]
        return [x-sum(v)/4-Q(e,10) for x,e in zip(v,D)]
    GX=J(X);GY=J(Y)
    T=[];P=[];lo=hi=Q(0)
    for h,k,g,l,r in parts:
        def tr(x,y):
            return ((x[h]*y[g]+x[k]*y[l])*(1-r)+(x[h]*y[l]+x[k]*y[g])*r)
        rho+=tr(D,D)/4;cross+=tr(GX,GY)
        p=X[h]*X[k]*Y[g]*Y[l];u=tr(X,Y)
        assert p!=0
        z=u*u-2*p+2*abs(p) if u*u>=4*p else 4*p
        low,high=enclosure(z)
        lo+=low;hi+=high
        T.append(u);P.append(p)
    U,V=T;p,q=P;e=p+q+U*V;c=p*V+q*U;t=U+V
    g2=sum(u*u-2*p if u*u>=4*p else 2*p for u,p in zip(T,P))
    cols=[t**3-2*t*e+c,t*e-c,c,t*t-e,e,t-1,1]
    def pairerr(k):
        return g2-(Q(1,4)-k)*(hi if k>Q(1,4) else lo)**2-(1+9*k)/5
    return W,cols,rho,i*j*cross,t,c,g2,lo,hi,pairerr(Q(1,6)),pairerr(Q(3311,20000))
def certificate(name):
    data=json.loads(Path(name+'.json').read_text())
    primal=json.loads(Path("primal.json").read_text())
    forms=read(primal["rows"]);mu=Q(primal["u"])
    assert 0<mu<Q(4816,10000)
    d=Q(data['small'])
    v=[shape(Q(u),d)for u in data['large']]
    types=[(a,f)for a,f,_ in v];n=len(v)
    C=[[[Q(0)]*8 for _ in range(n)] for _ in range(n)]
    lines=[]
    total=save=slope=near=loss=pl=rs=dl=Q(0)
    for cut in data["cuts"]:
        i,j=cut[:2];assert 0<=i<=j<n
        w,cols,rho,cross,t,c,g2,lo,hi,cost,adj=readpair(v[i][2],v[j][2],cut)
        f,g=types[i][1],types[j][1]
        C[i][j]=C[j][i]=[a+w*b for a,b in zip(C[i][j],cols+[rho*f*g])]
        wt=w*(1+(i!=j));save+=wt*cost;near+=wt*adj;total+=wt;slope+=wt*(hi**2-Q(9,5))
        loss+=wt*cross
        pl+=wt*(i+j)/2
        rs+=wt*(g2-hi**2/12-Q(1,2));dl+=wt*(lo**2-Q(9,5))
        slack=g2-hi**2/12-Q(1,2)-sum(p*q for p,q in zip(forms[i+j],cols+[rho*f*g]))-mu*cross
        assert slack>Q(1,10**9),slack
        lines.append([i,j,w,t,c,rho,g2,lo,hi,cost,adj,cross,slack])
    assert total>0 and slope<0 and loss<0
    from math import prod
    zz=v[1][2]
    h=[prod(zz[:i]+zz[i+1:]) for i in range(4)]
    tr2=sum((x-sum(h)/4-Q(d,10))**2 for x,d in zip(h,[1,-1,1,-1]))
    count=1-pl*tr2/loss
    assert int(count)==(30 if name=="dual" else 34)
    print('exchangeability upper bound',int(count))
    if name=="dual":
        assert rs+(Q(1655195182651,10**13)-Q(1,6))*slope>0
        assert save+(Q(1655195182652,10**13)-Q(1,6))*dl<0
        assert save<-Q(435,10**6)*total and near<-Q(11,10**6)*total
    else:
        assert save-Q(4814,10000)*loss < -Q(1,10**9)*total
    print(name,"repair ratio lower bound times 10^9",save*10**9//loss)
    print("cuts",len(lines),"types",n,"ordered weight",total)
    for desc,val in [('upper gap',save),('upper slope',slope),('near gap',near)]:
        print(desc,'less than',val*10**12//total+1,'times 10^-12')
    with open("actual.csv" if name=="dual" else "required.csv","w")as h:
        z=csv.writer(h,lineterminator='\n')
        z.writerow('i,j,weight,tr,e3,rho,sum_square,smin,smax,upper_gap,near_gap,mixed,slack'.split(','))
        z.writerows(lines)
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
            Y[3*i+1][3*j+1]=C[i][j][-1]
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
    return types, forms

def primalcheck(types, forms):
    # Probe dual maps on each matrix unit. Verify positivity in the transposed system.
    levels=[matrix(d) for d in [2,6,2,4,2,2]]
    for i,(a,f) in enumerate(types):
        for j,(b,h) in enumerate(types):
            for idx,w in enumerate([1,3,1,2,1,1]):
                for c in range(w):
                    for z in range(w):
                        G=Q(idx==0)
                        Y=matrix(3);Z=matrix(2)
                        if idx==1:Y[c][z]=Q(1)
                        if idx==3:Z[c][z]=Q(1)
                        H=lambda l:[l+5,4,1]
                        T=lambda l:[[(l+5)/2,0,0],[6,2,0],[(l+5)/2,4,1]]
                        J=read([['107/336','-3/32','1/168'],['-3/32','7/64','-1/16'],['1/168','-1/16','11/84']])
                        P=dot(H(a),Y,H(b))/21
                        V=sum(J[u][v]*dot(x,Y,y) for u,x in enumerate(T(a)) for v,y in enumerate(T(b)))
                        vec=[G*(3*a+5)*(3*b+5)/80+P+dot([2,1],Z,[2,1])/2+(idx==5),
                             G*(5-a)*(5-b)/80+V-P+dot([1,-1],Z,[1,-1])/2+Q(3,2)*(idx==2)+(idx==4),
                             G*(1-a)*(1-b)/16+Y[2][2],
                             G*(a+5)*(b+5)/40+dot([3,1,0],Y,[3,1,0])/6+Z[0][0],
                             G*(3-a)*(3-b)/24+dot([1,-1,0],Y,[1,-1,0])/2+(idx==2),
                             Y[0][0],G,Y[1][1]]
                        levels[idx][i*w+c][j*w+z]=sum(q*r for q,r in zip(vec,forms[i+j]))
    print('primal least pivot lbound per level times 10^12',*(ld(x)*10**12//1 for x in levels))

if __name__=='__main__':
    primalcheck(*certificate('dual'))
    certificate('payment')
