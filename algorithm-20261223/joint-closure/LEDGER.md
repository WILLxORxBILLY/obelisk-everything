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
| O | Origin reports 57 and 58, and the native `next/Actual8.obl` | `2b239121:new/relational-origin/REPORT-57.md`, `.../REPORT-58.md`, `.../next/Actual8.obl` |
| B16 | Blueprint 16 (PairFold, cube chart, declared charge) | `5bcfdd53:new/blueprint-aperture/REPORT-16.md` |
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
| E6 | On the 512-phase tape, rechecked from the pinned inputs (`common/inputs.json` at 4c81047f):
- the five actors take X to (DX, FX);
- residue sums −20 and +20;
- all 17 records balanced, and exactly the twelve maximal menus;
- no family of one to three records (833) determines the bit, and exactly 12 of four do, with 22 union labels;
- the tag kernel {0, 3, 48, 51}; record 9's occupancies 14/25/25 and 126/198/188, multiplicity 2, and its supplement r on all 31 pairs with the stated differences; every other record has a four-input collision;
- reversal changes 384 / 430 / 480 traces with the endpoint and bill fixed;
- erasure accepts 28 phases, all positive, with 228/256 in the failed cell and area 114/121;
- the crossing root w = 4/147 is unique on [0, w]. | derived | `r19_tape.py` |
| E7 | Section 6: the sealed supplement costs exactly two products on the eight wires (no affine function and no one-product form ab + c separates the 31 pairs). Section 9:
- circuit 9 (pinned `paid/circuits.json`) encodes record 9, and labels 1 and 2 swap under D with tag law t′ = (t3, t2, t1+t3, t0);
- both displayed one-bit codes are injective with tag and label and update exactly by their laws, with two products per load and per step;
- the sealed r fails every binary hint at the stated witnesses;
- tag 6's cycle 12, 60, 63, 15 rules out an autonomous one-bit code. | derived | `r19_tape.py` |
| E8 | Section 9's lower bounds, rechecked exactly by a method different from the report's certificate:
- **No code for [L=0].** Fibre by fibre along the tag cycles, there are 0 one-bit codes with a constant hint or with [L=0], and 2²⁹ each with [L=1] and [L=2].
- **Two products per update.** The update flips on the 28 covered points, and nonzero degree-≤2 polynomials on five bits have weight at least 8. So any update with at most two products is a toggle q + z(t, h). The feasible toggles over all 2²⁹ codes form an affine space (by elimination), and none of the 9,984 one-product functions lies in it.
- **One product to load.** No valid code is affine in the 14 loader wires.
- **A cheap load costs more per step.** For all 8,192 first factors of a one-product load, no valid code has a toggle among the 28,304 two-product classes.
- **Conclusion.** The joint price is at least min(1 + 3k, 2 + 2k) = 2 + 2k, and the construction attains it. The one-product scratch loader admits an update under either hint. | derived | `r19_tape.py` |
| E9 | Section 7.3 and the common audit, sections 2 and 3:
- hit masks 15, 18, 33, 11, 8, with trace kernel {0, 51}, and no record is a function of the trace;
- exactly six orthonormal odd coefficient sets (720 words), all with the printed transport and moved parity mask 63;
- parity counts 120/120 and 136/136, failing beside all 17 records, with record 16 at U = 377186465/377213922 and its 83/84 cell;
- reissue masks 15 and 12, and zero moves only at 0 and 51;
- the printed table, and the unique maximum U = 258178687/293395200;
- only parity-type balanced level sets;
- the six-turn repair (even parity on clean starts, differing on 512 of 1,024, count k + (k mod 2), U = 6042931/6799104) and the seven-turn full extension with 719.

Section 10's bill, counted in the pinned `Seam.obl`:
- 1,062,346 bytes, 30,730 turns and 273 changes (139,776 scalar products);
- 18,975 profile XORs, 1,810 read XORs and 69 inside judgments;
- 88 comparisons, and 69 force and 53 coverage judgments;
- its table is the ten-column form with the six residents. | derived | `r19_tape.py` |
| E10 | Six fixed turns are necessary for the clean parity repair. This is checked exhaustively: of the 9,999,360 ordered bases of the displacement space, exactly 720 five-turn words give the clean transport, which also confirms the six sets without Blueprint's equality case. All 720 have parity mask 63 and none is even. | derived | `enum5.c`, `enum5_check.py` |
| E11 | **Seven turns are necessary for the full extension** (the m + 2 case), checked exhaustively on all 1,024 inputs:
- U = im(A − I) has 32 elements and is totally isotropic, and the transport's own parity is not identically zero.
- 720 five-turn words give A, and none has even parity.
- An even six-turn word has linear moved bits whose image is the whole even hyperplane, so all its actors lie in b₆ + U. A meet-in-the-middle search over all b₆ finds 22,320 six-turn words there that give A, all of odd parity.
- The seven-turn word attains the bound.

**The exact count circuit.** The bits of a five-bit count are (p, q + s, qs), with three products. The high bit has degree 4, and k shared products give degree at most k + 1, so three are necessary; the five moved bits are independent. The repaired count's digits (0, p+q+s, (p+q)(p+s)+p) again have a degree-4 high digit. | derived | `enum6.c`, `enum6_check.py`, `r19_tape.py` |

## F. Blueprint 20 (B20)

