"""Independent replay by coefficient substitution at the dyadic endpoints."""
from fractions import Fraction
from math import comb,lcm,prod
from pathlib import Path
from functools import lru_cache
import csv
import sympy as sp

if not __debug__:raise SystemExit('run without -O')
def polynomials(side):
    x,y,r,t,c=sp.symbols('x y r t c')
    m=side*r
    h=t*(1-r)**2
    def k(j,f,n,den=1):
        return sp.Rational(n,1000*den)*f*f.subs(x,y)*sp.chebyshevu(j,c)/(j+1)
    K=k(1,x*x,1657)+k(1,x*x*(2-x),378)+k(1,4*x-1,169,16)
    K+=k(2,x*x*(3-2*x),3590,4)+k(2,x*x*(1-x),3964)
    K+=k(3,x*x*(1-x),14446)+k(3,x*(19-20*x),1230,400)+k(4,3-4*x**3,121,16)
    # Integrate exactly by the fourth-order Taylor identity.
    avg=sum(sp.diff(K,c,2*i).subs(c,m)*h**i/sp.factorial(2*i+1) for i in range(3))
    u=(1-x**2)*(1-y**2)
    R=sp.Rational(7,50)*u-sp.Rational(24,25)*(x*y)**2-sp.Rational(1,2000)-avg
    C=(x*y+m)**2-u+sp.Rational(9,10)*h
    polys=[sp.Poly(z,x,y,r,t) for z in (R,C)]
    assert tuple(max(p.degree_list()[i] for p in polys) for i in range(4))==(3,3,4,2)
    scale=lcm(*(int(q.q) for p in polys for q in p.coeffs()))
    return [{a:int(scale*b) for a,b in p.terms()} for p in polys],scale

@lru_cache(None)
def direct(n,bits):
    a=int(bits or '0',2)
    b=a+1
    den=2**len(bits)
    # (a A+b B)^p (den A+den B)^(n-p)
    return [[sum(comb(p,k)*comb(n-p,i-k)*a**(p-k)*b**k for k in range(min(i,p)+1))*den**(n-p)
             for p in range(n+1)] for i in range(n+1)]

def main():
    eqs=[polynomials(j) for j in (-1,1)]
    rows=list(csv.reader(Path(__file__).with_name('boxes.csv').open()))
    paths=sorted(row[0] for row in rows)
    assert all(p and set(p)<=set('01') for p in paths)
    assert all(not b.startswith(a) for a,b in zip(paths,paths[1:]))
    assert sum(Fraction(1,2**len(s)) for s in paths)==1
    deg=[3,3,4,2]
    tight=Fraction(10**9)
    for addr,w in rows:
        ((P,H),scale)=eqs[int(addr[0])]
        v=Fraction(w)
        assert 0<=v<=1
        bits=['']*4
        for k,bit in enumerate(addr[1:]):bits[(0,1,2,0,1,2,3)[k%7]]+=bit
        weight=v.denominator*scale*prod(1<<(n*len(b)) for n,b in zip(deg,bits))
        # Direct substitution. No tree traversal, de Casteljau splitting or inherited data.
        terms={a:P.get(a,0)*v.denominator+H.get(a,0)*v.numerator for a in P.keys()|H.keys()}
        def evaluate(terms,axis):
            if axis==4:
                return terms[()]
            least=None
            for i,coeff in enumerate(direct(deg[axis],bits[axis])):
                reduced={}
                for key,value in terms.items():
                    tail=key[1:]
                    reduced[tail]=reduced.get(tail,0)+coeff[key[0]]*value
                z=evaluate(reduced,axis+1)//comb(deg[axis],i)
                if least is None or z<least:least=z
            return least
        minimum=evaluate(terms,0)
        assert minimum>=0,addr
        ratio=Fraction(minimum,weight)
        if ratio<tight:tight,weak=ratio,addr
    print('exact cover',len(rows),'boxes,',240*len(rows),'homogeneous signs independently verified')
    print('smallest lower bound after downward integer division',tight,'box',weak)
if __name__=='__main__':main()
