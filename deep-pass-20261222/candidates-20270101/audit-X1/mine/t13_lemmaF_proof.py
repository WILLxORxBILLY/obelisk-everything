# Independent check of each step of the Lemma F proof (commit 211a7925c), including boundary cases
import numpy as np, mpmath as mp
rng = np.random.default_rng(4242)
def randorth(n): q, r = np.linalg.qr(rng.normal(size=(n,n))); return q*np.sign(np.diag(r))
worst = dict(cayley=0, comp=0, GGt=0, NNt=0, normN=0, chain1=0, chain2=0, lemma=0, id1=0, id2=0)
cnt = 0
for trial in range(3000):
    n = int(rng.integers(1, 10)); Q = randorth(n)
    kind = trial % 6
    p = rng.uniform(0,1,n)
    if kind == 1: p = rng.choice([0.0, 1.0], n)             # projector (eigenvalues exactly 0/1)
    if kind == 2: p = np.where(rng.uniform(size=n) < 0.5, 1.0, rng.uniform(0, 1e-6, n))
    if kind == 3: p = np.ones(n)                              # P = I
    P = Q @ np.diag(p) @ Q.T; P = (P+P.T)/2
    Bm = rng.normal(size=(n,n)); Bm = Bm - Bm.T
    A = Bm * 10**rng.uniform(-3, 2.5) / max(np.linalg.norm(Bm, 2), 1e-300) if n > 1 else np.zeros((1,1))
    if kind == 4: A = np.zeros((n,n))
    I = np.eye(n); M = P + A; B = I + A
    # step 1 identity (block Hadamard / Schur)
    l = np.linalg.slogdet(I + M@M.T)[1]; r = np.linalg.slogdet(B)[1] + np.linalg.slogdet(B.T + P@np.linalg.solve(B, P))[1]
    worst['id1'] = max(worst['id1'], abs(l-r))
    C = np.linalg.solve(I + A, I - A); worst['cayley'] = max(worst['cayley'], np.abs(C@C.T - I).max())
    keep = p > 0
    if keep.sum() == 0: continue
    V = Q[:, keep]; D = np.diag(p[keep]); k = D.shape[0]; Ik = np.eye(k)
    G = V.T @ np.linalg.solve(B, V)
    # step 2 identities
    l2 = np.linalg.slogdet(B.T + P@np.linalg.solve(B, P))[1]; r2 = np.linalg.slogdet(B)[1] + np.linalg.slogdet(Ik + D@G@D@G.T)[1]
    worst['id2'] = max(worst['id2'], abs(l2-r2))
    # step 3: ||2G - I|| <= 1, GG^T <= sym G, ||G|| <= 1
    worst['comp'] = max(worst['comp'], np.linalg.norm(2*G - Ik, 2) - 1)
    worst['GGt'] = max(worst['GGt'], np.linalg.eigvalsh(G@G.T - (G+G.T)/2).max())
    # step 4
    Dh = np.sqrt(D); N = Dh@G@Dh
    worst['NNt'] = max(worst['NNt'], np.linalg.eigvalsh(N@N.T - (N+N.T)/2).max())
    worst['normN'] = max(worst['normN'], np.linalg.norm(N, 2) - 1)
    # step 5 chain: det(I+N)^2 >= det(I+3NN^T) >= det(I+NN^T)^2
    a = 2*np.linalg.slogdet(Ik + N)[1]; b = np.linalg.slogdet(Ik + 3*N@N.T)[1]; c = 2*np.linalg.slogdet(Ik + N@N.T)[1]
    worst['chain1'] = max(worst['chain1'], b - a); worst['chain2'] = max(worst['chain2'], c - b)
    worst['lemma'] = max(worst['lemma'], l - np.linalg.slogdet(I + A)[1] - np.linalg.slogdet(I + M)[1])
    cnt += 1
for kk, v in worst.items(): print('%-7s worst %.3e' % (kk, v))
print('cases with nonzero P: %d' % cnt)
