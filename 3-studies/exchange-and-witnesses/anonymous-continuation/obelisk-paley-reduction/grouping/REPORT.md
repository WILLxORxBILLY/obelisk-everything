# The Boundary Theorem

**Otherness alone cannot tell us whether a completed pair may be opened again.** The statement AB gives C has two possible uses. It tells us what leaves the pair. It does not say whether B can still take part in a different comparison. The distinction matters even with no timestamps, origin labels or stored intermediate values.

[Interactive experiment](index.html) · [Lean proofs](Probe.lean) · [Axiom report](lean.log) · [Native receipts](runs/) · [Checksums](SHA256SUMS)

![Two extensions by CC](boundary.png)

## 1. What the record forced

### The Successful Grouping Theorem

Grant three distinct roles A, B, C. In the strict triangle, two unequal roles yield the remaining role in either order. Equal arguments cannot combine. A grouping is an ordered full binary tree. A failed child blocks its parent. This is a supplied model of an interaction. Inequality by itself supplies neither this operation nor the tree.

**Every successful grouping of a word gives the same answer.** Assign A, B, C the three nonzero two-bit strings 01, 10, 11. Every legal comparison preserves their bitwise XOR, written Δ. Thus every successful root equals Δ of the leaves. Every permutation of the three names preserves the third-letter rule. Zero is a bookkeeping value and can never be a successful root. No associative law on executable comparisons was used.

**Some grouping succeeds exactly for a singleton or for a word containing at least two different letters with Δ ≠ 0.** A repeat-only word of length at least two cannot make a first move. Zero total precludes a successful root. Conversely, in a mixed word contract adjacent unequal letters x,y to the third z. If the result is a singleton or mixed, use induction. If the result is a longer run of z, every untouched letter was z. There must be at least two untouched letters, since one would give total zero. Contract x or y with an adjacent outside z instead. At least one z remains, and the new letter differs from z. Induction applies. A sequence of successful contractions builds a tree by joining adjacent subtrees. Conversely, reducing a successful tree from the leaves gives such a sequence.

Consequently even the order of the inputs is immaterial for the existence question and the successful answer. The proof supplies no preferred grouping and demands no actual completion.

### The Four-Input Obstruction Theorem

Every grouping succeeds if and only if all prefix checksums, including the empty prefix, are different. Equal prefix checksums delimit a nonempty zero-total interval. Make it a subtree by bracketing the interval first. That subtree must fail. Conversely, any failed tree has a lowest failure with two successful, identical children. Their interval has total zero.

There are only four prefix values. With four or more inputs, at least one grouping always fails. Whenever completion is possible at those lengths, it is also avoidable. The bound is sharp because both groupings of ABA give B. Already at length three, (AA)B fails while A(AB) gives B. For ABCC the sole successful tree is A((BC)C).

### The Thirteen Futures Theorem

Forget the brackets. For each nonempty word u ask whether **there exists** a successful grouping of uw for each suffix w, including the empty suffix. This allows regrouping across the join. The question concerns descriptions of possible interactions. It does not reverse a performed encounter.

Exactly 13 different answer functions occur. The first table gives representatives, with x ranging over the three letters.

| Form | Number | Checksum | Can finish now |
|---|---:|---|---|
| Single x | 3 | x | Yes |
| Even positive run xx | 3 | 0 | No |
| Odd run xxx of length at least three | 3 | x | No |
| Mixed with zero checksum, e.g. ABC | 1 | 0 | No |
| Mixed with nonzero checksum, e.g. AB | 3 | Remaining role for a pair | Yes |

For the upper bound, two runs of the same letter combine by parity and have length at least two. All other products are mixed, with checksums added by XOR. This determines every future answer. It also gives an associative, commutative product of the summaries, inherited from concatenation and the order-independent classification. The four mixed classes form a closed ideal. Within it Mᵢ Mⱼ = Mᵢ₊ⱼ using two-bit addition. This is the Klein four-group. Its identity M₀ represents words that cannot finish. No executable identity has been derived.

For the lower bound the following seven suffixes give 13 distinct rows. A 1 means some grouping finishes.

