# A closed finite comparator can manufacture the missing resource

## 1. What is forced

There is a route around the fresh-memory assumption of [Contact](Contact.md). It uses finite closure of the *performer*, including every record that could know the fine input. No independent calibration, ability to reverse this performer, coherent chart control, or preexisting non-Gaussian ancilla is needed.

**Formulation.** Grant a physical repeatable F2 comparison of two occupation bits. Require only the classical truth table, preservation of the two sharp inputs, a classical answer, and the following resource restriction. On a fixed finite private space M of dimension D the same linear isometry acts at every issue, on every admissible input memory state. Apart from the retained data and the announced answer no system leaves. The only other input is blank answer storage. In particular an external clock that changes the map, a growing history, decoherence into an uncounted bath, or extra discarded work bits violate this promise. The visible answer may be copied or dephased in its own basis. All work is in a fixed signed pairing frame with the free operations of [Cost](Cost.md). The issued data may be in superposition, the memory unknown and initially entangled with a spectator. Prepare factory inputs independently of that memory.

It follows, without assuming coherent comparison, that before the classical read the action has the form
$$|a,b\rangle |m\rangle\ \mapsto\
 |a,b\rangle |a\oplus b\rangle U_{ab}|m\rangle.$$
Sharpness fixes the two displayed registers for every vector. Preservation of inner products within the input subspace for that fixed pair makes each remaining map an isometry M to itself, hence a unitary. This is the only step deriving the hidden dynamics. The four unitaries are arbitrary.

**Theorem.**

* If the four hidden maps are permutations in one common basis, a finite positive schedule realizes the exact coherent parity instrument and restores M, including entanglement. Unknown state-dependent scalar phases on the transitions still allow the exact data instrument with the same method plus a complement step. Then M may change by phases depending on the reported answer.
* For general finite unitaries, for every $\epsilon>0$ the device can prepare the k-mode resource of [Cost](Cost.md) with squared fidelity at least $1-\epsilon$ and terminate almost surely with finite expected work. The procedure need not know D and uses no fresh copy of M. It can instead stop at a predetermined bound with an explicit failure probability if given an upper bound on D. It preserves the data channel to controlled accuracy. An underlying deterministic recurrence also returns M approximately when a suitable return time is known. Successful output tests alone cannot certify that M was restored.

These conclusions concern a reusable, closed comparison acting on the specified carriers. Literal identity of an external material source is a separate question.

### Exact return

Let $L=\operatorname{lcm}(1,\ldots,D)$. Repeat the same comparison L times. The reports agree and every hidden permutation returns. One occurrence word of length L now acts exactly as a coherent comparison followed by a classical report. For a universal common-power reset this is the shortest uniform exponent: a cycle of any length up to D may occur. Compute L by successive gcd and multiplication. Its binary description is short relative to execution ($L\le D!$), not a polynomial pulse bound.

For monomial unitaries (permutations with phases), $U_{ab}^L$ is diagonal. Compare L times, flip both bits by a pair product, compare L times again, undo the flip. Within an answer there are two possible hidden histories
$$ U_{\bar a\bar b}^L U_{ab}^L,\qquad U_{ab}^L U_{\bar a\bar b}^L.$$
They agree exactly. Thus the **same physical comparison** implements the required conditional instrument even though one use may perfectly remember each fine input. The hidden update depends only on the announced answer. A classical basis memory returns to the same basis state. A superposition need not return. For this equal-length two-run family the exponent L is also necessary. If some cycle length does not divide n, take one hidden map that cycle and its partner a diagonal phase changing just one moved vector, with n-th power still nontrivial there. Their n-th powers do not commute. The minimum is within this schedule family. No claim of a shortest unrestricted positive group law is needed.

### Uniform near-return and its price

A fixed pair of elementary unitaries A and B in an answer sector induces the two products $B^nA^n$ and $A^nB^n$. If $A^n$ lies within ρ in operator norm of any scalar unitary then their difference is at most $2\rho$. This is uniform on M and all references. Thus for each y it suffices to bring just the first map, $U_{0y}$, close to a scalar. Simultaneously approximate its D−1 eigenphase differences for each of the two y. Partition the unit torus of dimension $2(D-1)$ into $Q^{2(D-1)}$ equal boxes. Among successive multiples from 0 to that count, two fall in one box. Their positive difference n makes both errors at most $2\pi/Q$. Therefore
$$ 1\le n\le N=Q^{2(D-1)},\qquad
 \|B^nA^n-A^nB^n\|\le 4\pi/Q.$$
For D=1 use n=1. Testing every positive n is sufficient. Spectra and eigenbases are never read.

If actual near-reset of M is the goal, apply this same argument to **all 4D absolute eigenphases**. Some $n\le Q^{4D}$ gives $\|U_{ab}^n-I\|\le2\pi/Q$ for all four words. The plain repeated comparison then approximates the ideal recorded instrument with unchanged M in dilation norm, with the duplicate reports treated as copies of y. This is an existence bound, not a way to recognize private reset from outside.

**Cost of an attempt.** Use r=k/2 paired blocks and $m=r-1$ tree edges as in [Cost](Cost.md). On each edge run the two-run echo with common n. Replies reveal the same relative bits as an ideal contact. Conditional on each tree transcript there are exactly two alternatives with equal magnitudes. After the known corrections their memory vectors are products of m unitaries on the starting memory. Replacing the factors one by one bounds their vector difference by $4\pi m/Q$ at a good n. Their squared distance divided by four is the probability of failing the coherent cat sign. Thus each attempt at that n has error at most $(2\pi m/Q)^2$, uniformly even given all earlier records. Each attempt costs $2mn$ physical calls and $2m$ pair flips, plus free preparation and correction operations. The repeated answers can be stored once per edge in a reversible classical comparison frame if clean return is supplied. Otherwise budget all $2mn$ report slots. Nothing may discard a finer hidden record along the way.

