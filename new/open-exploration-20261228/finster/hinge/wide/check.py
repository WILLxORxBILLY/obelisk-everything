"""Report 53. Exact closed-box Bernstein checks with rational coefficients."""
from flint import fmpq_mpoly_ctx, fmpq as Q, fmpq_mat
from math import comb
from pathlib import Path
from functools import lru_cache
import sys
if not __debug__:raise SystemExit("enable assertions")
ctx=fmpq_mpoly_ctx.get(['X','Y','m'])
X,Y,m=ctx.gens()
k=Q(25,9)
def mark(x):
    x=3*x/1000; T=1-6*x*x-6*x;Qp=T+10*x;d=1+6*x*x
    assert 2*T*T+3*Qp*Qp==5*d*d
    return T,Qp,d,(4*d*d-4*T*T)/5
t,q,d,u=mark(X);s,r,e,v=mark(Y)
D=d*e; l=(3*q*r-2*t*s)/5;b=(3*q*r+2*t*s)/5
R=(d*d-4*u)*(e*e-4*v)/5
zz=Q(111,50);rr=Q(-4,5)
matrices=[
 [Q(1187,1050),-2*rr/5-16*zz/175-Q(71,60),Q(-33,100),Q(101,100),Q(31,100),Q(1,5)],
 [Q(317,144),-rr/2-3*zz/5-Q(77,72),Q(-315,100),Q(255,100),Q(42,10),8],
 [Q(281,144),zz,Q(-322,100),Q(253,100),Q(-366,100),Q(54,10)]]
def form(a,b,c,f,g,h):
    M=fmpq_mat([[a,b,c],[b,f,g],[c,g,h]])
    assert a>0 and a*M[1,1]>b*b and M.det()>0
    return a*D**4+b*D**2*(u*e**2+v*d**2)+c*(u*u*e**4+v*v*d**4)+f*u*v*D**2+g*u*v*(u*e**2+v*d**2)+h*u*u*v*v
C,H,Z=[form(*row) for row in matrices]
G=D**2/10-23*(u*e**2+v*d**2)/100+u*v/5
f0=k*G*D**2+7*(u*u*e**4+v*v*d**4)/100-H/5
f1=C-3*Z/7
f=f0+f1*m+H*m*m+Z*m**3
F=H/3+Z*m
def cap(t,s,r,d,e,u):
    a=5*d*d/3+13*u/10
    K=d**6+2*a*a*t*t/5
    return (m*d**3*e-2*a*t*s/5)**2-3*K*r*r/5,K*e*e
L,A=cap(t,s,r,d,e,u);M,B=cap(s,t,q,e,d,v)
P=R**2*D**4*L*M-f*f*A*B
mid=-Q(3,5)+18*(X+Y)/1000-3*X*Y/1000
def mc(poly):
    return [ctx.from_dict({(a,b,0):v for (a,b,c),v in poly.to_dict().items() if c==j}) for j in range(poly.degrees()[2]+1)]
def divide(p):
    a=mc(p);b=a[-1];z=b
    for h in range(len(a)-2,0,-1):
        b=b*mid+a[h];z=m*z+b
    rem=b*mid+a[0]
    assert z*(m-mid)+rem==p
    return z,rem
p1,P0=divide(P);P2,P1=divide(p1)
def sector(p,n=2):
    w=p.to_dict(); assert all(i+j>=n and k==0 for i,j,k in w)
    assert p==p.compose(Y,X,m)
    return ctx.from_dict({(i+j-n,j,0):v for (i,j,k),v in w.items()})

@lru_cache(None)
def basis(n):
    return fmpq_mat([[sum(Q(comb(j,k)*comb(i,k)*(-1)**(j-k)*2**k,comb(n,k)) for k in range(min(i,j)+1)) for j in range(n+1)] for i in range(n+1)])
def bern(p):
    a,b,_=p.degrees();T=fmpq_mat(a+1,b+1)
    for (i,j,h),v in p.to_dict().items():
        assert h==0
        T[i,j]=v
    return basis(a)*T*basis(b).transpose()
