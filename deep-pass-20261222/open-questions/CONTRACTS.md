# Contracts as obligations: what each one forces (Dec 29; corrected Dec 30 after audit N4)

Agent-written, 2026-12-29 and 30 (UTC). Billy: "keep going". Checks: `../tools/contract_check.py` and `../tools/closure_orbit_check.py` (logs beside them). Audit: `../audit-20261228/N4.jsonl` (20 findings: 3 high, 8 medium, 9 low; all applied here).

**Why this.** With nothing adopted, what happens is Free (D6; the Settlement; `NO-ADOPTED-LAW.md`). The Dec 22 and Dec 23 syntheses name an open target: "the central uncompleted integration is a proof of a compositional primitive contract that itself forces the relevant observation family, selection/persistence criteria, weighting and compatible joint realization" (`drive:THE-OPERATIONAL-SPINE.md` l.100). They add: "Under specified contracts the prior and overnight mathematics already produces exact resource laws" (`drive:HOW-THE-BREAKTHROUGHS-BECAME-POSSIBLE.md` l.131). This file works under declared contracts, so it does not reach that target. It computes what four declared contracts force.

## Already in the collection
- **Obligations on acts.**
  - The Blueprint: "Create a standing obligation only through an authorized event" (implementation edition, l.348). Also: "An accepted obligation plus a unique viable first act forces that choice" (l.362).
  - A bounded duty ends by a decreasing rank (l.360, l.382): "Queue fairness and remote completion require a separate implementation argument" (l.382).
  - The A1/A2 derivation, "## A2. Selection relative to an obligation" (`obl-a1-a2-derivation/Findings.md` l.19): "An outstanding query can impose a response obligation under an authorization" (l.31).
  - The conversation record: "Mandatory selection among exactly one sufficient interaction | Derived given the obligation" (`conversation/main.md` l.1022).
- **A pending set of owed acts.** `3-studies/exchange-and-witnesses/admissible-operations/Interference.md`: "put every fresh directed handoff in a pending set. A fired contact is consumed" (l.7). Also: "Terminal means no pending handoffs" (l.9), and "## Fire whole rounds" (l.13).
- **Named contracts with different bounds:** Replay, Terminal and Profile ("Upper bounds are different because the promised output is different"; `drive:PROOF-BANK-AND-MEMORY-LAW.md` l.44).
- **K3 below is the deep pass's own ONCE law** (`OBL-TIEBREAK.md` l.45, l.53, l.59). Its results there carry over.
- **Equal production on connected closures** (section 4):
  - the deep pass's version 82 (`whole_fibre_check.py`; proved for simple families by the Killing form, `FROM-OTHERNESS-TO-LIE-ALGEBRAS.md` item 10);
  - the observatory's classification of connected closed populations ("The finite connected classification in O038 imports Seven's transvection basis theorem", `3-studies/observatory-NOT-AUTHORITATIVE/Five-01a289a3/Foundations/chapters/O.md` l.90);
  - MEASURE's one orbit for the full space.
- **Not found elsewhere:**
  - the contract K4 (each pair of meanings once) and its exact witness counts;
  - the two-turn proof in section 4, which covers every connected start directly.

## 1. The setting
- **A contract** says which acts the present record owes. An execution satisfies it if it performs only owed acts, one at a time, and no act stays owed for ever without being performed (the fairness clause).
- **Ingredients, each named:**
  - the act is `produce` on two items, adding u + v;
  - reading I: a performed act leaves a new item that may act later (the new-item half and enlistment);
  - the record keeps every item, its derivation, and which pairs were witnessed.

  These are chosen with the contracts. A contract does not fix them.
- **The four contracts:**
  - **K1.** Reading W written as an obligation: positive pairs of start items are owed until one is witnessed. F2 itself owes nothing: its table calls its rows "the assumptions of the comparison model" (F2 l.10).
  - **K2.** Each distinction between start items, once.
  - **K3.** Each distinction between present items, once. This is OBL-TIEBREAK's ONCE law written as a contract.
  - **K4.** Each distinction between present meanings, once. One act on any two items with those meanings witnesses the pair.
    - This is a reading. F8 makes comparison well defined on meanings. But F13 says items with the same meaning differ once acts make items or change what is owed: "This matters whenever operations consume resources, disclose information, produce ports or alter subsequent permissions" (F13 l.12).
    - F2's distinctions are pairs of items: "`D : U × U → {0,1}`" (F2 l.3).

