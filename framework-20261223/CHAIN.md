# The Obelisk chain

Agent-written, 2026-12-24. This is the short form of the chain in `FRAMEWORK.md`, steps 1 to 50, plus steps 51–80 (Dec 26): the firing rule from Billy's decisions, and what it can and cannot add. It starts from one pair of things that are other to each other. Each step says what is forced and what is supplied, and names the Lean check. All checks are mine. All 32 Lean files of my own, plus two bridges into the existing core compile (exit 0); `tools/run_all.sh` reruns them. Logs are in `checks/`.

**Two kinds of check.**
- **[all sizes]**: a theorem proved for every size, in Lean with Mathlib v4.15.0. It uses only the three standard axioms (`propext`, `Classical.choice`, `Quot.sound`) and no `sorry`.
- **[finite]**: an exhaustive computation in Lean 4.15.0 core, over every case up to a stated size, or over one particular object.

**One test.** A record R recovers a question Q exactly when Q is constant on each fibre of R. Every step below is this test, read at a different level.

**One comparison.** B(x, y) is symmetric, zero on the diagonal, and nonzero somewhere. Over GF(2): `other` is XOR (free), and `change` is AND (paid).

---

## 1. Foundation and algebra

1. **One other pair gives the four distinctions.** Its profiles are GF(2)², with B((a,b),(c,d)) = ad ⊕ bc. Is, isnot and both are pairwise other. Neither is silent to all. [finite: `Chain.lean` step 1]
2. **The constant.** 0 is free: r ⊕ r = 0. The constant 1 is in the XOR span of K_n's rows exactly when n is even. [all sizes: `constant_in_Kn`, `AllSizes.lean`]
3. **The crossing is AND.** AND(u,v) = B((u,0),(0,v)). The turn T_a(x) = x ⊕ B(x,a)·a obeys T_a T_q T_a = T_{T_a q}. [all sizes: `crossing_law`, `AllSizes.lean`]
4. **The turn's form is forced, its firing is not.** Assume "no new witness" and "positive comparisons survive". Then each controller q acts as x ↦ x + (e·B(x,q))·q, for one free bit e. [all sizes, finite dimension: `turn_classification`, `Classify.lean`]
5. **The only active, undoable rule is 2x − y mod 4.** Of the 16 XOR-and-swap terms, exactly one is active and invertible. [finite: `Gamma.lean`]
6. **Charge is otherness on the rails.** Fusion a ⊕ b ⊕ 1 is XOR of the rails, with unit neither. [finite: `Chain.lean` step 4]
7. **The Force answers are the four subsets of {0,1}.** There are two correct readings. Read a label as a status set, and is = forced true. Read it as a row, and its status is the row's image (the F16 table). [finite: `Chain.lean` steps 5, 5b]
8. **The sign comes from two replies.** SD = NDS and SDSD = N. On net counts, X² = Z² = I and XZ = −ZX. [finite: `Gamma.lean`, `Cone.lean`]

## 2. Geometry, entropy and orthogonality

9. **The cone is the shape of pooled counts.** t² − x² − z² = 4(AD − B²), and AD − B² ≥ 0. [all sizes: `cone_identity`, `cone_nonneg`, `AllSizes.lean`] *Supplied:* the real completion.
10. **Memory is the test.** [Lean, earlier session: `recover_iff`, `Core.lean`]
    - **With hidden memory, the test becomes a cover.** Memory fixed by the present world is a partition. Memory that may be hidden is a cover: sets of worlds that share an allowed answer, and that every move carries into each other. This is the cover law. [source: `3-studies/whole-picture-and-reviews/concord-29159/Cover.lean`; not rebuilt here]
11. **What happens next needs a supplied criterion.** On the seven-port receiver, one continuing actuator needs 29 classes. There are 32 policies. A mod-4 phase advances on every legal move. [finite, one object: `Wiring.lean`, `Cycle.lean`] When held facts are the whole state of knowledge, the criterion comes down to which fact is let go: with an even number of witnesses the act then follows (step 72). In every case it is which question is asked (step 74). What is known cannot supply it (step 76).
12. **Otherness is orthogonality, and gives the half law.** If A² = 1 and AB = −BA, then PQP = P/2. [all sizes: `half_law`, `AllSizes.lean`; finite: `Geometry.lean`]
13. **Orthogonality is maximal entropy.** δ = 4p(1−p) = 1 − m². δ = 0 is forced; δ = 1 is a fair coin. [all sizes: `delta_eq`, `AllSizes.lean`]
14. **Entropy is recovery.** On a fair pair, the conditional entropy is 0 exactly when the record recovers the question. [finite: `Geometry.lean`]
15. **The cone chart is total variance.** 1 = d² + V + U. U = 0 exactly when every record value forces the answer. [finite: `Geometry.lean`, 4,096 weightings]
16. **The metric is Fisher information, which is 1/δ.** [all sizes: `fisher_eq`, `AllSizes.lean`]
17. **Temperature is Hilbert distance.** β = log((1+m)/(1−m)). [finite, floating point: `Geometry.lean`]
18. **Equal entropy can hide opposite energy.** [finite: `Geometry.lean`]

## 3. Symmetry, composition and cost

19. **Symmetry is recovery.** Q is constant on R's fibres exactly when every permutation that preserves R also preserves Q. This holds on every type. [all sizes: `recover_iff_perm_invariant`, `AllSizes.lean`]
20. **Composition is recovery of the future.** The crossing quotient has 6 states on the mixed triples, 5 with one crossing, and 10 on all triples. The sensor split is 56/6/2. These match the source. [finite, one object: `Reduce.lean`]
    - **The count of futures does not see the sign bit; the hidden cover does.** Two cells have 60 pure word-states with the bit on or off. With it off, one hidden state can sit under 15 of them, and 16 hidden states are enough. With it on, it can sit under at most 5, so at least 12 are needed. [finite, possible or impossible answers only: `SignBitScan.py`] For more cells, the hidden memory grows as 2n bits with the bit off, and at least about n²/2 with it on. [cited: Karanjai, Wallman, Bartlett, arXiv:1802.07744]
21. **Cost is the number of crossings that fire.** Two inputs: 8 functions cost 0 ANDs and 8 cost 1. Three inputs: 16 cost 0, 112 cost 1, 128 cost 2. [finite: `Reduce.lean`]

## 4. Dynamics and physics