| Word | Empty | A | B | C | AA | BB | CC |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 1 | 0 | 1 | 1 | 0 | 1 | 1 |
| B | 1 | 1 | 0 | 1 | 1 | 0 | 1 |
| C | 1 | 1 | 1 | 0 | 1 | 1 | 0 |
| AA | 0 | 0 | 1 | 1 | 0 | 0 | 0 |
| BB | 0 | 1 | 0 | 1 | 0 | 0 | 0 |
| CC | 0 | 1 | 1 | 0 | 0 | 0 | 0 |
| AAA | 0 | 0 | 1 | 1 | 0 | 1 | 1 |
| BBB | 0 | 1 | 0 | 1 | 1 | 0 | 1 |
| CCC | 0 | 1 | 1 | 0 | 1 | 1 | 0 |
| ABC | 0 | 1 | 1 | 1 | 0 | 0 | 0 |
| BC | 1 | 0 | 1 | 1 | 1 | 1 | 1 |
| AC | 1 | 1 | 0 | 1 | 1 | 1 | 1 |
| AB | 1 | 1 | 1 | 0 | 1 | 1 | 1 |

All seven types are necessary for a fixed set of yes/no suffix tests. Only the empty suffix separates x from xxx. Only an odd run of x separates xx from M₀. Only a positive even run of x separates x from Mₓ. These requirements are disjoint. The seven tests concern queries, while the 13 classes concern possible records. Native memory refinement gives 2, 7 and 13 classes at suffix depths zero, one and two. The empty starting word is excluded from these 13 states.

### The Substitution Theorem

Even on raw nonempty words, require the answer of a sensor f to stay unchanged when a single letter x is exchanged for its complementary pair in either order in any surrounding context. For all three substitutions together this is equivalent to f depending only on Δ.

Here is a direct proof without assuming the sensor already uses any finite summary. Write ≡ for exchanges allowed in arbitrary contexts. For distinct x and y let z be the third letter. Then

**xx ≡ yzx ≡ yy**  and  **xxx ≡ xyy ≡ zy ≡ x.**

Every mixed word can be shortened at an unequal adjacent pair. A remaining run reduces to a single letter or a double by the second equation. Every double is equivalent to AA by the first. Each edit preserves Δ, so the four representatives A, B, C, AA are mutually inequivalent and exhaustive. Conversely every function of Δ respects every exchange. This proves the equivalence for an arbitrary sensor on raw nonempty words, even one that can inspect every position. No classification of future answers is needed. Rewriting a double here is an equality argument. Its two identical letters still cannot be contracted in the strict triangle.

Within the 13 future classes there is also a short proof. Expand the first letter of any nonempty word. The expanded word is mixed and has the same checksum. The sensor must give the value on the mixed representative MΔ.

Starting with those 13 classes, for any chosen subset of k of the three identities, the finest compatible quotient has **13 − 3k** classes. For each chosen x the singleton and odd runs of x join Mₓ and the even runs join M₀. Mixed states never change checksum. A run of an unchosen letter cannot become mixed through these substitutions, nor can it be reached by a contraction of a complementary pair into an unchosen letter. Equivalently the indicated projection commutes with summary multiplication followed by projection. [Eight-mask check](selective.py) verifies every product and the equivalence relation generated by all one-step replacements in context. The intermediate choices distinguish letters and are supplied interventions.

Even one permission, AB ≡ C in context, identifies ABCC with CCC. The former has a successful grouping and the latter has none. The full contradiction can also be read directly on raw words.

**AAA ≡ ABCA ≡ ABB ≡ CB ≡ A.**

The first step expands the middle A into BC. The strict rule has no legal first move on AAA. Consequently a judgment of completion cannot respect all those replacements, even if it inspects the entire word.

If f can read only the immediate outcome, with one common failure symbol, imposing all substitutions makes f constant. For each x the word xxx fails and has the same checksum as the successful singleton x. Thus each successful output is identified with failure. Retaining even the yes/no answer is impossible under unrestricted substitution on open words.

## 2. What it did NOT force

### The Wiring Counterexample Theorem

A two-element set with inequality alone has no specified product, time, parenthesis, or test of a future. Even granting the reciprocal triangle on unequal pairs does not force equality of the bracketed procedures.

* Under the strict rule, the two procedures on AAB differ in availability.
* Give equal inputs their repeated value instead. This total law commutes with every renaming of the roles, is reciprocal, and each fixed input acts by an involution. It stores nothing. With the letters numbered 0, 1, 2 modulo three, the product is −x−y. The two groupings differ by 2(x−z), so they agree exactly when x = z. In particular (AB)C gives C while A(BC) gives A. Permuting the three letters shows that any output sensor equating all these pairs is constant. Even without naming roles, (AA)B gives an absent letter while A(AB) gives a letter present among the inputs, provided that comparison to the inputs is allowed.
* Completing the unequal table instead by adjoining an executable neutral value and using XOR throughout gives a fully associative rival. This adds a fourth value.

