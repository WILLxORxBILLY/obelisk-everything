"""Direct finite sign functional from 02. Sized for small reduced certificates.
Dense full instances have 5^m trace coordinates. No real optimization or numerical spectrum."""
from itertools import product
from functools import lru_cache
from flint import fmpq_poly as Univar, fmpq
import sympy as S

def residual(n,d,p):
    """Literal residuals of 02 A in real coordinates, for generation or inspection."""
    q=S.symbols('X:'+str(2*d*d+(7*n+1)*d+n*n+2*n),real=True)
    it=iter(q)
    def cplx():return next(it)+S.I*next(it)
    def herm():
        H=S.zeros(d)
        for i in range(d):
            H[i,i]=next(it)
            for j in range(i+1,d):
                H[i,j]=cplx()
                H[j,i]=S.conjugate(H[i,j])
        return H
    def signs(k,l):return S.Matrix(k,l,lambda i,j:next(it))
    O,Z=herm(),herm()
    ell,phi,sigma=signs(d,1),signs(d,n),signs(n,n)
    rel=[t**2-1 for t in [*ell,*phi,*sigma]]
    rel+=list(O*O+Z*Z-S.eye(d))
    rel+=[(ell[i]+ell[j])*O[i,j] for i,j in product(range(d),repeat=2)]
    for i in range(n):
        x,y,w=(S.Matrix([cplx() for _ in range(d)]) for j in range(3))
        a,c=next(it),next(it)
        rel+=[(x.H*x)[0]-1,(y.H*y)[0]-1]
        for v in range(d):
            rel+=[(ell[v]-1)*x[v],(ell[v]+1)*y[v]]
            for j in range(n):
                rel+=[(phi[v,j]-sigma[i,j])*x[v],(phi[v,j]-(-1)**int(i==j)*sigma[i,j])*y[v]]
        rel+=list(w-O*y)+[(x.H*w)[0]-a,a*a-p-c*c]
    assert next(it,None) is None
    return q,[a for u in rel for a in S.expand(u).as_real_imag() if a!=0]

def variations(a):
    t=[v for v in a if v]
    return sum(i!=j for i,j in zip(t,t[1:]))
def first_sign(poly):
    for a in poly.coeffs():
        if a:return 1 if a>0 else -1
    return 0

def signature(H):
    # The common positive monomial changes no leading coefficient signs.
    def order(x):return next(i for i,t in enumerate(x.coeffs()) if t)
    shift=min((order(v) for row in H for v in row if v),default=0)
    H=[[v.right_shift(shift) for v in row] for row in H]
    # Multiply characteristic factors of the independent index blocks.
    left=set(range(len(H)));acc=[Univar([1])]
    while left:
        active=[min(left)];left.remove(active[0])
        for j in active:
            fresh=[i for i in left if H[i][j]]
            active.extend(fresh)
            left.difference_update(fresh)
        B=charpoly([[H[i][j] for i in active] for j in active])
        new=[Univar([]) for _ in range(len(B)+len(acc)-1)]
        for i,x in enumerate(acc):
            for j,y in enumerate(B):new[i+j]+=x*y
        acc=new
    signs=list(map(first_sign,acc))
    return variations(signs)-variations([(-1)**j*a for j,a in enumerate(signs)]),signs

def charpoly(H):
    # Characteristic coefficients by Newton identities in Q[z].
    n=len(H)
    rows=[[(k,v) for k,v in enumerate(row) if v] for row in H]
    V=[[Univar([int(i==j)]) for j in range(n)] for i in range(n)]
    poly=[Univar([1])]
    for h in range(1,n+1):
        V=[[sum((v*V[k][j] for k,v in row if V[k][j]),Univar([])) for j in range(n)] for row in rows]
        c=-sum((V[j][j] for j in range(n)),Univar([]))/h
        for j in range(n):V[j][j]+=c
        poly.append(c)
    return poly

def price_residual(X,residuals):
    """P of degree <=4, rational parameters and bounded unit sublevel required."""
    P=S.Poly(sum(t*t for t in residuals),*X,domain=S.QQ)
    if not X or P.total_degree()>4:raise ValueError('requires positive coordinate count and quartic or lower')
    coef={i:fmpq(str(c)) for i,c in P.terms() if c}
    m=len(X);L=12*m+8
    I=list(product(range(5),repeat=m))
    def add(v,w):return tuple(a+b for a,b in zip(v,w))
    deriv=[[(tuple(t-(l==j) for l,t in enumerate(i)),-v*i[j]) for i,v in coef.items() if i[j]] for j in range(m)]
    # Sparse application of R^L. All values carry the same positive factor.
    @lru_cache(None)
    def red(idx):
        j=next((i for i,e in enumerate(idx) if e>=5),None)
        if j is None:return {idx:Univar([6**L]).left_shift(2*L)}
        rest=list(idx);rest[j]-=5
        C={}
        for key,c in deriv[j]:
            for h,z in red(add(rest,key)).items():
                C[h]=C.get(h,Univar([]))+z.right_shift(2)*(c/6)
        return C
    @lru_cache(None)
    def tr(idx):
        return sum((red(add(idx,g)).get(g,Univar([])) for g in I),Univar([]))
    @lru_cache(None)
    def ent(idx):
        t=tr(idx)
        return t,t.left_shift(1)-sum((w*tr(add(idx,a)) for a,w in coef.items()),Univar([]))
    out=[]
    for i in range(2):
        H=[[ent(add(a,b))[i] for a in I] for b in I]
        sig,s=signature(H)
        out.append([sig,s])
    score=sum(sig for sig,_ in out)
    assert score>=0
    return score>0,out

if __name__=='__main__':
    import json,sys
    from pathlib import Path
    x,y=S.symbols('x y',real=True)
    examples=[]
    for target in [S.Rational(63,100),S.Rational(2,3),S.Rational(7,10)]:
        # A compressed three-leaf hub of dimension 2 has slack 2-3p.
        for variables,eqs in [([x],[x*x+3*target-2]),([x,y],[x*x+y*y+3*target-2])]:
            feasible,trace=price_residual(variables,eqs)
            assert feasible==(3*target<=2)
            examples.append(dict(p=str(target),m=len(variables),signs=trace,passes=feasible))
    for n,d in [(1,1),(1,2),(2,3),(3,5)]:
        var,eq=residual(n,d,S.Rational(2,3))
        assert len(var)==2*d*d+(7*n+1)*d+n*n+2*n
        assert all(S.Poly(a,*var).total_degree()<=2 for a in eq)
    file=Path('certificates/signs.json')
    text=json.dumps(examples,indent=1)+'\n'
    if '--write' in sys.argv:file.write_text(text)
    assert file.read_text()==text
    print('Six sign decisions of orders 5 and 25, including a multiple root and a circle; four unreduced residual panels')
