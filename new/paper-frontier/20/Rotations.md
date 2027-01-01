# Exact cost of completing a cyclic experiment

## The edit rule

Start with one grade loop. Keep all cyclic starts available as separate sign readings. Allow insertion of two consecutive copies of any installed involution at any gap, recursively. Charge the length of the final program. The task is full **linear span of the sign functions** on the live guards, distinct from identifying one guard. This section counts program length, without any assertion about physical repetition.

Let $U$ be the initial rotation span. Let $V$ be its closure under the installed grade action on sign functions. Then
$$
 \boxed{\text{Minimum added calls to span }V=2(\dim V-\dim U).}
$$
Any larger target outside $V$ is impossible under this edit rule.

Indeed a pair cancels as a signed operation. Every old cyclic reading survives. Cutting between the two letters gives exactly one possible extra function, the old reading at that gap precomposed with that actor. The entering and returning signs cancel because the intervening word is a grade loop. All new columns therefore lie in $V$. If the current span is proper, some actor applied to some current reading leaves that span, since otherwise it is invariant. Insert at that gap and increase dimension by exactly one. This gives both the construction and the matching lower bound. It applies to any finite family of signed involutions with an invariant grade domain.

## Which closure occurs on the path?

Write the live guard as $\Gamma x$ on the nonzero symplectic quotient $H$ of dimension $s=d-2$. All nonzero directions occur by the radical lift, and the grade group contains their transvections by [root saturation](../17/Growth.md). A loop sign is a zero-constant binary quadratic $f$ on $H$ with polar form $P$. Assume trace one. Compute trace by summing the polar on the pairs of a symplectic basis, since pulling back the guard contraction along $\Gamma$ gives the inverse symplectic tensor on the quotient. Put $B$ for the symplectic form and define $P(x,y)=B(Ax,y)$.

If $P=B$, every transform differs from $f$ by a linear form. The orbit span contains every linear form. Indeed, with $\ell_v(x)=B(v,x)$,
$$
 f(\tau_v x)+f(x)=\ell_v(x)\ell_{Av}(x)+f(v)\ell_v(x).
$$
There is a nonzero singular $v$ for $f$ in dimension at least four, by taking two independent orthogonal vectors and their sum. The difference is then $\ell_v$. Transvections are transitive on nonzero vectors. Thus $\dim V=s+1$. This case can have trace one only when $s/2$ is odd.

Otherwise $A$ is nonscalar, since $P=0$ would give zero trace. Pick $v$ with $v,Av$ independent, possible since an endomorphism preserving every line is scalar. They are orthogonal by alternation. Move the ordered pair to any independent orthogonal pair $u,w$. This is possible by first mapping $v$ to $u$ via transvections, then mapping the partner while fixing $u$. For two possible partners pairing to one, use the transvection in their sum. If they pair to zero and are distinct, choose an intermediate partner orthogonal to $u$ pairing to one with both. The three linear requirements are consistent even if the partners sum to $u$. This gives a two-step path.

Hence $V$ contains $\ell_u\ell_w+f(v)\ell_u$ for all such pairs. Replace $w$ by $w+u$ and add to recover $\ell_u$, then recover the product. These products and the linear forms span the trace hyperplane. In symplectic coordinates only paired products are missing, and a sum of two paired products follows by expanding the product for the orthogonal pair of sums across their two planes. The original $f$ supplies the missing dimension. Thus $\dim V=s(s+1)/2$. This classifies the closure for path trace words, since all cyclic starts are conjugates.

## Exact controls and a failed stronger claim

At dimension twelve use [the earlier eleven guards](../18/Controller.md). Evaluate rank on a basis of the ten-dimensional live hyperplane and all pair sums. Polarization recovers all 55 coefficients. The [completion search](complete.py) cross-checks these evaluations against direct hit-by-hit replay.

| Initial word | Rotation rank | Missing | Added calls | Final length |
|---|---:|---:|---:|---:|
| Tree witness | 45 | 10 | 20 | 131 |
| Four-sweep witness | 52 | 3 | 6 | 163 |

Both initial ranks exceed eleven, excluding the exceptional polar. [The insertion ledger](completion.json) gives positions in the current word and the repeated actor, both zero-based. These are optimal **for pair insertion**.

Allowing other edits changes the answer. Commuting independent neighbors preserves the signed operation. The braid $aba=bab$ for comparing actors follows directly on their four possible current guard pairs. At 00 neither hits, at 11 the same actor hits twice, and at 01 or 10 both sides produce the same ordered pair of hits. [A seeded search](rewrite.py) using only those moves makes the old 157-call word span all 55 with **zero** extra calls. The [result](rewrite.txt) preserves the unrotated sign function. The same search on the 111-call word stopped at rank 45. That failure proves no obstruction under broader editing.

## Native decoder

The [new rotation scan](rotations.json) finds 42 distinct readings on the eleven probes. Four offsets, $16,32,38,96$, identify all eleven, with codes $0,2,9,1,3,14,8,5,13,4,12$ in probe order, first offset least significant. Three binary observations give at most eight transcripts even adaptively. Thus the minimum remains four. Each individual program has fallen from 157 to 111 calls.

[Lean](Law.lean) evaluates the returns, codes and eleven unit columns. The [host emitter](emit.py) specializes the guards. [Native OBL](Spin.obl) executes the 44 signed products, checks four readings with force, recovers eleven singleton classifiers by derive and refutes determination of each reading by the other three. All [19 judgments](native.json) were separately inverted as negative controls. The [generated certificate](Spin.cert.lean) uses the inherited stand-in and drops the unused unavailable StandardComplexity import. The rank-55 search runs on the host. No physical reference, availability of a cyclic schedule, occurrence or observation permission follows.