## 2. What each contract forces
Over every comparison table up to 5 items with an edge, up to isomorphism (47 starts). For K1, K2 and K4, every order of owed acts is generated where feasible, otherwise 300 random runs. K4 uses one item pair per meaning pair; free item choice gives the same counts (N4). `force` is taken over the runs.

| Contract | Ends | Number of acts | Meanings reached | Final counts per meaning |
|---|---|---|---|---|
| K1 | Forced: after 1 act | Forced: 1 | Free in 27 starts, Forced in 20 | Free in 34, Forced in 13 |
| K2 | Forced | Forced | Forced | Forced, by definition: its owed acts and their outputs are fixed by the start |
| K3 | never stuck (proved); with the fairness clause, no execution stops | none | every closure meaning, in every fair execution (proved, OBL-TIEBREAK l.59); a first-in-first-out execution reaches it within 45 acts in every start | none final |
| K4 | Forced | Forced | Forced: the whole closure | Forced: start count plus the number of positive meaning pairs of the closure that produce the meaning (47 of 47) |

**Proofs.**
- **K3 is never stuck** (OBL-TIEBREAK l.45). After an act on (i, j), the new item t = i + j compares positively with i, since B(i, t) = B(i, j) = 1. So (i, t) is owed. With the fairness clause, no execution stops.
- **Every fair execution of K3 reaches the closure** (OBL-TIEBREAK l.59), by induction on the closure's construction. Fairness is an input here, not an outcome.
- **K4 ends.** The closure is finite, so it has finitely many meaning pairs, and each is witnessed once.
- **K4's final counts are order-free.** Every positive meaning pair of the closure becomes owed and is witnessed exactly once, in any order, and each witness adds one item with the produced meaning.

## 3. Weights need a counting convention
A contract fixes final counts, not weights. Weights need a counting convention:
- **Counting all items per meaning** (S2, start items included). K4's shares are unequal in 44 of 47 starts, only because the start items are counted. Within a 3-meaning family, more start items push the shares further apart (stars).
- **Counting only the items the acts add (the witnesses).** K4's shares are exactly equal on every meaning of each piece of the closure, in all 47 starts, in every order. Section 4 proves why.

