"""Independent rational functions checked with SymPy. No rounding."""
import sympy as S
def zero(x):
    if isinstance(x,S.MatrixBase):
        for a in x: zero(a)
    else: assert S.cancel(x)==0,x
def mat(p,q):
    return d*S.Matrix([[p+q,-2],[2*p*q,-p-q]])/(1+p*q)
def test():
    a,b,u,x,L=S.symbols('a b u x L',positive=True)
    A=mat(-a,b); B=mat(b,a); g=mat(-b,b); h=mat(-a,a)
    for v in (g,h):
        zero(v[0,0])
        zero((v[1,0]-v[0,1])/2-d)
    zero((g-h)[0,1]-2*d*(a*a-b*b)/((1-a*a)*(1-b*b)))
    gap=2*d*(a*a-b*b)/((1-a*a)*(1-b*b))
    sub={a:2*u/(1-u*u),b:2*u**2/(1-u**4)}
    zero(S.cancel(gap.subs(sub)/(d*u**2)).subs(u,0)-8)
    for index,C in enumerate((g,h)):
        w=S.cancel(S.trace(C*(A*B-B*A)))
        P=-A.det()*B.det()*C.det()
        zero(w**2-64*index*P)
        T=S.trace(A*B)*S.trace(B*C)*S.trace(C*A)
        zero(T-8*(1-2*index)*P)
        for i,j in ((A,B),(B,C),(C,A)): zero(S.trace(i*j)**2-4*i.det()*j.det())
        v=S.cancel(P.subs(sub)/(d**6*u**(8-2*index)))
        zero(v.subs(u,0)-256)
    print('Family: exactly one radial gap, asymptotic constants 8, 256, 256, all three contact trace identities.')
    # Two independent lifting parameters for the intrinsic matching criterion.
    p,q,r,z=S.symbols('p q r z')
    def e(a,b): return S.Matrix([[a+b,-2],[2*a*b,-a-b]])
    A=e(p,q); B=e(q,r)
    for C,t in [(e(q,z),1),(e(p,r),-1)]:
        zero(S.trace(A*B)*S.trace(B*C)*S.trace(C*A)+8*t*A.det()*B.det()*C.det())
        zero(S.trace(C*(A*B-B*A))**2+32*(1-t)*A.det()*B.det()*C.det())
    print('Unrestricted slopes: both incidence types and both polynomial tests.')
    # The rank-one defect on a binary fibre, in the counting law and general p.
    p=S.symbols('p',positive=True)
    P=S.Matrix([[p,1-p],[p,1-p]])
    T=S.diag(1,-1)
    zero(P*T*T*P-(P*T*P)**2-4*p*(1-p)*P)
    # Coordinate change for the negative control.
    phi=2*S.exp(-S.log(2)/x**2)
    zero(phi**2/4-S.exp(-2*S.log(2)/x**2))
    # In physical depth the analytic superattractor halves depth and squares u.
    v=S.exp(-L/d)
    zero(v.subs(d,d/2)-v**2)
    print('Weighted two-point defect, flat relabeling, autonomous graph equation.')
d=S.symbols('d',positive=True)
if __name__=='__main__': test()
