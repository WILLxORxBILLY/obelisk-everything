# Line: exchange-and-witnesses, part 1 of 3

Cards B012 to B019, 62 studies. I opened the main file of each leading study. Each status is the study's own. The 3e80 card dates are session starts, not dates in the texts.

## The results in order

1. **A record that recovers every probe recovers every expression built from them.** compose-audit-3e80. Status: finite check by a program; substitution theorem in Lean by its account. [ST-B018-011]
2. **A one-bit reading of a history that composes is OR or XOR.** OR says "ever changed". XOR says "finished different". Together they take exactly three values. For contacts among labels the complete record is (P,T): P the connected blocks, T the odd-degree labels, composing by (P∨Q, T△U). Every map into a group factors through T. Every map into an idempotent commutative monoid factors through P. joint-29199. Written proof; seven Lean declarations. [ST-B017-036, ST-B017-040] Positivity supports both gates and "does not select between them" (remainder-29199/Result.md line 7).
3. **Under crossing, a conserved record is binary x sign.** Give each fired actor a group element. Require equal records across every crossing. The universal group is V ⊕ F₂ with D(a)=(a, 1+Q(a)), dimension n≥4; Q is a quadratic refinement of the comparison B. A history from x to y carries exactly (x+y, Q(x)+Q(y)). One tick per active turn contradicts crossing equality. clock-standing-3e80. Written proof; parts Lean-checked. [ST-B018-007, ST-B018-008, ST-B018-009]
4. **Without the group: any port memory keeps the endpoint and one bit.** The bit is the OR of the comparisons along the word: did any turn fire. A positive return satisfies E²=E, so history beyond the endpoint needs an irreversible port. Limit: with only the eleven old actors an integer count survives. port-holonomy-3e80. Reduction Lean-checked by its account. [ST-B018-030, ST-B018-032, ST-B018-033] first-orbit-3e80 turns the bit into exactly two devices, with 3 and 4 states, at d−1 products. [ST-B018-020, ST-B018-023]
5. **Sides come from future equivalence.** Two histories agree exactly when their restrictions to each block agree; this holds exactly when the reachable states are a product of local systems. A unique finest partition exists. Reversibility alone gives no product. splice-29078. Written proof. [ST-B016-049, ST-B016-051] An unlabelled yes/no table recovers the participants up to renaming, n≥3 (identity-29199). [ST-B017-031, ST-B017-034]
6. **The crossing law follows from five conditions.** Shift covariance, agreement, reversibility, braid consistency, detectable return: 4,096 laws go to 384, 352, then 2. encounter-01a2915b. Kernel-checked by its account. [ST-B014-047, ST-B014-048] One demand each also forces: the four-state square (reuse-01a290db) [ST-B013-020]; the passing relation C and H (admission-01a2915b) [ST-B014-027, ST-B014-028]; where the ordered total lives (order-01a2915b) [ST-B015-011]; the braided root R=Cᵏ (separate-01a2915b) [ST-B016-006].
7. **What a contact leaves readable.** The outcome alone recovers the enabling comparison exactly when the two turns commute. [ST-B014-017] The original double contacts commute on any network, so order is erased. [ST-B013-055, ST-B013-056] Two independent sends leave only the clock i+j mod gcd(n,m). [ST-B016-034]
8. **Memory.** One fixed bit can need unbounded memory: (N+1)(N+2)/2 necessary states, separating delay exactly 2N (seed-field-01a290db/Result.md line 101) [ST-B013-025, ST-B013-027]; ceiling(log₂ H) bits at fixed rank (gamma-growth-01a2913b). [ST-B013-045, ST-B013-047] Records of possible futures are order ideals: all 2^m−1 differences occur exactly when there is no chain x<y<z. [ST-B017-021]
9. **Square, inner product, minus sign: one demand each.** Pair-table recoverability, unit letters, nonnegativity and F(+−+−)=0 hold exactly when F(w)=(p−q)²; future equivalence gives the integers (return-rank-1220; integer case kernel-checked by its account). [ST-B016-011, ST-B016-012, ST-B016-013] At finite rank, no fading under any one action is equivalent to one preserved inner product (metric-29078). [ST-B016-041] A lossless step with both moves gives a relative minus; invertibility alone does not (sign-29078). [ST-B016-045, ST-B016-047] The complex orientation is not forced. [ST-B016-004]
10. **Cost.** Exact criterion for shared products; all cubics cost 2, 5, 12, 22 for n=3..6 (cycle-reuse-01a29159; written proof). [ST-B014-021, ST-B014-023] Eleven ANDs for twelve permission bits. [ST-B013-014] Four change gates for the four-step return. [ST-B016-005]
11. **When comparison must fail.** First nonclosed table: size 256, unique (witness-law-01a267b6). [ST-B012-001] Without a size condition failure forces nothing. [ST-B012-005] Seven signed parents fix all signs; nine are needed to produce them (Grand-Return-01a28995). [ST-B012-006]
12. **Who acts.** See "The open step".