22. **The dynamics is the group of turns, and the group is forced.** The turns generate the whole symplectic group. [all sizes, finite dimension: `turns_generate_symplectic`, `Symplectic.lean`] Two turns carry any nonzero profile to any other. [all sizes: `turns_transitive`, `AllSizes2.lean`]
23. **Charge is conserved for exactly the charged actors.** The turn by a conserves q exactly when q(a) = 1, or a is silent to everything. [all sizes: `charge_conserved`, `AllSizes2.lean`] The firing rule keeps charge by itself, whoever may fire (step 61).
24. **The group does not choose the word.** Turns by other actors do not commute. [finite: `Dynamics.lean`]
25. **The turn is a quantum gate.** U = I + iH(a) acts on Pauli words as T_a. [finite, all two-qubit words: `Physics.lean`]
26. **Otherness is anticommutation.** Under the trace rule, other tests give ½. [finite: `Physics.lean`] The trace rule is decision 3 (no priority) applied to readings (step 64).
    - **26a. The sign is one global bit.** Take any trace that order could leave. Let it add up over products, vanish on a word with itself and on words silent to everything, and look the same after every turn. Then it is nothing, or it is exactly B. One trace anywhere forces the sign law everywhere. [all sizes: `sign_is_one_bit`, `SignBit.lean`] If only some actors are admitted, there is one bit for each connected piece of them, where each actor is other to the next. [all sizes: `one_bit_per_piece`, `TwiceTurn.lean`; finite, all 31,232 spanning two-cell menus: `TwiceTurnScan.py`]
    - **26b. With the bit on, B alone says which menus of words are classical.** Set aside the words silent to the whole menu. A fixed table of answers exists exactly when silence is transitive on the rest. This is Kirby and Love's criterion (arXiv:1904.02260). [no table without transitivity, all sizes: `menu_has_no_table`, `SignBit.lean`; both directions finite, all 32,767 two-cell menus, of which 1,571 are classical: `SignBitScan.py`]
    - **26c. A turn done twice leaves the order sign.** On labels, T_a² = I. On words, twice sends x to ω·x, where ω is the trace of order, and four times leaves nothing. So the bit asks whether a turn done twice is the same as nothing. With the bit on, and with a sign reference, the present state tells firings by a known actor apart mod 4; labels tell them apart mod 2. One repeated turn then reads the quarter turn 0, 0, 1, 1. [all sizes: `twice_leaves_the_sign`, `four_times_nothing`, `one_turn_reads_the_quarter_turn`, `TwiceTurn.lean`] The braid law of F19 stays exact on words. The crossing law with turns named by labels alone does not. [all sizes: `exact_names_leave_no_sign`; finite: `TwiceTurnScan.py`]
    - **26d. Who acts on whom flips the sign.** The turn of x by a and the turn of a by x give the same label a ⊕ x, and opposite signed words. If every positive pair fires with no priority (steps 51–52), the two cancel, and the net signed count stays what it was at the start. So in the bare frame the bit cannot show. It shows only in a formulation that supplies a direction; a priority alone is not enough (step 26e). [all sizes: `roles_differ_by_the_sign`, `TwiceTurn.lean`; finite, three rounds: `TwiceTurnScan.py`]
    - **26e. In the bare frame, a turn done twice is the same as nothing. This is forced.** Every later comparison reads the same after "a, a" as after no turn, so by F21 and F22 they are one state. [all sizes: `twice_is_the_same_state`, `NoDirection.lean`] It rests on decisions 2 and 4; decisions 1 and 3 are not needed.
        - *The least repair is one kept bit, of two kinds.* Either it is a mark that merges two states, or it can be undone and must pick a side, x or x + a. No rule that looks the same after the turn picks a side. [all sizes: `no_side_means_a_mark`, `reversible_bit_picks_a_side`, `no_invariant_side`]
        - *A sign is a direction.* With one word for each item, "u then v" and "v then u" need different signs, and no direction between u and v survives if both may act. [all sizes: `sign_is_a_direction`, `both_act_no_direction`] Given B, the sign is free. [`.obl`: `checks/obl/07_direction.obl`] When every word squares to one, a supplied direction must run in a cycle, never a ranking. [all sizes: `direction_is_a_cycle`] On two cells 2^10 of the 2^60 ways to direct the other pairs survive, and they differ only by the signs given to the words. [finite: `NoDirectionScan.py`]
        - *It also fixes one actor of step 47's pair.* The direction holds for exactly one of a and a + x at each target x. [never both, all sizes: `direction_picks_one_actor`; exactly one, two cells: `NoDirectionScan.py`]
    - **26f. The order sign is the order of firing.** A trace of turns leaves a net move. The net move gives a direction at every crossing exactly when it leaves no item where it was. Then it splits the comparison into two halves, s(u, v) ⊕ s(v, u) = B(u, v). [all sizes: `half_of_B`, `gives_step47_bit`, `fixed_item_loses_direction`, `OrderIsTheSign.lean`; finite, all 726 moves on one and two cells: `OrderScan.py`]
        - *The half reads "other, and fired earlier".* Let each independent actor fire once. Then s(b, a) = 1 exactly when b is other to a and a fired earlier. Words multiplied with a running count of s obey the sign law. [all sizes: `reads_other_and_earlier`, `half_makes_signed_words`]
        - *One turn is never enough; on one pair, two different turns are.* It takes as many turns as there are independent items. [all sizes: `one_turn_fixes_its_actor`, `silent_to_all_stays`; finite: `OrderScan.py`; one pair in `.obl`: `checks/obl/09_order_is_direction.obl`] On one pair this record costs one bit, the least possible, and it settles all three crossings.
        - *The bare frame is unchanged.* With no priority, nothing says who fires first, so step 26e stands. The answer to a question about held facts is also a sign that order leaves (step 74); that it is the same kind of record is a reading.
27. **The light cone.** det(tI + xX + yY + zZ) = t² − x² − y² − z². [finite: `Physics.lean`] The complex scalar that adds y need not be put in: with one disclosure it is a kept item (step 62). For two copies of one record, the form is the share of "other on every question" (step 80).
28. **The central sign, for one cell.** The real lifts give the dihedral group, which has a preferred axis; the lifts by i give the quaternion group. With no preferred axis the quaternion case is forced (existing core: `noPreferred_forces_q8`); otherwise a shared sign reference decides. [finite: `Physics.lean`; existing core] On a pair that fires, no reference is needed: a word that acts squares to the sign, which gives the quaternion case (step 64).
    - **From two cells on, i is forced.** If the sign bit is on and every turn acts on the signed words, the centre holds an i with i² = −1. With only ±1 in the centre this is impossible. [all sizes: `i_is_forced`, `no_real_only`, `SignBit.lean`] The condition that every turn acts does not hold in the worlds the chain has reached (step 61). It does hold among the items silent to a kept item, and there the i is that item (step 62).
    - On two cells "no preferred axis" selects nothing: all 16 central-sign choices pass it, and none of the 16 is kept by every turn. [finite: `SignBitScan.py`]

## 5. Language and identity

29. **The grammar is complete up to the constant.** `other` and `change` give exactly the functions that are 0 on the all-zero case. With the constant they give every function. [finite: `LangId.lean`]
30. **Meaning is derivation.** A question is a function of the record exactly when it is a term in the record's columns, the constant, `other` and `change` (F17). [all sizes: `meaning_is_derivation`, `AllSizes2.lean`]
31. **Identity is recovery of the name.** Two ports have equal comparison rows exactly when they are silent to each other and swapping them is a symmetry. [finite: `LangId.lean`]
32. **Two remain two.** [finite: `LangId.lean`]
33. **Sovereignty is one bit.** An actor's own turns reach at most one other value of a partner. [finite: `LangId.lean`]
34. **Addressability cannot be certified locally.** [finite: `LangId.lean`]

## 6. Communication, conservation and gauge

35. **What one expression can tell another.** A record forces 2^(number of fibres) questions. Two records together can force their XOR, which neither forces alone. [finite: `CommGauge.lean`]
36. **The least one-way message is the number of distinct rows.** [finite: `CommGauge.lean`, all 512 tables]
37. **Conservation is injectivity plus a transcript.** The least transcript is the largest fibre. [all sizes: `transcript_lower`, `transcript_exists`, `AllSizes2.lean`]
38. **Gauge invariants are exactly the loops.** Labellings are gauge-equivalent exactly when every Wilson loop agrees [all sizes: `gauge_iff_loops`, `AllSizes2.lean`]. There are 2^(E − V + 1) classes on a connected graph [all sizes: `gauge_class_count`, `GaugeCount.lean`].
39. **The crossing sign is a nontrivial 2-cocycle, and its antisymmetric part is B.** [all sizes: `cocycle`, `AllSizes.lean`; finite: `CommGauge.lean`]

## 7. Generation, probability and time

40. **Running reversibly costs the growth of histories.** In the Fibonacci example the cost is log₂ φ ≈ 0.694 bits per update. [finite, one object: `GenProbTime.lean`]
41. **Probability is forced only at the forced points.** It is 0, ½ or 1, by Force and by symmetry. Elsewhere it is supplied. [finite: `GenProbTime.lean`] The premise that settles the weights in between is that an answer has the same share in every menu, asked of pooled records. Whole-number counts and one pair are enough (step 78, which corrects this line; steps 64 and 67).
42. **A clock comes from the dynamics.** On the receiver, a phase that advances by one exists only for moduli 1, 2 and 4. [finite, one object: `GenProbTime.lean`]
43. **Order is counted, not timed.** [finite: `GenProbTime.lean`]

## 8. The firing gap and the candidate laws

