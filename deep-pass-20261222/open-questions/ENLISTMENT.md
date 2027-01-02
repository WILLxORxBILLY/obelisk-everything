# Does anything force a derived item to act? (Dec 28, corrected after audit N1)

Agent-written, 2026-12-28 (UTC). The version 92 report named this the hinge: with derived items acting, the session's machine reaches its closure and its weights; without it, most of that fails. Billy: "keep going". Check: `../tools/enlistment_check.py` (log beside it). Audit: `../audit-20261228/N1.jsonl` (26 findings, all applied below). Nothing here is adopted. Every result names its conditions.

**In short.**
- **Nothing forces a derived item to act.** With nothing adopted, whether anything acts is Free (section 2).
- **The collection already holds the conditional answer** (the Palomar study, Dec 20, Lean-checked). Suppose a derived item is posed as a participant (the new-item half of reading I, still a reading). Then a decision that reads only the two participants and their generated comparisons, after one positive encounter, must admit every positive pair, the child included. A decision that also reads the original frame can refuse the child, without reading origin. The deep pass had extracted this before (`reports/S-sessions-018.md`, claims 042 to 046).
- **New here: "each pair once" reads history.** The session's round process (S1, S4) asks which pairs were already performed, which the present profiles do not show (P1). No earlier note marked this.
- **New here: what "every positive pair, every round" does.** It needs a stated list of further ingredients (section 5). Given them, every connected start up to 6 items with more than 3 meanings reaches equal weight (126 of 126). 3-meaning starts reach exactly 1/3 (6 of 16) or swing for ever between their shares and the reciprocals.

## 1. The question
Two parts:
- (a) **Permission:** may a derived item act?
- (b) **Admission:** does a given law let it act?

## 2. What the record says
- **Construction is open to derived queries, but acting needs an execution path.** Foundations invariant 4, "Recursive closure": "Constructed queries can participate in further admissible constructions." (`1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/Foundations.md`, l.1485). That is about building further queries. It is not permission to act as an occurrence: invariant 10 asks for "a legitimate execution path" (corrected, audit N1-05).
- **.obl's checker bars generated profiles as line ends and as graph-turn participants:** "generated profiles are not boundary ports" (`fundamental-9d56c052/rust/src/checker.rs`, l.558), and the graph turn "requires original boundary Port participants" (l.750). .obl has no step that promotes a generated profile to a port. The profile operations `turn` and `produce` are total on profiles (`DICTIONARY.md`, words 12 and 14) (corrected, audit N1-06).
- **The implementation edition** (`obl-complete-edition/Implementation.md`, l.99) says: "A generated profile is a denotation. An admitted actor is an occurrence with permission. The Palomar admission study supplies two concrete laws that agree on all original-actor calls and differ on admission of the generated child. A positive pair-locality theorem derives child admission only if the law is the same function of the internal comparison table and a positive pair has already been admitted."
- **The Palomar study itself** is in the collection (`7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/17`, l.14269 to 14821). Its answer (l.14275): "If a decision can inspect only the two participants and every comparison recursively generated from them, one actual positive encounter forces admission of every positive pair, including the child with either parent. If it can also inspect the original frame, two live reversible laws can agree on the entire construction and disagree on the child. Both results passed Lean."
  - Its refusing law is A₂(t, y) = B(t, y)(B(t, A) + B(t, B)). It reads the child's comparisons with the original ports A and B and treats them symmetrically; it does not read origin.
  - Its closing table: the bare static algebra need not "initiate execution or authorize a particular next action".
  - (corrected: version 93 said these files were not in the collection, audit N1-03.)
- **The Permission Theorem** (`3-studies/otherness/A-Theorem-01a267c5/A-Theorem.md`, l.316, one fixed comparison table): "With an anonymous pair-local rule, a positive prerequisite and at least one grant on distinct endpoints, there is only one permitted positive two-point type. These extra conditions force $P=D$ there." The paragraph before (l.314): "If both queries remain permitted by an unchanged, sufficient permission record, execution of the first cannot disable the second."
- **The Dec 23 synthesis** (`drive:CROSSINGS-CONTINUITY-AND-ADMISSION.md`, §5, l.44 and l.48): "A derived profile is not self-admitting"; "A roster supplied by the compiler is not a derivation of enlistment."
- **With nothing adopted, whether anything acts is Free.** One witness is the static model, where nothing occurs (Settlement l.113: "Static comparison admits a model with a supplied menu and no occurrence"); another is any model that executes (D6). (corrected, audit N1-07)