## The formulations that lead

1. **Two gates only.** "Only g(1,1) is free. It gives OR or XOR." (joint-29199/Result.md line 9); "(P,T) + (Q,U) = (P ∨ Q, T △ U)." [ST-B017-036] Joins the thread's two fours: zero-or-not is OR, even-or-odd is XOR.
2. **Binary x sign as a universal property.** "the universal group is exactly V ⊕ F₂ with generator" D(a)=(a, 1+Q(a)). [ST-B018-008] Replaces a link the thread holds only as its own calculation.
3. **Endpoint and first mark.** "the final profile y and the single Boolean m indicating whether any turn fired determine the complete memory transformation." [ST-B018-030] Joins 1 and 2: the endpoint is the XOR part, the mark is the OR part.
4. **Symmetry is silent.** "Exchange symmetry then forces a deterministic anonymous actor selector to remain silent." (formation-3e80/Report.md line 5) [ST-B018-026] Joins four more studies. [ST-B018-016, ST-B017-008, ST-B017-049, ST-B014-015]
5. **A record cannot see the branch.** "The reversible field carries information about the present preparation while being insensitive to which outgoing branch was taken." [ST-B014-008]
6. **Sides from histories.** "(1) holds precisely when the reachable quotient is a product of reachable local systems in which each letter acts on its own block alone." [ST-B016-049] Replaces the supplied unit.
7. **The crossing from five conditions.** "The only possibilities are B(x,y)=(2x−y,x) and B⁻¹(x,y)=(y,2y−x) modulo four." [ST-B014-047] The v6 crossing becomes a conclusion.
8. **The square from pairwise recovery.** "F(w) = (p−q)²." "The converse holds." (return-rank-1220/Result.md lines 17, 19) [ST-B016-011]
9. **Cost is a closure.** "simultaneous cost(T) = min {dim(W/A) | T ⊆ B∞(W)}." (cycle-reuse-01a29159/THEOREM.md line 13)

## Routes that failed

- Opposite readings must annihilate: refuted by F7 and a rival device. [ST-B014-041, ST-B014-044]
- Static rules keep the ordered total at every cut: two reciprocal turns break it. [ST-B014-026]
- Overlapping encounters force both update orders: table 13 against table 21. [ST-B015-017]
- Reciprocal composition selects the send: all 32 controllers compose with all 1,680 supplements. [ST-B014-006]
- A port for every positive output keeps a pair crossing: blocked by the invariant Q=1. [ST-B014-002]
- Crossing again under the guard: zero of 119 first moves repeat. [ST-B013-052]
- A reusable permission forces frame symmetry: no. [ST-B012-025]
- Charge and otherness force the sign to pass on: a rule makes signs and never responds to them. [ST-B012-015]
- A profile-only clock: none exists. [ST-B018-003]
- The pairing preference carries to posteriors: it reverses on 8,568 of 19,306 rules. [ST-B017-019]
- Forest acyclicity: a pure SU(2)₄ braid has index 3 on a tree. [ST-B016-019]
- Corrected inside the studies: a draft claim on double support [ST-B014-014]; the cylinder gate reading [ST-B017-006]; the 3-by-5 contrast used a chosen sign [ST-B016-035]; the horizon 5d became 2d+1. [ST-B019-001]

## The open step

**Closed in the negative, in stated models.**

- Comparison enacts nothing. Static equations cannot tell which rule is installed. [ST-B012-017] With no enabled event every identity persists. [ST-B013-003] "The bare pairing axiom neither supplies a compulsory scheduler nor requires a particular forgetting map." [ST-B019-004]
- Under exchange symmetry a deterministic selector never acts. [ST-B018-026, ST-B018-016] At double support no deterministic selector can pick. [ST-B014-015] In 35 cases symmetry forbids a winner. [ST-B017-049] Limit: deterministic, equivariant, no asymmetric data. The price of acting: "one bit of entropy" (formation-3e80/Report.md line 55), or one retained datum, an edge from three sends back. [ST-B017-008]
- A record whose update is shared by every branch is blind to the branch. [ST-B014-008]
- The dynamics leaves the weights of the stationary law free. [ST-B017-043, ST-B017-045]

**Forced, each under a named demand.**

