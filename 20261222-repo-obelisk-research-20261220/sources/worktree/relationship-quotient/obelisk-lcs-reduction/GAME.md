# The One-Row Spectral Loss Theorem

The game needs a question law and a strategy class. I use the usual row-versus-variable test on the *original polynomial system*. Alice is sent the row, Bob a member of it. Alice must return a parity-valid tuple agreeing with Bob on that member. Invalid answers can be replaced by a fixed valid tuple. The bounds allow arbitrary Alice POVMs and any shared state with Bob's local dimension at most $64^k$. On the restricted side Bob's variable observables are reflections with exactly central commutators, including direct sums of different sign blocks. Pauli Bob is a subclass. On the unrestricted side the two players share a maximally entangled state of local dimension $64^k$ and use transposed row measurements against the spin solution, winning perfectly.

Write
$$
\delta=1-1/\sqrt2,\quad M=1290k+1764\binom{k}{2},\quad
I=3870k+10584\binom{k}{2}.
$$
Here $M$ counts rows and $I$ counts incidences. Let $L$ be the minimum restricted loss. Both restricted models have the following results.

* **Uniform row and uniform member.** At $k=1$ the exact loss is $\delta/3870$. At all $k$,
  $$\frac{\delta\lceil k/7\rceil}{6M}\ \le L\ \le\ \frac{k\delta}{3M}.$$
  Thus the loss is strictly positive at fixed $k$ and scales as $\Theta(1/k)$. There is no constant independent of $k$ and no amplification to loss $1-c^k$ for $0<c<1$. The exact optimum for uniform rows at $k>1$ is open here.
* **A full-support weighted version with exact optimum at every power.** Pick one frame index such as 1071 (zero-based) in each copy. Give its three incidences weight 1, and every other incidence weight $k$. Normalize over all incidences. Then
  $$\boxed{L=\frac{k\delta}{3k+k(I-3k)}=\frac{\delta}{I-3k+3}.}$$
  This is an explicit supplied distribution. For $k=1$ the two conventions agree.
* Any finite full-support distribution has positive loss by comparison with the uniform test. Omitting one chosen frame in every copy admits an exact Pauli collision even with all bridges present. The result concerns exact centrality with noisy answers. A metric allowing perturbations of the commutator relations is a different assumption.

## The local spectral inequality

Work in a single irreducible Bob block. Bob observables preserve the blocks, so replacing a state by its block diagonal gives the same game probabilities. Every exchange is a scalar sign there. Let $e_r$ be the **sum** of conditional mismatch probabilities over the members of row $r$, and $e_{s,x}$ one such term. For a single row Alice's effects can always be dilated to a joint projective measurement. Equivalently, condition on her answer and use the conditional Bob states. No simultaneous dilation across rows is needed.

1. Two anticommuting Bob observables in one row give $e_r\ge\delta$. For any two prescribed signs, the signed sum squares to $2I$, so the sum of the two agreement correlations is at most $\sqrt2$. This spectral calculation needs no tracial state.
2. If the row commutes, let $R$ be its product times the required sign. Jointly measuring its members shows $e_r\ge (1-\langle R\rangle)/2$, since wrong parity forces at least one mismatch. If $R=-I$, this costs at least one.
3. If $R$ anticommutes with a generator $B_x$, then for **any** row $s$ containing that generator,
   $$e_r+e_{s,x}\ge\delta.$$
   Indeed $I\otimes R$ and $A_{s,x}\otimes B_x$ anticommute, with squares at most identity, where the Alice marginal $A_{s,x}$ is a Hermitian contraction. The norm of their sum is at most $\sqrt2$. The witness cannot be in $r$. If $R$ commutes with every generator it is scalar on the irreducible block. Exchange signs guarantee this dichotomy for every product.

For a single copy exact satisfaction in dimension at most 64 is impossible, so the summed loss is at least $\delta$. The constructions below attain it.

## Exact attainment

