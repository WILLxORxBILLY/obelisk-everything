# Where an address comes from in recursive comparison

**Result.** Bare otherness does not force any independently controllable memory. With the earlier pair comparison and one recursive distinction between finished and unfinished comparisons, arbitrarily many logically independent bits are derivable. The address of a bit is a finite sequence of the original interactions. No primitive pointer, list of sites, bound on the number of levels, bank of participants, random source or spatial coordinate occurs in the behavioral specification. Every exact physical implementation of this specification must nevertheless have unbounded distinguishable state capacity. Constructing that capacity physically from bare difference remains unjustified.

[Lean file](Probe.lean) · [Axiom audit](audit.log) · [Prior inputs](inputs.log) · [Exhaustive checks](arithmetic.log)

## 1. The distinction supplied by the experiment

Use only words in A and B. One comparison pass C consumes disjoint pairs from a specified boundary. AA and BB emit nothing, AB emits A, BA emits B. An unmatched final letter is pending. This is the [earlier comparison](../order-memory/Reader.lean#L9). In the three-position exchange A spells 0 and B spells 11, with the latter's second change compulsory. [loops](../order-memory/Reader.lean#L218) proves that every such word has a legal schedule returning to precisely the initial labeled path. The schedules witness possibilities. They do not select themselves.

Use a single yes-or-no question D about a finite word.

* The empty word is finished.
* An odd word is unfinished.
* A nonempty even word has the answer of its comparison C(w).

Each pass at least halves the length, so this terminates. The definition [closed](Probe.lean#L12) only asks if the current pass has an unmatched return and recurses on its output. The response of h to an arbitrary future v is D(hv). Identify two histories precisely when all their responses agree. This is stable under appending any further word by [extend](Probe.lean#L33). In this manuscript equality after a command always means equality of **all subsequent responses**, not just the displayed reply at the end of that command.

There is no physical machine hidden in this definition. Words index possible experiments. The minimal behavioral state is the equivalence class determined by their answers. Representing it by a long word or a function would itself require memory. The lower bound below applies to every proposed realization.

[uniqueReply and sameBehavior](Probe.lean#L722) show why the numerical answer labels are immaterial. Any response with the even-word recursion, a common reply for an unmatched final letter and a different empty reply has exactly these equivalence classes. Only the two different answers and how they recur are supplied. The **all-even recursion alone** already has a strong consequence in §6.

## 2. Deriving commands without primitive indices

Let E(A)=AB, E(B)=BA and extend by concatenation. Write ε for the empty word. The bit labels 0 and 1 refer respectively to ε and a single pending A. In the formal binary code these are false and true. A and B also use false and true as *input letters*. In particular a logical 1 is represented by a pending A.

For a word h and bit b, define the word

    W_b(h) = E(E(h)) m_b,         m₀=ε, m₁=A.

This is a way of constructing experiments. The first pass sees the encoded word plus a possible unmatched A. The second is aligned. It has no leftover and passes h to the rest of the calculation. These statements follow from C(E(h))=h. They involve no query addressed to the second pass.

A direct calculation gives four input words. In the following table “sent” means the word added to h after two comparison passes, with the second pass aligned again. The outer bit is its value after the command.

| Command | Outer bit initially 0 | Outer bit initially 1 |
|---|---|---|
| A | 1, sent ε | 0, sent ε |
| BBABBA | 0, sent A | 1, sent A |
| BABBABBABA | 0, sent B | 1, sent B |
| BBAA | 0, sent ε | 1, sent A |

For instance BBABBA, starting clear, groups as BB AB BA. Starting with a pending A, it groups as AB BA BB and leaves the final A pending. Both sequences emit AB, which emits A. Thus the deeper input is independent of the nearer unknown bit. The ten-letter command may produce different first-pass words, but both reduce to B in the next pass.

Define L(w) by replacing each A with BBABBA and each B with BABBABBABA. The [gate and routing proofs](Probe.lean#L66) give

    W_b(h) L(w)  ≡  W_b(hw).

This derivation resolves a routing question **within this particular operation**. Commands use only A and B. The two through-commands are the unique shortest ones under the explicit two-pass gate conditions, by exhaustive enumeration up to their lengths in [check.py](check.py). There is no global optimality claim for other encodings.

### Independent writing and extension

Encode a logical string by S(ε)=ε and S(bt)=W_b(S(t)), outermost bit first. Then L applied i times to the one-letter command A flips exactly bit i, starting the index at zero. All other bits have the same future behavior as before. [address](Probe.lean#L117) proves the result for arbitrary unknown values and every index. Thus commands for distinct positions commute on this code, and each is its own inverse.

The essential equality is [appendZero](Probe.lean#L131).

    S(t0) = S(t)    literally as words.

There is no additional preparation word, blank token or change of state to append a trailing zero. An extra zero is **not distinguishable** until a command makes it matter. The word L^d(A) turns S(t), for any length-d t, into S(t1) up to every future test. With old toggles left available, both values of the additional bit can coexist with every old assignment. This gives a constructive extension of the accessible binary choices. The dimension d is a parameter of the proof and of the command specification. It is not an argument sent to the machine. Costs include the actual input words, which get longer as the index increases.

### Reading one distinction into another

BBAA leaves the outer bit alone and toggles the next one precisely if the outer bit is 1. This is a reversible controlled XOR. No data-dependent choice of command is required. For a gap of g intervening bits use

    J₀ = BBAA,        J_(g+1) = BBAA L(J_g) BBAA L(J_g).

The first local toggle changes the neighbor from c to c XOR a. Send its altered value to the target, undo the local toggle and send the original c. The two contributions cancel c and retain a. Every intermediate bit is restored. L^i(J_g) does the same with source i.

[transfer](Probe.lean#L208) proves this for an arbitrary target value, arbitrary unknown preceding bits and any gap with the target at the end of the indicated code. [copy and eraseCopy](Probe.lean#L217) specialize to the next unused logical bit. Starting with S(t), the very same word produces S(t followed by its chosen bit) and then restores S(t) on repetition. The construction transfers classical alternatives. It makes no assertion about copying arbitrary physical states. This is an internal read in the sense that one distinction controls another while the source is preserved. There is no assumed direct inspection of the chosen position.

## 3. The price of a visible read

A future test can ask whether the whole comparison is finished. [exclusive](Probe.lean#L618) proves that **any one test word** succeeds on at most one assignment in an equal-length binary code. If the first bits differ, their unmatched phases remain opposite after the same suffix. With equal first bits the same reduced suffix is passed inward, so induction finishes the proof.

There is a matching test U(t). Set U(ε)=ε and U(bt)=m_b L(U(t)). For equal-length strings s and t,

    D(S(s) U(t)) holds exactly when s=t.

Moreover applying U(t) twice restores the original state, on either answer. See [reads](Probe.lean#L158) and [twice](Probe.lean#L635). Tests may therefore be composed along a single interaction with no external reset.

For a chosen bit with i positions before it and j after it, the target is that bit. A set of completion probes allows recovery exactly when the probes cover every assignment on one of the two sides of that bit. Otherwise two uncovered assignments give the identical all-negative record and opposite target values. [need and accessCost](Probe.lean#L673) apply **Obelisk.recovery_iff_constant_on_fibres** directly. Each probe covers at most one assignment, so the exact minimum is 2^(i+j), or 2^(d−1) for d bits. Test every assignment with the requested bit set, restoring between tests. The decoder returns one if any test succeeds.

The same worst-case count holds for deterministic adaptive sequences of these binary tests. Follow the all-negative path. Before that many replies, at least one original assignment on either side is still possible, since each cumulative input word excludes at most one candidate. This adaptive extension is a written deduction. The kernel theorem is for fixed families of test words. Costs here count observations. The number of input letters is a different resource.

## 4. Exact state capacity of one recursive reply

Let K_d consist of all input words shorter than 2^d. Future probes are unrestricted in length. The underlying physical record is the current labeled path and the full legal future menu. [sameSeen and legalSupport](Probe.lean#L436) check their agreement on the chosen schedules and use the guarded Obelisk continuation theorem. No past transcript or clock is part of that record.

A first-letter comparison can end clear, holding A or holding B. As a proof device write down these remainders at each reduction of a history. For K_d the reductions stop within d passes. A canonical word for a sequence of remainders applies E to the word for the tail and appends the current remainder, if present. [normal](Probe.lean#L392) proves every history has the same entire response as this word. [shortest and noShorter](Probe.lean#L408) prove the canonical word is short enough and no longer than the history.

The converse is subtle because the reply reports only one bit. [separate](Probe.lean#L349) proves that distinct remainder sequences of the same depth have different future tests. A completing suffix exists for each sequence. Opposite phases cannot both complete on that suffix. For different held letters a and b, testing on a E(v) and b E(v) would, if responses agreed, make the next response invariant under prefixing ab. [noCycle](Probe.lean#L321) rules this out. A second repetition would make two completions with opposite phase at the next reduction. When the two initial remainders agree, cancel them by finishing the pair and encoding any requested suffix. This gives induction.

Thus **exactly 3^d** distinct response states occur on K_d. By **Obelisk.recovery_iff_constant_on_fibres**, an added tag suffices exactly when it separates the different remainder sequences. Recording those remainders and evaluating the canonical representative attains the minimum. See [recovers and minimum](Probe.lean#L452). The earlier 3^d result concerned the full output stream at a supplied depth. Here one recursive yes-or-no question has no depth input and already requires all of this capacity.

For any maximum input length N, the exact count generalizes to

    Σ from n=0 to N of 2^popcount(n).

Indeed a canonical word has length Σ 2^j over its occupied levels j. Each occupied level has two possible letters. Choose d with N < 2^d and use the two bounds on canonical length. This arbitrary-N count is a written consequence and is checked through N=15. At N=2^d−1 it gives the kernel-checked 3^d. The binary address code in §2 uses every second comparison phase for reliability. The state count alone says nothing about independently operating all the ternary remainders.

## 5. What fails for a fixed physical carrier

[obstruction](Probe.lean#L482) applies **Obelisk.recovery_iff_constant_on_fibres** to the empty history and A. They return to the very same physical record but disagree on completion. More generally [carrier and noFinite](Probe.lean#L492) prove that any state whose future behavior determines the answer to this task needs at least 3^d distinct values for every d. The result also applies when the reply is produced by evolving a deterministic state on the suffix and then inspecting a single output. No external clock, discarded stack or uncounted controller may be smuggled into the reply.

A mathematical realization can take states to be the attained future responses and transitions to be appending a letter. Equivalently, for a response r the new response after a is v ↦ r(av). The initial response is D. This specifies the transition system with no spatial slots. It is already an infinite-capacity object. The fact that new states can be named as they are reached does not make their physical realization free. If no growth of distinguishable state is allowed, the theorem is an impossibility result.

## 6. A more general obstruction from recursion alone

Let f be **any** real response on words. Assume only that f(w)=f(C(w)) when every letter of w is paired. Impose no rule at all on odd words. [flat](Probe.lean#L583) proves that finite linear rank of the matrix f(xy) forces f to be constant.

Write r_x(y)=f(xy) and let V be the span of these rows. Restrict suffix tests by P(r)(y)=r(E(y)). Since P(r_E(x))=r_x, the encoded rows already have image spanning V. In finite dimension P is injective and the encoded rows span V. For a tie aa, P(r_{E(x)aa})=P(r_{E(x)}). Cancel P and extend linearly from the encoded rows to all of V. Hence aa can be deleted in every context. But E(AB)=ABBA and E(BA)=BAAB each disappear by two such deletions. Decode to delete AB and BA everywhere. Every single encoded letter then disappears, giving f(x)=f(ε).

This says that a nontrivial *exact deterministic or numerical recursive reply* has infinite linear rank. The theorem concerns a different matrix from the distribution of future words conditional on a history. A fair independent source can have predictive rank one even when the task of answering D has infinite rank. [satisfies and infiniteRank](Probe.lean#L601) instantiate the theorem. The rank result by itself does not establish the command identities for arbitrary unmatched replies.

## 7. Bare otherness and the remaining physical issue

The two bare alternatives admit an exchange of names. For a total deterministic binary meeting that returns one of those same alternatives and respects simultaneous exchange, [projection and collapses](Probe.lean#L246) prove that every recursively composed term is just one input or its opposite. This is an explicit restricted countermodel to necessity. It is not an assertion that all possible interactions have this form. The existing comparison has a third outcome, silence, and a convention about which letter survives a disagreement. It escapes this restricted model.

Even the even-word recursion permits the constant response [silent](Probe.lean#L765). [noFirst](Probe.lean#L759) also rules out any deterministic exchange-equivariant choice of an initial letter from a state fixed by that exchange. The commands above witness allowable words. They do not generate an autonomous choice of which word should occur. A prior asymmetry, a supplied control or a stochastic law would be additional input.

The exact open physical implication is whether the actual interactions entail a persistent, nonconstant recursive reply together with executable selection of its controls. Mere otherness, the return graph and the menu of possibilities do not entail this. Neither spatial extension nor a unique probability law follows from the present construction.

## Verification

Run `bash replay.sh` here with the shared read-only cache. [Probe.lean](Probe.lean) was checked with Lean 4.36.0 and `lean -j1 -DwarningAsError=true`. The [audit](audit.log) checks all 60 new theorems and four imports against propext, Classical.choice and Quot.sound. [Prior results](inputs.log), [additional certificate](rivals.log), [kernel output](probe.log), [enumeration](arithmetic.log), [display controls](visual.log). No Lake builds or native geometry experiments. The previous analytic probability argument is not a premise of these theorems.

[Queries](canon.log) and [signatures and counterexamples](signatures.log) record the guard checks. The discarded-resource fusion witness demonstrates why a response retained across interactions matters. The unsigned-framework obstruction is about indivisibility. The sign, two-sheet and thermal-vacuum counterexamples concern different targets. No irreversible retention, metric, stochastic law or physical growth was inferred from those results.
