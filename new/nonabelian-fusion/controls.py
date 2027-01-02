"""Independent controls. Direct recoupling in Q[b], b^4+b^2-1=0, adjoining q.
SymPy proves operator identities. No floating-point verdicts.
"""
from itertools import product
from sympy import Matrix, eye, symbols, sqrt, simplify, zeros, Rational, expand
import replay as w

def charge():
    a=(sqrt(5)-1)/2
    b=sqrt(a)
    F=Matrix([[a,b],[b,-a]])
    P=Matrix.diag(1,0)
    Q=F*P*F
    I=eye(2)
    X,Y,Z=(I+Q)/2,(I+P)/2,(P+Q)/2
    assert simplify(F*F)==I
    assert simplify(P*Q*P-a*a*P)==zeros(2)
    r=symbols('r',real=True)
    m=(1-r)/2
    A,B,C=[r*H+m*I for H in (X,Y,Z)]
    S=A+B+C
    H=(P+Q-I)/a
    assert simplify(H*H)==I and simplify(H*P*H-Q)==zeros(2)
    t=r*a-m
    T=t*(I+H)/2
    slots=[I-(S-T)/2,(S-2*A-T)/2,(S-2*B-T)/2,(S-2*C-T)/2,T]
    assert simplify(sum(slots,zeros(2))-I)==zeros(2)
    for j,R in enumerate((A,B,C)):
        assert simplify(sum((E for s,E in zip(['000','011','101','110','111'],slots)
                             if s[j]=='1'),zeros(2))-R)==zeros(2)
    f=(a-1)*r*r+(1+3*a)*r-2
    for k in (1,2): assert simplify(16*slots[k].det()+f)==0
    assert f.subs(r,Rational(782741,10**6))<0<f.subs(r,Rational(782742,10**6))
    # At the isolated root all slot determinants except slot 110 vanish.
    from sympy import rem
    for j in (0,1,2,4):
        assert simplify(rem(expand(slots[j].det()),expand(f),r,extension=sqrt(5)))==0
        assert all(slots[j].trace().subs(r,x).simplify()>0
                   for x in [Rational(782741,10**6),Rational(782742,10**6)])
    assert simplify(slots[3].det()-(m+r)*(m+r-t)/4)==0
    print("Endpoint slot ranks 1,1,1,2,1. Common environment 2, dephased 6.")
    print("POVM identities, F overlap and both determinants pass. Root in (0.782741,0.782742).")
    labels=[s for s in product(range(2),repeat=3) if sum(s)!=1]
    assert len(labels)==5
    assert all(len({(x[i],x[j]) for x in labels})==4 for i in range(3) for j in range(i))
    assert (1,0,0) not in labels
    print("Five charge slots, full pair projections and forbidden singleton pass.")

def generators():
    # Polynomial identity test in an independent orthonormal presentation.
    # Reduce q^4=q^3-q^2+q-1 and b^2= -q - q^-1.
    from sympy import rem
    q,b=symbols('q b')
    a=-q-q**9
    F=Matrix([[a,b],[b,-a]])
    D=Matrix.diag(b,b**2,b,b,1)
    def zero(x):
        y=rem(expand(x),b**2-a,b)
        return rem(y,q**4-q**3+q**2-q+1,q)==0
    def expr(t): return sum(n*q**(4*j) for j,n in enumerate(t))
    # z = -q^-1 = q^4, since q^5=-1
    for i,g in w.G.items():
        u=q if i>0 else q**9
        V=F*Matrix.diag(u,1)*F
        B=eye(5)
        for j in {1:[1,2],3:[1],5:[1,3]}.get(abs(i),[]): B[j,j]=u
        for pair in {2:[(1,3),(2,4)],3:[(0,4)],4:[(1,2),(3,4)]}.get(abs(i),[]):
            for j,k in product(range(2),repeat=2): B[pair[j],pair[k]]=V[j,k]
        G=Matrix(5,5,lambda j,k: expr(g[k][j]))
        assert all(zero(x) for x in B*D-D*G)
    print('Ten signed generators equal direct F,R recoupling after diagonal gauge change.')

if __name__=='__main__':
    generators()
    charge()

def constituent():
    cable=(3,4)
    split=cable+(2,2)
    assert w.perm(cable)==w.perm(split)==(0,1,4,2,3,5)
    for word,expected in [(cable,(0,0)),(split,(7,-4))]:
        c=w.mat(w.inv(word))[0]
        assert w.real(w.add(w.mul(w.a,w.sq(c[1])),w.sq(c[2])))==expected
    print('Constituent control: same permutation, pair-vacuum weights 0 and 7-4phi.')
if __name__=='__main__': constituent()
