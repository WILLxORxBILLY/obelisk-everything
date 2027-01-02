"""Finite checks for the shared-cut proof, independent of the scalar certificate."""
from itertools import product
from functools import reduce
import numpy as np

rng = np.random.default_rng(126583)


def random_complex(shape):
    return rng.normal(size=shape) + 1j*rng.normal(size=shape)


def adj(x):
    return x.conj().T


def mm(*factors):
    return reduce(lambda x, y: np.einsum("ij,jk->ik", x, y), factors)


def close(x, y, tol=2e-11):
    err = np.max(np.abs(x-y))
    assert err < tol, (err, tol)
    return err


def channel(r_in, r_out, count):
    Q, _ = np.linalg.qr(random_complex((count*r_out, r_in)))
    return Q.reshape(count, r_out, r_in)


def shared_cut():
    D, k = 8, 3
    enc, dec = channel(D,k,4), channel(k,D,3)
    X = sum(np.outer(a.T.ravel(), a.T.ravel().conj()) for a in enc)
    Y = sum(np.outer(b.conj().ravel(), b.ravel()) for b in dec)
    xx = X.reshape(D,k,D,k)
    yy = Y.reshape(D,k,D,k)
    close(np.trace(xx, axis1=1, axis2=3), np.eye(D))
    close(np.trace(yy, axis1=0, axis2=2), np.eye(k))
    probs = []
    for u in range(D):
        total = 0.0
        for v in range(D):
            W = np.zeros((D,D),complex)
            for i in range(D):
                W[i^u,i] = (-1)**bin(i&v).count("1")
            p = sum(abs(np.trace(mm(adj(W), b, a)))**2 for a in enc for b in dec)/D**2
            WT = np.kron(W.T, np.eye(k))
            close(p, np.trace(mm(X,WT,Y,adj(WT)))/D**2)
            total += p
        close(total, sum(np.trace(mm(xx[i,:,i,:],yy[i^u,:,i^u,:])) for i in range(D))/D)
        assert total <= k/D + 1e-12
        probs.append(total)
    close(sum(probs), 1)
    print(f"D={D}, k={k}: both marginals, {D**2} Bell probabilities and {D} shift sums passed.")


def derivatives(n):
    D = 2**n
    P = np.diag([1,-1])
    I = np.eye(2)
    paulis = (np.array([[0,1],[1,0]]), np.array([[0,-1j],[1j,0]]))
    G = [reduce(np.kron,[P]*i+[p]+[I]*(n-i-1))
         for i in range(n) for p in paulis]
    U, degree, masks = [], [], []
    for mask in product([0,1], repeat=2*n):
        if sum(mask)%2:
            continue
        U.append(reduce(mm, [g for g,keep in zip(G,mask) if keep], np.eye(D))/np.sqrt(D))
        degree.append(sum(mask))
        masks.append(mask)
    unit = np.array(U)
    coeff = random_complex((5,len(U)))
    coeff /= np.linalg.norm(coeff)
    tensor = lambda z: np.einsum('at,tij->aij',z,unit)
    def L_and_M(A,Y):
        L = np.einsum('aij,akj->ik', A, A.conj())
        M = np.einsum('aij,akj->ik', Y, A.conj())
        return L, M
    def entropy(A):
        values = np.linalg.eigvalsh(L_and_M(A,A)[0])
        return np.sum(values*np.log(values))
    def F(A):
        return entropy(A)-entropy(A.transpose(0,2,1))
    def Hzz(A,Y):
        L,M=L_and_M(A,Y)
        lam,V=np.linalg.eigh(L)
        M=mm(adj(V),M,V)
        out=0j
        for i,x in enumerate(lam):
            for j,y in enumerate(lam):
                ratio=1/x if i==j else (np.log(x)-np.log(y))/(x-y)
                out += ratio*M[i,j]*M[j,i]
        return out
    A=tensor(coeff)
    initial=F(A)
    energy=sum(np.sum(np.abs(mm(g,a)-mm(a,g))**2)
               for a in A for g in G)/4
    close(energy, np.sum(np.abs(coeff)**2*np.array(degree)))
    cap=1.91227328896*np.log(2)
    correction=0
    max_derivative_error=0
    for j in range(2*n):
        mask=np.array(masks)[:,j]
        X,Y=tensor(coeff*(1-mask)),tensor(coeff*mask)
        ej=np.sum(np.abs(Y)**2)
        correction+=ej-ej**2/3
        close(F(X+Y),F(X-Y))
        assert abs(F(X+Y)-F(X+1j*Y)) <= 2*cap*(ej-ej**2/3)+1e-12
        A=X+(.32+.21j)*Y
        fzz=Hzz(A,Y)-Hzz(A.transpose(0,2,1),Y.transpose(0,2,1))
        assert abs(fzz) <= cap*(ej-abs(np.vdot(A,Y))**2/np.vdot(A,A).real)+1e-12
        step=.001
        f=lambda z:F(A+z*step*Y)
        real=(f(1)+f(-1)-f(1j)-f(-1j))/(4*step**2)
        imag=-(f(1+1j)+f(-1-1j)-f(1-1j)-f(-1+1j))/(8*step**2)
        err=close(real+1j*imag,fzz,3e-6)
        max_derivative_error=max(max_derivative_error,err)
        coeff *= 1j**mask
    close(F(tensor(coeff)), -initial)
    assert abs(initial) <= cap*correction+1e-12
    print(f"{2*n} Majoranas: reversion, signs, energy, bounds passed. "
          f"Max finite-difference discrepancy {max_derivative_error:.3g}.")


if __name__ == "__main__":
    shared_cut()
    for n in (2,3,4):
        derivatives(n)
