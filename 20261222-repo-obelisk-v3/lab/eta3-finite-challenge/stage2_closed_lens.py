"""Exact fixed-anchor point test. Sweeping one anchor is NOT an entire lens exclusion."""
import sympy as s


def fixed_anchor(anchor, C, p, q, rhs, gamma, *, relax=False):
    """Eliminate both real weak diagonals. gamma=None means a free-edge test.

    For p!=q, a free-edge test is only a necessary relaxation, never feasibility.
    Off equality, an exact invocation supplies the complex trial gamma and tests the
    UNDIVIDED equation. Region implementations may instead keep gamma in a disk.
    """
    h=s.Rational(3,2); eye=s.eye(2); assert anchor==anchor.H
    if p==q and rhs!=0:return 'excluded'
    if gamma is None and p!=q and not relax:raise ValueError('nonzero gap requires a coupled edge or an explicitly relaxed test')
    if gamma is not None and (abs(gamma)>h or s.simplify(s.I*(q-p)*gamma-rhs)!=0):return 'excluded'
    ss=[]
    for sign in (1,-1):
        M=h*eye+sign*anchor
        if min(M[0,0],M[1,1],M.det())<0:return 'excluded'
        V=M.pinv() if M.det()==0 else M.inv()
        if ((eye-M*V)*C).applyfunc(s.simplify)!=s.zeros(2):return 'excluded'
        ss.append(C.H*V*C)
    A,B=ss; r1,r2=(2*h*eye-A-B).diagonal()
    if min(r1,r2)<0:return 'excluded'
    length=abs(A[0,1]+B[0,1]) if gamma is None else abs(gamma-A[0,1])+abs(gamma+B[0,1])
    if s.simplify(length**2-r1*r2)>0:return 'excluded'
    return 'relaxation survives' if gamma is None and p!=q else 'fixed-anchor completion exists'


if __name__=='__main__':
    z=s.zeros(2); e=s.Rational(1,10**10); r=s.I*e/2
    assert fixed_anchor(z,z,0,e,r,s.Rational(1,2))=='fixed-anchor completion exists'
    assert fixed_anchor(z,z,0,e,r,None,relax=True)=='relaxation survives'
    assert fixed_anchor(z,z,0,0,r,None)=='excluded'
    assert fixed_anchor(s.diag(s.Rational(3,2),-s.Rational(3,2)),s.eye(2),0,0,0,None)=='excluded'
    assert fixed_anchor(s.diag(s.Rational(3,2),-s.Rational(3,2)),z,0,0,0,None)=='fixed-anchor completion exists'
    print('Passed near-equality nonzero RHS, exact-equality, relaxation and singular-range regressions.')
