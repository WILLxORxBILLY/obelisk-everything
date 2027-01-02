# X3-t36 (auditor). Party orders and non-consecutive parties, done on the state vector itself:
#  (1) reordering consecutive blocks = explicit fermionic mode permutation (Koszul signs), compared with
#      register swap x (-1)^{P_X P_Y}, and with the local-phase form i^{P_X} i^{P_Y} i^{-(P_Z xor p)};
#      Z and all purities equal across the six block orders;
#  (2) interleaved parties: fermionic convention = fermionic relabeling of the STATE into party order
#      (not rebuilt from the covariance), vs det K' built with INTERLEAVED projectors on the original
#      index order; control = plain qubit regrouping of the JW image in the original order.
import numpy as np, itertools
from flib import *
rng = np.random.default_rng(36)
def parity_bits(idx_bits): return sum(idx_bits) % 2
# (1) block reordering
dev_sign = dev_loc = dev_Z = 0
for dims in [(1, 1, 1), (2, 1, 2), (1, 2, 2), (2, 2, 1)]:
    M = sum(dims); blocks = []; s = 0
    for d in dims: blocks.append(list(range(s, s + d))); s += d
    for t in range(4):
        p = t % 2; psi = gaussian_ground(M, rng, parity=p)
        Zs = []; Es = []
        for perm in itertools.permutations(range(3)):
            order = sum((blocks[k] for k in perm), [])
            new = fermionic_relabel(psi, M, order)
            Tn = new.reshape([2 ** dims[k] for k in perm])
            # undo the register order so that (A,B,C) axes are in canonical position, no signs
            inv = np.argsort(perm); Tc = np.transpose(Tn, inv).reshape(-1)
            # predicted: psi * prod over block pairs (X before Y originally, Y before X now) of (-1)^{P_X P_Y}
            pred = np.zeros_like(psi); pred_loc = np.zeros_like(psi)
            for i in range(2 ** M):
                bits = occ_bits(i, M); P = [sum(bits[j] for j in blocks[k]) % 2 for k in range(3)]
                sg = 1
                for x in range(3):
                    for y in range(x + 1, 3):
                        if list(perm).index(x) > list(perm).index(y): sg *= (-1) ** (P[x] * P[y])
                pred[i] = sg * psi[i]
                # local-phase form for each inverted pair (X,Y) with third party Z
                ph = 1
                for x in range(3):
                    for y in range(x + 1, 3):
                        if list(perm).index(x) > list(perm).index(y):
                            z = 3 - x - y; ph *= (1j) ** P[x] * (1j) ** P[y] * (1j) ** (-((P[z] + p) % 2))
                pred_loc[i] = ph * psi[i]
            dev_sign = max(dev_sign, np.abs(Tc - pred).max()); dev_loc = max(dev_loc, np.abs(Tc - pred_loc).max())
            Zs.append(Z_literal(Tc, 2 ** dims[0], 2 ** dims[1], 2 ** dims[2]).real)
            # also contract in the reordered register order with roles kept: parties (A,B,C) = axes inv
            Zs.append(Z_literal(np.transpose(Tn, inv).reshape(-1), 2 ** dims[0], 2 ** dims[1], 2 ** dims[2]).real)
        dev_Z = max(dev_Z, (max(Zs) - min(Zs)) / min(Zs))
print('(1) fermionic block reordering = register swap x (-1)^{P_X P_Y}: max dev %.1e; = local phases i^{P_X} i^{P_Y} i^{-(P_Z xor p)}: max dev %.1e; Z spread over the 6 orders %.1e'
      % (dev_sign, dev_loc, dev_Z))
# (2) interleaved parties
wf = 0; gaps = []; n = 0
for trial in range(16):
    M = 5 if trial < 10 else 6
    psi = gaussian_ground(M, rng, parity=trial % 2); G = covariance(psi, M)
    modes = list(rng.permutation(M))
    if M == 5: A, B, C = sorted(modes[:2]), sorted(modes[2:4]), sorted(modes[4:])
    else: A, B, C = sorted(modes[:2]), sorted(modes[2:4]), sorted(modes[4:])
    if A == list(range(min(A), min(A) + len(A))) and B == list(range(min(B), min(B) + len(B))) and C == list(range(min(C), min(C) + len(C))):
        continue  # skip accidentally consecutive
    order = A + B + C
    new = fermionic_relabel(psi, M, order)
    z_f = Z_literal(new, 2 ** len(A), 2 ** len(B), 2 ** len(C)).real
    # det K' on the ORIGINAL index order of A u B (interleaved), with interleaved projectors
    AB = sorted(A + B); idx = [2 * m + k for m in AB for k in (0, 1)]
    Gab = G[np.ix_(idx, idx)]
    PA = np.diag([1.0 if (i // 2) in [AB.index(m) for m in A] else 0.0 for i in range(len(idx))]); PB = np.eye(len(idx)) - PA
    wf = max(wf, abs(np.linalg.det(Kp(Gab, PA, PB)) / 4 ** (len(A) + len(B)) / z_f - 1))
    z_q = Z_literal(qubit_regroup(psi, M, order), 2 ** len(A), 2 ** len(B), 2 ** len(C)).real
    gaps.append(abs(z_q / z_f - 1)); n += 1
print('(2) interleaved parties, %d states: fermionic convention (state relabelled) vs det K\' with interleaved projectors: max rel diff %.1e' % (n, wf))
print('    control (plain qubit regrouping of the JW image): relative gap from the fermionic value: max %.3f, median %.3f, zero-gap cases %d'
      % (max(gaps), float(np.median(gaps)), sum(g < 1e-10 for g in gaps)))