44. **The crossing law is name-independence.** [all sizes: `crossing_law`]
45. **The firing freedom is one global bit.** [all sizes: `one_global_bit`, `AllSizes2.lean`]
46. **No rule that respects the comparison can choose which enabled actor fires.** The only invariant weighting is uniform. [all sizes: `enabled_transitive`, `AllSizes2.lean`] The same holds one level up: what is known cannot pick a question (step 76).
47. **A record of profiles narrows the choice to a pair {a, T_x a}, never to one.** The pair is itself an other pair, with sum x, so the bit that is left is a direction between two others. [all sizes: `turn_add_silent`, `AllSizes.lean`; `step47_pair_is_an_other_pair`, `OrderIsTheSign.lean`; finite: `Firing.lean`] A marked item tells the two apart at every target other to it, and so does the order of firing at every target (step 26f). What always remains is a rule that says which of the two to use: every rule has a partner. [all sizes: `mark_tells_pair_apart`, `silent_mark_does_not`, `partner_rule`, `OrderIsTheSign.lean`]

48. **No law built from the comparison alone can choose.** The turn by the target moves every enabled actor; with any marks, invariant choices come in pairs. [all sizes: `no_invariant_choice`, `never_unique`, `Selection.lean`]
49. **The record's candidate laws each bring in a datum.**
    - Least memory leaves 32 policies and does not select.
    - Preserving a unique source picks I E H H I (policy 23). Recomputed here from the graph [finite: `Candidates.lean`]. It uses the direction of time; its time-reverse selects nothing.
    - Composed obligations pick the F policy, using a probe length. Recomputed here: 77 obligations, 48 compliant policies, and only F reaches both minima [finite: `Fpolicy.lean`].
    - The least wiring extension picks controller 31, using an extension choice. [recomputed: `checks/Extension.lean`; repeating the crossing passes on 0 of 119 first moves] [the candidate table and the F-policy selection are kernel theorems: `checks/PolicyCert.lean`]
    - Repeating the crossing allows no move on the actual wiring.
    - A returning history mark still needs a pulse.
50. **Without further premises, the firing gap is a genuine primitive.** Every selecting candidate adds a datum B lacks, and the three that select disagree (C17).

**The firing rule, from Billy's decisions 1–4 (Dec 24–26).** These decisions are recorded by two other sessions on this repository (branch `claude/modest-ramanujan-xt1cwm`, `deep-pass-20261222/STATE.md`; branch `claude/charming-lamport-jwhw0a`):
1. A step has happened: at least one comparison with outcome 1 was actually performed (F2 read as witnessed).
2. A performed trace is a new item, compared through its profile (reading I).
3. No priority in the bare frame (P2).
4. Selection reads the present state only (P1).

The Lean files for this rule were written on `charming-lamport` and rechecked here [`checks/firing/`, all eight compile, no `sorry`]:
- **51. A law that reads a pair only through its own anchors is "nothing" or B itself.** Every such law has the form c ⊕ (d ∧ B(u, v)); with no constant, c = 0. Decisions 3 and 4 are what restrict a law to the pair's own anchors. [`PairLaw.law_shape`, `bare_laws`, no axioms]
- **52. If it fires on one positive pair, it fires on every positive pair.** With decision 1, the firing rule is: every positive comparison fires. [`PairLaw.witnessed_performs_every_positive`, no axioms]
- **53. What it does is the turn.** An update whose two coefficients are such laws, that merges no two profiles and keeps neither, is the identity or the turn. [`PairLaw.turn_from_grammar`; `UpdateForm.identity_or_turn`]
- **54. No step is the last.** With decision 2, every performed step forces a later one, and one witnessed comparison starts an endless chain of new steps. [`PairLaw.no_last_step`, `endless_chain_of_new_steps`]
- **55. Each premise is needed.** With a priority, or with a law that reads history, the steps can stop. [`Formulation.priority_stops`, `history_stops`]

- **56. The firing rule never adds a direction, so the start fixes how many pairs there are.** A performed comparison adds only x + y of meanings that already exist (`produce`). So everything the process reaches lies in the span of its start, and the start lies in what it reaches. The frame, and with it the number of other pairs, is recoverable from the start alone; the rule adds nothing to it. [Lean, every frame: `StartFixesPairs.reach_in_span`, no axioms; `.obl`: `chain-obl/56_start_fixes_pairs.obl`, 379 judgments, all satisfied]
  - From step 1's one supplied pair, the world is {a, b, a + b} for ever (`first_pair_world`). As the chain stands, there is exactly one pair: forced.
  - So every step that uses two or more pairs works in a larger supplied start. These include the sign that forces i (28b), the square (26), one generation (`related/LINCOLN.md`), the seven-port receiver (four pairs; steps 11, 42, 48–49), and the two-pair checks of steps 3, 4 and 22–24. They describe frames the process could live in, not what step 1 produces alone.
  - A start of five mutually other meanings reaches all 15 meanings of two pairs in one round (`five_fill_two_pairs`). That is the "one item for every nonzero meaning" start left open on branch `claude/modest-ramanujan-xt1cwm`.
  - So the open question "is there a second pair?" is exactly the question "what is the start?".
- **57. After the first step, the constant is never derivable.** The constant row is derivable from comparison rows exactly when some profile q is other to every item. If the world holds x, y and x + y, no q can be: B(q, x) + B(q, y) = B(q, x + y). A step on a positive pair puts x + y into the world. So before any step the supplied pair derives the constant (q = a + b; step 2 for two items), and after the first step it never does again. With decision 1 (a step has happened), contradiction C1 is settled: in the process the constant is not derived, and where it is used it is primitive. That is how `.obl` treats it. [Lean: `ConstantAfterStep.no_constant_after_step`, every frame, no axioms; `constant_before_step`; `world_never_derives_constant`]
- **58. The start fixes the weights too.** Under steps 51–54 each ordered positive comparison is performed once and leaves one item. On one pair, from F2's minimal start (one x, one y), the counts by meaning are (1,1,0), (1,1,2), (5,5,2), (21,21,50), (2101,2101,882). The share of x + y flips above and below that of x every round and never settles. From one item per meaning the counts stay equal for ever. So the weights of step 41 are not produced by running; like the frame (step 56), they are a fact of the start. This rechecks the result of the other session on branch `claude/modest-ramanujan-xt1cwm` (`MEASURE-FROM-THE-PROCESS.md`). [Lean: `StartFixesWeights.minimal_start`, `never_settles` (no axioms), `uniform_stays`] The flip is proved for every round: x + y leads after every odd round and trails after every even one, so the present counts show whether the number of rounds is even or odd. [all rounds: `two_beat`, `WhatFiringMakes.lean`]
- **59. A second pair comes from disclosing a trace, not from the start.** Two results looked opposed. In the bare frame no comparison can read whether an item is a trace (`Ledger.no_comparison_reads_the_bit`), so there is one pair at every depth. On branch `claude/charming-lamport-jwhw0a` (section 15b), once the trace is read by a new anchor W, the frame is two pairs and the witness alone gives the quarter turn (`Grown.nondegenerate`, `quarter_turn_from_witness`). The register says which premise separates them:
  - F7: V = span{D(a, −) : a ∈ U}. The frame grows exactly when an anchor with a new row arrives.
  - Billy's decision 2 (Dec 24): a trace is "a derivation, with the profile of the item it equals in meaning, compared through that profile". So no comparison separates it from its profile-twin.
  - F21's query is not a comparison. Its probes are futures and its outcomes come from `view`, which "belongs to the formulation (F12)".
  - F13, open point O13.1: "In the pure fragment no observable distinguishes `a` from `[[a,b],b]` except cost and trace. The distinction becomes operational only once 𝒜 includes interactions that consume, disclose or alter permissions (A1)."

  So, forced: in the pure fragment there is one pair (step 56). With one admitted interaction that discloses a trace (A1), its reader is a new anchor whose row is outside the span. Then the frame is two pairs, and the witnessed pair, its trace and that reader make the quarter turn. The datum that decides the number of pairs is therefore not a larger start. It is whether any admitted interaction discloses a trace. If one does, the only thing about the disclosures that matters is their number (step 62). In a start with more pairs, a couple of witnesses that holds one fact has the same words, comparisons and charge as a disclosed trace with its reader (step 68). [Lean: `Ledger.lean`; `firing/Grown.lean`, rechecked here: `nondegenerate` uses no axioms]
  - The newest sources keep admission supplied. The Dec 23 syntheses say "A derived profile is not self-admitting" and "A roster supplied by the compiler is not a derivation of enlistment" (`CROSSINGS-CONTINUITY-AND-ADMISSION.md`, section 5, as quoted on branch `claude/charming-lamport-jwhw0a`, NEW-RESULTS 11b). I found no source that admits an interaction disclosing a trace. So, as the record stands, A1 is open and the pure fragment's one pair holds.