| Start | Meanings | Items at the end | Shares, all items | Shares, witnesses only |
|---|---|---|---|---|
| one qubit (F2's minimal pair) | 3 | 5 | 2/5, 2/5, 1/5 | 1/3 each |
| triangle | 3 | 6 | 1/3 each | 1/3 each |
| path of 3 | 3 | 6 | 1/2, 1/3, 1/6 | 1/3 each |
| star of 4 | 3 | 7 | 4/7, 2/7, 1/7 | 1/3 each |
| path of 4, complete 4 | 10 | 34 | 2/17 on the 4 start meanings, 3/34 on the other 6 | 1/10 each |
| path of 5 | 15 | 65 | 1/13 on the 5 start meanings, 4/65 on the other 10 | 1/15 each |

## 4. Why the witnesses are spread equally: the turns make a connected closure one orbit
- **Theorem.** For a connected start, the turns of the start meanings (F18: T_s(x) = x + B(x, s) s) generate a group G of linear maps that keep comparison and addition. G maps the closure onto itself and carries any meaning of the closure to any other.
- **Proof.**
  - If start items i and j are adjacent, then T_{s_i}(s_j) = s_j + s_i, and T_{s_j}(s_i + s_j) = s_i. So two turns carry s_j to s_i, and a connected start links all its start meanings this way.
  - Each turn maps the closure onto itself (p + q with B(p, q) = 1 is T_q(p)). It keeps comparison and addition (F18: "Laws: `T_a² = I` and `B(T_a x, T_a y) = B(x, y)`"; the turn is linear, F18 l.8).
  - So G maps the start meanings into the closure. Conversely, for h in G and a meaning s, T_{h(s)} = h T_s h⁻¹, since h keeps comparison. So the turn of any orbit element is in G, and a product p + q = T_q(p) of two orbit elements is again in the orbit. So the closure is the G-orbit of the start meanings.
  - With the first step, a connected start gives one orbit. ∎
- **Consequence.**
  - Every element of G keeps the number of positive partners a meaning has in the closure. So every meaning of a connected closure has the same number, call it deg.
  - p + q = m with B(p, q) = 1 holds exactly when q = p + m and B(p, m) = 1. Then q = T_m(p) is in the closure, since T_m is in G. Each such pair is counted once from p and once from q, so each meaning is produced by exactly deg / 2 positive pairs of the closure.
  - Under K4, each meaning therefore gets deg / 2 witnesses: 1 for one qubit, 3 for the path of 4, 4 for the path of 5. Its final count is its start count plus deg / 2.
- **Check** (`closure_orbit_check.py`, every start up to 6 items with an edge, 202 starts):
  - the closure equals the set reached by the turns of the start meanings in 202 of 202;
  - one orbit in 142 of 142 connected starts;
  - the same number of partners in 142 of 142, and producing pairs equal half the partners in 202 of 202;
  - in starts in pieces, the same number holds within each piece (60 of 60) but not always across pieces (57 of 60);
  - closure sizes of connected starts: 3, 10, 15, 21 and 36.
- **Contrast with `CURIE.md`.** The symmetries of the start make the closure one class in only 6 of 202 starts. The turns make it one orbit in all 142 connected starts. The turns are symmetries of the meaning space, not of the start's items, so the start's item counts are what break the balance.
- **For repeat rounds.** If every meaning of a connected closure has c items, each meaning gains c² × deg / 2 items. So equal weight is a fixed point of repeat rounds for every connected start. Version 82 already showed this for simple families. That equal weight attracts is a separate, checked fact (126 of 126 connected starts up to 6 items with more than 3 meanings). At 3 meanings, 10 starts keep a two-round cycle (`ENLISTMENT.md`).

## 5. What this shows
- **A declared obligation forces what the bare frame leaves Free,** as the collection already says (conversation l.1022 and l.1025; Blueprint l.362; HOW-THE-BREAKTHROUGHS l.131).
  - K2 and K4 force that runs end, the number of acts, the meanings and the final counts.
  - K3, with the fairness clause, never stops and reaches every closure meaning.
- **What counts as a distinction decides finiteness.** Item pairs (K3) renew for ever. Meaning pairs (K4) are finite.
- **Under K4 the witnesses are spread exactly equally** over each piece of the closure, in every order, because the turns make each connected closure one orbit. Here equal weight is an exact count, not a limit, given K4, the act form, reading I, and counting witnesses only.
- **The session's processes.**
  - **The round process.** Performed one act at a time in rounds, each round taking every owed act in some order, K3 gives the session's round process (S1, S3, S4), as in OBL-TIEBREAK result 3.
    - The round process reads which pairs were performed, which is history. So it does not satisfy P1 and does not use it.
    - It uses the K3 obligation, a whole-block step and global rounds instead. `ENLISTMENT.md` §4 had noted the tension; STATE and the ledger are corrected to match.
  - **Repeat rounds** is the contract "every positive pair is owed at every time" acted out in symmetric blocks and global rounds. The contract alone does not fix the shares. On the triangle, two fair single-act executions give 0.37, 0.32 and 0.31, and 0.98, 0.01 and 0.01 (N4); repeat rounds gives exactly 1/3.
  - **Under both**, counting items per meaning (S2), every connected start up to 6 items with more than 3 meanings tends to equal weight (126 of 126; N4's exact recomputation of the round process agrees over 11 rounds).
- **Against the syntheses' target.**
  - Each contract here is defined in terms of comparisons and a record that keeps witnesses. Both were chosen when the contracts were stated, and a contract does not fix them.
  - The order of acts is left free.
  - No contract here is forced by the frame.

## Limits
- Contracts: starts up to 5 items. Orbit check: starts up to 6 items. The theorem in section 4 is proved for every connected start.
- Ingredients: the act form, reading I, the record's content, K4's reading of "distinction", the fairness clause, and the counting convention.
- "Contract" here means an obligation on acts. Joint realization and composition are not treated.
