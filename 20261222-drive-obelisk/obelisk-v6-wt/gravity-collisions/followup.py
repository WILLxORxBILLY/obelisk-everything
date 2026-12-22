"""Follow-ups after the registered tests: sign support and the blind direction."""
from itertools import combinations
from clock import flag,tensor,mark
from verify import pairs, gain_readings,dot,col
import sympy as s

def sign_certificate():
    X,Z=flag((0,1,0)),flag((0,0,1))
    I=s.eye(4)
    ops=[mark(tensor(u,v)) for u,v in [(X,I),(Z,I),(I,X),(I,Z),(X,Z)]]
    assert all(M*s.ones(16,1)==s.zeros(16,1) for M in ops)
    for block in [ops,[P*Q+Q*P for P,Q in combinations(ops,2)]]:
        M=s.Matrix.hstack(*(x.reshape(256,1) for x in block))
        pivots=M.T.rref()[1]
        minor=M[list(pivots),:].det()
        assert minor!=0
        print('Independent operators:',len(block),'rows',pivots,'minor',minor)
    # For centered pairwise uncorrelated signs B, E[(1+x.B)^2] = 6
    # for any fixed sign pattern x. A single atom there contributes 36 p.
    assert s.Rational(6,36)<s.Rational(1,4)
    print('Each of four two-sign bins has mass 1/4. At least two atoms each.')

def view():
    d=gain_readings()['units']
    def read(key,axis1,axis2,n):
        M=s.zeros(2)
        wave=col(1,*n)
        assert dot(wave,wave)==0 and axis1.cross(axis2)==n
        for pair,sign in [(pairs[key],1),(pairs['A'],-1)]:
            for p in pair:
                x=p[1:,:]
                y=col(axis1.dot(x),axis2.dot(x))
                M+=sign*(d[int(p[0])]/p[0])*y*y.T/(-dot(wave,p))
        return M-s.eye(2)*M.trace()/2
    x,y,z=s.eye(3).columnspace()
    blank=read('D',x,y,z)
    tilted=read('D',x,-z,y)
    print('A to D at +z:',blank,'at +y:',tilted)
    assert blank==s.zeros(2) and tilted==s.Matrix([[-400,-240],[-240,400]])/17

if __name__=='__main__':
    if not __debug__: raise RuntimeError('Enable assertions')
    sign_certificate()
    view()

