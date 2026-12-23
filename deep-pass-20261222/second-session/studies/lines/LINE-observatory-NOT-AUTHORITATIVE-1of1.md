# LINE: observatory-NOT-AUTHORITATIVE (part 1 of 1)

Ten studies, 18 to 20 December 2026, in `3-studies/observatory-NOT-AUTHORITATIVE/`. Short names: Five-B, Five-C = `Five-01a289a3/Foundations/chapters/B.md`, `C.md`; Conc, Ground = `Read.md` in `concordance-full-29078`, `ground-29078`; Board, Ports, Deriv = `whole-board-01a290db`; Obs = `Observatory-01a289a3/Main.md`; Found = `Grand150/Foundations.md`; Report, Handoff, Inquiry = `GrandFinal`; Duties = `GrandRead/Duties.md`. I opened every file cited by line. Statuses are the studies' own.

## The results in order

1. **The test.** A record fixes a demand exactly when equal records never go with different answers. All ten use it. When several answers are acceptable, a decoder exists exactly when the acceptable sets in each record class share one answer. Pairwise overlap is not enough: {0,1}, {1,2}, {0,2} (Five-B:11). Written proof, no replay [ST-B062-003].
2. **What comparison and XOR give.** XOR trees have even parity on the four rows and AND has odd parity, so XOR cannot make AND [ST-B063-012]. A symmetric table M, silent on its diagonal, gives V = F2^m / ker M with an alternating form B. A third profile equal to a sum is unique in V, yet its carrier can be missing (Found:9). Finite check; written.
3. **The turn is rigid; read by a probe it costs one paid step.** Given a visible actor a, all comparisons kept, and agreement with the comparison symmetries that fix a, only the identity and T_a(x) = x + B(a,x)a remain [ST-B065-005]. Read at probe z: P(T_u v, z) = P(v,z) XOR P(u,v)P(u,z) (Ground:45). GrandFinal: written proof. Ground: finite check.
4. **A present answer can fail as memory.** On cases 00, A, B, 11 the joint read is 0,0,0,1. After turn(A), 00 and B differ. Exactly three classes remain: {00,A}, {B}, {11} [ST-B063-011].
5. **One interaction opens another, at one paid step per request.** Adjacent slots cross as (x,y) to (x XOR y, x) when their comparison is 1; a 0 refuses. The guard is supplied [ST-B063-008]. Then admission of a longer word is `change`(earlier admission, the comparison after the prefix) [ST-B063-006]. A finite closure check gives the least state for every length [ST-B063-007]: four slots, 16 tests, 50 states; six slots, 613 tests, 26,282 states, 15 bits. Inputs 712 and 728 agree through 14 requests and split at request 15; g4 is the one original coordinate that repairs it [ST-B063-010]. Finite check by a program.
6. **Comparison is not permission.** In a prepared graph A–H compares positive, yet the write A to H is refused [ST-B063-013]. Deriving, permitting, selecting and performing are four assertions [ST-B063-014]. Finite cases only [ST-B063-015].
7. **Ports can keep their roles.** P(p,k)w = p[k,w] has image p and kernel k, and the same form value in both orders. resultant(E,F) = β(P(p,k),P(s,t)) · β(P(p,k),P(t,s)); cross(E,F)(w) = [N(P_E)w, N(P_F)w]. A turn U sends ports (i,k) to (Uk, U⁻¹i). It survives forgetting the order exactly when U² is trivial: 4 of 6 binary cases (Ports:13-65). Labels 1000 and 0010 collide under turn 0111; one role bit repairs it (Ports:67-69) [ST-B063-001]. Written derivation, finite checks, no Lean.
8. **Which sign tables admit which turns.** A square function p obeys p(x+y) = p(x) + p(y) + B(x,y), so p = Q + B(w,·). A turn by r lifts only if p(r) = 1 (Deriv:22-26) [ST-B063-002]. Demands 1000, 0100, 1100 pass in pairs and fail together (Deriv:28). The comparison quotient does not fix the lift (Five-C:26). Two added tests separate the dihedral and quaternion lifts: the cycle made from two turns has eight lifts in Q8 and none in D8; two equal odd exchanges return p0 in D8 and z·p0 in Q8 (Five-C:107-109). Active propagation alone does not force the four-class [ST-B062-004]. Under two comparison hypotheses, quaternion composition, gluing of inequivalent phases and the class C76 are one condition (Five-C:105). Comparison maps and coherence are built for both bulks; the bulk is an input [ST-B062-005]. Written proof.
9. **Which question still informs.** On the nine-edge port graph a set of demands can be met exactly when every component of the remaining graph has even size [ST-B063-003]. An edge on a cycle halves the candidates. The command family has 113 present states and 2,197 reusable programs (Deriv:69-78).
10. **Memory with weights.** In the five-command experiment the classical predictive memory is infinite and the qubit holds one bit (Five-B:39). Under fixed finite dimension, no bypass and a uniform display, that one bit is stationary optimal (Five-B:41, 53). The condition number of a word of length m lies between χ^m and c²χ^m, χ≈1005.040105 (Five-B:125) [ST-B062-001]. Written operator proof.
11. **Release to a reader.** A release L gives a reader with prior R the answer Q and nothing more exactly when covers([R,L],Q) and covers([R,Q],L) [ST-B063-021]. Over 62 banks and 175 demands: 91 release groups; 87 stored bits against 84 for recovery alone; one bank needs three states, not two [ST-B063-022]. If the prior can be empty, L and Q have the same partition [ST-B064-001]: 102 bits, 108 groups. Delivered messages persist, so the limit binds before the first release (Handoff:24): exactly 98, 100, 102 bits [ST-B065-001]. Finite checks and written proofs.
12. **Answer, readiness, restoration.** Task 85 needs 2 requests to answer, 3 to leave both contacts ready, 6 to restore the table [ST-B065-001]. If the recipient may act: (2,3,7) (Duties:57). A receipt of the recipient's act suffices exactly when equal receipts imply equal effects [ST-B066-001]. Of 96 menus × 16 contact sets, 226 are feasible; 223 have one best triple, 3 have two (Duties:49).
13. **Composition.** A guarded receiver built from earlier witnesses has 1+2^(165+d) classes, 166+d bits [ST-B062-006] [ST-B062-007]. H readings of a return law need 1+H+⌊(H−1)²/4⌋ records: 73 at H=16, 82 at H=17 (Obs:48-52). Written; not run [ST-B062-008].

