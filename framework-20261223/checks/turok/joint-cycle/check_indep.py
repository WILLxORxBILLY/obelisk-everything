"""Independent replay of Common_9's lam, hol, loop4, both, same from replay.json.
Piece H with 2x2 complex Pauli matrices (X, Y, Z all anticommute); piece P with F2 turns and the reordering sign."""
import json, itertools, numpy as np
D = json.load(open('replay.json')); R = D['reads']; names = D['cases']; bad = 0
X = np.array([[0, 1], [1, 0]], complex); Y = np.array([[0, -1j], [1j, 0]]); Z = np.diag([1, -1]).astype(complex); G = [X, Y, Z]
I2 = np.eye(2)
for i, nm in enumerate(names):
    if nm.startswith('h'):
        s = [(-1) ** int(ch) for ch in nm[1:]]
        e = [(s[0]*G[0] + s[1]*G[1]) / 2**.5, (s[2]*G[1] + s[3]*G[2]) / 2**.5, (s[4]*G[0] + s[5]*G[2]) / 2**.5]
        W = lambda w: np.linalg.multi_dot([e[int(c)] for c in w]) if len(w) > 1 else e[int(w)]
        W1, W2 = W('0102'), W('2010')
        assert all(np.allclose(W1 @ g @ W1.conj().T, W2 @ g @ W2.conj().T) for g in G)
        lam = 0 if np.allclose(W1, W2) else 1 if np.allclose(W1, -W2) else None
        L = W('012'); conj = lambda M, k: np.linalg.matrix_power(M, k)
        order = next(k for k in range(1, 9) if all(np.allclose(conj(L, k) @ g @ conj(L, k).conj().T, g) for g in G))
        hol = int(np.prod([-s[0]*s[1], -s[2]*s[3], -s[4]*s[5]]) == -1)
        got = (lam, hol, int(order == 4))
        want = (R['lam'][i], R['hol'][i], R['loop4'][i])
    else:
        cmp, run = nm[1:].split('_'); c = list(map(int, cmp))
        Bm = {}
        for (a, b), v in zip([(0, 1), (0, 2), (0, 3), (1, 2), (2, 3), (1, 3)], c): Bm[a, b] = Bm[b, a] = v
        idx = {'a': 1, 'b': 2, 'c': 3}
        def go(r):
            T = {0}; ok = 1
            for l in r:
                k = idx[l]; cr = sum(Bm.get((m, k), 0) for m in T) % 2
                if cr: T = T ^ {k}
                else: ok = 0
            return T, ok
        (T1, o1), (T2, o2) = go(run), go(run[::-1])
        both = o1 * o2; same = int(both and T1 == T2)
        lam = int(same and (c[3] + c[4] + c[5]) % 2 == 1)    # reversing three anticommuting-or-not letters: (-1)^(number of other pairs)
        got = (both, same, lam); want = (R['both'][i], R['same'][i], R['lam'][i])
    if got != want: bad += 1; print('MISMATCH', nm, got, want)
print('cases', len(names), 'mismatches', bad)
