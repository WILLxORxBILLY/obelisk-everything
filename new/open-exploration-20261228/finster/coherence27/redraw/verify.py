"""All finite horizons via polynomial jets. No floating point or heuristic threshold."""
from common import *
from flint import fmpq, fmpq_mat, nmod_mat, fmpz_mat, fmpz
from itertools import product
from csv import writer
p=1000003
assert fmpz(p).is_prime()
samples=[1+((np.arange(120)+7+i*13)**(2+i%3)%101) for i in range(11)]
def test(x,y,rational=False):
    """Jet rows in two independent formal parameters x=s^r,y=(f/s)^r."""
    Mtx=fmpq_mat if rational else lambda v:nmod_mat(v,p)
    sc=fmpq if rational else lambda a,b=1:int(a*pow(int(b),-1,p))%p
    T=Mtx(K.tolist())
    Ps=[Mtx(D.tolist())*sc(1,360),Mtx((360*I-3-D).tolist())*sc(1,360)]
    Z=[T*projector for projector in Ps]
    G=Z[0].transpose()*sc(3,32)
    V=Z[0]+Z[1]*y
    ll=[sc(3,5),sc(1,2)]
    def jacmat(u):
        w=np.array(u.entries(),dtype=object if rational else np.int64)
        J=jac(w)
        if not rational:J%=p
        return Mtx(J.tolist())
    def hi(a,b,c):return sc(1,ll[c]-ll[a]*ll[b]) if not rational else 1/(ll[c]-ll[a]*ll[b])
    def hp(a,b,c):return (y**c-x*y**(a+b))*hi(a,b,c)
    def tp(a,b,c,d,l):
        n=ll[l]-ll[a]*ll[b]*ll[c]
        j=sc(1,n) if not rational else 1/n
        return (hp(a,d,l)-(y**l-x*x*y**(a+b+c))*j)*hi(b,c,d)
    hs=[[[hp(a,b,c) for c in [0,1]]for b in [0,1]]for a in [0,1]]
    one=Mtx([ones.tolist()])
    def derivative(J):
        return sum((((Z[0]*hs[a][b][0]+Z[1]*hs[a][b][1])*J[a])*Ps[b] for a,b in product(range(2),repeat=2)),T*0)
    rows=V.tolist()
    for q0 in samples:
        u=Mtx([q0.tolist()]).transpose()
        v=u-one.transpose()*sc(int(q0.sum()),120)-G*(V*u)
        w=[P*v for P in Ps]
        js=[jacmat(wi)for wi in w]
        H2=derivative(js)
        rows.extend(H2.tolist())
        h=(H2*v)*sc(1,2)
        V2=-G*h
        C=derivative([jacmat(P*V2) for P in Ps])-h*one
        for b,c,d in product(range(2),repeat=3):
            val=(Ps[d]*(js[b]*w[c]))*sc(1,2)
            jd=jacmat(val)
            for a in [0,1]:
                W=Z[0]*tp(a,b,c,d,0)+Z[1]*tp(a,b,c,d,1)
                C=C+((W*js[a])*Ps[d]*js[b])*Ps[c]+(W*jd)*Ps[a]
        rows.extend(C.tolist())
    return Mtx(rows)
def pivots(mm):
    r,k=mm.transpose().rref()
    return [next(i for i,x in enumerate(row) if x)for row in r.tolist()[:k]]
upper=fmpz_mat(np.vstack([K@jac(x) for x in I]).tolist()).rank()
assert upper==111
print('initial rank',fmpz_mat(K.tolist()).rank(),'full one-step quadratic span',upper)
grid=[(x,y)for x in range(3)for y in range(7)]
vals=[test(x,y) for x,y in grid]
piv=pivots(vals[0])
assert len(piv)==120
def take(m):
    a=m.tolist()
    return [a[i]for i in piv]
lim=fmpq_mat(take(test(0,0,True)))
Jinv=lim.inv()
assert max(abs(a)for a in Jinv.entries())<27
assert 120**2*27*10**17*5**350<6**350
print('limiting order',len(piv),'exact inverse entries < 27, remaining horizons certified from 350')
G=nmod_mat([[pow(x,a,p)*pow(y,b,p)%p for a,b in grid]for x,y in grid],p).inv()
pack=np.stack([np.asarray(take(v),dtype=np.int64)for v in vals]).reshape(len(grid),-1)
coeff=np.array(G.tolist(),dtype=np.int64)@pack%p
def xy(r):return pow(3*pow(5,-1,p),r,p),pow(5*pow(6,-1,p),r,p)
def check(r):
    x,y=xy(r)
    c=np.array([pow(x,a,p)*pow(y,b,p)%p for a,b in grid],dtype=np.int64)
    m=nmod_mat(((c@coeff%p).reshape(120,120)).tolist(),p)
    if r in (0,1,2,3):
        rows=test(x,y)
        assert m==nmod_mat(take(rows),p)
        assert rows.rank()==[15,111,120,120][r]
        if r<=1:
            augmented=nmod_mat(rows.tolist()+[ones.tolist()],p).rank()
            print('horizon',r,'rank',rows.rank(),'including total',augmented)
    return int(m.det())
with open('minor.csv','w')as h:
    out=writer(h,lineterminator='\n')
    out.writerow('r determinant_mod_1000003'.split())
    for r in range(350):
        value=check(r)
        assert bool(value)==(r>=2)
        out.writerow([r,value])
print('all 348 nonzero finite prefix minors verified')
