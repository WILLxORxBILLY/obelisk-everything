# How much movement can an anonymous reader tolerate?

[Published pair](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1de3bbdb966de3ddeae707baa2409192584df6bf/new/dynamical-grounding/Sites.md#2-the-exact-full-operator-ambiguity) · [Pin](pins.tsv) · [Lean proofs](Aperture.lean) · [Game](check.py) · [Native controls](native.py) · [Replay](verify.sh)

## Which channel reaches the hidden four?

In binary rank eight let $e_i=2^i$. Basis vectors compare positively exactly when their three-bit indices are Hamming neighbors. Extend $q(e_i)=1$ by that polar pairing $B$. The common square is $P=(16,32,64,128)$. The four other factors in the two published frames are
\[
 (1,2,4,8),\qquad (14,13,11,7).
\]
They are the units and their complements within the low face. Both frames are independent and generate all 120 odd values by adding hitting pairs. Their graphs have 12 and 20 edges. The aggregate operation on each input $x$ sums each factor's separate turn difference, giving $FF^\top Bx$ for frame matrix $F$. The change of frame is $I+J$ on the low face for the all-ones matrix $J$, and identity elsewhere. Its product with its transpose is identity. [check.py](check.py) also verifies the two closures and all 256 inputs independently. With only this common operator and common ambient interventions induction preserves equality of the entire view.

**Additional interface.** One anonymous aperture returns $B(a,v)$ for a chosen combination $a$ of common pins and an actual noncommon factor $v$. Initially both frames and all four positions are possible. No hidden site name is delivered. If a reader can remain on one of the common factors, a clone or a fabricated stream, the identical transcript is again possible. Actual return, pin access and association to a noncommon factor are supplied resources. Successful graph recognition still leaves token identity open.

## Exact prices

Index the four alternatives by the selected or missing bit $i$. Write $b=0$ for the cube and $b=1$ for its rival. A probe $16a$ gives $a_i\oplus b\,\mathrm{parity}(a)$. Ask 48 first. On one ask 64, on zero ask 16. The first answer selects a pair containing $i$. The second tests an index outside that pair, hence returns $b$. A nonconstant mask gives both values on units. A constant mask has even weight and agrees on complements. One read never suffices.

**All two-read plans for a persistent factor.** An odd first mask cannot work. On a branch the unit and complement indices form disjoint odd groups partitioning the indices. To separate, a second mask must take constant values $c,d$ on the respective groups. Its parity is $c\oplus d$, so its complement-side response is $d\oplus(c\oplus d)=c$. An even nontrivial first mask splits 2+2 with the same indices possible in both frames on each branch. Each second mask must be odd and constant on its group, which suffices. There are $6\cdot4^2=96$ ordered plans. Requiring positive common actors leaves four adjacent first masks and every second mask, hence 64.

**Two fixed probes fail.** Let the columns on the units be $c_i\in\mathbf F_2^2$ and put $s=\sum c_i$. The complement outputs translate the columns by $s$. If disjoint, the columns use at most two symbols. With even total multiplicity their sum is then zero or the difference of those two symbols. Either causes overlap. Three fixed singleton probes suffice by thresholding the observed weight at two. The same fixed and adaptive prices hold for every even number $d\ge4$ of unit versus complement alternatives under arbitrary binary linear probes. Split into two nonempty even groups and probe one singleton outside the observed group.

## Exact movement theorem

Let $R$ be any known reflexive relation on the four indices. After each query the contact can change to any permitted successor. All paths are admitted in both frames.

**Two reads suffice exactly when** a permitted first pair split $G,H$ has $R(G)$ and $R(H)$ both proper. Reflexivity admits constant paths, so the preceding lower bounds still apply. In the selected branch either frame can now occupy any successor. A separating second mask must be odd and constant over this successor set. This is impossible on all four and is attained on every proper set by probing an omitted singleton. Each starting index can thus have at most three successors. Rows $(11,11,14,14)$ in four-bit masks attain the bound with the 48,64/16 program. Persistence is stronger than necessary.

**Any number of reads.** Maintain the two supports $(U,V)$ of still possible current indices, initially both full. On query $a$ and response $r$ restrict each support to indices giving $r$ in that frame, then take relational image by $R$. This is exact by appending an actual permitted edge to each consistent history. Either empty support marks separation at depth zero. Add a node at the next depth if some query sends every answer to an already winning node. Induction gives the minimum depth. At stabilization all remaining nonempty pairs form a trap. Every query has a common reply staying in the trap. No terminal memory resolves this. For arbitrarily long common prefixes under the same policy, finite branching also supplies an infinite common path.

[Lean](Aperture.lean) proves that a trap defeats every finite plan and that all states defeating every plan form a trap, for a general binary-response support update. Here a live pair has both supports nonempty. Empty supports stay empty. A plan succeeds when no leaf has both supports live, as leaf verdicts can then be assigned. Interchanging supports preserves winning depth since the branches are preserved or exchanged according to mask parity. Complementary masks exchange response labels, so seven nonconstant representatives suffice, six for positive actors. The checker verifies closure of each losing trap and independently constructs the sample policies without merging supports.

| Menu | 2 reads | 3 reads | Impossible at any depth |
|---|---:|---:|---:|
| All common masks | 1,696 | 1,676 | 724 |
| Positive common masks | 1,311 | 1,774 | 1,011 |

This exhausts $2^{12}$ reflexive relations. [census.json](census.json) keys encode row masks in hexadecimal. The two entries give unrestricted and positive-only depths, with zero for impossibility. Sample trees list decimal actor, zero child and one child. Strings give the graph edge counts.

* From free drift, deleting three directed links is necessary and sufficient for some finite strategy. There are 24 such repairs, 16 with positive probes. For `37ff` ask 16 then 48. If the second answer is zero the first is the frame bit. Otherwise read 128 for the frame bit. Requiring two probes needs four deletions, with 12 repairs, eight positive.
* For reciprocal movement strip the loops. The exact condition is containment in a four-vertex path, with the two end pairs adjacent in the pin square if positivity is required. Each split must leave one index on either side inaccessible from across the split, allowing at most one crossing edge beyond the two within-pair edges. Conversely that path order supplies the split. The finite trap computation additionally proves no third or later query rescues a failed split in any of the 64 reciprocal cases. Respectively 34 and 29 pass.

These prices count allowed physical restrictions at equal cost. Enforcing them requires a separate mechanism.

## Live native selection and a sharp routing cost

Write $\Delta_a(v)=T_a(v)+v$. Extract $r=\Delta_{48}(v)$, which is zero or 48. The selected second actor and reply are
\[
 d=16+T_{112}(T_{16}(r)),\qquad
 z=B(48,\Delta_d(w)),
\]
where $w$ is the next actual factor. In the hit branch 48 goes to 32 then 80, so $d=64$. Otherwise $d=16$. Both pair with 48, so $z=B(d,w)$. No host branch chooses $d$. All four forward turn actors have charge one. [Lean](Aperture.lean) checks this decision on all eight persistent inputs and checks the drift counterexample. Its two-fixed-probe proof enumerates all possible two-bit columns.

**Internal optimum after extracting the first difference.** Grant arbitrary constants and profile sums. Only $r=ba$ carries the unknown first answer $b$ here, with first actor $a$ positive. The second actor must change by some $\delta$ independent of $a$ and orthogonal to it. Indeed the two valid second masks differ on exactly one position of each first pair, and the adjacent first pair on the common square hits each vertex once. Before another turn all value differences are in the span of $a$. With one turn, any new difference belongs to the span of $a$ and the actor's zero-branch value $u$. If the actor is constant, adding a direction outside the old span needs a change of its comparison bit, hence $B(u,a)=1$. If the actor varies, positivity of $u,u+a$ and $a$ also forces $B(u,a)=1$. Either way every new difference outside the span pairs to one with $a$. Two positive routing turns are therefore sharp. With unrestricted actors one turn suffices via $d=T_{80+r}(64)$, allowing the singular actor 96. Zero cannot work. This optimum concerns direct materialization of the next actor with that isolated input. Further copies of hidden data, alternative physical switches or a supplied coordinate permutation change the tariff.

**Actual native test.** [Cube](Cube.obl), [Rival](Rival.obl) and [Drift](Drift.obl) are controls emitted by [native.py](native.py). The two worlds install their own eight-port comparison tables. The program only uses the selected contacts and common pins for its verdict. Holding the first low slot then moving to the third on the cube changes the returned graph bit despite flawless arithmetic. The harness runs all 32 frame/contact pairs and reverses every judgment. Exactly 24 are correct and eight are erroneous, precisely the links excluded by `bbee`. Exposing the full table to a decision procedure would defeat the anonymity premise. The harness has such diagnostic access and never feeds it to the decision.

One trial uses eight installed factors including four common controls, one nil and four temporary positions. Nil costs one extra self-sum. Each forward word uses nine sums and four turns, including construction of 48 and 112, two reads by turn differences and two routing turns. There are ten distinct directed routes per fixed path. Reversing the word doubles its calls to 18 sums and eight turns. The largest alphabet on an updated position at a given instruction over all 32 trials is 14. Each opening of a contact consumes two explicit profile sums using that same value. The slot must be held across those calls and accessible again on reverse. The terminal comparison is sampled before undo. Eight diagnostic rows on 26 written values add 208 comparisons. The harness checks exact outputs, restoration, source hashes and opposite judgments. Stable service and issuance remain external hypotheses. An isolated scalar-only device need not supply the profile operands required for this circuit.

Run `bash verify.sh` with Lean 4.36, Python 3 and `B` pointing at the native evaluator. Setting `CHECK_REFS=1` in a checkout also checks the upstream bytes. The movement census and routing minimum combine mathematical arguments and executable checks. They are not claimed as full Lean formalizations.