## The formulations that lead

1. **Admission is a chain of paid steps.** "Q_wa = change(Q_w, comparison at a after the formal prefix w)" (Conc:40). Joins the paid step, memory and the open step.
2. **A turn, read, is one sum and one product.** "P(Tᵤv,z) = P(v,z) ⊕ P(u,v) P(u,z)" (Ground:45). Joins the free turn to the paid product.
3. **Rest or the turn.** "Thus identity and $T_a(x)=x+B(a,x)a$ exhaust the possibilities." [ST-B065-005]. Replaces the premise that only the actor is added by a stated symmetry.
4. **Two closures.** "To determine everything the future may ask, intersect the equalities for all required observations. To determine what two sources can independently report in common, close their equalities under chains." (Report:31). Joins memory to disclosure.
5. **Loss.** "The release and answer induce exactly the same partition. Two demands can share a release exactly when their answer partitions agree." [ST-B064-001].
6. **Receipt.** "This is the joint-record law with the future recovery map supplying the answer that must be distinguished." (Duties:78). Extends the test to another's act.
7. **Unordered ports.** "This descends to the unordered pair precisely when U² acts trivially. Four actions do. Two fail." (Board:33). The exact condition behind the role bit.
8. **Sign and turn.** "A lift requires p(r)=1." (Deriv:26). Joins the sign table to the turn.
9. **Informative questions.** "Existence is equivalent to every component of H having even size." [ST-B063-003].
10. **Four assertions.** "Deriving an answer, permitting a write, selecting one write and performing it are four different assertions." [ST-B063-014].

## Routes that failed

- The three immediate permissions as memory: refuted on four slots (Conc:50).
- Comparison as permission: the A–H case [ST-B063-013].
- The unordered port form for every turn: 1000 against 0010 under 0111 (Ports:67).
- Lifting binary digits unchanged: fails at 0101 and 0111, giving 0313 (Deriv:42).
- The quotient fixes the lift: false under weak tests; the count 128 becomes 32 and 192 (Five-C:26). The four-class from active propagation: countermodel [ST-B062-004].
- Successor prediction as proof of participation: 151 starts stay in class 8 while some accept and some refuse [ST-B062-009].
- One shared release after loss: release 0122 [ST-B064-004]. Earlier releases fail on 46 of 175 views [ST-B065-004]. 102 minus 87 as the repair cost: it is 31 bits (Handoff:36).
- Joining best coordinates: (2,3,6) is impossible for contact 3 [ST-B066-005]. A hidden act with adjacent positive contacts [ST-B066-004].
- Single histograms for two length-15 codes: 64 agree; one joint count separates, 12 against 14 or 15 [ST-B063-017] [ST-B063-018].