## 3. Forcing over the fibre
- **With nothing adopted:** admission is Free.
- **Given the new item, admission follows from three ingredients.** Suppose a performed act leaves an item that the admission rule is asked about (the new-item half of reading I, a reading). Then a rule that reads only the profiles, not how an item was made (P1), and no anchor beyond the pair (P2), must admit it once one positive pair is admitted (W). This is the Palomar internal admission theorem. (corrected: version 93 said "P2 carried over"; the origin-blind part is P1, audits N1-01, N1-02.)
- **So enlistment adds nothing beyond W, P1, P2 and the new-item half of reading I.** It is not a further ingredient on top of those. The new-item half stays a reading.
- **How a rule can refuse the child:** by reading origin, which fails P1; by reading a third anchor such as the original frame, which fails P2 (the Palomar Law 2); or by typing, as .obl does for ports. (corrected, audit N1-04)
- **NOTE, check (a):** among the 64 rules that read only the comparison bit and the two origins, 4 have the positive prerequisite and a grant. 2 of them admit a pair with a derived end and 2 refuse it, and all 4 agree on every pair of original items. The 1 that reads no origin admits. This holds by definition, so it is a picture of the theorem, not a test (audit N1-20).

## 4. New: "each pair once" reads history
- With P1, a rule sees only the present profiles. It cannot see which pairs were already performed.
- **Check (b):** over every run of up to 3 acts from every labelled start of 2 to 4 items, 160 configurations in 25 of 71 starts have the same multiset of present profiles but different "each pair once" menus.
- **Example:** the path 3–0–1–2, with present profiles 1, 2, 5, 10, 10, 11, 15. After acts (0,1), (0,3), (1,4) the menu still holds the meaning pair (1, 11). After acts (0,1), (0,3), (3,5) it holds (5, 15) instead.
- "Every positive pair" depends only on the present profiles, since comparison depends only on profiles. That is a fact, not a test.
- **Sharpened (Dec 31; corrected after audit N12-12):** in active-existence's positive-pair formulation (both names visible to the permission test, items identified by exact construction [u,v], a view that is constant or reads only the present items), the F22 state is exactly the set of acts already performed. There, "each pair once" can be read off the present state but not off profiles alone. My reading: given identity by construction name (F11 leaves hash-consing as a supplied bit), the conflict is with P1's "profiles only" (`../BACKFILL-20261231.md` §3.2).
- **So the session's round process** (ledger S1, "every positive pair not yet performed", and S4, "each pair of items is performed once") uses history, so it does not satisfy P1; earlier versions listed P1 for the same results (corrected Dec 31, as in MEASURE, audit N12-07). In the Permission Theorem's terms (l.314), disabling a performed pair needs a permission record that changes, which is history. No earlier note marked this tension. (corrected: S4, not S3, audit N1-09; N1-11)

## 5. New: "every positive pair, every round"
- **What it needs.** Under P1 and P2 with W, the per-pair rule admits every positive pair (P = D). A run of it needs all of these further ingredients:
  - a law of enactment and an obligation to act (S0, S12; D6, Settlement);
  - deterministic selection with no seed. The Settlement's theorem (l.111) is about an "anonymous deterministic singleton", and D7 also admits seeded probabilistic selection, which can pick one act with no priority;
  - a step that may be a whole block of acts. An anonymous deterministic step can only be a union of whole symmetry classes of admitted acts. Taking the whole block is a choice: the Settlement's own Commit rule commits only disjoint transfers;
  - global rounds;
  - P1 read pair by pair.