### Find a usable state without learning the return time

The following selection proof tolerates a memory correlated across every preparation. Choose $0<\epsilon<1$, $q=\epsilon/2$ and an integer $Q\ge4\pi m/\sqrt q$. At outer round j=1,2,… visit the exponents 1 through j. Number the visited batches globally by i starting with 1. Batch i prepares
$$ T_i=\lceil 4i^2/\epsilon\rceil $$
attempts at its exponent, retaining all outputs isolated until the end. Choose a uniform secret reserve index **after** the batch. On every other cat measure its signed all-flip observable. This is a product of disjoint pair observables, read separately and multiplied. There is a single positive ray on the known two-string support. Correct the phase frame first. Privately draw a uniform integer cutoff from 0 through $\lfloor qT_i\rfloor$ independently of the index. Accept the reserve if the number of failures is at most that cutoff. Otherwise discard the batch and continue. Uniform classical choices can be generated from independent paired preparations with rejection of excess binary strings. The decision to reserve an output must be independent of the source.

**Soundness without independence.** For analysis jointly measure the commuting success projectors on all outputs, including the unused one. An always fixed integer cutoff would introduce selection bias when f, the number of would-be failures, exceeds the cutoff by one. A reserve failure then guarantees acceptance while a reserve success guarantees rejection. The randomized cutoff above avoids this problem. For any failure pattern, removing a failed test instead of a good one changes the chance of acceptance by at most $1/(\lfloor qT\rfloor+1)$. Consequently
$$
\Pr(\mathrm{accept\ and\ bad}\mid i)
\le q\,\Pr(\mathrm{accept}\mid i)+1/T_i.
$$
Indeed put $a_f=\Pr(\text{cutoff}\ge f)$ and $u=f/T$. The left side is $u a_f+u(a_{f-1}-a_f)$. The first term is bounded by $q a_f$ since $a_f=0$ above the cutoff range. The second is at most $1/T$ because it vanishes unless $f\le\lfloor qT\rfloor+1$. The argument uses just the joint projectors and remains valid after averaging measurement refinements. Multiplying by reach probabilities and summing gives unconditional bad-acceptance probability at most $q+\sum_i1/T_i<\epsilon$.

**Termination.** At a good exponent, the expected number of failures even with memory is at most $qT/4$. Rejection is at most the expected failed count divided by $\lfloor qT\rfloor+1$, hence at most 1/4. Once $j\ge N$, every round includes a good exponent. The chance of surviving s such rounds is at most $4^{-s}$. Each round costs $O(mj^6/\epsilon)$ raw calls, since $i\le j(j+1)/2$. Summation against this geometric tail gives finite expected work $O(m(N+1)^7/\epsilon)$ and peak batch storage $O(kj^4/\epsilon)$ modes at round j, excluding the external classical records. The costs are conservative and can be enormous. If stopped after s rounds containing a good exponent, failure is at most $4^{-s}$; on acceptance normalize the error bound by the actual acceptance probability. The unbounded version terminates almost surely, proving the stated fidelity for the delivered state averaged over accepted records. It does not promise that every announced transcript separately has that fidelity.

A selected resource of fidelity $1-\epsilon$ yields at most $\sqrt\epsilon$ half diamond error by trace distance and deterministic injection, provided the payload is independent of the factory and the hidden memory is no longer coupled into injection. The same bound covers references. A single real comparison port plus paid return time and isolated storage can thus replace a supplied non-Gaussian factory in the finite closed model.

## 2. What is supplied

The raw contact is not a lookup table. Repeated physical contact on the same finite reversible workspace, retained sharp operands, independent output isolation and certified pair interfaces are supplied. With arbitrary fresh private garbage a detector can record a fine bit each time forever. That machine passes every sharp read and never yields even the first four-mode cat by free operations. With an independent phase clock, even one-dimensional conditional maps can vary at every call. The stationary return proof no longer applies. A detector whose equality table is programmed but which cannot be queried on paired inputs also lies outside the hypothesis.

## 3. Minimum repair and obstruction

For n uses on distinct sharp inputs and a fixed answer transcript, $2^n$ possible fine histories require mutually orthogonal environment states to implement complete dephasing of all histories. Purify the initial private state and count that reference in the capacity. This is necessary by the off-diagonal Gram entries and sufficient by indexed records. A reversible shift register with n initially blank bits rotates one fresh cell into position per call and XORs the first operand into it. It attains the bound for the first n uses with stationary dynamics. At dimension below $2^n$, complete dephasing is impossible. More quantitatively the mean squared overlap over distinct histories is at least $(2^n-D')/[D'(2^n-1)]$ when the effective record dimension is $D'\le2^n$, by Cauchy–Schwarz on the Gram eigenvalues. This capacity claim alone does not provide usable phase alignment. The return construction supplies the stronger positive result.

## 4. Next irreducible reduction

Even in the exact monomial case the machine may be a hidden duplicate obeying the identical intervention contract. Neither counting nor recurrence authenticates the material resident. F15 and F21–F22 determine the operational quotient. Establishing how a port is coupled, what escapes, and whether it is the original physical source requires independently located evidence. No such evidence was manufactured by the theorem.