## The open step

- **Opening.** A crossing can open a silent position. "Neither the choice to request it nor a new independent bit follows from this calculation." [ST-B063-009]. Limit: the guard is supplied.
- **What is worth asking.** Cycle edges are the informative questions. At the empty square the symmetries move all nine edges, so no invariant rule names one (Ports:101). Limit: the detector and both updates are further permissions.
- **Conditional selection.** Working backward from a promise: "A unique first action then follows **conditional on fulfilling the promise within the budget**." (Report:47). Of 26 public successes, 24 have tied first actions; in task 85 the promised contact picks the order (Report:49; Inquiry:37). Limit: the host supplies menu and policy; a duty is an added rule; an idle history stays admissible [ST-B064-005] [ST-B065-003].
- **Which slot acts.** Strict replacement, three separated successors, a two-per-endpoint family and both slots taking part give six rules. Each premise is needed (Five-C:191-193).
- **After handoff.** The recipient idles or uses one contact: an outside input [ST-B066-002].
- **The receiver experiment.** Detector, rule and context are supplied [ST-B063-004] [ST-B063-005].

## What stays open

- "deriving formation, first consequential action and the conditions for further action from the encounter laws themselves" [ST-B062-010].
- "Choosing which enabled action occurs, and deriving that selection from the same structure, remain open." (Board:78).
- "They leave the origin of an obligation to act open." [ST-B065-003]. The trigger duty is a proposal awaiting an author decision [ST-B064-005].
- The composed receiver and endogenous admission [ST-B062-008].
- Whether an admitted junction can tell the two orders at 0111 (Board:72).
- Three named problems of the one-bit study (Five-B:199); selection of the bulk [ST-B062-005].
- Independent discovery [ST-B066-002].

## Changes to the thread

1. **3.11 and gap 6: silent, and one reading too narrow.** Add: "One interaction opens another by one paid step per request; the choice to request does not follow [ST-B063-006] [ST-B063-009]. A promise about later contacts selects among tied first actions, at exact costs 2, 3, 6; the duty stays an added rule [ST-B065-001] [ST-B065-003]. Four stated premises fix which slot acts (Five-C:191-193)." Replace "one form each time" by "two forms: a kept bit with a paid step, or a required future".
2. **3.9, bridge 5, gap 7: silent on the reader.** Add: "What must be kept also depends on what the reader holds, may lose and may not learn: 87, then 98, 100, 102 bits [ST-B063-021] [ST-B064-001] [ST-B065-001]. A state is not a reusable program: 113 against 2,197 (Deriv:69-78). The list of later questions can be replaced by which requests execute; the guard stays supplied [ST-B063-007] [ST-B063-008]. Predicting the successor does not certify participation [ST-B062-009]."
3. **3.7: too weak.** "A pair is the least collision only for single answers; for answer sets the obstruction can be a triple (Five-B:11)." Add the two closures (Report:31).
4. **3.3 and gap 2: too weak.** "Two further added tests select the quaternion table (Five-C:107-109). A turn by r lifts only if p(r) = 1 (Deriv:26)."
5. **3.5.** After the role bit: "needed exactly when U² is not trivial (Board:33)".
6. **3.11, not forced.** Add permission as a fifth item [ST-B063-013] [ST-B063-014].
7. **3.6 gap.** "Restricted comparison maps and coherence exist for both bulks, with the bulk as input [ST-B062-005]."
8. **3.8, 3.9.** Add the one-bit qubit predictor (Five-B:53) and the count 1+H+⌊(H−1)²/4⌋ (Obs:48).

## Joins to other families

- The language register (D4, F18, F19, F21, F22): Conc and Ground depend on it.
- Otherness: the role bit of `axiom-return-1220` gets its exact condition here; the empty occurrence relation matches the idle history.
- Exchange and witnesses: the joint-record law carries the 31-bit repair and the receipt theorem.
- `obl-final-20261220`, `obl-reconciliation-20261220`, `obl-a1-a2-derivation`: the rigidity proof, the 96 menus, the release contract. Not opened.
- The v7 proofs and `Grand-Weave-01a28996`: the brackets and the lift criterion. Not opened.