- **The trace.** For `produce`, the block's items do not depend on order, since acts only add items. But F13 still asks for a canonical linearization ("A derivation is a sequence; the same DAG admits several orders. The trace uses textual (program) order."), which anonymous selection does not supply. The implementation audit's line (`Source-Audit.md`, l.90) asks first for "A2 a declared, legal choice", and its block option needs a proof that the canonical traces agree. Neither is supplied here. (corrected, audits N1-12 to N1-15)
- **Given all of these**, the execution is **repeat rounds**: every positive pair of present items, every round, repeats included. Weights also need a counting rule; here it is counts per meaning (S2).
- **Check (c), shares per meaning:**

| Family (start) | Meanings | Spectral ratio | Repeat rounds |
|---|---|---|---|
| one qubit (F2's minimal pair) | 3 | 1 | exactly 1/3 from round 1 |
| triangle | 3 | 1 | exactly 1/3 from round 1 |
| path of 3, star of 4, square | 3 | 1 | a permanent two-round swing |
| path of 4 | 10 | 0.6667 | equal weight; measured late ratio 0.6667 per round |
| complete 4 | 10 | 0.6667 | exactly 0.1 from round 1 |
| path of 5 | 15 | 0.5000 | equal weight; measured 0.5000 |
| path of 6 | 21 | 0.6000 | equal weight; measured 0.6000 |

- **Census**, over every start up to 6 items, up to isomorphism (202 starts), 50 rounds:
  - every connected start with more than 3 meanings reaches equal weight (126 of 126; proved for all 126 on Dec 31, `CONVERGENCE.md` §6; for every such start of any size by the restricted-ratio argument, `../BACKFILL-20261231.md` §8);
  - of the 16 connected 3-meaning starts, 6 reach exactly 1/3, because their counts become equal, and 10 swing;
  - the 60 starts with more than 3 meanings and a split start graph were not examined.
  (corrected, audits N1-17, N1-18)
- **Why.** Near equal weight, one round maps a departure e to (1/m) A e. Here A is the comparison graph on meanings, and m is the number of positive pairs per meaning. `contraction_ratio_check.py` already had this for the session's round process; repeat rounds follow the same map once their quadratic term dominates.
- **The 3-meaning swing.** For 3 meanings, (1/m) A has eigenvalue −1, the boundary. Once the quadratic term dominates, one round maps the shares to their normalized reciprocals. The quadratic term gives meaning i the amount x_j x_k, which is x_1 x_2 x_3 / x_i. The correction to that shrinks every round: on the path of 3 it is 0.12, 0.019, 0.0025, 0.0001 and 0.0000002. So the swing is exact only in the limit. MEASURE (l.244) already had the reciprocal cycle exact for its own map. (corrected: version 93 said "now exact", audit N1-16)

## 6. What this changes
- **The ingredients that the session's machine and its weights use**, with none forced and none adopted:
  - the act form `produce` (S15);
  - reading W;
  - the new-item half of reading I;
  - P1 and P2;
  - a law of enactment and an obligation to act;
  - deterministic seedless selection;
  - a whole-block step in global rounds;
  - a finite start (S5);
  - for weights, counts per meaning (S2).
  Admission of derived items adds nothing beyond these. (corrected, audit N1-19)
- **The session's round process uses history, against P1** (section 4). The per-pair rule without that history is repeat rounds. Given the ingredients above, it reaches equal weight on every connected start tested with more than 3 meanings. On one qubit it gives exactly 1/3, where the round process swung.
- **Still open:** whether anything forces a law of enactment and an obligation. This is O22.1, and the Settlement's "intrinsic-origin question".

## Limits
- (b) covers starts up to 4 items and runs up to 3 acts.
- (c) and the census cover starts up to 6 items. The contraction argument is the linearization near equal weight, not a proof for every start. (Dec 31: for the 126 census starts and 600 starts with twins, convergence under repeat rounds is now proved, `CONVERGENCE.md` §6; and answered on the night of Dec 31, on stated terms (the processes' ingredients), for every start whose reach is connected, told apart by comparison and has more than 3 meanings: Report 37's written proof, with the limit in Lean for the framework's round process; not rerun here, `../BACKFILL-20261231.md` §8.)
- The Palomar results are the study's own, with Lean proofs, which were not rerun here.
