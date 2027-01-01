# Common indexed proof ledger: literal comparator lane

Agent-written, Jan 1, 2027, on branch `claude/obelisk-algorithm-walkthrough`. This is new work. It does not change any historical transcript or collected file.

## Which assignment this is

The joint handoff is `new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md`, pinned at commit `20f037ea12ac5a8a34aeb5f2e763295319472c98`. Its section "claude/obelisk-algorithm-walkthrough" (lines 130 to 134) names the source checkpoint `094ce32271b3b72f8762fce59539de6e347f9ffe` and gives this assignment:

> Integrate actual Dec21 5:47 centre work and 33 verified judgments with latest OBL Report 19, Blueprint 20 and phase-cover compiler obligations. Verify record distinctions/reuse/canonical refusal and actual chronological constraints; create a common indexed proof ledger and minimal literal comparator or inability result, without revising historic transcripts.

The branch head when the handoff was written was 094ce322. The later commit a0887be1 (the 1:00 AM checks) is included here.

## Sources read, with pins

| Key | What | Pin |
|---|---|---|
| H | The joint handoff | `20f037ea:new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md` |
| CC | Coherent contact cover | `32e210f9:new/joint-acquisition-frontier/COHERENT-CONTACT-COVER-20261231.md` |
| MC | Mixed contact concurrency | `32e210f9:new/joint-acquisition-frontier/MIXED-CONTACT-CONCURRENCY-20261231.md` |
| R19 | OBL Report 19 and its `Seam.obl` | `4c81047f:new/fork-beal/after/joint/REPORT.md`, `.../README.md`, `.../Seam.obl` |
| B20 | Blueprint 20 | `5bcfdd53:new/blueprint-lease/REPORT-20.md`, `.../delivery/README.md` |
| SL | Shared ledger of the three hard problems (source, continuations, bill) | `ff000d23:framework-20261223/SHARED.md` |
| TR | Joint theorem register | `20f037ea:new/joint-acquisition-frontier/UNPUBLISHED-THEOREM-REGISTER-20261231.md` |
| D21 | Dec 21 transcripts (master recovery zip) | `Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Fork-0527-to-0547-reconstruction.md` (5:47 AM), `!02-current/Midnight-foundation-excerpts-sprint30.md` (1:00 AM), `!06-sprint30b/Fork-0118-to-0124-contact-permission.md` (Junction) |

Short commit names in this file stand for the full ones above. The peer `.js` and `.py` replays were read, not run. Every check in this folder is my own code.

## Status words

- **derived**: proved from the stated premises, and checked here (exact finite computation, a native `.obl` replay, or Lean).
- **supplied**: a premise or an input that is taken as given. Examples: a reference, an issuer, a retained record, a scheduler.
- **countermodel**: an explicit model that refutes an implication.
- **open**: not settled.
- **not rechecked**: stated in a source; I did not check it. This gives it neither more nor less weight.

## A. Inputs from Dec 21 (integration items of the assignment)

