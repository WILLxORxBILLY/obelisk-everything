# What recursive comparison can exhaust

[Interactive demonstration](closure.html) · [Lean proof](Closure.lean) · [Axiom audit](lean.log) · [Finite checks](check.log)

**Every finite input finishes. On the full space of finite inputs every nonconstant real-valued comparison has linearly independent delays.** Both conclusions follow from the same operation. A single exact class of the earlier completion test contains all possible finite sequences of a particular internal decision.

## 1. The exact operation and domain

Use the [existing reader](../order-memory/Reader.lean#L9). A word is a finite sequence of A and B. From a fixed left boundary the pass C compares disjoint pairs, emits A from AB and B from BA, and emits nothing from equal pairs. C is the emitted word. A final unpaired input is pending in the separate remainder test. Iterating C alone acts only on emitted words. The earlier [completion question D](../addresses/Probe.lean#L11) checks every remainder and accepts precisely when none is pending at any level. The old right-context profile of x consists of all D(xv) for finite suffixes v.

The pass has two elementary properties.

* **Contraction.** Twice the output length is at most the input length. Thus a word of length m reaches the empty word ε as soon as 2^j > m.
* **Surjectivity.** Replace each A by AB and each B by BA. The resulting encoding E satisfies C(E(w)) = w. Every word admits a coherent infinite chain of predecessors.

These statements use the original recursive scan and its decoding and contraction lemmas. The encoder constructs witnesses. It is never applied by the forward pass.

## 2. Universal obstruction to finite temporal closure

Let q be any nonconstant test on the full word domain and b = q(ε). Choose a word where the answer differs from b. Along its finite descent take the last word u with that property. For each i ≥ 0 set xᵢ = Eⁱ(u). At delay i the answer on xᵢ is q(u) ≠ b. At every later delay it is b, identically to the empty input. Thus the i-th reply cannot be reconstructed even by an arbitrary function of *all* strictly later replies. This conclusion permits any answer type.

For real-valued q the functions q∘Cʲ are linearly independent. In any supposed finite dependence, take the smallest index i with nonzero coefficient. Subtract the equality at ε from the equality at xᵢ. Earlier coefficients are zero, later test differences are zero, and the remaining term is a nonzero multiple of q(u)−b. Contradiction. This proof is formalized in [triangle, noLaterFormula and independent](Closure.lean#L68).

For the original completion bit itself one can take u = A. Eⁱ(A) first returns the affirmative answer at pass i+1. Each pass before the last unmatched letter is aligned. This is the sequence of completion tests on emitted words. D as a single algorithm is entitled to stop as soon as it detects a pending letter.

### Exact classification for any restricted input family

Let S contain ε and satisfy C(S) ⊆ S. Let N be the least depth at which q(Cᴺx)=b for every x in S, or infinity if none exists. All later readings are then b by forward invariance.

| Quantity | Exact value |
|---|---|
| Dimension of the span of q∘Cʲ−b on S | N |
| Dimension of the uncentered span on S | N plus one if b ≠ 0 |
| Uniform termination of all visible deviations | Exactly when N is finite |

To prove it, when N is finite and positive some trajectory has last deviation at N−1. When N is infinite the last deviations are unbounded. A trajectory with last deviation L contains, for each i ≤ L, a state with last deviation i. Start at its stage L−i. The same subtraction argument proves independence of the first N centered reads, or every finite initial segment. A nonzero constant adds one dimension at finite N since evaluation at ε kills all centered reads. At N = 0 only the constant remains. This extension is a written proof.

Consequently every nonconstant finite-valued q on all words also defeats every fixed finite horizon for predicting its entire trace. If the first n answers determined all later ones there would be only finitely many full traces. All delayed tests would be functions on that finite quotient and could not have infinite rank after assigning distinct numerical values to the answers. An unbounded description of the current word or an exact real encoding is a different resource.

## 3. A decision made inside the actual pass

To avoid relying on a specially chosen future test, inspect just the first aligned pair. Write 1 when it emits and 0 for a tie. Define fires as false when no pair is present. All the prescribed decisions below have pairs present.

Start at the word AA. Working backward through the desired bits, replace w by

    W₀(w) = AA E(w)
    W₁(w) = E(w) AA.

Both reduce to w in one pass. The first pair of W₀ ties. The first pair of W₁ emits since w is nonempty. Nesting the two constructions therefore realizes any prescribed binary trace of length n under one autonomous forward scan. After n passes the word is AA. One more pass gives ε.

The one-bit case is especially informative.

| Preparation | Aligned comparisons | First event | Next word |
|---|---|---|---|
| AAABAB | AA · AB · AB | Tie | AA |
| ABABAA | AB · AB · AA | Emit | AA |

Every length-n trace has an input of length 4·2ⁿ−2 in this construction. Each layer contains exactly one AA, no BB, and one AB or BA per letter of w. Each encoding has equal A and B counts before the extra AA. Thus the aligned pair counts, input lengths, letter counts and numbers of emissions at every pass are identical across all choices at fixed n. Only the order varies. Neither a clock nor an intervening selection is supplied to the scan. The choices reside in the prepared word. This proves no creation of independent information from a fixed preparation.

## 4. A complete external answer can miss every one of these events

For every such preparation x and **every** appended word v,

    D(xv) = D(v).

Indeed x is even, so its end leaves the pairing of v intact. The remainder on xv equals that on v and C(xv) = C(x) C(v). The same argument applies at each pass until the prepared prefix disappears. [allSuffixes](Closure.lean#L185) proves the result for every test satisfying the exact unfolding law from [Address.unfoldClosed](../addresses/Probe.lean#L20).

Directly by **Obelisk.recovery_iff_constant_on_fibres**, the record consisting of every such suffix answer plus a tag recovers the event trace iff the tag separates every distinct trace in this family. [traceRepair](Closure.lean#L201) formalizes this. At fixed n the minimum is 2ⁿ tag values. Saving the n decisions attains that bound. Retaining the first k decisions leaves 2^(n−k) possible suffixes, requiring exactly n−k further bits. [extensionCriterion](Closure.lean#L163) gives the one-step criterion. This is a recovery cost conditional on asking for those events. The scan is under no obligation to save them.

There is a strict boundary to the equality. Permit a prefix A and a suffix BAB around the two one-bit words. The first context reduces to BA and then an unmatched B. The second reduces to BBAA and then ε. One fails completion and one passes. A change of alignment changes the accessible distinctions. The internal first-pair result is meaningful to the computation, while it cannot be read from the completed right-context profile alone. A physical claim about whether the event leaves an accessible record requires specifying the implementation.

## 5. What follows for reversibility and otherness

A possible positive example from [JOINT RECORD](F.md) has two relative bits p and w and the update T(p,w)=(p,w XOR (p AND w)). It changes (1,1) to (1,0) and fixes all other inputs. T²=T. Every test on this state at a positive delay is already determined by the first successor. Thus actual finite closure is possible even with surviving otherness. The passive static case is unnecessary.

For C on all finite words the backward histories exist, yet AA and ε merge. Every nonconstant real test has infinite temporal rank, which is stronger than the [previous merger obstruction](../finite-reach/README.md) that applied to tests seeing a particular merger. There is no nonconstant finite-rank test available in this system to perform the separation needed by the previous reversibility argument. The right inverse E witnesses surjectivity. It does not reveal which predecessor occurred. A physical implementation keeping a full archive, an accessibly different pending record or an environment would have to include those as additional state.

The answer about exhaustion depends only on the stated scope. A fixed finite input settles. A uniformly bounded preparation length gives a uniform cutoff. On the full word domain there is no finite depth or finite linear span exhausting a nonconstant comparison. A definition by recursion can still be short. Neither the physical availability of all finite preparations nor this particular scan follows from bare otherness. The result does not determine a probability law.

## 6. Five-session integration and checks

The first wave reread the five source threads from their starts and reconciled earlier turn indexes. There were 211 starts including interruptions and the live turn. Three further reviews tested the temporal theorem, the internal-event construction and the scope of the verdict.

* [F · JOINT RECORD, 65](F.md) gives a nontrivial finite settlement example.
* [C · CLOCK, 35](C.md) distinguishes an endogenous finite controller from access to all possible comparisons.
* [B · ONE BIT, 18](B.md) separates finite predictive dimension from the number of exact profiles, and accounts for accessible reports.
* [O · OTHERNESS, 54](O.md) shows that exhausting a generating operation need not realize other profiles in the same span.
* [H · HERE, 39](H.md) connects three different ranks. The present result concerns delays q(Cʲw). The earlier address result concerns suffixes D(wv). The probability study concerns conditional continuation laws.

[Closure.lean](Closure.lean) imports the cached Storage and Reader results. Run bash run.sh Closure.lean here. The proof uses Lean 4.36.0 with -j1 -DwarningAsError=true and no Lake build. [Imported file hashes](imports.sha256). [Axiom output](lean.log). The general restricted-domain formula, matched counts, finite cardinality corollaries and change-of-boundary example have written proofs above. The code and derivation do not require a physical model of a scanner.

[Python controls](check.py) · [Output](check.log) · [Interactive control tests](test-ui.cjs). The checks cover every prescribed trace through length ten, 16,002 finite suffix comparisons and the shifted-boundary witness. The local JavaScript test uses a DOM stub to check all 510 trace selections through depth eight. No visual browser inspection was performed.
