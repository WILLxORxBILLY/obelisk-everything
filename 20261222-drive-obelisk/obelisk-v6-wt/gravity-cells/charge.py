"""Post-protocol signed-slot variant. Python 3, SymPy and the local emit arms.

Slot storage and single final readout replace the original neutral update.
The chart, signed field F_vr = Q/r^2, Maxwell normalisation and Einstein
stress comparison are hypotheses. Geometrised units G=c=1, signature -+++.
"""
from fractions import Fraction as Fr
from itertools import product
import sympy as s
import emit


def verify(expr):
    if isinstance(expr, s.MatrixBase):
        for x in expr:
            verify(x)
    elif s.simplify(expr) != 0:
        raise AssertionError(expr)


def slots():
    # Use the actual three congruence arms on four Hermitian generators.
    arms = {0: emit.I, 1: emit.arms[0], -1: emit.arms[1]}
    images = {z: [emit.arm(A, H) for H in emit.initial] for z,A in arms.items()}
    def polar(a,b):
        return a[0]*b[1]+a[1]*b[0]-2*(a[2]*b[2]+a[3]*b[3])
    count = 0
    for n in range(1, 7):
        seen = {}
        for k in range(n+1):
            for word in product((-1, 1), repeat=k):
                rows = [[0]*n for _ in range(n)]
                for z in word:
                    for row in rows:
                        row.insert(0,z)
                        if row.pop() != 0:
                            raise AssertionError("overflow")
                if any(row != rows[0] for row in rows):
                    raise AssertionError("unequal registers")
                q = sum(word)
                # Average the matrices first. Polarize the resulting determinant.
                outputs = tuple(tuple(Fr(sum(images[t][j][i] for t in rows[0]), n)
                                      for i in range(4)) for j in range(4))
                if seen.setdefault((k,q), outputs) != outputs:
                    raise AssertionError("order dependence")
                u = Fr(k,n) - Fr(q*q,n*n)
                if u < 0:
                    raise AssertionError("negative variance")
                for A, X in zip(emit.initial, outputs):
                    a,b,p,z = A
                    if X != (a+2*Fr(q,n)*p+Fr(k,n)*b, b, p+Fr(q,n)*b, z):
                        raise AssertionError("signed output mismatch")
                    for B, Y in zip(emit.initial, outputs):
                        if polar(X,Y)-polar(A,B) != 2*u*A[1]*B[1]:
                            raise AssertionError((n,word,A,B))
                count += 1
    print(count, "ordered histories, 1<=n<=6, 0<=k<=n. All 16 polarized entries per history.")
    print("Gain k/n - q^2/n^2. No order effect. The unaveraged sign is not determined by the metric.")
    h, n = s.symbols("h n", positive=True)
    k, q = s.symbols("k q", real=True)
    verify(k/n - q**2/n**2 - (2*(h*k/2)/(n*h) - (h*q)**2/(n*h)**2))
    print("For r=h*n, M=h*k/2 and Q=h*q, gain = 2M/r - Q^2/r^2.")


def tensor_test():
    v, th, phi = s.symbols("v theta phi", real=True)
    r = s.Symbol("r", positive=True)
    x, D = (v,r,th,phi), range(4)
    M,Q = (s.Function(name)(v) for name in ("M","Q"))
    u = 2*M/r - Q**2/r**2
    g = s.diag(u-1, 0, r**2, r**2*s.sin(th)**2)
    g[0,1] = g[1,0] = 1
    inv = g.inv()
    C = {(a,b,c): s.factor(sum(inv[a,i]*(g[i,c].diff(x[b])+g[i,b].diff(x[c])
                                    -g[b,c].diff(x[i])) for i in D)/2)
         for a,b,c in product(D, repeat=3)}
    def ric(b,d):
        return s.simplify(sum(C[a,b,d].diff(x[a])-C[a,b,a].diff(x[d]) for a in D)
            + sum(C[a,a,i]*C[i,b,d]-C[a,d,i]*C[i,b,a] for a,i in product(D,repeat=2)))
    Ric = s.Matrix(4,4,ric)
    scale = (inv*Ric).trace()
    verify(scale)
    F = s.zeros(4)
    F[0,1], F[1,0] = Q/r**2, -Q/r**2
    FF = inv*F*inv
    for a,b,c in product(D, repeat=3):
        verify(F[b,c].diff(x[a])+F[c,a].diff(x[b])+F[a,b].diff(x[c]))
    volume = r**2*s.sin(th)
    verify(volume**2+g.det())
    J = s.Matrix([sum((volume*FF[a,b]).diff(x[a]) for a in D)/(4*s.pi*volume)
                  for b in D])
    verify(J-s.Matrix([0,-Q.diff(v)/(4*s.pi*r**2),0,0]))
    verify(sum((volume*J[i]).diff(x[i]) for i in D))
    print("dF=0. With div_a F^{ab}=4 pi J^b, J^r=-Q'/(4 pi r^2), all others zero. div J=0.")
    # Covariant stress tensors. EM energy density Q^2/(8 pi r^4).
    S = F * inv * F.T
    em = (S-g*(inv*S).trace()/4)/(4*s.pi)
    verify(inv*em-Q**2/(8*s.pi*r**4)*s.diag(-1,-1,1,1))
    density = (M.diff(v)-Q*Q.diff(v)/r)/(4*s.pi*r**2)
    dust = s.diag(density,0,0,0)
    verify(Ric-g*scale/2-8*s.pi*(em+dust))
    print("Scalar curvature zero. All 16 Einstein residuals vanish for EM + rho dv^2.")
    print("rho=(M'-Q Q'/r)/(4 pi r^2). Dust positivity iff r M' >= Q Q'.")
    def div(T):
        T = (inv*T).applyfunc(s.factor)
        return s.Matrix([sum(T[a,b].diff(x[a]) for a in D) +
                         sum(C[a,a,i]*T[i,b]-C[i,a,b]*T[a,i] for a,i in product(D,repeat=2))
                         for b in D])
    verify(div(em)-F*J)
    verify(div(dust)+F*J)
    verify(div(em+dust))
    print("Mixed divergences: EM = F_bc J^c = -Q Q' dv/(4 pi r^4), dust = opposite. Total conserved.")
    # Smooth aligned histories with dk/dv=1, h=1, k=q=3 and n=4 locally.
    gain = Fr(3,4)-Fr(9,16)
    balance = Fr(1,2)-Fr(3,4)
    if not (gain > 0 and balance < 0):
        raise AssertionError("missing control")
    print("Control: aligned smooth history at n=4, k=q=3, h=k'=q'=1 gives gain",
          gain, "but M'-Q Q'/r =", balance, "<0.")
    print("The finite slots supply no differentiable current or mechanism enforcing dust positivity.")


if __name__ == "__main__":
    print("SymPy", s.__version__)
    slots()
    tensor_test()
    print("All exact checks passed.")
