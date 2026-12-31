"""Evaluate the actual iid law at t=1/100. Exact coefficients and Rouche disks."""
import sympy as S, itertools as it, csv
from flint import ctx,arb,acb,acb_poly
if not __debug__:raise RuntimeError
ctx.prec=320
i=S.I; z=S.Symbol("z"); a=S.sqrt(2)
x=S.Matrix([[0,1],[1,0]]);y=S.Matrix([[0,-i],[i,0]]);h=S.diag(1,-1);l=S.eye(2)
gam=[S.kronecker_product(u,v)for u,v in [(x,l),(y,l),(h,x),(h,y),(h,h)]]
def shape(signs):
    A,B,C,D,H=G=[u*v for u,v in zip(signs,gam)]
    return (S.eye(4)+a*sum(G,S.zeros(4))/2+i*(A-B)*(C-D)/200).applyfunc(S.expand)
def parts(v):
    b,c=S.expand(v).as_coeff_Add()
    c=(c/a).expand()
    assert b.is_Rational and c.is_Rational
    return b,c
def ball(v):
    b,c=parts(v)
    return arb(str(b))+arb(2).sqrt()*arb(str(c))
def bracket(v):
    k=int((v*10**28).mid().floor().unique_fmpz())-1
    assert v>arb(k)/10**28 and v<arb(k+3)/10**28
    return k
X=shape([1]*5)
coeffs=S.Poly(X.charpoly(z).as_expr().expand(),z)
assert coeffs==S.Poly((((z-1)**2+S.Rational('2.4999'))**2-10*(z-1)**2).expand(),z)
sums=[arb(0) for _ in range(5)]
g=arb('2.24930001')
with open('example.csv','w')as f:
    out=csv.writer(f,lineterminator='\n')
    out.writerow(['sign','quartic_descending','disks_center_units_1e-43_radius_1e-38_multiplicity','action','size','price','moment_floor','self_and_det'])
    for signs in it.product([1,-1],repeat=5):
        if sum(signs)%4!=1:continue
        Y=shape(signs)
        Z=(X*Y).applyfunc(S.expand)
        M0=S.eye(4); cs=[S.Integer(1)]
        for j in range(1,5):
            M0=(Z*M0).applyfunc(S.expand);cs.append(-S.trace(M0)/j);M0+=S.eye(4)*cs[-1]
        assert M0==S.zeros(4)
        p=S.Poly.from_list(cs,gens=z,extension=a)
        co=p.all_coeffs()
        assert S.expand(co[-1]-S.Rational('2.24930001')**2)==0
        disks=[];moduli=[]
        for part,mult in p.sqf_list()[1]:
            guess=acb_poly([ball(v)for v in reversed(part.all_coeffs())]).roots(tol=1e-52,maxprec=768)
            for root in guess:
                b,c=[int((v*10**43).mid().floor().unique_fmpz())for v in [root.real,root.imag]]
                center=acb(b,c)/10**43; radius=arb('1e-38')
                for _,_,_,other in disks:assert abs(other-center)>2*radius
                # Rouche on the squarefree factor. The product multiplicity is exact.
                f0=acb_poly([ball(v)for v in reversed(part.all_coeffs())])
                tr=f0(acb_poly([center,1]))
                assert abs(tr[1])*radius>sum(abs(tr[j])*radius**j for j in range(len(tr)) if j!=1)
                disks.append((b,c,mult,center))
                moduli += [abs(center)+arb(0,radius)]*mult
        assert len(moduli)==4
        M=sum(moduli)/4;Q=sum(v*v for v in moduli)/4
        C=arb('.86')*Q-arb('.72')*M*M
        H=(ball(S.trace(Z*Z).expand())/4-g)/2
        r=(arb('1.5001')-arb(10).sqrt()/100)/(arb('1.5001')+arb(10).sqrt()/100)
        w=4*(1-r)/(((9-r)*(1-r)).sqrt()+arb('4.44')*r-arb('.44'))
        clip=(H+abs(H))/2
        values=[(Q-M*M)/64,M*M/16,C,arb('.14')*g+clip/(1+arb('.36')*w),C if sum(signs)==5 else arb('.14')*g]
        sums=[s+v/16 for s,v in zip(sums,values)]
        out.writerow([''.join('+' if h==1 else '-' for h in signs),str(list(map(parts,co))),str([v[:3]for v in disks])]+[bracket(v)for v in values])
for label,v in zip(('S','T','L','moment','self'),sums):
    print(label,bracket(v))
assert sums[2]>arb('.9400125') and sums[3]<arb('.94') and sums[4]<arb('.94')
print('16 word differences cover all 256 ordered pairs. Prices in open width 3 at scale 10^-28.')