| ID | Claim | Status | Check here |
|---|---|---|---|
| F1 | A lease needs exactly KM+1 predictive states. | derived (M ≤ 4, K ≤ 4) | `peer_checks.py` |
| F2 | The sticky monitor has $2^r+1$ residual states. | derived (r ≤ 5) | `peer_checks.py` |
| F3 | $F_A=I+UAU^t$ is orthogonal, and the triangular schedule reads $A_{ij}$. | derived (all 72 matrices at ranks six and eight) | `peer_checks.py` |
| F4 | A moved monitor or an equal-valued copy cannot be detected from the numbers. Attachment is a supplied condition. | derived in its own model; here J8 gives the same failure for a substituted contact | `native/Worlds.obl` |
| F5 | **The bill reconciles exactly from its own stated prices.** The setup is 144 / 1,126 and 176 / 1,440 per session, with 8 and 6 sessions and 1,575 + 186 requests:
- the frontier's turn column: 2,208 / 53,922 / 75,798 / 143,187 / 149,487 / 168,039;
- the first table's turns, and its native assignments up to the same 28 in every row (2 per session, my reading);
- root visits 96 and 11,034;
- the formulas 6k, 2r + 6k and 2r + 6r + 6k + 1;
- section 7's allowances (50,913 calls), 34 writes, 784 bank turns, and the orbit costs 269,824 / 538,594 / 5,396,480. | derived (the per-request and setup prices are themselves counted in F7) | `b20_checks.py` |
| F6 | **The entropy appendix**, from the pinned phases (the same 512 inputs as Report 19):
- 1,057 / 77 / 3 / 3 / 1 balanced tag subsets for one to five tests, with minimum private alternatives 16 / 16 / 48 / 48 / 64;
- the unique two-test partition, with masses 122 / 120 / 134 / 136 and lag-2 excesses 26 / −4 / −18 / −4;
- the release code and its decoder (a permutation of all 64 states);
- no one-gate release survives both tests;
- readers 15 and 60 are each fair but not jointly;
- the refusal area 114/121. | derived | `b20_checks.py` |
| F7 | **The per-request and setup prices, counted in the 32 pinned emitted programs** (16 kinds at ranks six and eight):
- turns (a braid counts one) = setup 144 or 176, plus COST.md's per-request price;
- assignments = setup + per-request + 2, the same 2 per session that accounts for the constant 28 in the totals;
- Origin adds 4r + 2 turns;
- the dual program's comparisons are setup plus 3r. | derived | `b20_checks.py` |
| F8 | **The historical Dwire and Blueprint 19 totals.** All ten entries of the pinned matched totals are rebuilt exactly, field by field, from the pinned per-job costs (8 and 6 setups, 1,575 and 186 requests, one reuse per session where marked). Dwire is 'old+old' and Blueprint 19 is 'five+eight' with the direct variants, and both equal the frontier's rows and REPORT-20's first table. | derived | `b20_checks.py` |

## G. New results of this lane (J)

| ID | Result | Status | Evidence |
|---|---|---|---|
| J1 | **Native comparison sees only the parity of the cross matrix.** For every comparison structure, $\beta(x+y,z+w)$ is the XOR of the four parent comparisons. So native silence (0) covers the commuting pattern, the anticommuting pattern and 6 mixed ones. Odd parity forces a mixed pattern. | derived | Lean row 100; `native/Discriminator.obl`, 14 of 14 judgments |
| J2 | **The four parent comparisons are necessary and sufficient to certify the class.** No three of them are enough. "UV is a scalar multiple of VU" costs exactly 2 `change` operations on them. This answers H's demand that a fixture "prove the native fixture has the stated relation". It needs parent receipts, not only contact actors. | derived | `native/Discriminator.obl` |
| J3 | **The native state is the grade permutation only.** In the all-anticommuting chart, the F18 turn by a parent pair is a transposition. Disjoint pairs are natively silent although their lifts anticommute. On $K_4$ the native endpoint has 24 classes; the signed actions number 192 and the literal elements 384. | derived | Lean rows 101 and 106 (row 106 for every chart: the turn by p + q swaps the parents and fixes every profile comparing equally with both, and disjoint contacts with all-one cross comparisons give the same native state in either order); `native/LevelsK4.obl` |
| J4 | **The literal sign is a function of the issue record, not of the state.** For two disjoint contacts the phase is $\sum_{s<t}(1\oplus c_s)c_t$. A native `other`/`change` register computes it on every word. Its exact price is ⌊L/2⌋ products (checked for L = 2 to 5, both bounds). The endpoint never determines it, but it does determine whether reversal flips it ($n_an_b$ odd). | derived | Lean row 102; `native/Comparator2.obl` to `Comparator5.obl`, 75 of 75 judgments |
| J5 | **In 5:47 AM terms.** On the pair (ab, ba), the endpoint leaves one bit unresolved under A2's fair two-point law. The issue record leaves none. Capacity is one bit. One bit of entropy appears only under that stated two-point law; no measure over histories is derived or used. | derived | `native/Comparator2.obl` (force free on the shared endpoint) |
| J6 | **Compiler obligation of the phase cover (theorem 19.1 on the cover).** Take the native endpoint as the old name. The minimum extra width is 0 for native-only continuations, $\sum b_i(n_i-1)$ with ordinary signed readout, and $1+\sum b_i(n_i-1)$ with an anchored phase reply (at least two edges). Values: two disjoint edges 0/0/1; path, star and C₄ 0/0/1; triangle 0/2/3; $K_4$ 0/3/4. | derived | `native_comparator.py` section 5 |
| J7 | **An anchored reply without signed readout depends on the reference.** With 64 random references per graph it separates every literal element. A reference invariant under a grade-trivial involution leaves only 192 of the 384 on $K_4$. | derived and countermodel | `native_comparator.py` section 5 |
| J8 | **Source identity must be in the record.** A substituted contact a* with the same F18 profile as a (opposite parent sign) is invisible to the endpoint and to a profile record. It is visible to a source record. The words a·b and a*·b have opposite signed actions. The no-action world has the same endpoint as five two-contact words, and the same literal element as aa, a*a* and bb. Only the bill shows that acts occurred. | derived | `native/Worlds.obl`, 10 of 10 judgments |
| J9 | Two-sector routing and the F09 defect: the same word leaves sector 0, and $V=-U$ leaves sector 1. $D=P$. | derived inside the supplied two-sector model | `cover_replay.py` section G |
| J10 | **Compiler error and game loss, with paid resources.** Over words of length 2 to 6 on two disjoint contacts, the best compiler that keeps only the native endpoint misanswers the literal phase on 1, 2, 6, 12 and 28 words, so an adversary always wins. The issue record removes every error at ⌊L/2⌋ products. Under the anchored comparator, keeping the endpoint misanswers half the literal elements (4 of 8; 192 of 384 on $K_4$), and adding signed readout still misanswers half. Adding the phase bit, the paid register of J6, misanswers none. So on these graphs the comparator's whole content beyond the signed class is that one bit. | derived | `native_comparator.py` section 6 |

