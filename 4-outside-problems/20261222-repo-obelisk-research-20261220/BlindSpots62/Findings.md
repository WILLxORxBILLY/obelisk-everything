# Observatory • What the next owner can actually recover

Addendum to [Grand62](../Pass62/Grand62.md) and the [Grand Plan](../house-29203/Grand-Plan.md).

**A record can be adequate for each planned question separately and still fail when a different owner chooses the question later. A record can also be mathematically sufficient while remaining impossible to obtain from the allowed readings.** The previous synthesis chose the first failed recovery test in each study. That hid both effects.

## A four-case failure

In [MODES](models/12.obl) the firing bit F and press bit P vary freely. The later route is F XOR P. One reader receives constants and wants F. The next receives F and wants the route. The third receives P and wants the route. Any single assignment needs only one extra bit when the reader is chosen in advance.

Now write one label before the reader is chosen. Two rows differing in F must have different labels by the first demand. If F agrees and P differs, the second demand separates them. All four rows therefore require distinct labels. The two bits F and P suffice. Both are already in the union of the three readers’ inputs. A custodian with lawful access to that union needs zero extra information to generate the two-bit handoff.

[The living switch](models/46.obl) reverses the situation. On secondHigh and changeDown even the union gives the same first charge, second charge and final witness. One history changed the witness and one did not. A fresh challenge can establish a capacity without establishing its past use. Store the event or obtain a reading before the merger. More elaborate computation of the final state cannot recover it.

## The exact finite result

Use the same rows as Pass62. In each study a demand d supplies readings R_d and requires answer Q_d. Include every failed covers command, 175 in total. Already successful recovery tests require no supplement. Six other negative tests concern force, reuse or build and retain their own semantics. The 62 studies are finite illustrations, including provenance examples.

|What the encoder and recipient can use|Exact label count across independent studies|Fixed bits|
|---|---:|---:|
|One first demand per study, as previously selected|3 × 2⁶⁴|66|
|One demand per study chosen before encoding, worst menu choice|3 × 2⁶⁵|67|
|Any one demand chosen after encoding, recipient sees just that demand’s readings|3¹⁸ × 2⁵³|84|
|Recipient has all menu readings, any demand may follow|3 × 2²³|25|

Each row assumes a fixed-length message, arbitrary independent case choices, known study and demand at decoding, and access to the underlying case at encoding. The second row assumes the encoder knows the whole vector of designated demands. The last row explicitly grants more observations. The numbers cannot be added as sequential costs.

**Derivation.** For a single demand group cases by equal readings and count distinct answers in the largest group. Any code must distinguish those answers. Numbering them locally attains that count. The first two rows follow by taking the first such count or the largest per study. [Study 62](models/62.obl) alone changes that maximum from two to four.

For a late question join cases x and y by an edge when some demand gives identical readings and different answers. A valid common label is exactly a proper coloring. Necessity follows by giving a colliding pair to that reader. For sufficiency take any case matching the received color and readings. Every matching case agrees on the answer. There are 35 studies requiring two colors, 18 requiring three, eight requiring four, and one requiring sixteen. Twenty-four exceed even their largest individual demand. In each of these 62 finite graphs a clique of the same size certifies the lower bound. The equality of clique and coloring sizes was checked here. It is no general assumption about graphs.

Take the Cartesian product of the certified cliques. Two different tuples differ in a coordinate whose differing cases have a separating demand. Ask that demand and supply just its own readings. The tuples must receive different codes. Conversely pack the individual colors in mixed radix, starting at zero and updating z ← kᵢz + cᵢ. Division with remainder in reverse order recovers every color. This proves 2⁸³ < 13,958,294,159,168,762,755,940,352 ≤ 2⁸⁴. Separately rounding each label would use 91 bits. Correlation among preparations, free length information, access to other readings or a different question menu can change the result.

For the last row concatenate all readings into P and all targets into T in each study. Apply the first grouping proof to P and T. In 38 studies P suffices. In 23 studies two target tuples remain possible at some P. [ENT ORTH](models/4.obl) has three possibilities at its constant pooled reading, namely neither occupied, first alone or second alone. The individual permissions are free while their conjunction is forced false. Independent worst groups give 3 × 2²³ possibilities. The extra column called acquired is a supplied local index. It stands for information a real protocol would have to obtain. In every file the evaluator also verifies that P with this index determines the shared label. This joins the two calculations without claiming that a sensor exists or that the owners consent to pooling.

