# Fork 5:47 AM (06-sprint30b/Fork-0527-to-0547-reconstruction.md, lines 171 to 252): what the center keeps
import random as _rc
_rc.seed(17)
rim = [(Fr(1), Fr(0)), (Fr(0), Fr(1)), (Fr(-1), Fr(0)), (Fr(0), Fr(-1)), (Fr(3, 5), Fr(4, 5)), (Fr(-5, 13), Fr(12, 13))]
n_r = len(rim)
T3 = [[Fr(1)] * n_r, [v[0] for v in rim], [v[1] for v in rim]]
def rank_q(M):
    M = [r[:] for r in M]; rk = 0; cols = len(M[0])
    for c in range(cols):
        piv = next((i for i in range(rk, len(M)) if M[i][c] != 0), None)
        if piv is None: continue
        M[rk], M[piv] = M[piv], M[rk]
        for i in range(len(M)):
            if i != rk and M[i][c] != 0:
                f_ = M[i][c] / M[rk][c]; M[i] = [a - f_ * b for a, b in zip(M[i], M[rk])]
        rk += 1
    return rk
# centre: sum p_i rho(v_i) = I/2 iff sum p_i v_i = 0 (rho = (I + xX + zZ)/2 and I, X, Z independent): the X and Z parts are sum p_i v_i
bal = [Fr(1, 4), Fr(0), Fr(1, 4), Fr(0), Fr(0), Fr(0)]
bal2 = [Fr(0), Fr(1, 3), Fr(0), Fr(1, 3), Fr(1, 6), Fr(1, 6)]
cent = lambda p: (sum(pi * v[0] for pi, v in zip(p, rim)), sum(pi * v[1] for pi, v in zip(p, rim)))
# a question f is recoverable from T p for every population iff f lies in the row span of T: rank test against a kernel witness
f_in = [Fr(2) + Fr(3) * v[0] - v[1] for v in rim]            # in the row span
f_out = [v[0] * v[1] for v in rim]                           # not in it
in_span = lambda f: rank_q(T3 + [f]) == rank_q(T3)
report("Fork 5:47 AM, lines 171 to 252: the centre keeps 3 numbers of a 6-point rim population (rank 3, invisible dimension 6 - 3); a population is balanced exactly when its weighted directions cancel; xz is not in the row span, while 2 + 3x - z is",
       rank_q(T3) == 3 and cent([Fr(1, 2), 0, Fr(1, 2), 0, 0, 0]) == (0, 0) and cent([Fr(1, 6)] * 4 + [Fr(1, 6), Fr(1, 6)]) != (0, 0)
       and in_span(f_in) and not in_span(f_out))
