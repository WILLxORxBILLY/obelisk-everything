"""Rational certificate of rigidity at one resolvent parameter."""
from bloch import s, Q, B, m, k, zz, sig
a=Q(1,3)
eye=s.eye(4)
def l1(mat):
    return sum(abs(x) for x in mat)
def one(v):
    # Row-major vectorization
    x=( (k(B,eye)+a*k(eye,v.T)).inv()*v.reshape(16,1) ).reshape(4,4)
    assert B*x+a*x*v==v
    g=eye-a*x
    assert l1(x)<5 and l1(g)<5 and l1(g.inv())<8
    f=x*g.T
    assert B*f==f.T*B
    return k(eye,f.T)-k(f.T,eye)
def rigid():
    rows=s.Matrix.vstack(*(one(m[z]) for z in zz))
    assert rows*B.reshape(16,1)==s.zeros(64,1)
    aug=rows.col_join(eye.reshape(1,16))
    left=(aug.T*aug).inv()*aug.T
    assert left*aug==s.eye(16)
    c=max(l1(left[:,i]) for i in range(64))
    print('rank',15,'augmented',16,'ceiling of max residual column sum',s.ceiling(c))
    assert c<20
    z=(1,1)
    v=m[z]
    diff=sig[z,0]-v
    assert (v*diff-diff*v)[0,1]==Q(23,1250)
    print('commutator entry',Q(23,1250))
if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('assertions required')
    rigid()