- **60. The witness of a step is a record, not a query; so the frame is one pair.** Run as the algorithm. The fired world and the frozen world have the same comparison table (collision). Billy's decision 1 needs "did a step happen" retained (requirement). Could a query retain it? By F3 a query is a comparison D(W, −), and by F8 it is additive. Under decision 2 a trace is compared through its profile u + v. So no query reads 1 on the trace while reading 0 on u and v, and no query tells the fired world from the frozen one (`WitnessIsRecord.no_query_witnesses`, every frame, no axioms). The register supplies the other kind of retained thing: F15's record "`R : X → Z`" is any function, and F20's trace lives in "the free monoid over admitted actions". Neither is a query. So the witness is a record, the trace of F20, and nothing in the register as written adds an anchor. The frame stays one pair (steps 56, 59). The other session's 15b reads D1 ("one kind of expression") as covering records. F15 and F20 define records that are not queries, and D1's own open point O1.3 asks whether "a second kind of thing (values)" exists. A second pair needs a query that does read traces: F21's Q_h(t) = view(ht), with `view` supplied by the formulation (F12). That is A1, and it is no longer a free choice inside the bare register: there, one pair is forced. Step 70 reaches one pair from the other side: it is what is left of any odd world when every fact is held (the link is my reading).
- **61. Firing keeps charge, so some meanings are never made.** On signed words the firing rule is the bracket: two others give twice their product, and a silent pair gives nothing. [`firing_is_the_bracket`] If the start words square to −1, every word ever made squares to −1, which is what step 26c needs of a word that acts. If every start item is charged (step 23), every meaning ever made is charged. [all sizes, any depth: `every_made_word_squares_to_the_sign`, `every_made_meaning_is_charged`, `WhatFiringMakes.lean`; `.obl`: `checks/obl/10a` to `10d`]
  - *Never made:* "neither", and the sum of two silent charged items. In step 59's world, firing makes 10 of the 15 meanings. The other five include u + v + t, the difference between the trace and its meaning. [all sizes: `neither_is_never_made`, `silent_pair_fuses_uncharged`; finite: `MadeScan.py`]
  - *An i silent to everything is never made by firing.* On two pairs, the words of a connected start contain one exactly when all 15 meanings are made, and exactly when three mutually silent words a, b, a + b are made. [all sizes: `made_by_firing_is_not_central`; finite, 15,338 starts of up to seven items: `MadeScan.py`]
  - The mathematics is known (Cuypers, arXiv:2603.08373). That Obelisk's rule is this bracket is my reading. Report: `related/What-firing-makes.md`.
- **62. A world grown from one witness is quaternionic, and a kept item is the i.** This is about formulations that disclose traces (step 59), not about the bare frame (step 60).
  - *Only the number of disclosures matters.* Which trace is disclosed, and how its reader reads it, drop out. After k disclosures, with n = 2^k, firing makes 2n² + n meanings (3, 10, 36, 136), and 2n² − n are not made, counting "neither". [all sizes, for the charged count: `disclosure_counts`, `count_formula`, `OneWitness.lean`; that all charged meanings are made, for any number of disclosures and any choices: `every_charged_is_made`, `EveryChargedIsMade.lean`; that the worlds are then the same up to renaming: `only_the_number_matters`, `SameWorld.lean`; finite: `GrowScan.py`]
  - *Always quaternionic.* The made meanings lead by 2n for every k, and the sign of that lead decides the number system. A second pair put in the start turns the sign, and the world becomes real. [all sizes: `charged_always_lead`, `fresh_pair_counts`] In our own terms: with every fact held, an odd number of witnesses leaves exactly three meanings that act and are other to each other, which is the table of i, j, k; an even number leaves only ±1. [all sizes: `odd_world_leaves_one_witness`, `even_world_leaves_nothing`, `NeverKnownAway.lean`]
  - *What acts is never what is read.* A word that acts squares to −1; a word that can be read as ±1 squares to 1. [`acting_is_not_reading`]
  - *Keep one made item J.* Among the items silent to J, exactly one of m and m + J acts, and the other can be read. J is a central i for them. [all sizes: `kept_item_pairs_acting_with_reading`, `kept_item_makes_readable`; `.obl`: `checks/obl/11_one_witness.obl`] Apart from J, every meaning of the remaining pairs is made. [all sizes, from the two theorems: `every_charged_is_made`; finite: `GrowScan.py`] In a start with several witnesses the kept item is forced: any witness tied to two others has one (step 68).
  - *The light cone.* With one disclosure and any kept J, exactly three readable words stay silent to J, and they give step 27's t² − x² − y² − z², with J as the complex scalar. [finite, all 10 choices of J: `GrowScan.py`]
  - Known on the physics side (Baez, arXiv:2006.14741 and 1101.5690). Report: `related/From-one-witness.md`.
- **63. The bare register reads two supplied items: the start and decision 1.** Go through the supplied list and ask, for each item, whether anything the bare process makes depends on it.
  - *The constant:* a firing law with no constant is "nothing" or B itself (`PairLaw.bare_laws`), so firing never uses it, and after the first step it is never derivable (step 57). Unread.
  - *The record of which actor fired first (26f):* both orders of every positive pair fire. The profiles a round makes are the same list whichever order each pair is written in (`BareCore.order_unread_profiles`), and the signed counts are unchanged either way (`BareCore.order_unread_signed`, no axioms; `Net.net_never_changes`). Unread.
  - *The symmetry-breaking record (46):* the firing rule is the uniform law (steps 51–52), so no record is consulted. Unread.
  - *The criterion (11):* derived (steps 51–52). *The weights (41):* the start's counts (step 58).
  - *The real completion (9):* the bare process makes only whole-number counts, and from the minimal start the shares never converge (step 58). Nothing it makes needs a real number. Unread.
  - *The physics items (28):* they concern two or more pairs, a time generator or a trace rule, so they need a formulation (steps 59–60).

- **64. The four physics items are not separate items.** Step 63 says that they enter only with a formulation. Inside one, each reduces to something already on the list, or follows from acting.
  - *The trace rule is no priority (decision 3).* A turn done twice sends a word w to −w (step 26c). So a reading that no actor changes is 0 on w: a fair coin. [all sizes: `unchanged_reading_is_zero`, `OnlyReading.lean`] When some items are kept, only the actors that leave them alone still fire. The words that none of these touch are exactly those the kept items span, and every other word reads 0. [all sizes, with an acting item kept: `an_actor_exists`; finite: `ReadingScan.py`; `.obl`: `checks/obl/12_only_reading.obl`]
  - *The generator is a picked actor,* which is the criterion of step 11. With a kept J, the actor of a readable word x is x + J. It leaves x alone, and it leaves y alone exactly when the actor of y leaves x alone, because otherness is reciprocal (F2). That is Noether's theorem for these words. [all sizes: `driver_is_kept`, `noether_is_reciprocity`]
  - *The one-cell sign reference is not needed.* If the turn by t carries x to t·x and keeps the square of x, then t squares to the sign. So a pair that fires is the quaternion case. [all sizes: `acting_word_squares_to_the_sign`]
  - *The complex scalar is a kept item* (step 62).
  - *The weights between the forced points* still need one premise: an answer has the same share in every menu that contains it. On two pairs of ordinary words, with that, "the shares in a menu add to 1" leaves exactly one free number for each word. [finite, all 105 menus: `ReadingScan.py`] For pools of words from two disclosures on, the same premise gives Born's rule by Gleason's theorem (1957), cited and not proved here. Corrected by step 78: with pooled answers it needs one pair and no cited theorem.
  - *As many facts as disclosures.* After k disclosures, exactly k independent readable words can be held together. [at least k, all sizes: `disclosed_facts_are_compatible`; at most k: `number_of_facts_exact`, `NeverKnownAway.lean`; finite, k up to 3: `ReadingScan.py`] Report: `related/Physics-items.md`. This is the case of one started pair; step 66 has the general count.
