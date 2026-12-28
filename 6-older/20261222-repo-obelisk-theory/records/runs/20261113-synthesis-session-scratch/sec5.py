from fractions import Fraction as F
import random
random.seed(1)
def places(n): return [(i,j) for i in range(n) for j in range(i+1)]
def tri(z): return F(1) if z[1]<z[0] else F(1,2)
def volP(n,z): return tri(z)*F(2*z[0]+1,2*n)/n**2
def M(z,k,p=F(1,2)): return (p if z[0]==k else 0)+((1-p) if z[1]==k else 0)
def d(n,z): return F(z[0]-z[1],n)
def area(n,k): return F(2*k+1,2*n)/n
for n in (2,3,4,5,6):
    P=places(n)
    reach=[sum(volP(n,z)*M(z,k) for z in P) for k in range(n)]
    Dout=[sum(volP(n,z)*M(z,k)*d(n,z) for z in P)/reach[k] for k in range(n)]
    print("n",n,"D_out",[str(x) for x in Dout])
# identity check, n=3, lossless amounts: cast amount A_x, inShare=M, outShare=volP M/reach
for n in (2,3,4):
    P=places(n)
    reach=[sum(volP(n,z)*M(z,k) for z in P) for k in range(n)]
    out=lambda k,z: volP(n,z)*M(z,k)/reach[k]
    cast={z:F(random.randint(0,9)) for z in P}
    arr=[sum(M(z,k)*cast[z] for z in P) for k in range(n)]
    back=[arr[k]*F(random.randint(0,5),5) for k in range(n)]
    taken=[arr[k]-back[k] for k in range(n)]
    own=[F(random.randint(0,4)) for k in range(n)]
    ret={z:sum(out(k,z)*(back[k]+own[k]) for k in range(n)) for z in P}
    lhs=sum(d(n,z)*(cast[z]-ret[z]) for z in P)
    Din=[sum(M(z,k)*cast[z]*d(n,z) for z in P)/arr[k] for k in range(n)]
    Dout=[sum(out(k,z)*d(n,z) for z in P) for k in range(n)]
    rhs=sum(taken[k]*Din[k]+back[k]*(Din[k]-Dout[k])-own[k]*Dout[k] for k in range(n))
    print("lossless n",n,lhs==rhs)
    # level sending per volP: D_in == D_out?
    castL={z:volP(n,z) for z in P}
    arrL=[sum(M(z,k)*castL[z] for z in P) for k in range(n)]
    DinL=[sum(M(z,k)*castL[z]*d(n,z) for z in P)/arrL[k] for k in range(n)]
    print("  level D_in==D_out", DinL==Dout)
    # lossy: inShare = (1-l)M, outShare = (1-l') out
    l,lp=F(1,4),F(1,3)
    arr2=[sum((1-l)*M(z,k)*cast[z] for z in P) for k in range(n)]
    back2=[arr2[k]/2 for k in range(n)]; taken2=[arr2[k]-back2[k] for k in range(n)]
    ret2={z:sum((1-lp)*out(k,z)*(back2[k]+own[k]) for k in range(n)) for z in P}
    lhs2=sum(d(n,z)*(cast[z]-ret2[z]) for z in P)
    Din2=[sum(M(z,k)*cast[z]*d(n,z) for z in P)/sum(M(z,k)*cast[z] for z in P) for k in range(n)]
    rhs2=sum(taken2[k]*Din2[k]+back2[k]*(Din2[k]-Dout[k])-own[k]*Dout[k] for k in range(n))
    corr=sum(taken2[k]*Din2[k]+back2[k]*(Din2[k]-(1-lp)*Dout[k])-own[k]*(1-lp)*Dout[k] for k in range(n)) \
        + sum(d(n,z)*l*cast[z] for z in P)
    print("  lossy: stated formula holds?",lhs2==rhs2,"diff",lhs2-rhs2,"corrected holds?",lhs2==corr)
# the file's own join: WholeSystem.book of trunkWith: inShare=K=volP M/area, outShare=R=M area/reach
for n in (2,3):
    P=places(n)
    reach=[sum(volP(n,z)*M(z,k) for z in P) for k in range(n)]
    ins={z:sum(volP(n,z)*M(z,k)/area(n,k) for k in range(n)) for z in P}
    outs=[sum(M(z,k)*area(n,k)/reach[k] for z in P) for k in range(n)]
    print("file book n",n,"sum inShare by place",{z:str(v) for z,v in ins.items()},"sum outShare by band",[str(v) for v in outs])
# (a) sensitivity under halfRate4 ringRate, n=3: d(dG/dm)/du(k,k)
def pD(i): return F(2*(i+1),2*i+1)
def qD(i): return F(2*(i+1),2*i+3)
def rate(n,x,y):
    (i,j),(a,b)=x,y; r=0
    if b==j and a==i+1: r=pD(i)
    if b==j and i==a+1: r=qD(a)
    if a==i and (b==j+1 or j==b+1): r=F(1)
    return r/tri(x)
def dGdm(n,u):
    P=places(n); return sum(d(n,x)*sum(rate(n,y,x)*u[y]-rate(n,x,y)*u[x] for y in P) for x in P)
n=3;P=places(n);u={z:F(random.randint(1,9)) for z in P}
base=dGdm(n,u)
for k in range(n):
    u2=dict(u);u2[(k,k)]+=1
    pred=F(2,n)*((pD(k) if k<=n-2 else 0)+(1 if k>=1 else 0))
    print("sens k",k,dGdm(n,u2)-base==pred)
# (a) with true surface mean departure 1/(3n): book term size vs B, n=2, unit cast from (0,0)
