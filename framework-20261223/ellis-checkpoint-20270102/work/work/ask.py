"""Step 76's 'count the asker in' as two qubits, next to a collapse. World cell first, asker cell second."""
import numpy as np
I = np.eye(2); X = np.array([[0, 1], [1, 0]]); Z = np.diag([1, -1]); Y = 1j * X @ Z
k = np.kron; ev = lambda r, A: round(float(np.trace(r @ A).real), 12) + 0.0
f, g, beta, alpha = k(Z, I), k(X, I), k(I, Z), k(I, X)
a = 1j * f @ g @ alpha; a = a if np.allclose(a @ a, -np.eye(4)) else 1j * a      # the act f+g+alpha; squares to -1
assert np.allclose(a @ a, -np.eye(4))
U = (np.eye(4) + a) / np.sqrt(2); assert np.allclose(U @ U.conj().T, np.eye(4))
psi = np.zeros(4, complex); psi[0] = 1; r0 = np.outer(psi, psi.conj())           # f = +1 and beta = +1 held
def show(name, r):
    print(f"{name:34s} f={ev(r,f):+.0f} g={ev(r,g):+.0f} beta={ev(r,beta):+.0f} alpha={ev(r,alpha):+.0f}  g*alpha={ev(r,g@alpha):+.0f} f*beta={ev(r,f@beta):+.0f}  purity={ev(r,r):.2f}")
show("before", r0); r1 = U @ r0 @ U.conj().T; show("after the act (step 76)", r1)
# a collapse on g: one outcome is recorded, coherence between outcomes is gone
P = [(np.eye(4) + s * g) / 2 for s in (1, -1)]; mix = sum(p @ r1 @ p for p in P); show("after a collapse, outcome unread", mix)
show("after a collapse, outcome g=+1", P[0] @ r1 @ P[0] / np.trace(P[0] @ r1).real)
back = lambda r: np.linalg.matrix_power(U, 3) @ r @ np.linalg.matrix_power(U, 3).conj().T
print("three more firings: act world returns:", np.allclose(back(r1), r0), "| collapsed world returns:", np.allclose(back(mix), r0))
print("reading that tells them apart: f*beta =", ev(r1, f @ beta), "against", ev(mix, f @ beta))
