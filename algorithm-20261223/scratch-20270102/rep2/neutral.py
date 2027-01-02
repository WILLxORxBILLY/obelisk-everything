import itertools, numpy as np
cls_ok=all(len({tuple(s[i]^s[0] for i in range(1,n)) for s in itertools.product((0,1),repeat=n)})==2**(n-1) and
           all((tuple(s[i]^s[0] for i in range(1,n))==tuple(t[i]^t[0] for i in range(1,n)))==(s==t or s==tuple(1-x for x in t))
               for s in itertools.product((0,1),repeat=n) for t in itertools.product((0,1),repeat=n)) for n in range(1,7))
Pm={'I':np.eye(2),'X':np.array([[0,1],[1,0]]),'Y':np.array([[0,-1j],[1j,0]]),'Z':np.diag([1,-1])}
def kron(ws):
    M=np.eye(1)
    for w in ws: M=np.kron(M,Pm[w])
    return M
ok=True
for n in (1,2,3):
    C=kron('X'*n)
    for w in itertools.product('IXYZ',repeat=n):
        W=kron(w); inv=np.allclose(C@W@C,W)
        ok&= inv==(sum(c in 'YZ' for c in w)%2==0)
Xex=(np.kron(Pm['X'],Pm['X'])+np.kron(Pm['Y'],Pm['Y'])).real/2
A=np.array([0,1,0,0.]); B=np.array([0,0,1,0.])
ex_ok=np.allclose(Xex,np.outer(A,B)+np.outer(B,A)) and np.allclose(Xex@(A+B),A+B) and np.allclose(Xex@(A-B),-(A-B))
print("route strings: comparisons identify exactly s and its complement, 2^(n-1) classes, n=1..6:",cls_ok)
print("Pauli word survives conjugation by X^n iff #Y+#Z is even, n=1..3:",ok,"| exchange observable has eigenvalues +1, -1 on (A±B):",ex_ok)
