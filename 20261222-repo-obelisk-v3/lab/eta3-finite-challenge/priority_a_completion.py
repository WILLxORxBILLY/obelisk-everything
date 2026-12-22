"""Exact one-point full-Schur and Hermitian norm-completion test at diameter 3.

Run python3 priority_a_completion.py (SymPy, without -O).
All parameter decimals and all assertions are exact, not fitted tolerances.
"""
import sympy as sp


def run():
    r = sp.Rational
    h, y, t, R, z = map(r, ('1.5', '1.49432331', '.0036', '.724', '.7'))
    p, q = -t, -t*z*z
    k = 1+p+q
    ds = [1, -k, p, q]; D = sp.diag(*ds)
    H = k + (1+k)**2*y*y
    c = sp.sqrt(t*H/(1+2*(1+k)*y*R-k*R*R))
    B = c*sp.Matrix([[R, R*z], [-1, -z]])
    A = sp.Matrix([[1, (1+k)*y], [(1+k)*y, -k]])
    W = (B.T*A.inv()*B).applyfunc(sp.cancel)
    Q = A.row_join(B).col_join(B.T.row_join(W))
    assert W == -t*sp.Matrix([[1,z],[z,z*z]])
    tau = sp.trace(Q*Q)/2
    assert (Q**3-tau*Q).applyfunc(sp.simplify).is_zero_matrix and tau>0
    j = sp.trace(D*Q**2); ell = sp.trace(D**2)/2
    score = sp.cancel(4*tau**2/(4*ell**2*tau+j**2))
    assert r('10.001174053854021') < score < r('10.001426')
    assert len(set(ds)) == 4
    # Parameterize the generator as iS plus a free real diagonal.
    S=sp.Matrix(4,4,lambda i,j: 0 if i==j else sp.cancel(Q[i,j]/(ds[i]-ds[j])))
    assert S==-S.T and D+sp.I*((sp.I*S)*D-D*(sp.I*S))==Q
    F=S[:2,2:]; g=S[2,3]; f=h*h-y*y; K=F*F.T
    assert S[0,1]==y and g==r(70,51) and (p-q)*g==W[0,1]
    slack=f*sp.eye(2)-K
    assert slack[0,0]>0 and slack.det()>0 and abs(g)<h
    assert k>r('.97555') and max(abs(p),abs(q))<r('.02995') and y>r('1.456')
    assert j**2 < (r('.02995')*2*ell)**2*tau
    # All four individual coordinate row budgets also pass.
    assert all((S*S.T)[i,i]<h*h for i in range(4))
    # A fixed, zero-diagonal trace-norm-one Hermitian separating witness.
    u=sp.Matrix([0,-6,-3,1]); v=sp.Matrix([4,0,-1,-2]);
    area2=u.dot(u)*v.dot(v)-u.dot(v)**2
    witness=sp.I*(u*v.T-v*u.T)/(2*sp.sqrt(area2))
    assert area2==965 and all(witness[i,i]==0 for i in range(4))
    # Pairing numerator is in Q(sqrt(c²)); strict comparison is algebraic.
    pairing=sp.simplify((u.T*S*v)[0]/sp.sqrt(area2))
    assert sp.simplify(sp.trace(witness*sp.I*S)-pairing)==0
    assert pairing>r('1.5224')
    # Exact minimization over real diagonals on this skew slice: d=0 is optimal.
    # Stronger diagnostic: solve for ALL admissible skew weak-edge values g.
    detF=sp.cancel(F.det()); gs=-y*detF/f
    radius2=sp.cancel(h*h*slack.det()/f**2)
    assert radius2>0 and (g-gs)**2>radius2
    Sfree=S.copy(); Sfree[2,3]=gs; Sfree[3,2]=-gs
    E=lambda M:sp.trace(M*M.T)/2
    pf=lambda M:M[0,1]*M[2,3]-M[0,2]*M[1,3]+M[0,3]*M[1,2]
    assert E(Sfree)<2*h*h and h**4-h*h*E(Sfree)+pf(Sfree)**2>0
    norm2=(E(S)+sp.sqrt(E(S)**2-4*pf(S)**2))/2
    print('Formal relaxed score:',score.evalf(17))
    print('p, q, k:',p,q,k,'; imposed S34:',g)
    print('Center and half-width of necessary weak-edge interval:',gs.evalf(12),sp.sqrt(radius2).evalf(12))
    print('Dual pairing:',pairing.evalf(17),'; lower margin > 0.0224')
    print('Exact optimal diagonal-completion norm (decimal):',sp.sqrt(norm2).evalf(17))


if __name__=='__main__':run()