- Exactly one legal send: the witness becomes the only sender [ST-B017-001]; four opening sends are each the only legal one. [ST-B016-037] Limit: the send law and the graph are supplied; a tie is not enacted (gamma-compose-01a2913b/Report.md line 13).
- Under the degree guard, on any finite graph, a receiver has at most one partner that repeats without end. [ST-B013-050] Choosing by least extension rests on "additional choices". [ST-B013-054]
- The sign passes through every next eligible encounter exactly under a stated symmetry; 8 of 4,096 laws. [ST-B012-011, ST-B012-014]
- If the present record must affect the contact: a four-cycle, "within this menu". [ST-B012-034] Reversibility and renaming independence: "L fires iff h=1." (reference-01a2915b/Proof.md line 35), on supplied ordered triples.
- Preserve every unique source: one policy, one 30-class record. [ST-B014-007] Fewest changed answers: rule 230; another cost picks rule 320. [ST-B013-040, ST-B013-043]
- Once one pair repeats, every continuation keeps a pair; which pair stays free. [ST-B014-011]
- Choice avoided: pooling equals the eventually greatest branch [ST-B017-046]; the name of the actual history can be erased exactly when one history contains all populations. [ST-B017-057]
- The first active encounter is irreversible on visible states. "The language permits it to remain unexecuted." (formation-3e80/Report.md line 5)

## What stays open

- "The distinction between a permission and a compulsory reusable consequence is the outstanding physical question." [ST-B013-059]
- Whether a boundary law "obligates *all separation of previously accessible futures to survive*". [ST-B013-044]
- Whether the boundary forces two registers and a selector. [ST-B013-029]
- Whether a fusion cut "provides an actual inverse". [ST-B015-025] Whether Γ "authorizes a coherent subtraction and disposal of the preparation record". [ST-B016-003]
- A law that acts "must change its symmetry, its available actions or its determinism" (formation-3e80/Report.md line 100).
- Which generated queries become ports. [ST-B014-004]
- Three columns: index 6 or 11. [ST-B016-018]

## Changes to the thread

1. **Sections 1, 3.11, 7 (gap 7): too weak.** The words "no text closes it" hide three theorems. New wording: "The step is open in general. In stated models part of it is closed. A deterministic selector that respects exchange symmetry stays silent [ST-B018-026]. A record with one update shared by every branch cannot see the branch taken [ST-B014-008]. The next act is forced when exactly one send is legal [ST-B017-001, ST-B016-037]. Every other selection names an added demand. The least thing to supply is one bit of asymmetry or one bit of chance."
2. **Sections 3.8, 7 (gap 4): wrong that no text states it.** New wording: "joint-29199 states the two shadows for contact histories: a composing one-bit reading is OR or XOR; the complete record is (P,T) with (P∨Q, T△U) [ST-B017-036]. port-holonomy-3e80 gives the same pair under crossing: endpoint and first mark [ST-B018-030]. The map from counts of a record value is still mine."
3. **Section 3.3: too weak.** Add: "clock-standing-3e80 states the link as a universal property: every group-valued record equal across all crossings factors through V ⊕ F₂, D(a)=(a,1+Q(a)) [ST-B018-008]. Written proof." Gap 1, add: positivity supports both gates (remainder-29199/Result.md line 7); passing the sign on is not forced [ST-B012-015]; losslessness gives the relative minus, invertibility does not. [ST-B016-045, ST-B016-047]
4. **Section 3.9: silent.** Add steps 4 and 8 above. [ST-B018-030, ST-B018-032, ST-B013-025, ST-B017-021]
5. **Section 3.13: the unit is supplied.** Add: sides and participants are derived from future equivalence and from an unlabelled table. [ST-B016-049, ST-B017-031]
6. **Section 3.15, the quantum rule: silent on the exact inputs.** Add step 9. [ST-B016-011, ST-B016-041, ST-B016-045, ST-B016-004]
7. **Section 3.10: silent.** Add the cost criterion and the exact prices. [ST-B014-021, ST-B013-014, ST-B018-023]
8. **Section 3.14, "A plain fact": too strong.** One study program steps when the permitted pair is unique and enacts nothing at a tie (gamma-compose-01a2913b/Report.md line 13).

## Joins to other families

- **The register and the test.** These studies run on F18 to F22 and D4. The recovery lemma is the working test in port-holonomy, clock-standing, formation and reuse.
- **Core v6.** encounter derives the v6 four-state crossing. [ST-B014-046] loops: least order 64. [ST-B015-007] gamma-order reaches Q₈; "A quaternion quotient alone is not a physical identification with a fermionic sector or a quantum amplitude." (Report.md line 157)
- **Complexity.** "No scalar separation follows." [ST-B014-022]
- **Gravity.** "No Einstein equation or mandatory physical clock is inferred." (formation-3e80/Report.md line 97)
- **Language.** "No dynamic port constructor was added to the language." [ST-B014-005]
- **Parts 2 and 3 of this family.** SignArrow-3e80 continues there.
