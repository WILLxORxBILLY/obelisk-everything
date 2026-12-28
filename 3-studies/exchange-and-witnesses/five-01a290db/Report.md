# When a copy determines its own output positions

[Interactive replay](Replay.html) · [Lean source](proof/Probe.lean) · [Dependency report](proof/check.log) · [50 short investigations](Studies.md) · [Recheck](recheck.sh)

**Result.** On an eight-state family spanning two phases of the previous three-record construction, a fixed composition of existing operations duplicates a value. Every such composition that succeeds on the whole family necessarily reveals that value in the positions of the equal outputs. Those positions can control a second interaction through the same fixed wiring. The original triple survives that interaction. This gives a mechanism for producing another instance of the same input-output operation.

I distinguish three kinds of input to the argument. The [four-state bridge](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean#L52) supplies the maps. The [recovery criterion](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean#L7) asks which targets are constant on the fibres of an available reading. The choice of adjacent sites, permission to compose the maps, and any rule enabling them are hypotheses of this study. The deductions here concern those hypotheses. No distance, metric, absolute time or shared phase is used.

## 1. Why these eight preparations?

Use the bridge chart 0 = is, 1 = neither, 2 = is not, 3 = both. The Boolean rails are respectively 10, 00, 01, 11. An odd label is either bottom or top in the rail order. The two even labels are incomparable. B(a,b) = (2a−b,a) modulo four, with inverse (b,2b−a). R writes coordinatewise meet first and join second. R is a two-output merge. It is distinct from the bridge's XOR fusion. Words below are chronological and subscripts give the first adjacent site.

Take the [previous S](../observer-01a290db/Notes.md), B₁ B₂⁻¹ B₁. Start from the four distinct triples (x,e,x⊕2) with x odd and e even. S sends each to (x,e⊕2,x). The union of these two preparations is exactly

    T = {(x,e,y) | x,y odd and e even}.

Thus one device must work both before and after equality has formed, without being told the phase. Restricting to the original four alone makes fixed-position copying easy by B₁². The extra four are decisive. This is a sector of the 24 distinct triples. The ordered sector, especially the middle even label, is supplied. A homogeneous triple is fixed by every generator, so none of these contacts can force asymmetry out of that state.

## 2. Copies must disclose their value through position

A successful word must end with two occurrences of the original y. Ask for no particular placement. Write ⊕ for XOR of the numeric chart labels.

The shortest word is **U = R₁ B₁ R₁ R₂ B₁⁻¹**. Its first three contacts send (x,e) to (1,s), where s = e⊕x⊕3. Then R₂ sorts s and y. The final inverse crossing gives

| Original y | Output | Reading of sites 1 and 2 |
|---|---|---|
| 1 | (1,1,s) | equal |
| 3 | (s,3,3) | unequal |

U fixes both output families. It requires neither a read during the word nor a prepared reference label. The whole output forgets exactly one input bit. For example, 101 and 321 both give 112. Given the old x one can compute e from s. [Native records](native/ports.log) verify the minimum for reversal and that the output equality alone determines y.

### Necessity for arbitrary finite words

Here is a proof independent of the search. There is always one even label. Say two triples are related when their even positions agree and both odd labels in one are the complements 1↔3 of the corresponding labels in the other. Their even labels may differ.

1. This relation pulls back through either crossing. Both swap the same positions and toggle the same high bit when parities differ.
2. It also pulls back through R whenever the outputs are related. On a mixed pair, the odd output must be 1 on the left or 3 on the right. The same odd position with complementary odd labels cannot occur in two sorted outputs. On two odds, two complementary sorted lists must both be constant, so their preimages equal those lists.
3. A successful word must use R. Crossings carry each original high bit to only one site, with changes determined by the original parities. The first R must act on a mixed pair. Otherwise the two orders of unequal odds become identical under R. Before this first R the two odd values can vary independently, the even label can be held fixed, and one of the odd carriers is y up to a fixed flip. The collision would destroy y.
4. Suppose two successful outputs with different y had the same even position. They would be related. Pull back to just after the first R. This contradicts the mixed-pair observation in step 2.

**Consequently the position of the single unmatched record determines y for every successful word.** Which positions mean which values may depend on the word. No fixed pair of positions can carry both copies on all eight inputs. The unmatched position is available from equality alone. The theorem applies to this ordered three-site menu, with no guard, no spare and no externally chosen branch.

The [complete search](native/three_records.py) closes 198,024 maps, including the empty word. Rail exchange 0↔2 commutes with the generators, so the four inputs with e=0 determine the other four. There are 288 successful maps, 18 position patterns, 16 maps per pattern. Every pattern obeys the separation theorem. The shortest success takes five contacts. [Search record](native/three_records.log)

## 3. Two ways to obtain the same operation

Set h = x⊕e⊕y. The following rule depends only on the current triple.

- If all three labels differ, apply B₁.
- If two agree, allow either adjacent R that changes the pair. Stop when neither changes it.

For x≠y the first B₁ leaves three different labels. B₁² sends the triple to (y,h,y). For x=y it is there already. At (1,h,1) only R₂ changes anything. At (3,h,3) only R₁ changes anything. The results are (1,1,h) and (h,3,3). Both are stable. Every execution with changes has length one or three. Allowing ineffective contacts also allows indefinite stalling.

The fixed word **V = U B₂ R₂** has exactly this same endpoint on T. For y=1 the last two contacts flip the residual even value. For y=3 they act on equal labels. The value h is conserved between input and output in the sense that XOR of the three labels is h. This is an endpoint statement. Reapplying V outside T can change the residual, for example 101 → 110 → 112. [All paths](native/normal.log) · [Lean comparison](proof/Probe.lean)

The current-state rule supplies permission to act on the equality pattern. The fixed word supplies contact order. Neither supplies a derivation of why the primitive contacts are physically available. In particular, an equality reading, an enabled interaction and an automatic selection of interactions are separate claims.

### Exactly how much does a fixed output location cost?

If the desired endpoints are (y,h,y), the rule “apply B₁ while sites 1 and 3 differ” stops after zero or two crossings. Without a guard, the necessity proof rules this out. One additional site initialized to 3 between e and y suffices. The following fixed word returns the extra site exactly, with output (y,h,3,y).

    R₁ B₁ R₁ B₁ B₁ B₂ R₃ B₂⁻¹ B₃ B₂⁻¹ B₁ B₁ R₂

This proves minimum extra site count one for that fixed task. The 13-contact witness has no length-optimality claim. The [17-contact extension](native/handoff.log) accepts either odd spare z, sets it to 3, and writes (y,x⊕e⊕z⊕y⊕3,3,y). Both finite statements are checked in Lean.

## 4. The result does work on another pair

Take either output q of the copy procedures. Append (a,b) with a and b on the same surface. Execute **B₃ B₄ B₄ B₃**. Direct substitution gives

    (q,a,b) → (q,a⊕d,b⊕d),     d = 2·((q₃ mod 2) XOR (a mod 2)).

The last site of q is even for y=1 and odd for y=3. Thus the same contact network gives two different operations and restores all three controlling labels. On (3,3) it writes (y,y). One can wire either output into the last site of a fresh (x,e,_) and repeat. The [three-generation check](native/descendants.py) compares the whole eight-input response at every generation in 1,024 cases. This reproduces a classical operation on chart labels. It requires fresh records and connections. It makes no assertion about copying an unknown quantum state.

There is also a construction without named blank labels. After U, one extra B₁⁻¹ puts y at the first slot and leaves one y among the other two. Repeat toward the left on fresh (odd,even) pairs. Induction gives one leading y and one y per consumed pair. [2,728 chains](native/ports.log) through five fresh pairs verify this. The two-slot remnants need the appropriate wiring to be used again.

A separate [encoding](native/generation.py) C(x,e)=(x,e,3) supports NOT by B₁². On two such blocks B₃⁻¹ B₂⁻¹ R₁ B₂ B₃ computes AND and OR on the odd entries using 1 as false and 3 as true. Replacing R₁ by B₁ exchanges those entries. The [duplication word](studies/i09.md) creates another valid block from a raw distinct triple, preserving the source. These give [Boolean formula evaluation](studies/o09.md) with allocated sites and fixed wiring. The formula still comes from the wiring.

## 5. Current state, interior, and causal order

For the full menu the coarsest reusable equality record has **34** classes on triples, compared with **10** for crossings alone. On n≥3 sites the new count is (4ⁿ+2ⁿ)/2−2. Simultaneous rail exchange and merging the constant tuples are the only ambiguities. [Local proof](studies/s03.md) · [Chain proof](studies/s04.md) · [Adjacent reads](studies/s07.md)

That quotient does not specify how two independently described mixed blocks are joined. Before R, two such blocks permit eight relative frames. With R the remaining ambiguity is a single relative rail swap. Comparing one even slot from each fixes it. [Alignment](studies/i01.md) · [One-bit repair](studies/i04.md). This is a precise candidate for information a shared interior must carry under these tests. It does not identify the physical interior field with a bit.

One further invariant limits reuse. The number of even labels decreases by two exactly when R meets 0 and 2. It never increases. On a cycle, one cannot use that loss to transmit a change between 0 and 2. [Proof](studies/o07.md). The reusable control above exploits the distinction between 1 and 3. They have different order relations to every even label.

On completed code blocks the 13-contact operation overwrites the left logical value by the right and preserves each local x⊕e. This induced operation is idempotent and satisfies Yang–Baxter. Its logical actions on n blocks are counted by the [Catalan numbers](studies/s10.md). Arbitrary interleavings of the microscopic contacts need separate justification. For example, start from 103|103|103, execute 11 contacts of the left 17-contact word, the whole right word, then finish the left. The result 103|123|103 differs from both serial outcomes 103|103|103. The logical values agree but the local residual has changed.

[An asynchronous alternative](Async.md) proves a sharp action count for overlapping equality-controlled contacts, including an orientation effect on the worst case. No common clock enters either calculation.

## Scope of verification

The [Lean log](proof/check.log) covers 14 side-study theorems using the existing Bq, Bqinv and R definitions. New results use at most propext. The imported recovery theorem lists Classical.choice. The general separation argument and asynchronous bound are written proofs. The search and native recovery results are finite computations. The 33 checked native requests include eight previous comparisons and 25 additional requests. The local compiler independently checks the specified recovery minima. It does not synthesize or certify physical wiring. Run bash recheck.sh from here to regenerate the checks and python3 replay.py for the viewer. No Lake build is involved.