- **65. The division into cells is not a new datum.** The Maldacena session proposed adding it to the supplied list, because B alone cannot tell an entangled record from a product one (`related/MALDACENA.md` §2.2). Force it.
  - *Bare frame:* one pair (step 60), so one cell and no division. Nothing to supply.
  - *Once one cell is named, the rest is forced.* A cell is a plane on which B is nondegenerate. It and what is silent to it fill the space (`CellsForced.cells_cover`), and any part that is silent to it and fills the space with it *is* that complement (`CellsForced.other_cell_forced`, every finite dimension). On two cells there are 20 planes, so 10 ways to split (Lincoln's count), and each plane fixes its partner uniquely (`CellsCount.twenty_planes`, `complement_unique`).
  - *The chain already names the first cell:* the start pair (step 56). In step 59's world, what is silent to the start pair {u, v} is exactly {t + u + v, W, t + u + v + W}, the ledger (`CellsCount.ledger_is_forced`; the Maldacena session's `Cuts.second_pair_is_the_ledger`). With more disclosures, each new pair names the next plane, and the remainder is forced again, so the division is the order of disclosure, which reading I's history already records.

- **66. It takes two witnesses to make a fact.** This is about a start with more than one other pair, which is supplied (steps 56 and 60). The started pairs are silent to each other. Call each one a witness.
  - *Acting is odd, reading is even.* A word acts exactly when it touches an odd number of witnesses, and it can be read as ±1 exactly when it touches an even number. "Odd" is the charge of step 23. So no fact is about one witness alone. [any number of witnesses: `odd_touched_is_the_charge`, `no_fact_about_one_alone`, `TwoWitnesses.lean`; `.obl`: `checks/obl/13a_acting_is_odd.obl`]
  - *Between two witnesses there are nine readable words, each about both.* They are the Mermin–Peres square, so no table of fixed answers fits them. [`two_witnesses_read_relations`, `no_table_for_the_nine`; `.obl`: `13b`, `13c`]
  - *Complete knowledge is a translation.* Three matched answers can be held together exactly when the matching keeps every product. There are 24 such translations, and they are rotations, never mirror images. [`complete_knowledge_is_translation`, `twenty_four`; rotations: `TwoWitnessScan.py`] With one kept, each of the other six words reads 0.
  - *The count.* Facts that can be held together = disclosures + 2 for each pair of witnesses. [all sizes: `number_of_facts_exact`, `NeverKnownAway.lean`; finite, up to four witnesses and two disclosures: `TwoWitnessScan.py`]
  - *Two i's.* If each witness keeps an item (step 62), whether the two i's go the same way round is a readable word about both, and no actor that leaves both alone can change it. [finite: `TwoWitnessScan.py`] Report: `related/Two-witnesses.md`.
- **67. One share per menu does not give Born's rule for words; it needs real-weighted pools.** Step 64 leaves one premise for the weights between the forced points: an answer has the same share in every menu. Force it on words alone. A share table that obeys it is p(s) = tr(ρ P_s) with tr ρ = 1 and p(s) ≥ 0 for every sharp answer; each menu then adds to 1 by itself.
  - *One cell:* the three menus share no answer, so the premise ties nothing together. ρ = (I + X + Y + Z)/2 gives every answer a share of 0 or 1, but it is not a quantum state (u†ρu < 0 for a written u). [`MenuWords.one_cell`, no axioms]
  - *Two cells:* 60 sharp answers, 105 menus. ρ = (I + ½(XI + YI + ZI + IX + IY + IZ) + XX + YZ + ZY)/4 gives a share of at least 0 to all 60, each one-cell part is a quantum state, and still u†ρu < 0 for u = (−2−i, −1+i, −1+i, 3−2i). [`MenuWords.sixty`, `MenuWords.two_cells`, no axioms] In a scan, 400 of 400 vertices of the allowed region were not quantum states. [`MenuScan.py`]
  - So on words the premise gives a polytope larger than the quantum states. **Corrected Dec 26 (the Pusey session found the overstatement):** the price of Born's rule is not unique. Either the premise is asked of pools of words with real weights, which needs the real completion (step 9) and at least two cells (Gleason 1957); or pooled records with whole-number counts may themselves be answers, and then the premise gives Born's rule from one cell on, with no real numbers (Busch, quant-ph/9909073; Caves, Fuchs, Manne, Renes, quant-ph/0306179; Lean proof: `checks/BornFromPools.lean`, step 78). Both tables above are refused by a pooled answer: 2 − X − Y − Z, whose eigenvalues 2 ± √3 are positive, gets the share (4 − 6)/2 = −1 out of 4 under the one-cell table (checked here by hand). So what is supplied is one of two premises: real-weighted pools on two cells, or whole-number pooled answers. Neither is read by the bare frame (step 63). The region found here is known in the literature as a polytope of non-quantum but non-contextual share tables (my reading; not checked against a source here).

  So the division into cells is fixed by the start and the history of disclosures. It is not a separate supplied item. B alone does not fix it, but B alone is never all the chain has. [Lean: `checks/CellsForced.lean` (Mathlib), `checks/CellsCount.lean` (core), both written and checked here; `.obl`: `chain-obl/65_cells_forced.obl`, 547 judgments, all satisfied]

  So in the bare frame only two supplied items are ever read: the start (one other pair) and decision 1 (a step has happened). Billy's decisions 2–4 are readings of the register, not supplied data. Every other item on the list enters only with a formulation: a `view` that discloses traces, a selection, a measurement or a physical time.

- **68. One acts, two know, three make it public.** Like step 66, this is about a start with several other pairs (witnesses), which is supplied. A tie is a readable word about exactly two witnesses.
  - *The sharing law.* Two ties that meet at one witness can be held together exactly when they use the same meaning there. So a witness tied to two others uses one meaning for all its ties, everyone in such a group does too, and two witnesses that share more than one meaning have no tie to anyone else. [any number of witnesses, no axioms: `hub_uses_one_meaning`, `group_of_three_shares_one_meaning`, `sharing_more_excludes_others`, `Ties.lean`; `.obl`: `checks/obl/14a_ties_that_meet.obl`] So every full set of ties is made of couples that share all three meanings and groups of three or more that share one, with at most one witness left alone. [all sizes: `shape_of_full_ties`, `at_most_one_alone`, `alone_only_beside_couples`, `Ties.lean`; finite, 3, 4 and 5 witnesses: `TieScan.py`]
  - *The kept item is forced there.* The one meaning of a witness tied to two others acts, and it leaves all its ties alone, so it is step 62's i. A couple that shares everything has none. [`hub_uses_one_meaning`; finite: `TieScan.py`]
  - *A disclosure is a couple that holds one fact,* as far as words can tell. One witness and such a couple, with the fact divided out, has step 59's words, comparisons and charge: 10 act and 6 do not. The same holds in any world. [all sizes: `couple_with_one_fact_is_a_disclosure`, `SameWorld.lean`; `fact_can_be_divided_out`, `couple_is_a_ledger`; finite, all 27 facts of three witnesses: `TieScan.py`]
  - *Acting together takes three.* A joint word of exactly two witnesses never acts. [`two_cannot_act_together`, `with_a_third_they_can`; `.obl`: `checks/obl/14b_three_witnesses.obl`] One joint act of three is enough for firing to make everything that can act. [finite, all 27: `TieScan.py`]
  - So for such a start, the number of disclosures and the kept item are not separate data. What is supplied is how many witnesses there are, which facts are held, and which joint act fires. Report: `related/Ties.md`.