| ID | Claim | Source | Status | Check here |
|---|---|---|---|---|
| A1 | Maximum entropy at the centre holds exactly when the weighted rim directions cancel. A question about a rim population can be recovered from the centre exactly when it lies in the row span of the retained record. A full-rank bank of n rim expressions hides an (n−3)-dimensional space. | D21 5:47 AM, sections I and II | derived | `checks/fork_checks.py` (rank 3, row-span test) |
| A2 | Force, covers, perp and derive agree with "zero unresolved conditional entropy on every fair opposite-answer pair". The law is a fair choice between the two tested cases, not a measure over histories. | D21 5:47 AM, section III | derived (for the fixtures here) | J5 below uses exactly this two-point law |
| A3 | Force has four outcomes: infeasible, forced 0, forced 1, free. Free is not maximum entropy. | D21 5:47 AM, section IV | derived | every force judgment in `native/` |
| A4 | The 33 judgments of the nine complete `.obl` programs written in the Dec 21 transcripts all hold. | transcripts, see `checks/transcript_obl.py` | derived | `checks/transcript_obl.log` |
| A5 | Junction: a record that keeps only `seesB` cannot reuse `compose(bc)`, and the one that keeps `seesB` and `seesC` can. This is the canonical refusal of reuse. | D21, `Fork-0118-to-0124-contact-permission.md` line 132 | derived | `checks/transcript_obl.log` (5 of 5 hold, both polarities) |
| A6 | The 1:00 AM fermionic form: $E_{ij}=\gamma_i\gamma_j$, $E^2=-I$, $E_{ij}E_{jk}=E_{ik}$, and conjugation by $(I+E_{ij})/\sqrt2$ exchanges endpoints up to sign. All 36 contact actions hold. The session called the signed extension a hypothesis. | D21 1:00 AM | derived | `checks/fork_checks.py` |
| A7 | The F09 return defect $D=PT^2P-(PTP)^2$. | D21, and CC section 5 | derived | J9 below |

## B. The coherent contact cover (CC)

| ID | Claim | Status | Check here |
|---|---|---|---|
| B1 | For parent-preserving unit lifts $u_e=(g_i+g_j)/\sqrt2$ in the all-anticommuting chart, disjoint lifts anticommute and their conjugations commute. | derived | `cover_replay.py` section E |
| B2 | Shortest equal-length phase collision: 2 calls with a disjoint pair, 3 with at least two edges and no disjoint pair, none with at most one edge. | derived (all 64 four-mark graphs, words up to length 4, plus the trivial kernel) | `cover_replay.py` section B |
| B3 | The kernel of literal → signed action is exactly $\{\pm1\}$ with at least two edges, and trivial otherwise. \|L\| = 2\|G\|, with \|G\| = ∏ nᵢ! 2^(bᵢ(nᵢ−1)). | derived | all 64 four-mark graphs: 8,581 literal, 4,297 projective; K6 46,080 / 23,040; path and star on six marks 1,440 / 720 |
| B4 | No multiplicative section, even with complex phases. | derived (disjoint pair and all 64 sign charts of the three-edge star) | `cover_replay.py` section E |
| B5 | A supplied two-sector control with common initialization reads the relative sign with no probability law. | derived inside the supplied model; the control is **supplied** | `cover_replay.py` section G |
| B6 | With only ordinary conjugations as probes, the two phases stay indistinguishable. | derived, and sharpened by J2 and J3 | `native/LevelsK4.obl` |

## C. Mixed contact concurrency (MC)

| ID | Claim | Status | Check here |
|---|---|---|---|
| C1 | For any local signs, the kernel is $\{\pm1\}$ exactly when there are two disjoint edges or two incident edges with the same coefficient at the shared mark. | derived | all 15,625 charts: 4,132,273 literal, 2,066,545 projective, kernel in 15,472, trivial in 153, same histogram |
| C2 | k independent contacts: $2^{k+1}$ literal elements (k ≥ 2), normal form law $(x,z)(y,w)=(x+y,\,z+w+\sum_{i>j}x_iy_j)$, commutator form $J+I$ of rank k or k−1. | derived | `cover_replay.py` section F; Lean row 102 |
| C3 | Minimal module dimension $2^{\lfloor k/2\rfloor}$, with the displayed X/Y/Z realization. | derived for the realization and the trace test (k ≤ 7); the lower-bound argument is read, not formalized | `cover_replay.py` section F |

## D. The handoff discriminator (H)

