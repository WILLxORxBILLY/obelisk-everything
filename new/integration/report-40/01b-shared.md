# 40.1B · A shared bit excludes every nine-space

## What is forced

**Theorem 1B.** The retained response spans **at least ten binary dimensions** in every aligned Pauli frame, at every retained rank. Equivalently the message can implement at most six independent sharp Pauli labels, even granting unrelated measurements for incompatible questions. This excludes all senders with seven such labels, with arbitrary complex amplitudes and no circuit restriction.

## What is supplied

Use §40.1. Suppose $\dim H=9$. Let $A,B$ denote its projected spaces and $K_A=\{a:(a,0)\in H\}$, with $K_B$ defined in reverse. These local kernels have dimensions $9-\dim B,9-\dim A$. The pairs in $H$ identify $A/K_A$ isomorphically with $B/K_B$ by projection of the same pair. This is the shared record. The term refers to a necessary linear relation on the support of a response, without a new physical bit.

## Minimum repair and proof

**Reduce by charge.** Each projection has dimension 6, 7 or 8. The polar complement inside the original slot is an anisotropic space by §40.1. Thus in dimension six the projected form has minus type (Walsh sum $-8$), being the perpendicular of an anisotropic pair in a plus space. In dimension seven the radical is a line of value one. In eight the form has plus type. The required signed sums obey
$$
 s_A+s_B\le 4-7P/8\le-52 .
$$
Bound $s_A$ by expanding $f$ on $H$ as a positive character average.

* At dimension eight $s_A\ge -24$ by §40.1. More precisely $s_A\ge-16g_B+P/8$ with $g_B=\sum_{b\in K_B}f(0,b)$. Only characters trivial on $K_B$ contribute, with total weight $g_B/|K_B|$, and the trivial character has positive sign. If the one local direction of $K_B$ is singular then $g_B=1$ and $s_A\ge-8$.
* At seven the Walsh magnitude on $H$ is zero or 32. A contributing character must be negative on a fixed lift of the value-one radical vector, by translation. The weight of such characters is at most half since $f$ there is nonnegative. Thus $s_A\ge-16$.
* At six the magnitude is 64 on characters trivial on $K_B$ and zero elsewhere. Thus $s_A\ge-8g_B$. The three-space $K_B$ contains a singular point other than zero by the degree test. Trivial restrictions therefore have weight at most half and $g_B\le4$. A singular plane would give $g_B\le2$ by §40.1.

Apply the same bounds to $B$. Only $(6,8)$ and $(6,6)$ remain up to order. Each local three-space has no singular plane, and a local line must be skew.

**Strip to two types.** A three-space with no singular plane has polar rank two since a linear form has a zero plane. If its radical is singular the remaining pair must be anisotropic (type X). Otherwise adding the radical to the two generators as needed makes the pair hyperbolic (type Y). Use coordinates with $q_8=\sum_{j=0}^3 x_{2j}x_{2j+1}$ and $q_6=x_0+x_1+\sum_{j=0}^2 x_{2j}x_{2j+1}$. In little-endian integer notation the possible kernels have representatives

| Ambient | X | Y | Skew line L |
|---|---|---|---|
|6|1, 2, 4|4, 8, 1|1|
|8|3, 13, 16|1, 2, 12| |

Indeed split off the nonsingular pair. In its even-dimensional nonsingular complement one can take a partner to the radical vector of polar product one, with partner value zero. For a singular vector adjust the partner by it. For a skew vector any required change can be made with a value-one vector perpendicular to the pair, available in the remaining dimension at least two. Split off this second pair. The remaining complements match by dimension and Walsh sign, since hyperbolic pairs split off until only an anisotropic plane or zero remains. The same partner argument works for L. Thus these coordinate choices lose no case.

**Force one common answer.** Retain the constraint $a\in K_A\iff b\in K_B$ on supported pairs. In $(6,6)$ with at least one X put X first. Bit 3 on the first projection is a nonzero functional modulo its kernel. It must agree with some nonzero functional $\ell$ on the second quotient by the isomorphism above. There are exactly seven choices. Keep this single equality and drop the remaining quotient checks. This gives two L cases, one YY and fourteen shared-bit cases. Relabeling preserves positivity of the character transform, since all characters are tested.

**Integer certificates.** Extend $f$ by zero on $A\times B$ off $H$. Every character still has nonnegative sum against it by restriction. The two functions $1\pm8(-1)^{q_A+q_B}$ also have nonnegative sum against it by the full Gram. Keep the origin and all other pairs passing the specified kernel and bit tests except simultaneous charge zeros. [The bank](certificates/shared.json) gives nonnegative integer coefficients on all characters in lexicographic address order (ordinary binary dot pairing, second index fastest), then the two sign functions in plus, minus order. In each resulting row the origin has value $u$ and **every** other allowed cell has value at most $-d$, with $d>0$ and $5u<312d$. Consequently
$$
             0\le u-d(P-1),\qquad P<317/5<64 .
$$
This contradiction finishes the proof. [shared.py](shared.py) checks all 44,733 allowed cells including origins, using two integer Walsh matrix products per case with absolute sums bounded by nine times the coefficient mass. [Exact margins](data/shared.json) are independent of any symmetry used in search. Even a putative sender with no symmetry must satisfy the comparison.

## Next irreducible reduction

The proof needs a small support span only for the contradiction. An unrestricted sender could have no sharp message Pauli at all. Extending to higher spans requires either new comparisons or a construction. The theorem does not equate a binary support span with Choi rank.