- **69. Who keeps a trace is fixed by F19's definition; swapping it everywhere is a mirror.** The second audit of the motion result (`checks/pending/README.md`) named "the target keeps the trace" as a premise to add to the ledger. Force it. (Corrected the same day after the session's third audit.)
  - *By definition, the target.* F19 is "`(a, x) ↦ (T_a(x), a)`" (`1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md`, date unknown): the actor comes out unchanged and the target is what changes. The language's `braid` does the same. So the keeper is not a supplied datum; it is in the register.
  - *By derivation, nothing decides it.* On one pair, for either sign rule, writing a product in the other order flips exactly the sign of the trace of two other words (`Keeper69.order_flips_other`). If every trace is kept by its actor instead, every part gains exactly the negative of what it gains when the target keeps (`Keeper69.actor_keeps_reverses`): the run is mirrored. The session's auditor proves the same for any start, size, number of rounds and sign rule: the mirror of a derivation is in the run, at the same depth, with the same word up to one sign flip per act, and it trades following the target for following the actor (`checks/pending/AuditKeeper.lean`, `mirror_run`, `mirror_word`, `mirror_trades`; hash-matched and rechecked here). With shares g to the target and h to the actor, the first news is (g − h) times the full news (the auditor's Python, not rechecked).
  - *Bare frame:* traces are unsigned profiles u + v, the same whichever item is named as keeper; the order is unread (`BareCore.order_unread_profiles`, step 63).
  - *Not step 47's bit.* Step 47's bit says which actor fires, once per crossing. A global swap of keeper flips the sign of every trace, like the order sign of 26f; a per-act mixture of keepers is excluded only because F19 fixes the same role for every act. If the same maker keeps both orders of a pair, nothing moves.

  What stays a reading choice is whether a trace is one thing that was turned (F18, F19) or a new item with two makers (F13, reading I); with two makers nothing moves. [Lean: `checks/Keeper69.lean`, core, written and checked here]
- **70. Hold every fact, and at most one witness is left.** This holds for any world with the charge of step 23 in which nothing is silent to everything: any number of started pairs, disclosures and held facts.
  - *At most one.* When no more facts can be added, every word left over acts. Two of them that were silent to each other would sum to a readable word, one more fact (step 61). So they are all other to each other, and what is left is nothing, or exactly the three meanings of one other pair. [all sizes: `all_left_are_other`, `at_most_one_witness_is_left`, `if_anything_a_whole_witness`, `WhatIsLeft.lean`; for worlds built from witnesses and disclosures, start to finish: `odd_world_leaves_one_witness`, `even_world_leaves_nothing`, `NeverKnownAway.lean`; finite, all full sets for up to four witnesses, a sample of the 25,245 for five, and grown worlds: `LeftScan.py`; `.obl`: `checks/obl/15a`, `15b`]
  - *Odd leaves one, even leaves none.* Count readable words as +1 and acting words as −1. A witness multiplies the sum by −2, a disclosure by 2, and a held fact halves it. So the parity of the number of witnesses decides. This also gives the number of facts in step 66 for every size. [all sizes: `others_cancel`, `silent_come_in_like_pairs`, `odd_leaves_one_even_leaves_none`, `number_of_facts`; from the start to the exact number: `sum_exact`, `number_of_facts_exact`, `NeverKnownAway.lean`]
  - *The witness that cannot be known away.* A world grown from one witness is odd, so with every fact held exactly one witness is always left. [all sizes, whatever facts are held: `odd_world_keeps_a_witness`, `NeverKnownAway.lean`]
  - *A witness can be made of witnesses.* What is left has the words, comparisons and charge of a single started pair. With five witnesses and facts that each need four of them (2,592 sets), no word about one or two of the five touches it. Translated into a sixth, it gives complete knowledge in which every fact needs at least four witnesses. [finite: `LeftScan.py`]
  - Known on the physics side as Kramers' theorem (1930) and the five-qubit code. Report: `related/What-is-left.md`.

