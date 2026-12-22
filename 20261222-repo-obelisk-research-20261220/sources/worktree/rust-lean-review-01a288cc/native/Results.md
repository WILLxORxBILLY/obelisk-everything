# Two compilation results

## 1 · A two-sided context has an exact price

Take all n-cell words W = iᵖ Xˣ Zᶻ with binary masks x,z and p modulo four, in tensor order. Write p = 2h + ℓ with binary h,ℓ. Supply h as the sole observation and a fixed menu of always permitted actions W ↦ LWR. Arbitrary finite sequences, including the empty one, are legal. This is a deterministic exact problem over a finite state space. Nothing in this assumption equates h with a measurable absolute phase.

For each action t = (L,R), put b = (x,z,ℓ) and define

```text
aₜ = (zL, xR, ℓL + ℓR)
dₜ = (xL + xR, zL + zR, ℓL + ℓR)
kₜ = high phase bit of LR
```

Here and below additions between bits are XOR. The phase calculation inside a product uses Z/4. Its crossing is twice the binary dot product of the left z mask with the right x mask.

**Theorem.** Two words have identical observations after all allowed futures exactly when their h and every aₜ·b agree. In particular one step always suffices to expose an initially invisible difference if it is ever exposed.

**Derivation.** The two crossings involving the unknown word add zL·x and z·xR to the high phase bit. Adding an odd outside phase also contributes the carry ℓ(ℓL + ℓR). The remaining contribution is kₜ. Thus

```text
h' = h + kₜ + aₜ·b
b' = b + dₜ
```

