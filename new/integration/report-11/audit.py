"""Exact normalized contact intervals from two independent real-root counts."""
import json,sys
from pathlib import Path
from fractions import Fraction as F
from four import sturm,hermite,universal,four
from price import exact,bounds
import sympy as S
def run():
    sz=universal()
    assert sz==1526
    print('Decic identity with',sz,'terms checked in the universal polynomial ring')
    # A comparison within 10^-24 on either side, without a floating endpoint.
    enclosure=json.loads(Path('certificates/path.json').read_text())['boxes']['p']
    ps=[F(int(i),10**enclosure[-1]) for i in enclosure[:2]]
    assert [exact(9,p) for p in ps]==[14,15]
    assert [exact(9,p) for p in (F(1,2),F(16,25),F(64144,100000),F(2,3),F(4,5),F(8,9),F(1))]==[10,14,15,15,16,17,18]
    print('9 cases at seven named inputs and both sides of the algebraic step, separated by 10^-24')
    scale=10**9
    def bracket(r):
        def price(n):return 1-1/(r-1+F(n,scale))
        if '--write' in sys.argv:
            L=7*scale//10;U=4*scale//5
        else:
            saved=json.loads(Path('certificates/breaks.json').read_text())
            point=next(y for y in saved['points'] if y['r']==r)
            L,U=point['lo'],point['hi']
            assert 7*scale//10<=L<U<=4*scale//5 and U==L+1
        assert four(price(L)) and not four(price(U))
        while U-L>1:
            i=(U+L)//2
            if four(price(i)):L=i
            else:U=i
        sides=[]
        for v,expect in [(L,True),(U,False)]:
            p=price(v)
            a,b,c=sturm(p)
            d=hermite(p)
            assert a==(sum(d)>0)==expect
            n=4*(r-1)+1
            assert exact(n,p)==2*n-3-int(expect)
            sides.append(dict(p=str(p),v=v,left=b,right=c,signature=d,dim=2*n-3-int(expect)))
        return dict(r=r,n=4*(r-1)+1,lo=L,hi=U,sides=sides)
    points=[bracket(r) for r in [*range(3,13),16,24,50,100,1000]]
    s,v=S.symbols('s v')
    z=S.symbols('z')
    f=1+(2*v-3)*s**2-2*z*s**3+v*(v+1)*s**4
    D=32*v*(96*v**3+16*v**2-36*v-27)
    assert S.rem(S.discriminant(f,s)-D,z*z-1+v,z)==0
    def poly(v):return 96*v**3+16*v**2-36*v-27
    assert poly(F(778709993427,10**12))<0<poly(F(778709993428,10**12))
    print('Sturm and signature certificates for 15 pairs of rational endpoints through degree 1000, limiting cubic verified')
    path=Path('certificates/breaks.json')
    text=json.dumps(dict(scale=scale,points=points),indent=1)+'\n'
    if '--write' in sys.argv:path.write_text(text)
    assert path.read_text()==text
if __name__=='__main__':run()