- **71. The real completion is one bit, not a choice of number system.** Step 9 supplies "the real completion". Force it. The process makes only whole-number counts, so its shares are rational (step 58), and from the minimal start they never settle, so no limit is given.
  - *Order is native.* Counts are ordered, and so are the forced points 0, ½, 1 (step 41). The rational shares go into any ordered field in exactly one way that keeps sums, products and order (`RealForced.shares_embed_uniquely`).
  - *Ordered and complete means real.* Any field that keeps that order and in which every bounded set of shares has a least upper bound is the real numbers, by an isomorphism that keeps sums, products and order, and there is only one such isomorphism (`RealForced.ordered_completion_is_real`, `ordered_completion_unique`; Mathlib's uniqueness of complete ordered fields).
  - *Without order there are other completions* (the p-adic numbers). They cannot keep the order of shares, so the chain excludes them.

  So step 9 shrinks to one bit: whether limits are taken at all. Which numbers the limits are is forced. [Lean: `checks/RealForced.lean`, Mathlib, written and checked here]
- **72. One act, one fact.** By step 70 the held facts are all that can be known, so an act shows only as a change in them. Like steps 66 to 70, this is about starts with several witnesses, or grown worlds.
  - *One act changes exactly one independent fact, or none.* The changed fact f becomes a + f, which is a fact again, and all that is silent to the act stays. [all sizes, no axioms: `two_changed_facts_share_one`, `replaced_by_a_fact`, `OneActOneFact.lean`]
  - *Distance is disagreement.* If f is held in one full set and g in another, and they are other, then f + g acts, turns f into g, and leaves all that the two share. So the least number of acts between two full sets is the number of facts in which they differ. [all sizes: that many are enough, no axioms, `an_act_settles_one_difference`; fewer never are, `least_number_of_acts`, `NeverKnownAway.lean`; finite: `ChangeScan.py`]
  - *Closed is forced, open is free.* Let go of one fact and keep the rest. When nothing was left over (an even number of witnesses), one act changes it and one new fact fills the gap. When one witness was left (odd), there are four of each. The fillers are all other to each other. [`fillers_are_other`; all sizes, `NeverKnownAway.lean`: something always fits, `gap_always_has_a_new_fact`; exactly one in the closed case, `closed_gap_has_one_new_fact`; exactly four in the open case, `open_gap_has_four`, `open_gap_has_no_fifth`; also `closed_gap`, `open_gap`; finite, all cases for two and three witnesses, samples for four and five: `ChangeScan.py`; `.obl`: `checks/obl/16a` forced, `16b` free]
  - *The clock.* Repeating the act takes the fact f → a·f → −f → −a·f → f, the quarter turn of step 26c. [`four_step_clock`] In the closed case it is the only change there is while the other facts are kept.
  - What makes a fact be let go stays supplied, and so does whether the act fires once or three times (g or −g). Step 74 reduces the first to the question asked and the second to the sign that the order of question and old fact leaves. Report: `related/One-act-one-fact.md`.

- **73. The run forgets its direction.** (The direction meant is the signed direction within a pair, not the direction of time: the run still grows by inclusion, round by round, `Growth.grows_by_inclusion`; noted after `related/ELLIS.md` §2.2.) Steps 58 and 69 leave a question: if the unsigned counts never settle, does anything? Force it, on one pair with signed words, in the run of `Motion.lean` (every positive ordered pair, the target keeping the trace, as F19 defines).
  - *The signed total is kept.* The signed total of every meaning never changes (`Net.net_never_changes`; `Motion.total_kept`, which the second audit confirmed).
  - *The run grows.* From a start whose first two items are other, every item that means something is other to one of those two, so it receives at least one trace each round. The number of items after n rounds is at least 2n + 2 (`Drift73.run_grows`, `run_length_linear`).
  - *So every signed share goes to zero.* The signed total of a meaning divided by the number of items is at most the start's total over 2n + 2.

  The run therefore tends to the uniform mixture of step 46, from every start, while its unsigned counts keep flipping (step 58). What a part does in each round (the quarter turn of the audited motion result) shrinks against the whole. A direction can only be kept by a record outside the run, which is step 46's supplied record. [Lean: `checks/Drift73.lean`, core, written and checked here]
- **74. A change is a question, and its answer is an order.** For a full set of held facts, as in steps 70 and 72. A question is a readable word g.
  - *The question decides what goes.* If the answer to g is held, nothing changes. If not, exactly one independent fact f goes, and g alone says which. Then f + g is the act of step 72, and it turns f into g. So for held facts the criterion is one thing: which question is asked. [all sizes, no axioms: `question_says_which_fact_goes`, `fact_and_question_make_an_act`, `QuestionAndAnswer.lean`; `.obl`: `checks/obl/17a_question_decides.obl`]
  - *The answer is an order.* On signed words the act g·f turns the fact f into g, and f·g turns it into −g. The two differ by the sign that order leaves (step 26a), here the order of the question and the old fact. That this is the same kind of record as step 26f, which is about actors, is a reading. [all sizes, no axioms: `two_orders_two_answers`; sampled, two to five witnesses: `AskScan.py`]
  - *Chance is no priority.* With decision 3 between the question and the old fact, the two orders weigh the same, and the reading is 0, the fair coin of step 64. [`no_priority_is_a_fair_coin`]
  - *Learning is free until full, then one for one.* Asking the old question again leaves both answers open. So an act can be undone, and an answer only if its order was kept. [all sizes, no axioms: `asking_back_forgets`; `AskScan.py`]
  - *The left-over witness can change the question and no fact.* Its acts leave every held fact alone, and they carry g to a question that lets the same fact go. They reach all four of them. [all sizes, no axioms: `leftover_changes_only_the_question`, `same_kind_is_one_act_apart` (`AnyQuestion.lean`); `.obl`: `checks/obl/17b_leftover_moves_questions.obl`; the four: `AskScan.py`]
  - Which question is asked stays supplied, and step 76 shows that held facts cannot supply it. The register's D1 has "one kind of expression: a query", which "yields exactly one bit"; the match is my reading. Report: `related/Question-and-answer.md`.

- **76. What is known cannot pick the next question, and with the asker counted in there is no chance.** For held facts, as in step 74.
  - *Every kind of question looks alike.* Sort questions by which held facts are other to them: 2^s − 1 kinds for s independent facts. There are relabellings that keep every comparison and charge, bring the held facts back as a set, and carry any kind to any other. So a rule that uses only what is known cannot choose. [all sizes: `relabelling_keeps_everything`, `relabelling_moves_the_facts`, `WhoAsks.lean`; `relabelling_toggles_the_kind`, `any_kind_to_any_other`, `AnyQuestion.lean`; that every independent fact has a word that picks it out: `double_silence`, `NeverKnownAway.lean`; the same by firings, with the answers kept: finite, 2, 3 and 4 witnesses, `AskerScan.py`]
  - *No priority, no memory.* If all kinds are equally likely, a given fact survives one question with chance (2^(s−1) − 1)/(2^s − 1), always below one half. [`a_fact_survives_less_than_half`]
  - *Count the asker in.* Let the asker be witnesses with facts of their own: the world holds f, the asker holds β and has a word α other to β. The act f + g + α asks g. After it, g agrees with α and f agrees with β are held, g alone is not, and three more firings bring everything back. So the question is one act with no chance and no loss. [all sizes, no axioms: `asking_is_one_act`; 360 random cases: `AskerScan.py`; `.obl`: `checks/obl/18_asker_counted_in.obl`]
  - Which question is asked stays supplied. That a last asker would be step 70's left-over witness is a reading. Report: `related/Who-asks.md`.

- **78. The odds between the forced points need only counts.** This corrects step 41 and the last point of step 64; step 67 was corrected with it. A pooled record is a sum of records with whole-number counts (step 9).
  - *Born's rule from counts.* Suppose that the shares in a menu add up to the whole, that a share belongs to the record alone, and that pooled records can be answers. Then the share of a pooled record is the reading of each of its words, times its count, added up. No real number, no second pair and no cited theorem is used. [any number of pairs, for any set of answers that is closed under pooling and has complements: `shares_add`, `born`, `BornFromPools.lean`]
  - *Example.* With the fact r held, every word other to r reads 0 (step 64). So the answer 5 + 3r + 4w gets 8 of 10. [`three_four_five`]
  - *One pair, both ways.* If shares are never negative, the readings of the three words satisfy x² + y² + z² ≤ (whole)², and every such point gives a rule that meets the premises. The answers here are step 27's cone. [`one_pair_forward`, `one_pair_back`]
  - *Step 67's tables.* A pooled answer refuses each of them: 2 − X − Y − Z gets −1 of 4, and one pooled record of two pairs gets −28 of 176. [whole numbers; that the two-pair record is an answer is sampled: `BornScan.py`]
  - *Each premise is needed.* Offer only the word answers and their pools, and step 67's one-cell table passes. Let a share depend on more than the record, and "the answer listed first gets everything" passes. Drop the sum, and "every answer gets 1" passes. [`BornScan.py`]
  - For one pair, a second copy of the witness can take the place of the premise on pooled answers (step 80).
  - What stays supplied is those three premises. The result is known (Busch 2003, quant-ph/9909073; Caves, Fuchs, Manne and Renes 2004, quant-ph/0306179); the whole-number version and its place in the chain are ours. That the three premises are what an answer means is a reading. Report: `related/Rigour-second-round.md`.

- **80. Two copies force the ball.** Step 78 supplies that pooled records can be answers. Repeat after composition: start one witness twice, separately, so that shares multiply, and ask only word questions.
  - *The collision.* "Other on X, on Y and on Z" is an answer of two witnesses; "the same on all three" is not (step 66; the sign of step 26c). For two copies with readings x, y, z out of a whole D, its share is D² − x² − y² − z², out of 4D². Step 67's table 1, 1, 1 gets −2 of 4, so it is refused.
  - *Exactly the ball.* Two copies pass every word question if and only if x² + y² + z² ≤ D². No pooled answer, no real number and no cited theorem is used. [every whole number: `two_copies_force_the_ball`, `ball_passes_every_translation`, `TwoCopies.lean`; all 2,555 tables with D up to 5: `TwoCopyScan.py`; `.obl`: `checks/obl/19a`, `19b`]
  - *Pooled answers come back.* Hold a helper with a table in the ball and ask the same question of the helper and a witness. That is a pooled answer about the witness, with step 78's share. [`helper_asks_the_pooled_answer`]
  - *The light-cone form is a share.* It is the share of "other on every question" for two copies of one record. For step 9's counts it is AD − B², out of (A + D)². [`the_interval_is_a_share`] For any number of pairs it is the squares of the readable words less the squares of the words that act. [signs, all sizes: `doubled_signs_cancel`; 1, 2 and 3 pairs: `TwoCopyScan.py`]
  - *Each premise is needed.* Without the second copy, or without the sign, the table 1, 1, 1 passes. Two linked witnesses that each read 2, 2, 2 out of 3 also pass. [`alone_it_passes`, `without_the_sign_it_passes`, `linked_copies_pass`]
  - *It stops at one pair.* Two copies refuse step 67's two-cell table (−4 of 64), but not every table on two pairs that is not quantum. Enough separate helpers with tables in the ball refuse every one: each lets a question be turned by part of a word, and part turns by all words reach every record. [by hand, with a textbook fact; sampled: `TwoCopyScan.py`]
  - So for one pair, what is supplied is about the start: a witness can be started twice, separately. That Obelisk allows this is a reading. Report: `related/Two-copies.md`.

**How this fits steps 46–48.** Those steps show that no rule respecting the comparison can choose one enabled actor. The rule above chooses none: it fires every positive pair. So it is consistent with them. It is in fact the uniform law that step 46 says is the only invariant one. My reading: one question stays open. Turns by actors that are other to each other do not commute (step 24), so firing "every positive pair" still needs an order, or a reading in which they act together. I did not find where the other sessions settle this. The Pusey session's reading, Dec 26 (`related/Pusey-third.md`): if a round adds one new item per pair present at its start (decision 2, a trace is a new item), the order inside a round does not matter; if a turn rewrites its target, it does. Its step 26d adds that "a acts on x" and "x acts on a" give opposite signs, which cancel when every positive pair fires. Step 26f then shows that this open question and the order sign are one item: the net move left by a set of independent actors, each fired once, is the same information as who fired first in each other pair. [finite, every set of four on two cells: `OrderScan.py`]

---

## How the chain is rooted in `.obl`

The core steps are written as `.obl` judgments, using only the 32 dictionary words, and decided by `obelisk-lang`. That is **13,932 judgments in 13 files, all satisfied** (`chain-obl/README.md`).
- **In the language:** steps 1, 3, 4 (form), 6, 7, 8, 10, 21, 24, 26, 28, 30, 31, 32, 33, 35, 37, 38 (loops), 39, 43, 44, 46 and 47.
- **Partly in it:** steps 19, 29 and 36.
- **Outside it:** geometry, entropy, probability, physics matrices, the all-size quantifiers, group classification, and the seven-port receiver. These are mathematics on the record, checked in Lean, not stated by `.obl`.
- **Findings:** in `.obl` the constant is primitive, and the program text supplies what fires.
- **Caveat:** steps that use `compare` and `turn` run through a stand-in `obelisk-core`, which passes the language's 40 shipped-example judgments.

## Proved about the language's own Lean definitions

`ForceDictionary.lean`, the language's kernel dictionary, compiles in full. One change was needed: the import of `UnifiedDots`, plus the name `Covers` copied verbatim. On its own definitions I proved, for every size:
- `pairD` is symmetric and silent on the diagonal;
- the turn is an involution;
- the crossing law holds;
- the turn by the target moves every enabled actor;
- `produce` is symmetric;
- the word product is associative;
- two words' signs in opposite orders differ exactly when they are other.

The dictionary's own `evalCovers_sound_complete` and `deriveFormula_sound_complete` give steps 10 and 30. [all sizes: `OblBridge.lean`, rebuilt from the collection file by `build_obl_bridge.sh`]

## The chain inside the existing Obelisk core

The existing core (`2-core-and-proofs/20261222-repo-obelisk-v6/core`, Lean 4.36.0, Lean core only) **builds in full: 1,914 jobs, 0 errors, 7,464 guarded declarations with pinned statements and axioms, no `sorry`, no axioms of its own.** In `ExistingBridge.lean` the chain's fusion, dualities, crossing and derived rule are proved equal to the core's `fuse`, `d1`, `d2`, `Bq` and `sq4`.

The core already proves these chain steps:
- step 10: `recovery_iff_constant_on_fibres`;
- steps 3, 44 and 5: `B_braid` and `B_order`;
- step 38: `holonomy_gauge_invariant`;
- steps 9 and 15: `chart_forced`;
- steps 7 and 8: `dictionary_forced`;
- step 41: `one_bit_harmonic`.

It also settles three points, from two linear swaps (`DistinctionFrame`):
- the signed lift is forced to anticommute (`arbitrary_lifts_anticommute`);
- C4, the cone is derived (`constitutive_four_det`, `constitutive_primitives_emerge`);
- with no preferred axis, the central sign of one cell is forced to the quaternion case (`noPreferred_forces_q8`). **This corrects step 28.** It is a one-cell result; step 28 gives the condition for two cells and more.

Its `no_equivariant_merge`, no symmetric merge commutes with both dualities, has the shape of the firing-gap obstruction (steps 46–48). [`checks/build_v6core.sh`, `checks/ExistingBridge.lean`]

The existing Analysis layer (v6 root, Mathlib v4.36.0, 259 files) also builds in full, including a 21 MB kernel certificate. Of the 331 study proof files the chain cites, 94 compile against the existing corpus (95 with one added import), including the half law, the cone from two replies, the First Mark Theorem and the 29-class `gamma-necessity` proofs. The rest need v7 core modules that are not in the collection (`checks/study_sweep/`). It already proves the chain's geometry and entropy steps over the reals:
- step 16, word for word: `FormEntropy.fisher_binary`;
- step 13: `det_state`, so δ = 4·det ρ;
- step 15: `boundary_iff_equal`;
- step 17: `FormTemperature.one_quantity` and `beta_is_distance`;
- step 12: `FaithfulOneBit.one_bit_faithful`.

[`checks/build_v6root.sh`, `checks/AnalysisBridge.lean`]

## What is supplied, and only this

**In the bare frame only the first and third items are read: the start and decision 1 (step 63).** The others enter only with a formulation.


- the start: the first other pair. The process cannot add a pair (step 56). In the bare register the witness of a step is a record, not a query, so exactly one pair is forced (step 60). A second pair needs a formulation that discloses a trace (A1; steps 59–60);
- the constant, where the comparison graph's parity fails (step 2). After the first step it is always so (step 57);
- whether anything fires: one global bit (step 45). Billy's decision 1 sets it: a step has happened (steps 51–54);
- a record of which actor fired first (step 26f). It is one item, and it was listed as two: the order sign, and one orientation bit per crossing (step 47). On one pair it is one bit. As the sign, it is whether order leaves a trace: one global bit, or one per connected piece if only some actors are admitted (step 26a). It is the question whether a turn done twice is the same as nothing (step 26c). B alone does not set it. Spekkens' toy theory, in Pusey's 2011 notation, has the same labels, the same B and the same turns, and no sign (`related/PUSEY.md` §2.2). Obelisk's derivations set the bit from more than B: step 8 by comparing a reply with its own input, and `arbitrary_lifts_anticommute` by taking the distinctions as linear two-dimensional directions. With the bit on, no fixed answer table exists for two cells (the Mermin–Peres square, `checks/SignSquare.lean`);
- a record that breaks the symmetry, without which there is only a uniform mixture (step 46). A kept item is such a record, and it also gives the complex scalar (step 62). In a start with several witnesses, held facts are such a record: a witness tied to two others has a kept item, and a couple that holds one fact is a disclosure (step 68);
- the criterion that selects among allowed actions (step 11), which includes whether the earlier or the later actor is used (step 47). With Billy's decisions 3 and 4 (no priority; present state only) and decision 1, every positive comparison fires (steps 51–52, Lean, rechecked here). For held facts it is one thing, which question is asked: the question says which fact is let go and which act fires (steps 72 and 74), and what is known cannot pick it (step 76);
- the weights between the forced points (step 41). In the process they are the start's counts (step 58), and for answers the counts settle them once pooled records can be answers and the same record always has the same share (step 78); for one pair, a witness that can be started twice is enough (step 80);
- the real completion (step 9): only whether limits are taken; if they are and order is kept, the numbers are forced to be the reals (step 71);
- for physics: nothing more, once a formulation says how many traces are disclosed, what is kept and which actor is picked (step 64). This line used to list four items. The trace rule is decision 3 applied to readings. A generator with a time is a picked actor, which is the criterion. The one-cell sign reference follows from acting. The complex scalar is a kept item, and with the real weights of step 9 it gives the light cone (step 27) and continuous phases (step 62).

Everything else is forced.

## Contradictions in the record that the math settles

- **C1 (the constant):** derived when the parity condition holds, supplied otherwise (step 2). In the process, after the first step it is never derivable (step 57). With Billy's decision 1, the constant is primitive, as `.obl` has it.
- **C2 (Force names):** two correct maps, label as status and label as row (step 7).
- **C3 (where it starts):** the four distinctions are the profiles of one other pair (step 1).
- **C4 (cone slope):** derived from pooled counts; only the real completion is supplied (step 9).
- **C5 (crossing):** AND and the passing actor are one object at two levels (step 3).
- **C6 (charge):** XOR of the rails (step 6).
- **C7 (is the turn a law?):** the form is forced, the firing is free (step 4).
- **C12 (direction bit):** needed when no order is kept. Not needed as a separate item once two different turns have fired in a known order, because the move they leave holds it (step 26f). When ports are named, a criterion replaces it (step 47).
- **C14 (language):** terms are convention; the set of nameable functions is forced (steps 29–30).

## How to rerun

One command reruns everything: `tools/setup.sh` once, then `tools/run_all.sh` (see `README.md`). By hand:

- **The bridge to `.obl`'s Lean dictionary:** `checks/build_obl_bridge.sh /path/to/mathlib-v4.15.0`. It rebuilds `OblBridge` from the untouched collection file.

- **Core files** (`Chain`, `Cone`, `Gamma`, `Wiring`, `Cycle`, `Geometry`, `Reduce`, `Dynamics`, `Physics`, `LangId`, `CommGauge`, `GenProbTime`, `Firing`, `Candidates`, `Fpolicy`): run `lean File.lean` with Lean 4.15.0.
- **Mathlib files** (`AllSizes`, `AllSizes2`, `Classify`, `Symplectic`, `GaugeCount`, `Selection`): in a checkout of Mathlib tag `v4.15.0`, run `lake exe cache get`, then `lake env lean File.lean`.
- **`.obl` checks:** see `checks/obl/README.md`. All 80 judgments are satisfied by `obelisk-lang`, built against a stand-in for the missing `obelisk-core` crate. The stand-in is not used by any judgment.

Quotes and sources for every step are in `FRAMEWORK.md`, section "Following the math".