## What changes in the Grand Plan

**At intake, preserve the event and its original statement.** [PLAN](plan.md) requested continuing expressions, occurrence-level recovery after restart and direct executable grounding. A link between two passages serves navigation. A claim needs its own source, ordered question, inputs, authorized owner, law, budget and receipt. Keep the instruction for zero scheduling in force. Retain corrections as subsequent occurrences. PLAN and RECOVERY matched the old source hashes. Important omissions arose inside the old cutoff. Session 59 also continued beyond it, including [the later Settlement](../obl-settlement-20261220/Settlement.md).

**At formation, say what action is available and who selects it.** [Language audit](language.md) separates the live agent from file syntax and the supplied law from an edition’s tie policy. Reversing a selector can change the enacted cycle with the same available graph. A recovery implication, sensitivity to a donor and actual production of an edge answer three different causal questions. The charged growing chain and local collector in PLAN agree for 511 aligned replies, yet muting the detector preserves packet times and eliminates the signal. Record the intervention, substrate and synchronization costs alongside the output.

**At experiment, distinguish an unlimited future from a deadline.** The [guarded crossing theorem](../obl-settlement-20261220/contacts/Theorem.md) supplies a general result where the earlier synthesis emphasized a six-slot example. A silent request leaves the pair unchanged. A positive request sends (x,y) to (x+y,x) over the binary field. Merge adjacent intervals whenever their cross table has a one. At stability keep cuts and internal pairings. Zero neighboring rectangles remain zero under internal linear changes, so remote entries cannot affect a reply. The converse uses the endpoint spanning lemma to expose cross pairings by legal words inside the children of a merge. This is a written theorem under that guard. The reported census through seven is a separate check.

[RECOVERY](recovery.md) verifies the depth-15 distinction and gives a restoring acquisition protocol for a specified family. Three positive rotations restore a pair. Reversing excursions therefore restores the preparation. The sweep charges quadratic executed crossings and the direct decoder cubic binary additions. Neither bound follows from the coloring. At five requests the [receiver study](../obl-settlement-20261220/inquiry/receiver-notes.md) reports 57 of 96 adaptive successes against 54 fixed. Twelve losing menus still permit a separating experiment for each opposing pair. A different experiment per pair cannot be handed to a receiver who does not know the pair. This is the operational analogue of choosing the label too late, with a different optimization problem. Nine issued trees scored only 24 of 56 on additional cases against a passive 28. Keep failed transfers with the successes.

**At verification, bind the question before attaching the proof.** The original emitter changed a zero-product refutation into one-product impossibility. One product suffices. The [later correspondence work](../obl-settlement-20261220/bridge/README.md) reports 3,936 translated commands across 224 registered files with mutation checks. Its host binding and finite scope remain explicit. This evidence does not extend automatically to the new files here. In a separate later research audit, [two counterexamples](../frontier-closure-20261220/work/lean/Big/Counter.lean) target intermediate mask claims in [a failed proof unit](../frontier-closure-20261220/Proofs.csv). Flag dependent steps pending review. This alone decides neither the revised theorem nor priority.

**At handoff, test the observation contract again.** Pooling ownership, erasing an event and discarding a phase reference lose different resources. Two orthogonal columns with exactly two nonzero cross terms force their cancellation. A third term removes that two-term conclusion. A controlled square can expose a representative phase invisible to an uncontrolled channel. Carry the reference and coherent control assumptions with the quantum claim, just as the permissions and original readings travel with the classical decoder. A successor receiving only the public projection must be tested on that projection.

## Evidence and limits

Run `python3 -B joint.py` here to regenerate the 62 programs and [certificates](joint.json) with the previously pinned Rust evaluator. The [builder](joint.py) computes conflicts, labels and cliques externally. The existing language checks the original judgments, the 175 supplemented demands and four panel checks per study. No native rule was added. Zero-based case indices below refer to each program in source order. A blind pair agrees on the entire menu panel and disagrees on at least one target.

