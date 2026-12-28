"""Independent exact/Decimal checks of the equality and dephasing examples. Python 3.12+."""
from decimal import Decimal as D, localcontext
from fractions import Fraction as F
from fractions import Fraction as Q


def c(x=0, y=0): return Q(x), Q(y)
def conj(z): return z[0], -z[1]
def scale(t, z): return t*z[0], t*z[1]
def times(z,w): return z[0]*w[0]-z[1]*w[1], z[1]*w[0]+z[0]*w[1]
def plus(z,w): return z[0]+w[0], z[1]+w[1]
def qubit(d,u): return [[c(d),u],[conj(u),c(1-d)]]
def real_trace(a,b):
    vals=[times(a[i][j],b[j][i]) for i in range(len(a)) for j in range(len(a))]
    assert sum(v[1] for v in vals)==0
    return sum(v[0] for v in vals)
def block(a,b):
    return [[(a if i<2 else b)[i%2][j%2] if i//2==j//2 else c() for j in range(4)] for i in range(4)]
def encode(a): return [[[str(x),str(y)] for x,y in row] for row in a]
def dec(x): return D(x.numerator)/D(x.denominator)


def panel():
    half=Q(1,2); t=Q(1,100); amp=Q(3,10)
    s=qubit(Q(7,10),c(Q(1,10),-Q(1,5)))
    e1=qubit(half,c(Q(1,4),-Q(1,4)))
    e2=qubit(half,c(Q(1,4),Q(1,4)))
    z=qubit(1,c()); eye=[[c(1),c()],[c(),c(1)]]; zero=[[c(),c()],[c(),c()]]
    effects=[block(eye,zero),block(z,z),block(s,s),block(e1,e1),block(e2,e2)]
    records, targets, bits, operations, expected=[],[],[[],[]],[],[]
    for u in [c(amp),c(-amp),c(0,-amp),c(0,amp)]:
        blocks=[qubit(half+j*t,u) for j in (1,-1)]
        rho=[[scale(half,x) for x in row] for row in block(*blocks)]
        r=[[plus(rho[i][j],rho[i+2][j+2]) for j in range(2)] for i in range(2)]
        assert r==qubit(half,u)
        det=half**2-sum(v*v for v in u)
        assert det==Q(4,25) and det-t*t>0
        # Positivity of (41/40)R - (R +/- tZ) via its principal minors.
        eta=Q(1,40)
        assert eta*half-t>0 and eta*eta*det-t*t==0
        raw=[real_trace(rho,e) for e in effects]
        assert raw[:2]==[half,half] and raw[2]==real_trace(r,s)
        records.append(list(map(str,raw[:2])))
        targets.append(str(2*raw[2]))
        for i in range(2): bits[i].append(int(raw[3+i]>half))
        operations.append({'op':'quantum','input':{'state':encode(rho),'effects':[encode(e) for e in effects]}})
        expected.append([str(x) for x in raw])
    assert list(map(Q,targets))==list(map(Q,['28/25','22/25','31/25','19/25']))
    assert len(set(zip(*bits)))==len(set(targets))==4
    assert len(set(tuple(x) for x in records))==1
    assert Q(10,9)-Q(41,40)**2==Q(871,14400)>0
    return operations,expected,{'records':records,'targets':targets,'probes':bits}


def numerical():
    with localcontext() as ctx:
        ctx.prec=80
        t=D('0.01'); u=D('0.8'); v=1-u
        for a in map(D, ['0.500000001','0.625','0.75','0.95','0.99999999']):
            r=(1-a)/a; h=(D('0.3')**2+t*t).sqrt()
            qbad=(D('0.5')**(1-a))*((D('0.5')+h)**a+(D('0.5')-h)**a)
            # Each true reference block has these two spectral invariants.
            trace=u**(1+r)+v**(1+r); det=(u*v)**r*(u*v-t*t)
            root=(trace*trace-4*det).sqrt()
            qtrue=((trace+root)/2)**a+((trace-root)/2)**a
            dm=qtrue.ln()/(a-1); bad=qbad.ln()/(a-1)
            assert 0<dm<(D(41)/40).ln() and bad>=(D(10)/9).ln() and bad>dm/a
            print(f'alpha={a}, D(diagonal)={bad:.12f}, D(true marginal)={dm:.12f}')


def diag(x): return [[str(z) if i==j else '0' for j in range(len(x))] for i,z in enumerate(x)]


def inputs():
    out=[]
    for n in (2,4):
        for product in (True,False):
            # The first two A coordinates carry the reference. In them, the B
            # flag is uniform on n coordinates; the last coordinate is invisible.
            p=[[F(0) for _ in range(4)] for _ in range(3)]
            for b in range(n):
                for i in (0,1):
                    p[i][b]= F(1,2*n)*(F(1,2) if product else int(i==b%2))
            for b in range(4): p[2][b]=F(1,4)-p[0][b]-p[1][b]
            # A small nonzero coherence connects distinct A and B coordinates;
            # both partial traces are unchanged. Verify its only affected PSD minor.
            coh=F(1,64); assert p[0][0]*p[2][3]>coh**2
            mat=diag(sum(p,[])); mat[0][11]=mat[11][0]=str(coh)
            pa=list(map(sum,p)); pb=list(map(sum,zip(*p))); assert pa==[F(1,4),F(1,4),F(1,2)] and pb==[F(1,4)]*4
            realshots=[sum(p[i][b] for i in (0,1) for b in range(4) if i==b%2),
                       sum(p[i][b] for i in (0,1) for b in (0,1))]
            # Exact powers from the uniform active columns, NOT from the claimed iff.
            # Column conditional affinity cubed is 1 for a uniform bit, 1/2 for a point mass.
            h3=[F(1) if p[0][b]==p[1][b] else F(1,2) for b in range(n)]; assert len(set(h3))==1
            u=sum(pa[:2]); qo3=u*u*h3[0]; qm3=qo3*sum(pb[:n]); eq=qo3**3==qm3**2
            with localcontext() as ctx:
                ctx.prec=80; a=D(2)/3
                # Evaluate the actual surviving diagonal sandwich and independent Sibson optimizer.
                w=[sum(dec(p[i][b])**a*D('0.5')**(1-a) for i in (0,1)) for b in range(4)]
                qopt=(sum(v**(1/a) for v in w))**a
                qmargin=sum(v*dec(s)**(1-a) for v,s in zip(w,pb))
                assert abs(qopt**3-dec(qo3))<D('1e-77') and abs(qmargin**3-dec(qm3))<D('1e-77')
            assert eq==(n==2 and product)
            out.append((mat,list(map(str,pa+pb)),list(map(str,realshots)),[str(qo3),str(qm3)],eq))
    assert sum(row[-1] for row in out)==1
    return out



if __name__ == "__main__":
    panel()
    numerical()
    for row in inputs():
        print("Q_opt^3, Q_m^3:", *row[3], "; equality:", row[4])
