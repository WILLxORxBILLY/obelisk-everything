# Which distinctions can one run recover?

[Try the experiment](index.html) · [Native example](OneRun.obl) · [Exact bound](Sharp.lean) · [Replay and evidence](#verification) · [Earlier formation study](../formation/README.md)

**The possible futures can distinguish more than any one execution can recover.** This happens even with four active inputs, a fixed readout, all generated actors available, and a complete record of every reply. There is an exact criterion for when it happens with total production. The existing turn operation has different behavior on the same inputs.

## 1. The question and its assumptions

Grant a witnessed positive comparison between a and b. Write p = [a,b] = a ⊕ b. The [previous study](../formation/README.md) shows B(p,a) = B(p,b) = 1. Which of a and b is currently the target? More generally, can the comparison with p tell us which member of a finite positive set X was the starting target?

* The [decision ledger](../active-existence/sources/PREMISE-LEDGER.md#L28) includes the witnessed comparison, retained items and selection from the present. It does not specify that the entire present available to a selector consists of a single bit. The smaller interface is a test of what that bit alone supplies.
* Use the existing [F2](../active-existence/sources/spec/F2.md), [F4](../active-existence/sources/spec/F4.md) and [F8](../active-existence/sources/spec/F8.md) comparison algebra. D is a symmetric binary table with silent diagonal. Count distinct meanings by comparison rows, so any unobservable directions in coordinates are factored out. The native bracket is `other`. A named list of alternatives is a `case`.
* For the main experiment, a single unknown target x is updated using the existing **total** dictionary operation Fᵣ(x) = B(r,x)(r ⊕ x), spelled `produce(r,x)`. Record B(p,x) initially and after every call. Each later call acts on the preceding output. There is no second copy of the unknown input. The zero profile is absorbing. A miss in this calculation is a total function application. It carries no assertion that a silent pair is a productive act in F20.
* [F21](../active-existence/sources/spec/F21.md) and [F22](../active-existence/sources/spec/F22.md) compare the answers to **all** possible continuations. Here they are continuation words on the target from each candidate state, as in native `compile`. A particular experiment gives one sequence of prefix answers. [F15](../active-existence/sources/spec/F15.md) then asks which distinctions that record preserves.
* We quantify over finite words and, for an upper limit on what is possible, finite decisions based on all replies to date. A decision tree only indexes existing words. It supplies no clock, mandatory progress, priority or additional language operation. A fixed word is a program specified for a test. A selector using just the current bit has strictly less information. The retained history model is analyzed separately in section 7.

## 2. The smallest parent test

Put Fᵣ = produce(r) and Tᵣ = turn(r). For the two positive parents, hold the probe p fixed.

| Initial target | Initial bit | After Fₐ | After Fₐ again | After Tₐ alone |
|---|---:|---:|---:|---:|
| a | 1 | 0 | 0 | 1 |
| b | 1 | 0 | 1 | 0 |

In the first production, a goes to zero and b goes to p. Both read zero. The next identical production keeps zero at zero and takes p back to b. This illustrates the identity

    Fᵣ(Fᵣ(x)) = B(r,x) x.

The gate's hit survives as a condition on the original input. On the positive side B(p,x) = 1, the second readout is exactly B(r,x). Thus **repeating a single fixed actor recovers any one chosen comparison** with the original target, even when a first production reveals nothing. The initial actor is still a choice.

This length is sharp for the two parents. Any r that hits both parents preserves their common bit on the first step. An r missing both sends them both to zero. An r hitting just one has B(p,r) = 1, so the survivor reads zero as well. To distinguish in two steps, the first actor must hit exactly one. The next must hit p and the surviving target. All four ordered words aa, ab, ba, bb work. A successful word from equal initial readings always leaves at least one target at zero. If every application were required to hit both alternatives positively, no word would separate them.

[Unread.obl](Unread.obl) · [Both.obl](Both.obl) · [Distance.lean](Distance.lean) · [Optimal.lean](Optimal.lean)

## 3. Four distinct futures that no single production run can identify

Take the two independent positive pairs (a,b) and (c,d), all cross comparisons zero, and p = a ⊕ b. The following are actual declarations from [OneRun.obl](OneRun.obl).

```text
case square = [a,ac,ad,acd]
read start = compare(p,square)
read x = compare(c,square)
read y = compare(d,square)
```

Here ac = a ⊕ c, ad = a ⊕ d and acd = a ⊕ c ⊕ d. The executable source also constructs every production below and checks the readout columns.

| Target | Fresh call c | Fresh call d | One run c then d, initial bit included |
|---|---:|---:|---|
| a | 0 | 0 | 100 |
| a ⊕ c | 0 | 1 | 100 |
| a ⊕ d | 1 | 0 | 111 |
| a ⊕ c ⊕ d | 1 | 1 | 110 |

The first two result columns answer separate questions about the same original input. Together they separate every pair. In the closed case list with zero added, native `compile` gives five classes. Yet the first c in the actual word sends both a and a ⊕ c to zero. Their past readings agree, their targets now coincide and no continuation can tell which was present.

Swapping c and d just changes which pair merges. Even arbitrary generated actors and adaptive choices cannot succeed. The four input rows XOR to zero. Hits against any actor therefore have even parity. A first miss kills at least two. While all four hit, they undergo a common translation, their readings stay equal and their XOR remains zero. This argument repeats indefinitely.

[FromPrograms.lean](FromPrograms.lean) connects the universal impossibility proof to the emitted `case_square`, checks the compiled partition and computes the example tapes directly from the certificate definitions. It also checks two sets where recovery succeeds.

## 4. Exact law for one continuing target

Fix the full menu of generated production actors. Let X be k distinct candidate rows with k ≥ 1 and B(p,x) = 1 for every x in X. Write span and rank over the binary field on **comparison rows**.

| Condition | Minimum worst-case number of production calls |
|---|---:|
| rank(X) < k | Impossible |
| rank(X) = k and p outside span(X) | k − 1 |
| rank(X) = k and p in span(X) | k |

A fixed word attains the bound in every possible case. Adaptive calls chosen after seeing the entire preceding record cannot improve it. The count excludes the initial observation.

[Single.lean](Single.lean) proves feasibility. [Lower.lean](Lower.lean) and [Upper.lean](Upper.lean) give matching bounds. [Sharp.lean](Sharp.lean) proves the same necessary and sufficient condition for a given budget for arbitrary finite tests and fixed words.

### What Lean states exactly

For a list X without duplicate candidates, `Upper.full D X` says that **every assignment of bits** on X is realized by some comparison B(r,−). For a finite binary table this is equivalent to independence of the rows indexed by X. The map taking r to its k readings is linear with those k rows, so being onto is exactly rank k. Applying the same equivalence to p :: X gives the span test when X is independent. The code uses the bit-assignment formulation throughout. The rank translation is ordinary finite linear algebra.

`Sharp.feasible` requires full X, k ≤ budget + 1, and full (p :: X) when k = budget + 1. The two equivalences in Sharp are the kernel-checked budget statement. A finite test's height bounds all branches. Unreachable branches may be stopped immediately. Every finite collection of starts identified at finite times has a finite maximum of those times.

### Why independence is necessary

Before a candidate is extinguished, it is always its initial value plus a common translation z. Thus the surviving candidates have the same current reading. An action that misses two survivors makes them identical forever. A successful test can drop at most one at each call.

More strongly, if a test succeeds, every assignment of bits to the initial candidates can be recovered by a single linear comparison. Induct on the test. At a leaf only one surviving origin is possible, so either constant value is available there. At a call, apply induction to the survivors. The question of who survived is a linear comparison on the original positive inputs, since B(r,x ⊕ z) differs from B(r,x) by the fixed bit B(r,z) and B(p,x) = 1 supplies that constant on X. If one input dropped, the complement of this comparison changes just its assigned bit. This extends every assignment from the survivors to the whole set.

### Why the exact cost has the extra term

At most one origin can drop per call, so k − 1 calls are necessary. To attain equality, each step must drop exactly one and leave the other readings at 1. If the other readings were zero they would still agree with the dropped input, leaving too many unresolved candidates for the remaining depth. Every actor used along the surviving branch must therefore be silent against p.

If p is a sum of members of X, that sum involves an even number since p reads 0 against itself and 1 against every member. Common translation of that even subset leaves its sum equal to p. On the first step that drops a member of this subset, the actor hits all but one of its members. That makes it positive against p, contradicting equality in the bound. At least k calls are necessary.

If p is outside the span, the freedom to prescribe readings on X together with p lets each step miss just one candidate and keep the survivors positive to p. Correct for the accumulated translation using the known p-bit. This gives k − 1 calls. If p is in the span, first choose a member of its support. Repeat an actor missing only that member. These two calls return every survivor to its original value. The remaining independent set no longer spans p and takes k − 2 more calls. The existence proof chooses witnesses to demonstrate feasible words. No such order is installed as a priority.

| Positive inputs in the native example | A shortest word of actors | Recorded strings |
|---|---|---|
| a, b | a, a | 100, 101 |
| a, ac, ad | p ⊕ c, d | 111, 110, 100 |
| a, b, ac, ad | b, b, p ⊕ c, d | 10111, 10000, 10110, 10100 |
| a, ac, ad, acd | None | Every strategy merges some pair |

## 5. What selection can see

Now restrict the selector to the current bit. Let r be whatever it selects on 1 and s whatever it selects on 0. Allow an external observer to keep the entire tape. For any two p-positive starts x,y, write qₖ for the reading after k calls under this fixed function. [Bit.ceiling](Bit.lean) proves

    (for every k, qₖ(x) = qₖ(y))  iff  q₂(x) = q₂(y).

If r is silent against p, the first reply is the r-hit. Survivors alternate under r with reading 1, and zero stays zero. If r hits p, every first reply is zero. A second actor silent against p leaves all future replies zero. Otherwise the second reading tells who survived both calls. Surviving both fixes the original r-reading and s-reading. Equal values for the p, r and s comparisons are preserved by this selector's common steps. Everyone else has reached zero. This proves the claim even for indefinitely repeated invocation.

Consequently a selector seeing only the current p-bit can expose at most two classes of positive starts across its entire output history. Any chosen comparison can reach that ceiling if it separates some candidates, just by using the same actor on both replies. Recording all previous replies or using a longer prescribed program changes the resource available to the controller. The ledger's present-only decision by itself imposes no one-bit restriction. Nothing here requires the selector to be invoked.

## 6. Change only the available operation

[TurnRead.obl](TurnRead.obl) uses the identical comparison table, four candidates and readout p. Existing [F18](../active-existence/sources/spec/F18.md) total turns keep the target unchanged on a miss. On a hit, the update agrees with production.

Choose r = b ⊕ c followed by s = b ⊕ d. On the four inputs from section 3, the first turn's p-reading is B(c,x). The second turn's p-reading is B(d,x). These two bits identify all four inputs **in one continuing run**. Each turn is reversible. Two calls are necessary since the initial bit is constant and one binary answer cannot distinguish four alternatives. These turns include silent applications.

[Turns.read_all](Turns.lean) generalizes the construction. For any q with B(p,q) = 1, a turn by p ⊕ q makes the p-reading equal to the original q-reading. After this step any finite list of desired comparisons can be recovered in one further turn per comparison. Transport future queries with the target using invariance of B. When a desired query is silent to p, XOR it with the transported earlier probe that hits p. That earlier answer is already recorded and can be cancelled. The proof constructs a single predetermined word.

As a consequence, at comparison rank d an active p can recover a complete unknown comparison row in exactly d − 1 total turns with prefix readings. Complete p and one positive neighbor to a row-space basis. The construction reads that basis. The matching lower bound follows from 2^d possible rows and one initial bit. The same count holds for the full positive half of 2^(d−1) candidates. These rank and counting statements are consequences of the checked word construction. All generated actors and total turns are essential to this assertion as stated.

### Possible futures with a smaller production menu

[Visible.lean](Visible.lean) treats an arbitrary fixed menu M of total production actors. Form the graph on p and M, joining positive pairs. A candidate can eventually read 1 iff it hits some vertex in p's connected component. Its shortest time to a 1 is the smallest graph distance to such a vertex. Two candidates have identical p-futures iff both are forever invisible or they agree on p and on every offered actor. In fact, if a suffix t reads 1, applying r twice before t recovers the original r-hit. The rest follows by induction on the word.

With the full menu and active p, two different rows need zero calls when already separated, two when they are both positive and their sum has p's row, and one otherwise. This is a **pairwise** distance. It does not give a common identifying word for an arbitrary set. [Distance.future and distanceTwo](Distance.lean) formalize the distinction.

## 7. Back to the original retained expression

Return to the existing [retained model](../active-existence/sources/WhatIsCounted.lean) and [positive-pair interpretation](../active-existence/Bridge.lean). Every positive ordered pair of present items is permitted. Each performed pair keeps its exact ordered construction name. The same ordered act repeated reuses that name. Future permissions over exact names determine the set A(h) of past acts, by [Past.same_iff](../active-existence/Past.lean). These hypotheses are independent of the continuing single-target experiment above.

After forming p from (a,b), both L = (p,a) and R = (p,b) are possible and neither needs to have occurred. Consider the four histories obtained by performing neither, just L, just R or both. For example, asking whether (p,[p,a]) is permitted tests whether L occurred. This permission can differ without anybody executing the test.

* [Admission.exact_iff](Admission.lean) handles all previously unperformed parent acts at any allowed history. Among states obtained by taking arbitrary subsets of these acts, a word is either refused everywhere or admitted precisely when a specified subset of bits is present. The required bits are the made names the word would use before making them itself. Every such positive conjunction is realizable by an existing word. A word with different permissions across these states necessarily **changes the exact F22 class** wherever it is executed successfully. A refusal is no event.
* [Sync.lean](Sync.lean) proves that exact classes are reachable precisely in the direction of inclusion of their performed-act sets. Thus hL and hR are individually reachable from h. A single retained run cannot visit both exact classes. It can still do both acts and reach their union. Two histories followed by the same admitted word become equivalent exactly when that word includes every act in their symmetric difference. Its smallest possible length is the size of that difference. In particular L alone erases the distinction between h and hL. It makes L true in both. Even knowing the common word, no nonconstant question of the starting class is recoverable from the final class after **every** allowed common extension.
* [Trap.lean](Trap.lean) treats any deterministic present-only choice function. An old exact action preserves the exact class. Once selected from that class, repeated invocation cannot switch away. At the level of meanings, the positive triangle {a,b,p} is already closed under all permitted productions. The same set of meanings gives all the same projected permission futures. A selector using only that record must keep offering the same ordered meaning pair whenever invoked. L and R have different projected pairs. It cannot select L and later switch to R on that record alone. Exact names, multiplicities or additional records can change what it sees.

Thus an observation that proves two futures different need not be a test that can be run while leaving the current state intact. The [D6 interaction question](../active-existence/sources/spec/D6.md#L33) and the [F22 enactment question](../active-existence/sources/spec/F22.md) are not resolved by identifying a distinguishing continuation. A program requiring a particular recovery task can force a minimum amount of work or make that task impossible. No invocation, mandatory target record, fairness requirement or tie-break follows from the calculation.

## Verification

The local ZIP includes this study and the unmodified prior formation, active-existence and shared-boundary packages. Their [formation receipts](../formation/sources/receipts.json), [register and model receipts](../active-existence/sources/receipts.json) and [pinned build inputs](../shared-boundary/inputs.sha256) preserve source provenance. The shared-boundary research commit is a633699f71fa0ee615bd8b0d62ae6daad56552aa. The isolated language replay uses the code pinned at 5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d and the repository stand-in for the unavailable original obelisk-core. The retained model comes from bc753bae508a06e98b40684446f6cbc84b9d126f.

| Source | Native judgments | Checked subject |
|---|---:|---|
| [Unread](Unread.obl) | 26 | Positive pair, first and second reading, reversible control |
| [Both](Both.obl) | 22 | Generated parents and restricted menus |
| [OneRun](OneRun.obl) | 18 | Four-start obstruction and two successful sets |
| [TurnRead](TurnRead.obl) | 9 | Reversible recovery of the identical four starts |

[Commands and exit codes](evidence/commands.log) · [Results and source digests](evidence/results.json) · [Run log](evidence/verification.log) · [Verifier](verify.py)

All 75 new native judgments succeeded. Reversing each verdict individually failed at precisely the changed index. The 74 formation judgments also matched. The four raw certification commands exited 2 because the isolated project lacks StandardComplexity. Lean 4.36.0 checked the emitted sources after removing only that unused import. The raw sources, adjusted versions and logs are preserved side by side. All 122 certificate and 99 supplementary dependency reports use subsets of propext, Quot.sound and Classical.choice. No sorryAx was reported. These checks cover the specified sources, without certifying the entire compiler.

The [independent search](audit.py) compares fixed-word breadth-first search and adaptive decision trees by a least fixed point over reachable candidate sets. It uses no conjectured depth cutoff. The [results](evidence/audit.json) match the sharp formula on all 9 rank-two and 3,825 rank-four cases and 68 sampled rank-six cases. The rank-four counts at zero, one, two, three and four calls are 120, 360, 540, 360 and 840. Another 1,605 are impossible. The [separate controls](controls.py) check pair distances, all 3,840 rank-four current-bit selectors across active probes and a full three-turn reading for each active probe. [Control results](evidence/controls.json) · [Offline interface test](evidence/page.log)

### Replay

Use Python 3.12, Rust and Cargo 1.90.0 with locked crates available, Lean 4.36.0 on PATH, and a second Lean 4.15.0 executable for the earlier checks. From the unpacked access directory run the following with fresh output paths. The first three builds may be reused if their exact outputs already exist. The fourth build ran to exit 0 here. Playwright and Chromium are needed only for the last check.

```sh
sha256sum -c MANIFEST.sha256
(cd ../shared-boundary && python verify.py /workspace/scratch/obelisk/boundary/replay)
(cd ../active-existence && python -B verify.py /workspace/scratch/obelisk/boundary/replay /workspace/scratch/obelisk/active-existence/release /workspace/scratch/obelisk/lean-4.15.0-linux/bin/lean)
(cd ../formation && python -B verify.py /workspace/scratch/obelisk/boundary/replay /workspace/scratch/obelisk/formation/release /workspace/scratch/obelisk/lean-4.15.0-linux/bin/lean /workspace/scratch/obelisk/active-existence/release)
python -B verify.py /workspace/scratch/obelisk/boundary/replay /workspace/scratch/obelisk/access/release /workspace/scratch/obelisk/formation/release /workspace/scratch/obelisk/active-existence/release
python -B audit.py
python -B controls.py
python -B test_page.py
```