## H. The lane's answer on primitive closure

**Inability (derived).** Under the admitted native operations (`turn`, `compare`, `other`, `change`, `force`, `covers`, `derive`, `build`), the state after a word of contacts carries the grade permutation and nothing more (J3). The literal relative sign is not a function of that state (J4: `refute covers(endpoint, lit)` on every fixture). Native continuations act on states. So no continuation from the state can realize the anchored comparator. Report 19's test then gives zero obligation: a compiler that serves only native continuations may forget the sign (J6). This proves, for this semantics, MC's own sentence: "If the native grammar only realizes ordinary disjoint channel composition, the double cover is not physically observable in that model."

**Minimal literal comparator (derived, conditional).** Suppose a record of issued contacts is retained, with the source identity of each contact (J8). Then the sign is native-computable: the `other`/`change` register of J4 costs ⌊L/2⌋ products for two contacts. An online register of $1+\sum b_i(n_i-1)$ bits beyond the native state is necessary and enough (J6). This is arithmetic on a record. It replays what was issued. It does not observe a present sign, and it does not authenticate an occurrence. B20 says the same of its bank: "Even a correct numerical continuation cannot create the event it would be asked to attest."

**Countermodel to closure.** Take two histories with the same native state and opposite literal sign (ab and ba, or a·b and a*·b). They give identical values to every native judgment that reads the state. A supplied anchored two-sector reference (B5) separates them. So the existing primitives do not force a jointly observable relative sign. The smallest additional premises found in this lane are:
1. parent receipts, meaning the four parent comparisons (J2);
2. a retained, source-identified issue record (J4, J8), or else a supplied anchored reference with two-sector control (B5);
3. for the reference, the reference set matters (J7).

Nothing here stipulates a physical reference, an occurrence scheduler, a probability law or a Hilbert geometry. Where a reference or a record appears, it is marked **supplied**.

**Open for this lane.**
- A signed structure that the fixtures themselves supply. Section K shows that resident uniformity leaves only two structures, and that neither makes the actual receipts valid parents.

## K. The native acceptance battery (second pass, Jan 1, 2027)

The handoff asks whether the actual fixtures embed the independent four-mark contact model ("embed or prove no embedding"). The check is `battery.py` (21 checks, log `battery.log`), with Lean rows 104 and 105 and the native program `native/Square8.obl`. Sources, read as data: Origin REPORT-57 and REPORT-58 and `next/Actual8.obl` at `2b239121`; Blueprint 16 at `5bcfdd53`; Report 19 at `4c81047f`.