Use [drop.py](drop.py)'s assignment separately in each copy, retaining the bridges. Only the chosen frame fails, with one anticommuting pair $A,B$ and a third reflection $C$ commuting with both. Its required parity is positive. Bob uses these Pauli operators. For this row Alice uses transposes of
$$
D=(A+BC)/\sqrt2,\qquad H=DC,\qquad C.
$$
They commute, square to identity and have positive product. On the maximally entangled state the agreement correlations are $1/\sqrt2,1/\sqrt2,1$, using zero trace of the anticommuting cross term. Every other context is measured exactly. Thus each missing row has summed loss precisely $\delta$. [game.py](game.py) checks the signed-word squares, parity and trace coefficients for all 16 choices in [game.txt](game.txt). This particular Alice measurement is unrestricted. If both players must use Pauli measurements, the lower bounds still hold, and the all-positive deterministic variable strategy with one Alice correction per odd row still gives loss at most $28k/(3M)$ under uniform rows. The sharp formula is for central or Pauli **Bob**.

## Why the weighted bound is tight

Call weight-$k$ incidences heavy and the chosen rows light, also when $k=1$ and these weights coincide. Every variable has a heavy occurrence. A single failed heavy operator identity costs at least $k\delta$ in unnormalized weight by the preceding three cases, using a heavy occurrence in case 3.

Suppose all heavy rows hold. In the irreducible block the projective labels of the generated reflections form a binary alternating space under multiplication modulo scalar phases. Indeed generators exchange by signs and square to identity, so products modulo scalars commute and have exponent two. Each exact triple adds to zero there. Even deleting the light row, all twelve spine labels lie in the span of the 93 starting labels. [spine-recovery.json](spine-recovery.json) gives a binary elimination certificate for each label and each of the 16 deletions. XOR the indicated seed rows and the specified starting labels to get the target singleton. All starting labels from distinct copies commute by joint tests. Thus their projective spans are mutually orthogonal.

Every copy still has exchange rank at least 12 on this span, by the untouched signed spine. If even one light row is exact, its copy has rank at least 14 on the starting span. Indeed all original cells are then generated by the 13 passes, the fresh cells are products, and the guarded central dimension theorem for that copy excludes rank below 14. To see the rank interpretation directly, restrict to an irreducible sector of the copy. Its sign form is unchanged. A symplectic basis of rank $2r$ gives $r$ independent flipping pairs. The radical acts by scalars, and the orbit of a joint eigenvector of the commuting half spans an invariant space of dimension $2^r$. Thus an irreducible sector has exactly that dimension. Mutually orthogonal spans contribute additive ranks by taking their nonsingular planes, even when radicals intersect. A single exact light copy would therefore force dimension at least $2^{6k+1}$.

All $k$ light rows must fail. For each of them charge either its own error or its own error plus one heavy incidence by the local inequality. One heavy incidence can be used at most $k$ times. Its weight pays for all uses. This proves the lower bound and matches the construction.

## Uniform rows at many copies

Write $F=\sum_r e_r/|r|$, so that $L=F/M$ for an optimal strategy. Discard copies with local sum $\sum_{r\text{ local}}e_r\ge\delta/2$. Among the rest discard one endpoint per joint row having an anticommuting pair. Each discarded copy can be charged to disjoint parts of $F$ costing at least $\delta/6$ each. Let $g$ remain.

Within a retained copy all local rows commute internally. Each signed local row product commutes with every generator of **every retained copy**. Otherwise case 3 with a local occurrence would cost at least $\delta$ on at most two retained copies. The local row products thus lie in the center of the retained algebra. For each copy separately, the sum of wrong-parity probabilities is less than one. Its commuting row products have a nonzero simultaneous correct sector. On this sector the original single-copy central theorem forces exchange rank at least 14. All signs are inherited, so this is a statement about the original block's sign matrix restricted to that copy.

For clarity, sectors chosen separately need not have common intersection. Take the alternating space of the retained generators modulo its radical. Every local row sums to zero there because its product commutes with the retained algebra. Propagation from the 93 starting labels applies in that quotient. The surviving joint rows enforce cross commutation between starting labels. Hence the retained copies have mutually orthogonal spans and total rank at least $14g$. This costs dimension at least $2^{7g}$, giving $g\le\lfloor6k/7\rfloor$. At least $\lceil k/7\rceil$ copies were charged. This proves the stated lower bound.

All game arguments are written deductions. The data and signed products are exact replays. The Lean development proves the discrete obstruction and finite witness checks, not an optimization theorem over arbitrary POVMs.