Equality after the empty word forces h to agree. Equality after each one-step experiment then forces all the stated linear evaluations to agree. Conversely, after action t each stored evaluation aᵢ·b changes by the known constant aᵢ·dₜ and the sign changes according to the first line. The relation is stable. [Lean checks these implications](Probe.lean#L50) using the actual imported Word.mul and Component.Equiv, for any n and any action type, including the empty menu.

### Minimum and attaining decoder

For a finite menu let r be the binary rank of its rows. Select r independent rows. Every assignment to these r bits occurs by surjectivity of a full row rank matrix. h is independent of b. Hence **2^(1+r)** distinct futures occur. Every adequate deterministic memory must give them distinct labels. Conversely store h and the r independent evaluations and express each requested row as a linear combination. Update these bits using the two lines above. This attains **1+r bits**. The rank argument and compiler implementation are separate from the Lean equivalence proof.

Given the current h, binary probes of a resettable input require exactly r additional answers in the worst case. There are 2^r remaining possibilities, and re-reading after each basis action yields each basis bit after subtracting h and k. This bound assumes separate trials or equivalent access to the same initial input. A stream of destructive interventions has a different acquisition model.

The additional storage for a second menu while retaining the first is rank(A ∪ B) − rank(A). The compiler's need command handles one candidate row. For an outside row a, elimination returns u in the old kernel with a·u = 1. The identity and the word with b=u and h=0 agree on every old history yet disagree on the new observation. One additional bit a·b is necessary and sufficient. For a dependent row no bit is necessary. The emitted JSON stores h as bit zero, followed by the chosen evaluations. A runtime step on integer k is

```text
next = k XOR instruction.flip XOR parity(k AND instruction.read)
```

The read mask omits bit zero. The flip mask already incorporates the affine offset and the change to each basis bit. Thus the step has no pointer to the uncompressed state.

### What fails under substitution

With only Z | _ | X the sole row reads x+z. X and Z are equal under that interface. Substituting either into a new context Z | _ | I yields signs 1 and 0. A sealed value cannot be used as an unrestricted multiplicative operand. [Both concrete statements are kernel-checked](Probe.lean#L87). The independent left action also separates I and J, which demonstrates the missing information even without privileged knowledge of which pair the programmer compared.

## 2 · Exchanging the generators changes the answer

Add one further always available primitive D. It substitutes X ↔ Z simultaneously in every cell, fixes i and respects multiplication. Restoring X before Z gives

```text
D(h,b) = (h + Q(b), S b)
Q(x,z,ℓ) = x·z
S(x,z,ℓ) = (z,x,ℓ)
```

This is an added change of basis. The extra sign is forced by the existing order convention. Merely swapping the masks while leaving h unchanged would get J wrong.

**Written result.** Set P(x,z,ℓ) = (z,x,0). Form the row space R generated for each ordinary t by aₜ, S aₜ, P dₜ and S P dₜ. Exact equivalence is equality of

```text
h, Q(b), and all evaluations r·b for r in R.
```

**Necessity.** Read h now. D reveals Q. Each t reveals aₜ, and D followed by t reveals S aₜ after removing known terms. The difference between readings immediately before and after D following t gives Q(b+dₜ). Polarization gives

```text
Q(b+dₜ) + Q(b) + Q(dₜ) = (P dₜ)·b.
```

Repeating this comparison starting after D gives (S P dₜ)·b, using a sequence of at most three operations. Here Q(S b)=Q(b) and S is symmetric. **Sufficiency.** D preserves Q, changes h by Q and permutes the row space. A translation changes Q by Q(dₜ)+(P dₜ)·b, already known. The earlier update equations close all other components. Thus this record is stable. Three actions suffice whenever any sequence can distinguish two words. The bound is attained by I and X with D and X | _ | I. Up to length two both give zero. D, shift, D gives 0 and 1.

**Exact count.** Let r = dim R, K = R⊥ under the ordinary bit dot product, m = dim K and B(u,v)=u·P v. Define e = dim(K ∩ ker P), either zero or one. Each of the 2^r affine fibres admits one or two values of Q. If c of them admit just one, the number of states is

```text
N = 2 (2^(r+1) − c)
c = 0                         if B is nonzero on K × K
c = 2^(r − m + e)             otherwise.
```

Indeed constancy on b+K is equivalent to Q(u)=B(b,u) for every u in K. A nonzero polarization on K precludes linearity of Q there. Otherwise Q restricted to K is linear and vanishes on K ∩ ker P. The map b ↦ B(b,−)|K has rank m−e, by transposing P restricted to K. Its image is the annihilator of that intersection, so the condition is solvable and cuts out 2^(2n+1−m+e) points. Divide by 2^m points per fibre. The implementation can skip the test when m>n+1 since a totally isotropic subspace projects to dimension at most n in the nondegenerate 2n-dimensional quotient. This proves the formula, including a menu consisting of D alone.

In the tied one-cell example with D, x+z is known. On the odd fibre X and Z both have Q=0. On the even fibre I and J have different Q. There are three possibilities for (x+z,Q), independently of h, giving six states. The [finite table](build/folded.json) attains three storage bits. For [32 cells](examples/wide.ob), one collective parity gives four states. Adding D exposes both mask parities and their dot product, giving sixteen. These numbers concern the future of a classical signed description. They make no claim about simulating arbitrary 32-qubit states in four bits.

The dual result is a written deduction with executable tests. The symbolic counter is in [mirror.py](mirror.py). The small compiler separately computes the stable partition by repeated splitting and uses breadth-first search for a shortest separator. At larger widths the current dual implementation reports the count only.

## Self-review of the proof boundary

**Claim and verdict — proved as written.** For every width, menu m of fixed word pairs and words u,v, [NativeBoundary.full_future](Probe.lean#L50) equates the guarded component's future equivalence with equality of the high bit and the menu-indexed delta function. Each action is always allowed. This verdict applies solely to that statement.

| Obligation | Dependency and evidence |
|---|---|
| Read after multiplication | Word.mul, dot_left, high_rule, read_after |
| Closure of the additional readings | dot_left, dot_right, low_rule, bits, translate |
| Necessity and sufficiency | Component.out_eq, equiv_next, equiv_coarsest, extensionality |
| Concrete inhabitant and stricter interface | same_tied and separated, one cell, Unit and Bool action types |
| Compilation into machine code | Outside the theorem. Replay and differential tests below. |

The decisive hostile case is a new action after sealing. The Lean witness separates X from Z immediately. Applying the one-step claim to D would fail on the three-move example. The exact count also needs a full input space. Restrict inputs to a singleton and no distinguishability lower bound beyond one state survives.

This is a self-review against v7 a876894371a9f56a1a0670d20734fbb2b49933cf and the files identified in SHA256SUMS. Run sh verify.sh from this directory. [The log](proof.log) lists axioms for every new theorem. No Lake builds. The smallest outstanding proof obligation for backend verification is to prove that elimination reconstructs each requested row and that each serialized read and flip mask implements its equation. For the dual theorem, formalize the polarization update and length-three necessity separately. No verified parser or verified native binary is claimed.

## Reproducibility

* [Wolfram](audit/menus.wl) independently iterated partitions on every subset of eight representative rows. [Results](audit/menus.result) gave 2, 14, 56 and 184 menus with 2, 4, 8 and 16 states, respectively. No mismatched counts. These are row representatives, not all two-sided contexts.
* [tests.py](tests.py) ran all 1 + 256 + 32,640 distinct one-cell menus of size at most two drawn from 256 word pairs, both without and with D. It also ran seeded wider tests. [Log](audit/tests.log). This does not enumerate every subset of 256.
* [run.sh](run.sh) computed [these outputs](audit/run.log). Each native batch ran twice, the second time with expected set to the first digest. The [build folder](build) stores the checked requests and results. The ordinary examples compare every signed transition, the partition up to relabeling and the optimal probe count when probes exist. The dual examples compare the substitutions and partitions. The playground uses a separate finite evaluator. [Browser tests](audit/ui.log).
* The earlier [replay driver](../replay.py) rechecked 173 current requests and 156 pinned historical comparisons. [Replay log](audit/replays.log), [native controls](audit/controls.log) and [supplementary coverage](audit/compare.log) are separate from tests of this new compiler. Engine coverage means exercised, never exhaustive verification.
