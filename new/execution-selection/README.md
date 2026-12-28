# What the Obelisk primitives force

**They determine an answer to a specified operation. They can also determine what every possible choice has in common. They do not generally determine permission, a next occurrence, or which actor acts.** With witnessed positivity, at least one positive comparison has already happened. The counterexample below grants more than that. Even when the first actor, first target, first result, present record and two available turns are identical, two total present-only selectors give different next results.

No scheduler, priority, obligation, cost minimizer or rule about retaining repeated occurrences is adopted here. All statements about a sequence of calls are conditional on those calls being made.

## There is always another construction

**For every finite collection of comparison terms, each anchor a with a positive partner in the collection has a positive partner t there for which neither ordered construction [a,t] nor [t,a] is in the collection.** Both new terms still compare positively with a.

Choose t of maximum syntax-tree size among those partners. This choice is a proof of existence only. Self-silence and XOR give B(a,[a,t]) = 0 ⊕ 1 = 1, and likewise in reverse order. Each composite is larger than t. If either were already in the collection it would contradict maximality. [Fresh.open_construction](Pair.lean#L182) proves this for arbitrary sets of input probes and finite lists of terms in the actual language grammar. The result concerns syntax trees. It does not require there to be a new meaning. For example [a,[a,b]] reads like b.

This is the precise sense in which there need be **no last possible construction**. In an append-only process that admits every previously unused positive pair of distinct constructions, a fresh one remains available. Even if pairs are unordered, neither orientation of the composite above has been stored. A process additionally required to keep servicing such choices cannot reach a terminal bank by exhausting those pairs. The proof says nothing about another invocation arriving. It also does not require a store to keep one entry per occurrence.

## Start with one positive pair

Let B(a,b) = 1 and p = a ⊕ b. The .obl definitions give

- turn(a,b) = turn(b,a) = produce(a,b) = p.
- B(a,p) = B(b,p) = 1 by bilinearity and self-silence.
- turn(a,p) = produce(a,p) = b, and turn(b,p) = produce(b,p) = a.

So the **first returned profile** is independent of direction for that positive pair. The actor and the ordered trace can still differ. If a, b and p are available, all three profiles can be returned by positive pairs. This holds inside any symmetric binary comparison table with silent diagonal containing that pair. The three profiles remain different even after identifying equal comparison rows.

[Pair.lean](Pair.lean) proves these facts on the language's own profile operations. Its before and after theorems quantify over positive candidate expressions on the indicated support. They say nothing about running every candidate. Retaining p here is a condition. F13 still distinguishes a new construction from an old construction with the same profile. None of this requires an overwrite.

A sharper test applies to **any** larger available set S containing the triple. Ask whether the bit B(q, returned profile) must have value t over all positive pairs in S. This happens exactly if t = 0 and B(q,u) = B(q,v) on every positive edge u,v of S. Indeed, the bit on a positive output is the XOR of the two endpoint bits. The three possible outputs a,b,p force a common bit to equal its own XOR with itself, hence zero. Conversely equal endpoint bits suffice. This is `forced_probe_iff`. Narrowing the candidate set changes the question.

## Why a witnessed first action does not settle the second

[AfterWitness.obl](AfterWitness.obl) starts at the minimal two-port table. [WhichTurns.obl](WhichTurns.obl) uses the fixed carrier [a,b,p], two supplied turns [turn(a),turn(b)] and the present record R(x) = (B(a,x), B(b,x)). This record distinguishes all three targets. We follow the returned profile as the next target in this test. The construction history may be kept separately. This carrier is not asserted to be the whole Obelisk state.

Fix the actual first call to be turn(a,b) = p. At p, each actor compares positively. Both legal choices return 1 to the probe B(p,−), but a returns b and b returns a. The probe B(a,−) separates them immediately. Applying the same further turn by a separates their B(p,−) readings too. That last turn is silent on a, so this particular distinguishing continuation uses the total turns.

### A1 · What is permitted?

Even keeping the conditional operations fixed and preserving the observed call, any subset of the two turns at the new record p is compatible with permission-aware reuse. There are four possibilities, including no enabled action. [Witness.any_subset](Witness.lean#L42) proves this on the emitted machine. These are mathematical restrictions used to test implication. The .obl tests supply their transform lists explicitly. An empty menu cannot support a mandatory legal choice there.

More generally, suppose the same input record and action label determine both permission and the next record, as required by `Reusable` with distinct labels. A restriction preserves this property **iff** the new permission bit agrees across all cases sharing a record for each originally enabled action. At any available, untested record–action pair we can turn that bit off while preserving every tested flag and result. This is [permission_iff and fresh_permission](Execution.lean#L18). Stronger constraints on a formulation can remove this freedom.

Even a known permission and effect say nothing about how many calls arrive. Ending the supplied trace after its witnessed first call and considering a legal extension have the same past. No extra waiting operation is required. The witnessed reading of F2 excludes an entirely unwitnessed history.

### A2 · What is selected?

Hold both turns available. In the table, bit 0 names turn(a), bit 1 names turn(b). Each row is a whole deterministic function on the three attained records, ordered by target a,b,p. The observed call fixes the middle bit at 0. The other two bits exhaust the four possibilities. The .obl queries in the second column compute the bits. No external table of choices was inserted into the programs.

| Bits | Query with ra = B(a,x), rb = B(b,x) | Targets beginning at b | Always positive? |
|---|---|---|---|
| 000 | other(ra,ra) | b → p → b → p → b … | No |
| 001 | change(ra,rb) | b → p → a → a → a … | No |
| 100 | other(rb,change(ra,rb)) | b → p → b → p → b … | Yes |
| 101 | rb | b → p → a → p → a … | Yes |

The first row is positive along this run but silent on the unvisited target a. The last two are positive everywhere and agree on the entire first call. A selector is a function of the present record alone. The earlier call constrains which functions are consistent with the evidence. The functions themselves do not read history.

**Exactly two selectors remain even if we insist on positive choices everywhere.** On a the only positive actor is b. On b it is a. On p either works. The two queries witness both possibilities. They are alternatives for a proof, not instructions to choose one. D7 calls for a specified tie-break once a selector is admitted. The dictionary's first indices choose certificate witnesses and representation order. Reversing the candidate rows in AfterWitness exchanges the least true and false indices while the verdict stays free.

If a choice must also respect swapping a and b in the unlabeled present machine, p stays fixed while the two actions exchange. No deterministic single action at p respects that symmetry. [Witness.symmetry](Witness.lean#L88) exhibits the obstruction. Requiring that invariance is an additional condition. Using an ordered prior call as a visible orientation would change the information supplied.

### Does the first index force a next act?

The later [deep-pass version 90](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fa2e154f768a902073dda437edfacada6d2f1a4e/deep-pass-20261222/open-questions/OBL-TIEBREAK.md) suggests that the lexicographic least pair in the dictionary supplies D7's tie-break. The crucial words in invariant 5 are **“Every collision refutation”**. It orders the proof of a failed recovery judgment. The [implementation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs#L209) gives the predicate being tested.

[FirstIndex.obl](FirstIndex.obl) holds the order [a,b,p] and the constant record fixed. Asking for B(a,−) yields least collision (0,1). Asking for B(p,−) yields (0,2). With [0,a,b,p], asking for B(b,−) yields (0,1), the **silent** pair (0,a), although a positive pair is available. [Actual witnesses](evidence/FirstIndex.json). A collision is a pair of cases with equal record and different answers. A positive pair satisfies a different predicate.

One could apply lexicographic order to positive pairs, but that requires specifying that those pairs are the actions and that this order is to select them. In the [version 90 program](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fa2e154f768a902073dda437edfacada6d2f1a4e/deep-pass-20261222/tools/obl_tiebreak_check.py#L15-L26), the loop, list of pairs, first eligible choice and append are explicit. Its two admission policies both leave a further candidate. They do not exhaust the admissions compatible with a witnessed first call. The [framework's Step 90](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1ed4395665e1adc8224fe45e7c62d4c16979118e/framework-20261223/CHAIN.md#L325-L335) instead distinguishes depth from the event schedule under retained terms and a fixed pair law. These are compatible conditional results. Neither establishes an automatic dispatcher from comparison alone.

### What remains forced for every length?

[Witness.lean](Witness.lean#L112) proves both classifications for every observation q of the current target, with any output type. Agreement means that all the relevant selectors give the same q at every equal number of invocations starting at b.

| Choices being compared | Necessary and sufficient for agreement |
|---|---|
| Two named turns, always choosing a positive one | q(a) = q(b) |
| Both total .obl turns, including silent applications, with the first call fixed | q(a) = q(b) = q(p) |

In the first row, B(p,x) must flip at each call. It reads 1,0,1,0,… from b. Either choice on p returns a or b. At either of those targets the only positive turn in this list returns p. The two positive selectors already require q(a) = q(b) at the second call. For the second row, selector 001 can stay at a on the third call while 100 returns to p. That removes the last nonconstant answer.

These statements concern this two-actor test only. In particular the alternation is not a clock, a universal law of positive pairs, or evidence of a duty to continue. Allowing p itself to act, changing the target convention, or observing the full derivation changes the problem.

## The general test for selection

Let X be cases requiring a legal response, R the selector's present record, and H the already observed record–choice pairs for one fixed selector. For a record z, keep exactly the actions that are enabled in **every** case with R(x) = z and agree with every choice already observed there. Call this set C(z). If success conditions are part of the question, only count actions certified viable under those conditions. There must be a common continuation policy when a task requires one.

For deterministic record functions with these pointwise constraints, assume at least one globally valid function exists. [possible_iff and forced_iff](Execution.lean#L77) prove that C(z) is exactly the set of choices attainable by whole compatible selectors. For sufficiency change one record value of any valid function to the proposed choice. That change applies at every visit to the record. Necessity follows because the function cannot see which hidden case supplied the record.

- If an attained C(z) is empty, a mandatory record-only choice is infeasible.
- A singleton forces a choice conditional on a call. Otherwise the identity of the action is open.
- An answer v is forced exactly when q(x,a) = v for every compatible x and every a in C(z). This is F15/F16 applied to the actual choices still possible.

**One run suffices to test agreement of all record sequences.** Assume permission-aware reuse for R with the action label retained, and fix any globally valid reference selector. Along its run check whether every action in C(z) gives the same next R as the reference choice at each visited z. This is necessary and sufficient for all compatible selectors to give the same R sequence from that start at every invocation length. Sufficiency follows by induction. For necessity, change the selector at z as above. If the modified run differed earlier, agreement already failed. Otherwise reuse transports the comparison at z even if the hidden cases differ. See [all_lengths_iff](Execution.lean#L121). There is no assumption of finitely many records or a bound on when to stop this check. On a finite deterministic record trajectory, a repeat suffices.

This uses the same reusable record for deciding and comparing. A coarser instant observation can agree yet fail reuse. In WhichTurns the single probe ra has two classes with turn(a) alone. Adding turn(b) requires three. The targets b and p both read 1 but turn(b) sends them to b and a, with different answers. The joint record works for either ordering of the labels. Additional constraints coupling choices at different records, such as a symmetry requirement, need their own extension test.

[Evidence, sources and reproducibility](REPLAY.md)