This is a targeted omission audit and complete pass over the finite study menus. It does not repeat the previous 62 transcript assignments. Three source reviewers and three integration reviewers contributed. Historical Lean, experimental and archive claims are attributed to their evidence unless an audit explicitly states a recomputation. The appended findings do not certify every historical claim or a deployed runtime.

|Study and executable source|Individual label counts|Shared|Clique rows|Panel supplement|Blind pair|
|---|---|---:|---|---:|---|
|[1 · PLAN](models/1.obl)|[2, 2, 2, 2]|2|[0, 1]|1|—|
|[2 · RECOVERY AND SYSTEMATIZE](models/2.obl)|[2, 2, 2]|2|[0, 3]|2|[2, 3]|
|[3 · P VS NP](models/3.obl)|[2, 2]|3|[0, 1, 2]|2|[1, 2]|
|[4 · ENT ORTH (fork)](models/4.obl)|[2, 2]|3|[0, 3, 4]|3|[0, 3]|
|[5 · BIRCH AND SWINNERTON-DYER](models/5.obl)|[2, 2, 2]|2|[0, 2]|1|—|
|[6 · DISTINCTIONS](models/6.obl)|[2, 2]|2|[3, 4]|2|[3, 4]|
|[7 · FUSION BOUNDARY](models/7.obl)|[2]|2|[2, 3]|2|[2, 3]|
|[8 · CURVATURE LIGHT MEMORY](models/8.obl)|[2, 2]|2|[1, 3]|1|—|
|[9 · rulio](models/9.obl)|[2, 2, 2, 2]|2|[0, 1]|1|—|
|[10 · MONOIDAL](models/10.obl)|[2, 2]|3|[1, 3, 4]|2|[3, 4]|
|[11 · BOUNDARIES](models/11.obl)|[2]|2|[0, 1]|2|[0, 1]|
|[12 · MODES](models/12.obl)|[2, 2, 2]|4|[0, 1, 2, 3]|1|—|
|[13 · ASYMPTOTE](models/13.obl)|[2, 2, 2]|2|[0, 1]|1|—|
|[14 · PHASE](models/14.obl)|[2, 2]|2|[0, 3]|2|[0, 3]|
|[15 · REPAIR](models/15.obl)|[2, 2, 2, 2]|2|[0, 1]|1|—|
|[16 · Find Obelisk datasets](models/16.obl)|[2, 2]|3|[0, 1, 5]|2|[0, 5]|
|[17 · Continue research with Obelisk](models/17.obl)|[2, 2]|2|[0, 1]|1|—|
|[18 · Build Obelisk 3D visual](models/18.obl)|[2, 2, 2]|2|[0, 1]|1|—|
|[19 · Synthesize sessions with subagents](models/19.obl)|[2, 2, 2, 2]|3|[1, 2, 3]|1|—|
|[20 · Synthesize linked sessions each turn](models/20.obl)|[2, 2]|2|[1, 3]|1|—|
|[21 · Synthesize session context each turn](models/21.obl)|[2, 2]|2|[0, 1]|1|—|
|[22 · Synthesize sessions with Obelisk](models/22.obl)|[2, 2, 2, 2]|2|[0, 1]|1|—|
|[23 · Synthesize session history each turn](models/23.obl)|[2, 2]|2|[0, 10]|1|—|
|[24 · Compare wave function formulations](models/24.obl)|[3, 2, 2]|3|[0, 1, 2]|1|—|
|[25 · COMPARISON](models/25.obl)|[2, 2, 2]|2|[0, 3]|1|—|
|[26 · Find the fewest types needed](models/26.obl)|[16, 2, 2, 2, 2]|16|[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]|1|—|
|[27 · Synthesize Obeliskal theory of otherness](models/27.obl)|[2, 2, 2]|3|[1, 2, 4]|1|—|
|[28 · CLOCK](models/28.obl)|[2, 2, 2]|3|[1, 3, 4]|2|[3, 4]|
|[29 · PARTICIPATION (2)](models/29.obl)|[2, 2]|3|[0, 1, 2]|2|[1, 2]|
|[30 · BACKREACTION](models/30.obl)|[2, 2, 2]|2|[0, 8]|2|[0, 8]|
|[31 · Scan all Codex sessions](models/31.obl)|[2, 2, 2]|3|[1, 2, 3]|2|[2, 3]|
|[32 · PORTS](models/32.obl)|[2, 2, 2, 2]|3|[0, 1, 4]|2|[0, 1]|
|[33 · PAULI](models/33.obl)|[2]|2|[2, 3]|2|[2, 3]|
|[34 · REVERSIBILITY](models/34.obl)|[2, 2]|2|[0, 1]|1|—|
|[35 · governor (2)](models/35.obl)|[2, 2, 2]|2|[0, 1]|1|—|
|[36 · HISTORY (2)](models/36.obl)|[2, 2]|3|[0, 1, 2]|2|[0, 1]|
|[37 · Find irreducible proof axioms](models/37.obl)|[2, 2]|4|[0, 1, 4, 5]|2|[0, 1]|
|[38 · QUANTUM MECH](models/38.obl)|[2, 2, 2]|4|[0, 1, 4, 5]|2|[4, 5]|
|[39 · Review Obelisk v6 repository](models/39.obl)|[2, 2, 2]|3|[0, 1, 3]|2|[1, 3]|
|[40 · Compare wave function formulations](models/40.obl)|[2, 2]|2|[0, 1]|1|—|
|[41 · DISTINCTION](models/41.obl)|[2, 2]|2|[0, 4]|2|[0, 4]|
|[42 · Survey frontier geometry with Obelisk](models/42.obl)|[2, 2, 2]|2|[0, 4]|1|—|
|[43 · COPY](models/43.obl)|[2, 2, 2, 2]|2|[0, 4]|1|—|
|[44 · PARTICIPATION](models/44.obl)|[2, 2]|2|[0, 2]|1|—|
|[45 · Find the fewest types needed (2)](models/45.obl)|[2, 2, 2, 2]|3|[0, 2, 4]|1|—|
|[46 · Prove sharp joint-record memory law](models/46.obl)|[2, 2]|3|[0, 2, 3]|2|[2, 3]|
|[47 · HISTORY](models/47.obl)|[2, 2]|4|[2, 3, 7, 10]|2|[1, 5]|
|[48 · Prove sharp joint-record memory law (2)](models/48.obl)|[2, 2]|2|[0, 2]|1|—|
|[49 · Map consciousness ontology](models/49.obl)|[2, 2, 2]|2|[0, 3]|1|—|
|[50 · Compare wave function formulations (2)](models/50.obl)|[2, 2]|2|[0, 1]|2|[0, 1]|
|[51 · Identify foundational obelisk theorems](models/51.obl)|[2, 2, 2, 2]|2|[0, 1]|1|—|
|[52 · Write A Theorem](models/52.obl)|[2, 2, 2, 2, 2]|2|[0, 1]|1|—|
|[53 · Compare Obelisk Proofs to Prior Art](models/53.obl)|[2, 2, 2, 2]|4|[0, 1, 4, 5]|1|—|
|[54 · ONE BIT](models/54.obl)|[2, 2, 2]|2|[0, 2]|1|—|
|[55 · Locate the Obelisk algorithm](models/55.obl)|[2, 2]|3|[0, 1, 2]|2|[1, 2]|
|[56 · P VS NP](models/56.obl)|[2, 2, 2, 2]|4|[0, 1, 4, 5]|1|—|
|[57 · Assess Obelisk Rust and Lean feasibility](models/57.obl)|[2, 2, 2, 2]|4|[1, 2, 4, 8]|1|—|
|[58 · Reduce Obelisk blueprint to foundations](models/58.obl)|[2, 2, 2]|2|[0, 1]|1|—|
|[59 · Finalize .obl language blueprint](models/59.obl)|[2, 2, 2, 2]|3|[0, 1, 2]|1|—|
|[60 · Consolidated research register](models/60.obl)|[2, 2, 2]|2|[1, 3]|1|—|
|[61 · Paper discovery](models/61.obl)|[2, 2, 2, 2]|3|[1, 2, 3]|1|—|
|[62 · Carry over primitive theorems](models/62.obl)|[2, 2, 4]|4|[1, 3, 4, 5]|1|—|