| ID | Result | Status | Evidence |
|---|---|---|---|
| K1 | **Receipt parity.** The signed structure of a real charge algebra is a quadratic refinement $q$ of the comparison ($g_p^2=(-1)^{q(p)}$). On every actual hit $x\to x+v$, $q(x+v)=q(x)\oplus\lnot q(v)$. The two versions of a hit have equal squares exactly when the actor is odd. This holds for every comparison structure. | derived | Lean row 104 |
| K2 | **The rank-eight chart is the cube.** Report 57's $J_8$, the e-block of the native table in `Actual8.obl`, and Blueprint 16's chart ($\beta_{ij}=1$ when $i\oplus j\in\{1,2,4\}$) are one form. It is nondegenerate, so the centre of its charge algebra is scalar. | derived | `battery.py` |
| K3 | **The square.** From the hit (7, 39), residents 64, 32, 64, 32 return through 103 and 71, and 32 and 64 are mutually silent. This holds natively and in Lean. | derived | `native/Square8.obl` (12 of 12 judgments); Lean row 105 |
| K4 | **No independent pair inside the square.** Any two of the square's four receipts span only three dimensions. Four independent grades appear only with the held pair R = (3, 35) and a receipt of actor 64: (39, 103) or (71, 7). Their cross matrices are 0101 and 1010, both mixed. So their literal lifts do not commute: the commutator is neither scalar nor central. Yet the native comparison of the two actors is 0. The actual fixture is neither the cover's coordinate-disjoint witness (all one) nor genuinely silent (all zero). | derived | `battery.py`; Lean row 105 |
| K5 | **Signed structure on the square.** Only two of the 256 refinements give every resident one square, in E and in U: all even, and all odd. The second is Blueprint 16's declared charge. With residents even, the hit (7, 39) joins an even and an odd version, and its real lift $(g_7+g_{39})/\sqrt2$ is nilpotent. With residents odd, both versions are odd, and the lift is a unitary square root of −1. 16 refinements make all six actual versions involutions, but each tells residents apart by their square. So the cover's premise (real unit lifts of involutive parents) is not met by the actual receipts under any resident-uniform structure. Both uniform structures have Arf invariant 0, so the chart's symmetries do not prefer either. Native judgments never read q, so the signed structure is a supplied reference. | countermodel | Lean rows 104, 105; exact algebra in `battery.py` |
| K6 | Under Blueprint 16's declared charge, a single actual contact generates a group of order 4 that contains −1. So B3's "trivial kernel with at most one edge" does not hold for actual receipts there. | derived | `battery.py` |
| K7 | **Embedding, as profiles.** The independent four-mark witness embeds in the chart as profiles: 2,048 ordered choices of parents $p_1,p_1+32,p_3,p_3+64$ with all six comparisons 1 and full rank. None uses only the actual retained versions. | derived | `battery.py` |
| K8 | **PairFold** (Blueprint 15/16). Actor 3 on tap 1 and actor 12 on tap 4 leave the receipts (1, 2) and (4, 8). The cross matrix is 1001, mixed, and the native actor comparison is 0. Under the declared charge the parents are odd. With residents even they are involutions and the lifts are unit involutions, but the lifts do not commute. | derived | `battery.py`; Lean row 105 |
| K9 | **Rank six.** The same hit 7 → 39, together with R, spans only three dimensions. No independent four-mark witness exists there. | derived | `battery.py` |
| K10 | **The 512-phase transport.** The five actors 140, 538, 553, 708 and 884 are mutually silent in Report 19's ten-column form. The fixture exposes actors but no parent receipts. For every pair of actors, parent factorizations of all three classes exist. So the fixture does not determine whether its literal lifts commute (J2). | derived (existence, by exact comparisons on a sample of parents) | `battery.py` |

**What K adds to section H.** The actual fixtures do not supply the cover's premise.
- No actual pair of receipts has the all-one cross matrix.
- Under any resident-uniform signed structure, actual receipts are not involutive parents of real unit lifts.
- Where parents are missing (the 512-phase transport), the class is left undetermined.

So the double-cover bit on the actual fixtures needs supplied premises: a signed structure that tells residents apart, or a complex phase, plus parent receipts. The cover's algebra itself is not in doubt; section B replays it exactly.

## M. Where the substrate stops being classical (Jan 1, 2027)

`quantum_frontier.py` (log `quantum_frontier.log`; `sp_gen.c` and `sp_words.c` are its C helpers). My code, in exact arithmetic. The first version had one numerical line. It was wrong, and M5 and M8 correct it. M8 to M11 come from `universality.py` (log `universality.log`), M12 and M13 from `compile_cost.py` (log `compile_cost.log`), and M14 to M16 from `native_charts.py` (log `native_charts.log`), M17 and M18 from `native_radical.py` (log `native_radical.log`), and M19 and M20 from `counts_boundary.py` (log `counts_boundary.log`). Their induction step is formal in Chain.lean row 107.