| ID | Claim | Status | Check here |
|---|---|---|---|
| D1 | $UV=\lambda VU$ exactly when the cross matrix M is constant: +1 for all zero, −1 for all one. This holds for all 16 endpoint signs, and the 14 mixed patterns do not commute. | derived | Lean row 99; `cover_replay.py` section A |
| D2 | "Full conjugation effects commute iff M is constant" needs the nondegenerate ambient. In the four-generator algebra alone, 6 of the 16 patterns give a degenerate form. For 2 mixed patterns the commutator is then central but not a scalar. | derived (this sharpens H's own caveat) | `cover_replay.py` section A |

## E. OBL Report 19 (R19)

| ID | Claim | Status | Check here |
|---|---|---|---|
| E1 | Theorem 19.1: a reusable record must refine the response-history partition P. The minimum extra width is ⌈log₂ max #P-cells per old name⌉. | derived on the cover (J6) | `native_comparator.py` section 5 |
| E2 | Theorem 19.3: the quotients of one cycle that update under the next step are the residues modulo divisors. A nonconstant balanced one exists iff the signed sums vanish modulo some prime divisor. | derived for cycle lengths 1 to 9 and every sign vector | `peer_checks.py` |
| E3 | Section 11: drop the silent slots, reverse the effective actors, and the start returns. The slot positions do not return. | derived in general | Lean row 103 |
| E4 | Section 11.1 table for the 720 shortest words: slot placements C(5,k), extra bits 0 3 4 4 3 0, issued words remaining 720 240 60 20 5 1, return turns 0 1 2 1 2 1. | derived from the stated K6-star structure and a silent-actor model | `peer_checks.py` |
| E5 | Section 5: pairwise sufficiency fails in general (parity of three bits). | derived | `peer_checks.py` |
| E6 | On the 512-phase tape: residue sums −20 and +20; reversal changes 384 / 430 / 480 traces; twelve maximal menus; record 9's one-bit supplement; the prices 2 + 2k. | not rechecked (needs the pinned tape and packet) | open for this lane |

## F. Blueprint 20 (B20)

| ID | Claim | Status | Check here |
|---|---|---|---|
| F1 | A lease needs exactly KM+1 predictive states. | derived (M ≤ 4, K ≤ 4) | `peer_checks.py` |
| F2 | The sticky monitor has $2^r+1$ residual states. | derived (r ≤ 5) | `peer_checks.py` |
| F3 | $F_A=I+UAU^t$ is orthogonal, and the triangular schedule reads $A_{ij}$. | derived (all 72 matrices at ranks six and eight) | `peer_checks.py` |
| F4 | A moved monitor or an equal-valued copy cannot be detected from the numbers. Attachment is a supplied condition. | derived in its own model; here J8 gives the same failure for a substituted contact | `native/Worlds.obl` |
| F5 | The bank costs (144 / 176 turns, the matched-request table). | not rechecked | open for this lane |

## G. New results of this lane (J)

| ID | Result | Status | Evidence |
|---|---|---|---|
| J1 | **Native comparison sees only the parity of the cross matrix.** For every comparison structure, $\beta(x+y,z+w)$ is the XOR of the four parent comparisons. So native silence (0) covers the commuting pattern, the anticommuting pattern and 6 mixed ones. Odd parity forces a mixed pattern. | derived | Lean row 100; `native/Discriminator.obl`, 14 of 14 judgments |
| J2 | **The four parent comparisons are necessary and sufficient to certify the class.** No three of them are enough. "UV is a scalar multiple of VU" costs exactly 2 `change` operations on them. This answers H's demand that a fixture "prove the native fixture has the stated relation". It needs parent receipts, not only contact actors. | derived | `native/Discriminator.obl` |
| J3 | **The native state is the grade permutation only.** In the all-anticommuting chart, the F18 turn by a parent pair is a transposition. Disjoint pairs are natively silent although their lifts anticommute. On $K_4$ the native endpoint has 24 classes; the signed actions number 192 and the literal elements 384. | derived | Lean row 101; `native/LevelsK4.obl` |
| J4 | **The literal sign is a function of the issue record, not of the state.** For two disjoint contacts the phase is $\sum_{s<t}(1\oplus c_s)c_t$. A native `other`/`change` register computes it on every word. Its exact price is ⌊L/2⌋ products (checked for L = 2 to 5, both bounds). The endpoint never determines it, but it does determine whether reversal flips it ($n_an_b$ odd). | derived | Lean row 102; `native/Comparator2.obl` to `Comparator5.obl`, 75 of 75 judgments |
| J5 | **In 5:47 AM terms.** On the pair (ab, ba), the endpoint leaves one bit unresolved under A2's fair two-point law. The issue record leaves none. Capacity is one bit. One bit of entropy appears only under that stated two-point law; no measure over histories is derived or used. | derived | `native/Comparator2.obl` (force free on the shared endpoint) |
| J6 | **Compiler obligation of the phase cover (theorem 19.1 on the cover).** Take the native endpoint as the old name. The minimum extra width is 0 for native-only continuations, $\sum b_i(n_i-1)$ with ordinary signed readout, and $1+\sum b_i(n_i-1)$ with an anchored phase reply (at least two edges). Values: two disjoint edges 0/0/1; path, star and C₄ 0/0/1; triangle 0/2/3; $K_4$ 0/3/4. | derived | `native_comparator.py` section 5 |
| J7 | **An anchored reply without signed readout depends on the reference.** With 64 random references per graph it separates every literal element. A reference invariant under a grade-trivial involution leaves only 192 of the 384 on $K_4$. | derived and countermodel | `native_comparator.py` section 5 |
| J8 | **Source identity must be in the record.** A substituted contact a* with the same F18 profile as a (opposite parent sign) is invisible to the endpoint and to a profile record. It is visible to a source record. The words a·b and a*·b have opposite signed actions. The no-action world has the same endpoint as five two-contact words, and the same literal element as aa, a*a* and bb. Only the bill shows that acts occurred. | derived | `native/Worlds.obl`, 10 of 10 judgments |
| J9 | Two-sector routing and the F09 defect: the same word leaves sector 0, and $V=-U$ leaves sector 1. $D=P$. | derived inside the supplied two-sector model | `cover_replay.py` section G |

## H. The lane's answer on primitive closure

**Inability (derived).** Under the admitted native operations (`turn`, `compare`, `other`, `change`, `force`, `covers`, `derive`, `build`), the state after a word of contacts carries the grade permutation and nothing more (J3). The literal relative sign is not a function of that state (J4: `refute covers(endpoint, lit)` on every fixture). Native continuations act on states. So no continuation from the state can realize the anchored comparator. Report 19's test then gives zero obligation: a compiler that serves only native continuations may forget the sign (J6). This proves, for this semantics, MC's own sentence: "If the native grammar only realizes ordinary disjoint channel composition, the double cover is not physically observable in that model."

**Minimal literal comparator (derived, conditional).** Suppose a record of issued contacts is retained, with the source identity of each contact (J8). Then the sign is native-computable: the `other`/`change` register of J4 costs ⌊L/2⌋ products for two contacts. An online register of $1+\sum b_i(n_i-1)$ bits beyond the native state is necessary and enough (J6). This is arithmetic on a record. It replays what was issued. It does not observe a present sign, and it does not authenticate an occurrence. B20 says the same of its bank: "Even a correct numerical continuation cannot create the event it would be asked to attest."

**Countermodel to closure.** Take two histories with the same native state and opposite literal sign (ab and ba, or a·b and a*·b). They give identical values to every native judgment that reads the state. A supplied anchored two-sector reference (B5) separates them. So the existing primitives do not force a jointly observable relative sign. The smallest additional premises found in this lane are:
1. parent receipts, meaning the four parent comparisons (J2);
2. a retained, source-identified issue record (J4, J8), or else a supplied anchored reference with two-sector control (B5);
3. for the reference, the reference set matters (J7).

Nothing here stipulates a physical reference, an occurrence scheduler, a probability law or a Hilbert geometry. Where a reference or a record appears, it is marked **supplied**.

**Open for this lane.**
- E6 and F5: the 512-phase tape, the packet and the native binary are needed.
- The native battery items "actual rank-eight 7→39→103→71→7", "rank-six/eight PairFold" and "512-phase geometry" are not replayed here. It is also not tested whether those fixtures embed the independent parent chart (J2 gives the test: compute the four parent comparisons).

## I. Entry for the shared ledger (SL: source, continuations, bill)

| Line of work | Source | Continuations | Bill | Hypotheses used |
|---|---|---|---|---|
| Literal comparator lane (this folder) | An even number of marks with pairwise comparisons (all 1 in the all-anticommuting chart), and contacts as parent pairs | Native: F18 turns issued by a supplied issuer. Optional: a supplied anchored two-sector reference | Products (`change`) for the phase register; retained width in bits (J6); turns | Unit lifts and their signs (CC and MC hypotheses); issuer; record retention; source identity |

## J. Quotes used (each is checked by `ledger_check.py` against the pinned object)

| Q | Exact text | Source |
|---|---|---|
| Q1 | Thus UV=λ VU for a scalar λ iff M is constant, with λ=+1 for all zero, -1 for all one. | `20f037ea12ac5a8a34aeb5f2e763295319472c98:new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md` |
| Q2 | An implementation must prove the native fixture has the stated relation, not merely declare independent labels. | `20f037ea12ac5a8a34aeb5f2e763295319472c98:new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md` |
| Q3 | If ordinary conjugations are the only admitted probes, the two phases remain exactly indistinguishable. | `32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c:new/joint-acquisition-frontier/COHERENT-CONTACT-COVER-20261231.md` |
| Q4 | The availability of these unit lifts and actual legal controls remains a hypothesis. | `32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c:new/joint-acquisition-frontier/COHERENT-CONTACT-COVER-20261231.md` |
| Q5 | If the native grammar only realizes ordinary disjoint channel composition, the double cover is not physically observable in that model. | `32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c:new/joint-acquisition-frontier/MIXED-CONTACT-CONCURRENCY-20261231.md` |
| Q6 | A record sufficient today is reusable precisely when it refines immediate demands and the equal-record relation is closed under every required reply and next state. | `4c81047f170bcc0ee74dfa3381156a393cdfd3c2:new/fork-beal/after/joint/REPORT.md` |
| Q7 | Its endpoint and integer bill never change. | `4c81047f170bcc0ee74dfa3381156a393cdfd3c2:new/fork-beal/after/joint/REPORT.md` |
| Q8 | Even a correct numerical continuation cannot create the event it would be asked to attest. | `5bcfdd53d1f7b4521da4d7f73e17d8ff9bcbcbcc:new/blueprint-lease/REPORT-20.md` |
| Q9 | This is a literal orthogonality theorem. | `zip:06-sprint30b/Fork-0527-to-0547-reconstruction.md` |
| Q10 | The probability law in that expression is a fair choice between the two cases being tested. | `zip:06-sprint30b/Fork-0527-to-0547-reconstruction.md` |
| Q11 | The signed extension and its exchange law remain explicit mathematical hypotheses. | `zip:02-current/Midnight-foundation-excerpts-sprint30.md` |
| Q12 | When I retain both `seesB` and `seesC`, the distinction survives and `reuse` succeeds. | `zip:06-sprint30b/Fork-0118-to-0124-contact-permission.md` |
| Q13 | Integrate actual Dec21 5:47 centre work and 33 verified judgments with latest OBL Report 19, Blueprint 20 and phase-cover compiler obligations. | `20f037ea12ac5a8a34aeb5f2e763295319472c98:new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md` |
| Q14 | Verify record distinctions/reuse/canonical refusal and actual chronological constraints; create a common indexed proof ledger and minimal literal comparator or inability result, without revising historic transcripts. | `20f037ea12ac5a8a34aeb5f2e763295319472c98:new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md` |

`zip:` stands for `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!`.