The wiring specifies which output feeds which input. One can evaluate either wiring without adding a clock or a register for provenance. If only an unbracketed word is given, the wiring is absent. No deterministic function of that word can recover different outcomes of its two trees. There is also no obligation for a difference to be accessible if even the final output is unobservable.

The [earlier Klein/quaternion result](../self-encounter/REPORT.md) assumes strong associativity, including agreement about availability. Agreement among successful trees does not supply that premise.

## 3. Exact minimum repair

### The Fibre Theorem for Groupings

Every collision and minimum below uses [Obelisk.recovery_iff_constant_on_fibres](../../../../obelisk-v7/core/Obelisk/Recovery.lean) directly. A target is recoverable exactly when it is constant on each fibre of the record. For a finite target range, the largest number of distinct target values in a fibre is the exact auxiliary alphabet size. A smaller tag collides by counting. Number the target values separately within each fibre to attain the bound. Lean uses the frozen [Arrow.exactRepair](../../../../obelisk-v7/core/Obelisk/Readings/Reciprocity.lean) wrapper of that criterion.

| Available record | Required answer | Minimum extra symbols | Witness or construction |
|---|---|---:|---|
| Strict leaves, promised success | Root value | 1 | Δ |
| Strict leaves, success unknown | Actual root or blocked | 2 worst case | AAB, supply one success flag |
| Repeated-value rule on ABC | Actual root | 2 | A or C, identify the wiring |
| Immediate result C on C and AB | Possibility after CC | 2 | CCC fails, ABCC succeeds |
| No record of a nonempty word | Every future possibility | 13 | Distinct seven-test rows |
| Δ | Every future possibility | 4 | Three even runs and M₀ share zero |
| Immediate output or failure | Every future possibility | 7 | All six nonsingleton run classes and M₀ fail |
| Quotient with k = 0, 1, 2, 3 substitutions | Every future possibility | 1, 3, 3, 4 | Largest merged class |

One symbol costs zero bits. The one-bit upper bound for strict evaluation records the actual success flag. It does not predict success from the unbracketed inputs. The same one-bit statement for the repeated-value law concerns the specified two trees on ABC only. An auxiliary record is required only if the stated target must be recovered.

## 4. Next foundational reduction

### The Closed Pair Theorem

If AB has already been contracted to C and the only connection to the rest is its output, then replacing that completed subtree by C preserves all enclosing tree evaluations. Proof by induction up the path to the root, since each parent receives exactly the same input. If the join is open, C and AB have different futures. The shortest distinguishing suffix is CC, as the seven-test table shows. The surviving difference comes from allowing B to meet an outside letter. No extra origin label was attached to C.

Thus the remaining physical question is whether an encounter exposes only its result or leaves its constituents available for another comparison. The strict triangle admits both readings. Neither the inequality relation nor the collision theorem imposes access to the constituents, a memory requirement, or a physical scale.

### Verification boundary

* [Lean 4.36.0](Probe.lean) checked 32 local theorems under single-file lean -j1 -DwarningAsError=true. [Audit](lean.log) reports only propext, Classical.choice and Quot.sound. The proofs include unrestricted finite-list reduction, unique successful output, the tree cutoff, the 13 profiles and their 13/4/7 repair bounds, full substitution on raw words (rawCriterion) and profiles (substitution), outcome collapse, the repeated-value counterexample and the one-bit tree bound. The step/tree correspondence, prefix characterization, fixed-test lower bound and selective-substitution formula have written proofs above.
* [Independent census](run.py) counts bracketings by interval recursion on all 88,572 nonempty words through length ten. [Tables](tables.json) and [native checks](study.log) use finite, recovery, finite_model, memory and composition. The two-case finite_model fixture checks binary collision accounting only. [Replay](replay.log) covers 42 direct saved fixtures of the preceding two studies.
* [Visual tests](visual.log) check the interactive JavaScript by enumerating all strict trees through eight inputs against the census, with both rules rendered through six inputs in a DOM stub. This checks SVG generation and data, without browser screenshot testing.
* Reproduce from this folder with the pinned local binaries via source ./env.sh, bash verify.sh, python3 -B replay.py, python3 -B run.py, python3 -B selective.py, python3 -B embed.py and node check.cjs. The static illustration uses diagram.py with Pillow and the local macOS fonts. The HTML works offline.
