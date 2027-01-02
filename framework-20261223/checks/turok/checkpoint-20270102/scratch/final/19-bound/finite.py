"""Everything built from the record's gates U = (1 + iW)/sqrt2, W a signed word, has finite order.
Count the elements (up to an overall phase) for one and two places, and the largest order.  """
import numpy as np, itertools
I=np.eye(2); X=np.array([[0,1],[1,0]]); Z=np.diag([1,-1]); Y=1j*X@Z
P={'I':I,'X':X,'Y':Y,'Z':Z}
def key(M):
    k=np.argmax(np.abs(M.ravel())>1e-9); ph=M.ravel()[k]/abs(M.ravel()[k]); return tuple(np.round((M/ph).ravel(),6)+0)
for n in (1,2):
    labels=[''.join(t) for t in itertools.product('IXYZ',repeat=n) if set(t)!={'I'}]
    W=[np.array([[1]]) for _ in labels]
    for i,l in enumerate(labels):
        M=np.array([[1]])
        for c in l: M=np.kron(M,P[c])
        W[i]=M
    gens=[(np.eye(2**n)+1j*w)/np.sqrt(2) for w in W]
    seen={key(np.eye(2**n))}; todo=[np.eye(2**n,dtype=complex)]
    while todo:
        M=todo.pop()
        for g in gens:
            N=g@M; k=key(N)
            if k not in seen: seen.add(k); todo.append(N)
    print('%d place(s): %d elements up to an overall phase'%(n,len(seen)))
    def order(M):     # smallest k with M^k a multiple of the identity
        A=M.copy()
        for k in range(1,200):
            if np.allclose(A,A[0,0]*np.eye(len(A)),atol=1e-6) and abs(A[0,0])>1e-6: return k
            A=A@M
        return None
    rng=np.random.default_rng(1); worst=0
    for t in range(300):
        M=np.eye(2**n,dtype=complex)
        for _ in range(rng.integers(1,12)): M=gens[rng.integers(len(gens))]@M
        worst=max(worst,order(M))
    print('   largest order (up to phase) among 300 random products: %d'%worst)
print('known: the Clifford group has 24 and 11520 elements up to phase for one and two places')
