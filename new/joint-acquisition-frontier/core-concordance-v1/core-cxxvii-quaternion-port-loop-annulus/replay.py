import sympy as S
I=S.I;A=S.Matrix([[0,-1],[1,0]]);B=S.diag(I,-I)
assert A*A==B*B==-S.eye(2)
assert A*B==-B*A
F=[sign*C for sign in (1,-1) for C in (S.eye(2),A,B,A*B)]
assert len({tuple(C) for C in F})==8
assert all(any(C*D==E for E in F) for C in F for D in F)
def R(C):
 return S.BlockMatrix([[S.re(C),-S.im(C)],[S.im(C),S.re(C)]]).as_explicit()
Ar=R(A);Br=R(B);K=Ar*Br
assert Ar.T==-Ar and Br.T==-Br and K.T==-K
x=S.Matrix([1,0,0,0]);Q=S.Matrix.hstack(x,Ar*x,Br*x,K*x)
assert Q.T*Q==S.eye(4)
# faithful quaternionic pair and independent Nappe C on 8 real dims.
G=S.diag(Ar,Ar);V=S.diag(Br,Br);C=S.diag(S.eye(4),-S.eye(4))
W=S.BlockMatrix([[S.zeros(4),S.eye(4)],[S.eye(4),S.zeros(4)]]).as_explicit()
assert G*V==-V*G and G*G==V*V==-S.eye(8)
assert G*C==C*G and V*C==C*V and W*C==-C*W and W*W==S.eye(8)
F8=[S.diag(R(P),R(P))*C**a for P in F for a in (0,1)]
assert len({tuple(P) for P in F8})==16
assert all(any(P*Z==E for E in F8) for P in F8 for Z in F8)
# all 4-dimensional matrices commuting with both quaternion units form 4-dimensional real centralizer
entries=S.symbols('z0:16');Z=S.Matrix(4,4,entries);m=S.Matrix(list(Z*Ar-Ar*Z)+list(Z*Br-Br*Z)).jacobian(entries)
assert m.rank()==12
print('Q8 closed port loop group',len(F),'multiplication tests',len(F)**2)
print('faithful real annulus Q8 x C2',len(F8),'multiplication tests',len(F8)**2)
print('real quaternion centralizer dimension',16-m.rank(),'odd sector exchange checks passed')