def lines(p,lo,hi):
    a=mc(p);n=len(a)-1
    for i in range(n+1):
        yield sum(a[j]*sum(Q(comb(i,k)*comb(n-i,j-k),comb(n,j))*lo**(j-k)*hi**k for k in range(max(0,j+i-n),min(i,j)+1)) for j in range(n+1))
def stats(p):
    z=bern(p).entries()
    return min(z),max(z)
rows=['test,angular_index,nx,ny,count,floor_min_times_1e12']
def certify(name,p,a=0,b=0):
    if p.degrees()[2]:
        n=int(p.degrees()[2])
        if b is None:
            assert a==0
            ps=list(lines(sum(h*l**j*m**j*D**(n-j) for j,h in enumerate(mc(p))),0,1))
            if n==3:
                assert ps[-1]==-(f0*D**3+f1*l*D**2+H*l*l*D+Z*l**3)*D**2
                ps.pop()
                for j,c in enumerate([Q(1,2),Q(13,30),Q(5,12)]):
                    ps[j]-=c*l*D**8
        else:ps=lines(p,Q(a,1000),Q(b,1000))
    else:ps=[p]
    for j,g in enumerate(ps):
        c=bern(g);least=min(c.entries())
        assert least>0,(name,j,float(least))
        rows.append(f"{name},{j},{c.nrows()-1},{c.ncols()-1},{len(c.entries())},{int(least*10**12)}")
if __name__=='__main__':
    certify('hinge',sector((u*e**2-v*d**2)**2*D**3*2/5-f0*D**3-f1*l*D**2-H*l*l*D-Z*l**3))
    certify('one',sector((k*(D+b)*D-R)*(D-l)*D-f.subs({'m':1})))
    certify('slope',k*(l+b)*D**5-R*D**4-f1*D**2-2*H*l*D-3*Z*l*l)
    for tag,value in [('Hlo',H-2*D**4),('Hhi',Q(12,5)*D**4-H),('Zlo',Z-Q(9,5)*D**4),('Zhi',Q(21,10)*D**4-Z),('angle',6*D/25-l),('positive',l-D/6)]:
        certify(tag,value)
    certify('F1',k*D**4-H/3-Z)
    certify('Fl',k*Q(1,2)*D**5-Q(11,10)*(H*D/3+Z*l))
    certify('Fneg',-F,-1000,-470)
    certify('cap',L,-1000,-504)
    certify('far',R*D**2*L-f*A,-1000,-810)
    certify('square-a',P,-810,-700)
    certify('square-b',P,-550,-504)
    certify('curvature',P2-Q(1,8),-700,-550)
    a0=sector(P0);a1=sector(P1,1)
    for sign in [-1,1]:
        certify('tangent'+str(sign),a0+sign*Q(4,1000)*a1)
        certify('derivative'+str(sign),Q(2,1000)+sign*a1)
    certify('transition',-f,-504,-470)
    for a,h in [(-470,-300),(-300,-150),(-150,0),(0,None)]:
        certify('base'+str(a),-f*D**2,a,h)
        certify('spread'+str(a),-f*D**2-Q(11,10)*F*(l-m*D)**2,a,h)
        certify('growth'+str(a),k*3*q*r/5*D**4-Q(11,5)*F*(l-m*D),a,h)
    data='\n'.join(rows)+'\n';csv=Path('ledger.csv')
    if '--write' in sys.argv:csv.write_text(data)
    assert csv.read_text()==data
    print(len(rows)-1,'positive rectangular arrays,',sum(int(x.split(',')[-2]) for x in rows[1:]),'rational Bernstein signs. No open cells.')
    print('Both orientations via symmetric sectors. Minimum positive coefficient >=',min(int(x.split(',')[-1]) for x in rows[1:]),'e-12.')
    for x in [Q(-3,1000),Q(3,1000)]:
        i=1-Q(4,5)*((1-6*x*x-6*x)/(1+6*x*x))**2
        print('i',i,'a',2/(1-i))