| ID | Result | Status | Evidence |
|---|---|---|---|
| M1 | **The native turn is Clifford conjugation with the phases forgotten.** The cube chart has a symplectic basis, so profiles are Pauli labels on four qubits, and the comparison is their commutation. For every actor a and every profile x, the Clifford unitary (I + iP_a)/√2 conjugates P_x to a unit multiple of P_(T_a x). The turns generate the whole symplectic group: 720 = \|Sp(4,2)\| and 1,451,520 = \|Sp(6,2)\|. So native words are exactly Clifford circuits as tracked without phases: the Gottesman–Knill picture. | derived | A |
| M2 | **The literal contacts are Clifford and free-fermion.** On 4 and 6 Majorana modes, every contact (a g_i + b g_j)/√2 is unitary. It sends every Pauli to a unit multiple of a Pauli, and every Majorana to a signed Majorana. Each equals g_i times the Majorana braid (1 + g_i g_j)/√2, which is the operator of the Dec 21 1:00 AM report. With the cover's finite groups (B3, C1), all native and literal computation lies in a finite part of both fragments. It is classically simulable: the relative sign is carried by the classical register of J4 and J6, and computed in O(k³) for any number of marks by the Pfaffian formula (M7). | derived | B |
| M3 | **The supplied premise is the boundary.** The anchored two-sector comparator diag(U, V) of two contact words is Clifford exactly when U and V have the same native endpoint: 16 of the 384 controlled elements of $K_4$, exactly those with trivial endpoint. Where the native state cannot tell two words apart, coherent comparison stays classical. Where it can, coherent control gives non-Clifford gates. | derived | C |
| M4 | **Coherent control leaves every finite group.** Words in the contacts, their two-sector controls and the routing Hadamard include elements of infinite order. Exact arithmetic over Q(ω) gives a characteristic-polynomial coefficient outside Z[ω]. | derived | D |
| M5 | The Clifford part of that gate set reaches a symplectic image of order 1,920 only, so the theorem "Clifford group plus any non-Clifford gate is universal" does not apply. *Corrected Jan 2, 2027:* the Jan 1 version also reported a numerical Lie algebra that "reaches all 64 dimensions of u(8)". That note was wrong, and I withdraw it. Principal logarithms of group elements need not lie in the Lie algebra of the closure, and the count included the trace direction. M8 to M11 give the exact answer. | derived; the numerical note is withdrawn | D2; `universality.py` |
| M7 | **The literal sign in polynomial time, for any number of marks.** When two contact words U and V have the same signed action, V = sU. Here s is the scalar U⁻¹V, and by Wick's theorem it is the Pfaffian of the Gram matrix of the contacts' parent vectors (reversed U, then V), divided by 2^(k/2). The hypothesis is pairwise anticommuting involutive generators, the cover's chart. The Pfaffian is exact in O(k³). It agrees with exact arithmetic on 120 random pairs at 4 and 6 marks. At 20, 40 and 64 marks, with products of up to about 340 factors, it agrees with the known values of inserted relators, where exact algebra would need 2⁶⁴ coordinates. So the comparator bit is classically computable, and it is a Pfaffian of inner products: an orthogonality quantity, in the sense of the 5:47 AM answer. | derived | `pfaffian_sign.py` |
| M6 | Consistency with the record: the Dec 19 Pauli paper's full signed group 11520 is 720 × 2⁴, the two-qubit Clifford group modulo phases, and its four frame bits are that Pauli frame. | derived (arithmetic) | D2 |
| M8 | **The literal layer is real, and this is a no-go for full density.** Let J_k be the product of the k Majoranas of one parity class, and Θ = (I ⊗ J_k)K, with K complex conjugation. Then Θ fixes every g_i. Every literal coefficient is real (±1), so Θ commutes with every contact, every two-sector control and the routing Hadamard (exact for 4, 6 and 8 marks; structural in general). Θ² = (−1)^{k(k−1)/2}, checked for 2 to 16 marks. This is the period-8 pattern of real Clifford algebras in the number of marks. So the closure lies in Aut(Θ): a compact symplectic group when Θ² = −1, an orthogonal group when Θ² = +1. It is never dense in SU(2^(k+1)). | derived (exact) | `universality.py` A1–A4 |
| M9 | **Exact closure on 4 marks: USp(8).** G₂ is infinite (M4). The adjoint action on sl(8) has a commutant of dimension exactly 2. The upper bound comes from a cyclic vector and random consequences of the commutation equations modulo a prime p ≡ 1 mod 8, and reduction modulo p can only lower a rank. The lower bound is the involution τ(X) = −J Xᵀ J⁻¹. So the action on sp(J) is irreducible (the closure is compact). The closure's Lie algebra is nonzero and invariant, so it is usp(J), and the closure is USp(J). | derived (exact, with a rank bound over F_p) | `universality.py` B1–B4 |
| M10 | **Universality for every even number of marks 2k ≥ 4.** Each 4-subset Q of the marks carries a copy σ_Q(G₂), where σ_Q is the *-homomorphism g_a ↦ g_Q(a). So the closure's Lie algebra holds every allowed label c ⊗ γ_A with \|A\| ≤ 4 (allowed: fixed by Θ). Each allowed label of weight m ≥ 5 is a commutator of two smaller allowed labels, in six cases by m mod 4 and the control. This step is formal for every m and every even number of marks (Lean row 107, `univ_step`). It is also checked label by label for 6 to 16 marks, and by brute-force Pauli Lie closure for 6, 8 and 10 marks. So the closure is exactly USp(2^(k+1)) for k ≡ 2, 3 mod 4 and SO(2^(k+1)) for k ≡ 0, 1 mod 4, confirmed directly on 6 marks (255 adjoint dimensions). Both groups contain U(2^k). So the gate set is universal for quantum computation in encoded form, as real-amplitude quantum computing is. | derived; the induction step is formal | `universality.py` C1–C8; Chain row 107 |
| M11 | **One non-real phase makes it fully unitary.** With the control phase S = diag(1, i) added, the commutant on 4 marks is one-dimensional, so the closure is SU(8). The same window argument, with the symmetry-free step (Lean `univ_step_full`), gives SU(2^(k+1)) for every k ≥ 2. No native or literal datum supplies such a phase. | derived; the induction step is formal | `universality.py` B5, C4, C6, D1; Chain row 107 |
| M12 | **Compile cost.** Each logical qubit is a tetron (4 marks, two Jordan–Wigner qubits restricted to span{00, 11}). The encoding E sends U to U on \|+i⟩ ⊗ register and its Θ-mirror on \|−i⟩ ⊗ register; in effect, i is replaced by iY_c. E sends a logical 2-qubit gate on tetrons a, b to σ_Q(W), where W is the same gate on a standalone 8-mark system and lies in SO(32). SO(32) is densely generated by the 57 involutions of the 8-mark gate set (M10 with k = 4). So one word on that fixed set, relabeled to the marks Q, compiles the gate, whichever tetrons it acts on. The cost is at most (T + L − 1) · ℓ(ε/(T + L − 1)) gates on 2L + 1 qubits for T logical gates on L − 1 qubits. Here ℓ(d) = O(log(1/d)^{1.44042…+δ}), with the word found in time polynomial in log(1/d): Kuperberg's theorem for any finite set densely generating a connected semisimple Lie group (J. Amer. Math. Soc., 2026). Counting gives ℓ(d) ≥ 16 log(1/d)/log 58 − O(1) for generic gates. So a logical gate costs between Ω(log 1/d) and O(log(1/d)^{1.45}) gates. The constants of the upper bound are not explicit. | derived (my lemmas, checked) plus a published theorem | `compile_cost.py` A, B, D, E |
| M13 | **Native input and output.** The all-zero start \|0⟩_c\|0…0⟩ is half \|+i⟩ ⊗ \|0̄…0̄⟩ and half the Θ-image of \|+i⟩ ⊗ \|1̄…1̄⟩, because J flips every qubit. Both halves evolve under the logical circuit. The Θ-symmetric readout Y_c ⊗ Z_2a reports the average of the two runs, since cross terms vanish and Θ preserves probabilities. A fan-out from logical qubit 0 (L − 1 logical CNOTs) makes the two runs agree on qubits 1 to L − 1. So no non-real state, gate or measurement is needed: checked against direct simulation to 1e-15. | derived; checked | `compile_cost.py` C1–C3 |
| M14 | **The reality of every native chart is its Arf invariant.** Take any nondegenerate comparison B on the grades and any signed structure q, the refinement q(x + a) = q(x) + q(a) + B(x, a) of the language lane's REALTURNS (step 37; `c0cf1a07:obl-20261223/contact/REALTURNS.md`). The real charge algebra has g_v² = (−1)^{q(v)}. It has an antiunitary Θ fixing every g_v: the conjugate representation has the same real relations, and the irreducible one with central −1 acting as −1 is unique. In the basis c ⊗ g_v, the Θ-fixed labels are (c not Y, q(v) = 1) and (c = Y, q(v) = 0). There are 2·4^m − (−1)^{Arf(q)}·2^m of them, which is dim so(2^{m+1}) exactly when Arf(q) = 0 and dim usp(2^{m+1}) when Arf(q) = 1. So Θ² = (−1)^{Arf(q)}. (This is the Frobenius–Schur indicator of the extraspecial group the lifts generate, a classical fact, here derived in native terms.) Checked on every structure of two rank-4 charts, of J6 and of 12 random rank-6 charts, and on samples of J8 and of 6 random rank-8 charts. | derived; checked | `native_charts.py` A |
| M15 | **Universality on every native chart.** Gates: the routing Hadamard, the real lifts (g_a + g_b)/√2 of the contacts with B(a, b) = 1 and q(a) = q(b) (the pairs with invertible real lifts, REALTURNS), and their two-sector controls. At rank 4, for all 16 structures on each of two charts, the group is infinite and the adjoint commutant is exactly 2 (1 with S). The same holds with only the live contacts, q(a) = q(b) = 1, where all three charges are odd: every rank-4 case has some. Every nonzero grade lies in a nondegenerate rank-4 subspace W, whose gates are gates of the chart. So the closure is exactly SO(2^{m+1}) when Arf(q) = 0 and USp(2^{m+1}) when Arf(q) = 1, for every nondegenerate chart of every rank 2m ≥ 4. With one non-real phase S it is SU(2^{m+1}). | derived (two rank-4 bases, exact, plus an argument for every rank) | `native_charts.py` B, C |
| M16 | **The actual charts.** J8 (Origin Report 57, the same as Blueprint 16's cube chart): 136 of its 256 signed structures give SO(32) and 120 give USp(32). The declared charge (every axis odd) gives SO(32). Of REALTURNS' 64 structures with the square's actors odd, 32 give SO(32) and 32 give USp(32). Of the 32 of those where R's own turn is live, 16 give each. J6: 36 of 64 give SO(16) and 28 give USp(16), confirmed by direct computation on two structures of opposite Arf. So the square's real-turn conditions do not decide the group; the declared charge does. | derived; checked | `native_charts.py` D; plate 6 |
| M17 | **An odd silent charge is a native imaginary unit.** On a degenerate chart, q is linear on the radical, the grades silent to every grade. A radical grade r with q(r) = 1 has a lift that squares to −1 and commutes with every lift. So it acts as ±i on each sector, and no antiunitary fixes the lifts. At rank 4 plus a one-grade radical, all 64 (chart, structure) cases are computed exactly. An odd radical grade gives an infinite group and commutant 1, so the closure is SU(8) with no supplied phase. An even one gives commutant 2, the quotient's SO(8) or USp(8) by its Arf invariant. By the window argument, at every rank, an odd radical grade gives SU(2^{m+1}) on each sector, and an even radical gives the quotient's type. | derived (exact base, window argument) | `native_radical.py` A–C |
| M18 | **Inside the actual chart.** In J8, for every signed structure and every odd grade h (there are 120 or 136 per structure), the grades silent to h form a sub-chart with radical {h}. There g_h is a native i, and coherent contacts are strictly universal on each of g_h's two sectors, which Θ swaps (direct check: SU(16)). The actual square's plane (receipts 7, 39, 103, 71) has radical {96}, which is Report 20's silent h. Since q(96) = q(32) + q(64), h is odd exactly when the square's actors have opposite parity: 128 structures, none of them among REALTURNS' 64 with both real turns. Under the declared charge h is even, but the actor 32 is odd, so it is a native i for every charge silent to it (direct check: SU(16)). | derived; checked | `native_radical.py` D |
| M19 | **The count boundary: equal counts are classical, unequal counts are universal.** A coherent sum of leaving a word alone (count a) and acting on it by an odd word w (count b) is (a + b w)/√(a² + b²). For integer counts it has finite order exactly when ab = 0 or \|a\| = \|b\|: its square z/z̄ lies in Q(i), whose roots of unity are ±1 and ±i. Equal counts are REALTURNS' real turn, conjugation by 1 + g, which acts on the lifts as the native F18 turn. Together the real turns generate a finite Clifford group (1152 elements on rank-4 charts). Unequal nonzero counts give exp(θw) with θ/π irrational, so the whole circle. At rank ≥ 6 the real turns carry one odd word to every odd word: for every structure of J6 and J8, and at higher rank because every two grades lie in a common nondegenerate rank-6 subspace. So one unequal sum on one odd word, with the real turns and no control qubit, gives exactly SO(2^m) or USp(2^m) by the Arf invariant of q, and U(2^m) on a sector of an odd silent charge. At rank 4 the same holds for Arf 1. For Arf 0 the odd words form two orbits (so(4) = su(2) + su(2)), and one unequal sum is needed in each. This covers the Pusey session's (1 + 2w)/√5, whose counts are 1 and 2; that step was relayed on Jan 2 and was not yet pushed. | derived; checked | `counts_boundary.py` |
| M20 | **Quaternionic cells, real whole.** The quaternionic-descent lane splits J8 under the declared charge into two orthogonal rank-4 blocks, A = span(1, 2, 6, 33) and C = span(9, 18, 97, 134) (`93fe36cb:new/joint-acquisition-frontier/QUATERNIONIC-FOUNDATIONS-20270102.md`, branch `frontier/quaternionic-descent`, Jan 2, 2027). Checked here: A and C are orthogonal, nondegenerate and fill J8. Each has Arf 1, so each is a quaternionic cell (USp type). J8 has Arf 0, so the whole is real (SO(32), M16), because Arf invariants add: 1 + 1 = 0, just as H ⊗ H is the real algebra M₄(R). A's nonzero even grades (6, 33, 36, 37, 38) match that lane's list. So the two lanes agree: the declared charge is locally quaternionic and globally real. | derived; checked | `counts_boundary.py` D |

**What M says for the whole programme (my reading).**
- **Native level.** Everything the native primitives can do, with any retained record, is classically simulable. The native turns are the symplectic shadow of Clifford circuits. The literal contacts are Majorana braids times Majoranas, which form a finite Clifford free-fermion group, and the relative sign is a classical register.
- **Resource ladder.** A claim of quantum advantage that rests only on these is ruled out. The first step beyond classical simulation is exactly the premise this lane found missing: coherent two-sector control of contact words whose native endpoints differ. It produces non-Clifford, infinite-order operations. The resulting set is universal (M10): its closure is exactly the real or quaternionic unitary group of the register, which carries every k-qubit unitary in encoded form. It is also efficient (M12, M13): each logical 2-qubit gate costs O(log(1/ε)^{1.45}) gates, from the all-zero start with Θ-symmetric readout.
- **Reality of the literal layer (M8, M11).** The literal contacts carry only real signs. That reality is the antiunitary Θ, and it decides the type of the universal group: symplectic or orthogonal, by the number of marks mod 8. The fully complex group needs one non-real phase, and nothing in the native or literal record supplies it. A quantum-advantage claim from these primitives therefore needs two supplied premises: coherent two-sector control, and a non-real phase (or an encoding that avoids it).
- **Native invariant (M14 to M16).** The quantum power of coherent contacts is a property of the native data alone. The chart must be nondegenerate. Then the Arf invariant of the signed structure decides the group: orthogonal for Arf 0, symplectic for Arf 1. One supplied non-real phase gives the full unitary group. REALTURNS lists real turns (no i) as supplied, with the phase i as the alternative (`c0cf1a07:obl-20261223/contact/REALTURNS.md`, branch `claude/obl-language-walkthrough`, Jan 2, 2027). M15 makes this a table: the real premise gives SO or USp by Arf(q), and the phase i gives SU.
- **Native imaginary unit (M17, M18).** REALTURNS found that the silent pair's route needs the phase i. That phase is native wherever a charge is odd and silent to the words in play: its lift squares to −1 and commutes with them. The square's real turns (both actors odd) make its own silent charge h even, so the square cannot have both. But every structure has odd charges, and each is a native i for the charges silent to it. So complex quantum computation on a sector of an odd silent charge needs no supplied phase. On the whole register, Θ still pairs that sector with its mirror.
- **The count boundary (M19).** A coherent sum of native acts is classical when its counts are equal (the real turn 1 + g) and universal when they are unequal (for example 1 + 2w). One unequal sum on one odd word, with the real turns, is enough from rank 6 on.
- **Connection to other lanes.** This answers the lane that asked for the regime where a conditional quantum advantage appears and where it disappears. It disappears without coherent control, and also under coherent control of words with equal native endpoints. It can appear only under coherent control of words with different native endpoints.

Prior art for the quantum facts: Gottesman (1998) and Aaronson–Gottesman (2004) on stabilizer simulation; Valiant (2002) and Terhal–DiVincenzo (2002) on free fermions; Ivanov (2001) on Majorana braiding; Bravyi–Kitaev (2005) on magic states; Bernstein–Vazirani (1997) on real amplitudes; Altland–Zirnbauer (1997) and Kitaev (2009) on the period-8 symmetry classes; Aguilar et al. (2024) on Pauli Lie algebras; Kuperberg (2026) and Mahasinghe et al. (2020) on Solovay–Kitaev bounds beyond SU(d); Bravyi–Kitaev (2002) on fermionic quantum computation with tetron-type codes. What is new is the identification of the Obelisk layers with these fragments, and of the supplied premise with the boundary.

## L. The handoff's battery checklist

The handoff asks every candidate to carry the items below. Each row says where this lane carries it.

| Item in the handoff | Where it is carried | Outcome |
|---|---|---|
| source receipts | `native/Worlds.obl` (source record); `battery.py` (actual receipts of the square and PairFold) | a source record is needed: a profile record cannot see a substituted source (J8) |
| legal initialization | every fixture starts from the chart's basis profiles or Report 58's retained versions | as supplied by the fixtures |
| comparison readout | `compare` in every fixture; four parent comparisons in `Discriminator.obl` and `Square8.obl` | native comparison of actors sees only parity (J1); parent comparisons decide the class (J2) |
| actual act | `turn` in every fixture; the square's five hits in `Square8.obl` | grade permutation only (J3) |
| hidden return | the reversed words in `Comparator2.obl`–`Comparator5.obl` restore every start; Lean row 103 | the value returns, the slots do not (E3) |
| negative control with an indistinguishable substituted source | a* in `Worlds.obl` | invisible to the endpoint and to a profile record (J8) |
| no-action world | the empty word in `Worlds.obl` | same endpoint as five two-contact words; only the bill shows acts (J8) |
| genuine silent cross matrix | pattern 0000 in `Discriminator.obl` | commuting lifts; native bit 0 |
| mixed cross matrix | the 14 mixed patterns in `Discriminator.obl`; the actual receipts in `battery.py` | noncommuting lifts, often with native bit 0 (J1, K4, K8) |
| opposite signed action words | a·b and a*·b in `Worlds.obl`; signed levels in `LevelsK4.obl` | natively identical; distinct signed actions |
| actual rank-eight 7→39→103→71→7 selection | `battery.py`, `Square8.obl`, Lean row 105 | no independent receipt pair inside it; mixed with R (K3, K4) |
| actual rank-six/eight PairFold | `battery.py` | mixed cross matrix 1001 (K8) |
| actual 512-phase geometry | `battery.py` (transport actors), `r19_tape.py` | class undetermined without receipts (K10); the report's figures reproduce (E6 to E10) |
| independent four-mark contact model, embed or prove no embedding | `battery.py` | embeds as profiles, but not through any actual receipts (K7) |

## I. Entry for the shared ledger (SL: source, continuations, bill)

| Line of work | Source | Continuations | Bill | Hypotheses used |
|---|---|---|---|---|
| Literal comparator lane (this folder) | An even number of marks with pairwise comparisons (all 1 in the all-anticommuting chart), and contacts as parent pairs | Native: F18 turns issued by a supplied issuer. Optional: a supplied anchored two-sector reference | Products (`change`) for the phase register; retained width in bits (J6); turns | Unit lifts and their signs (CC and MC hypotheses); a signed structure (quadratic refinement), which the actual fixtures do not supply (K5); issuer; record retention; source identity |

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

| Q15 | The comparison matrices are $J_6=(36,20,11,4,2,1)$ and $J_8=(22,41,73,134,97,146,148,104)$. | `2b239121e8c720454ac3caf33610ecc093173ab5:new/relational-origin/REPORT-57.md` |
| Q16 | Take actual retained target versions $x=7,y=39$ from one hit and the pair $R=\{3,35\}$ from another. | `2b239121e8c720454ac3caf33610ecc093173ab5:new/relational-origin/REPORT-58.md` |
| Q17 | Charge $q$ is parity of occupied vertices plus occupied edges. | `5bcfdd53d1f7b4521da4d7f73e17d8ff9bcbcbcc:new/blueprint-aperture/REPORT-16.md` |
| Q18 | Native acceptance battery: actual rank-eight 7→39→103→71→7 selection, actual rank-six/eight PairFold and actual 512-phase geometry, and independent four-mark contact model (embed or prove no embedding; do not identify them by analogy). | `20f037ea12ac5a8a34aeb5f2e763295319472c98:new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md` |

| Q19 | 673/720 canonical symplectic words have residual Pauli; four frame bits necessary/sufficient; SS-free subgroup order576 contains all16 Paulis, full signed group 11520. | `20f037ea12ac5a8a34aeb5f2e763295319472c98:new/joint-acquisition-frontier/UNPUBLISHED-THEOREM-REGISTER-20261231.md` |
| Q20 | Obelisk Core reproduced all 36 contact actions through this signed construction. | `zip:02-current/Midnight-foundation-excerpts-sprint30.md` |

`zip:` stands for `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!`.
