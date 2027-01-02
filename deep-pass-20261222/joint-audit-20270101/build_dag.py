"""Builds the joint audit's data and pictures from one list (the RELEASES and NODES below): releases.tsv, RELEASES.md,
dag.json, dag.svg, obligations.svg, discriminator.svg and index.html. Own code, Python 3, no network. Run from this folder:
python3 -I build_dag.py. Every quoted fragment below is an exact substring of the record it cites (R.. records: the night
round's readers; M-65 to M-83: quotes taken by script from the handoff, the two proofs and Correspondences 09); the quote
check tools/joint_audit_quotes_check.py verifies this, and tools/backfill_quotes_check.py verifies each record at its source."""
import json, os, html
here = os.path.dirname(os.path.abspath(__file__))
OBL = {'O1': 'progress / actual occurrence', 'O2': 'source identity / attachment', 'O3': 'signed reference and control', 'O4': 'time / measure'}
# role of a release for an obligation: D derived (under its stated premises), C countermodel, S supplied (a premise it states),
# P price (an exact cost inside a supplied model), '' not addressed
RELEASES = [
 dict(id='R1', label='Chat casually in this fork', lane='relational-origin', commit='2b239121e8c720454ac3caf33610ecc093173ab5',
      headline='Selection without priority, but no advance; the tenth act cannot be guaranteed in both rank-eight worlds.',
      quote=('A requirement to remain capable of serving can select the next actor without a priority. It cannot make the boundary advance.', 'R18-01'),
      premises='One model of the two Blueprint alternatives: a supplied contact interface, an unordered held reference pair, no immediate undo (N14-13). An authentic one-step premise that a terminal comparison "cannot force" (R18-22).',
      evidence='Written proofs with exhaustive finite search (not rerun). Lean present: Contact.lean (propext). Ten.lean proves the census and the obstruction with native_decide, so it trusts Lean.ofReduceBool: "The census, last layer and therefore the obstruction use Lean\'s native evaluation trust" (R18-23). Native fixtures Select6.obl and Select8.obl reported, not rerun.',
      roles={'O1': 'C', 'O2': 'S', 'O3': 'D'}, missing='O1: an advance is not forced. For a fixed finite installation REPORT-60 gives the weakest monotone progress promise that guarantees service (R18-06; a written proof, with Lean for the monotone logic only; not rerun here): a least addition in that model, not in general. O2: the contact interface is supplied; the single-port theorem characterizes exactly-one offers under uniform eligibility (R18-17).',
      novelty='The stopped-world core is standard and was already in the first backfill (R5-168, N14-28). The tenth-act count is new in the collection as far as these records show. The single-port theorem gives an exact iff form, for offers, of a point the collection already had: a uniform rule cannot single out one of several equal copies (R18-17, agreeing with the evening wave\'s identity results, BACKFILL section 7). No wider claim checked.',
      change='The tenth-act obstruction is a computation trusted by native evaluation, not a kernel-only proof. O1 stays Free.'),
 dict(id='R2', label='Review math and physics plugins', lane='observer-composition (Report 42)', commit='270b4326dda250fc033ce445262355b032202381',
      headline='A permanent equal-profile replacement of the whole source and its monitor defeats every internal test; no bounded reversible terminal counter suffices.',
      quote=('None of those reductions proves that a physical source cannot be replaced wholesale or that a permitted call must occur.', 'R18-29'),
      premises='Prescribed operations; reversible unary updates for the counter result (R18-32).',
      evidence='Written proofs; Lean present (Common.permit, CommonBoundary, Common.probe0 to probe3), not rerun; native fault programs (Switched.obl.xz, Split.obl.xz) reported, not rerun. The release bundle: 1,687 files in two SHA256SUMS, all match.',
      roles={'O1': 'C', 'O2': 'C', 'O4': 'P'}, missing='O1 and O2 both stay supplied: "defeats every internal test by induction on prescribed operations" (R18-33).',
      novelty='The counter result is the standard fact that reversible letters act by permutations (cited as standard by Papers 08, R18-37).',
      change='None to primitive status; O2 countermodel sharpened.'),
 dict(id='R3', label='obl research', lane='fork-beal (Report 19 sections, Seam)', commit='4c81047f170bcc0ee74dfa3381156a393cdfd3c2',
      headline='An answer is forced on a partial record exactly when its fibre is attained and the answer is constant there; the moved bit is read from adjacent versions.',
      quote=('A public answer is forced on a partial record precisely when the fibre is attained and the answer is constant there.', 'R17-26'),
      premises='The schedule is issued, dependent references retained, contacts allowed (R17-27).',
      evidence='Written proofs; Lean present: Seam.lean (144 theorems), Future.lean, Even.lean, Return.lean, not rerun; Seam.obl native run reported, not rerun.',
      roles={'O1': 'S', 'O3': 'D'}, missing='O1: "A1 and A2 require an explicit law and, if autonomous selection is claimed, a specified deterministic issuer including tie handling." (R17-28)',
      novelty='The force characterization is the .obl words covers and force (the collection\'s own); the Seam transcription is new Lean.',
      change='None to primitive status.'),
 dict(id='R4', label='go ahead and boot up and familiarize with the obelisk work', lane='shared-boundary (Blueprints 18 to 20)', commit='5bcfdd53d1f7b4521da4d7f73e17d8ff9bcbcbcc',
      headline='Value-only queries cannot identify the original source under full substitution; a sticky monitor for r roles has 2^r + 1 states.',
      quote=('Thus no number of value-only queries identifies the original physical source under simultaneous full substitution.', 'R16-12'),
      premises='"A trusted issuer supplies opportunity, installation, stable association, revocation and the allowance." (R16-21) Blueprints 18 and 19 also state "an independently calibrated symmetric metric $g$" (R16-02): a supplied geometry.',
      evidence='Written proofs; Lean present (nine modules in Blueprint 19, five in Blueprint 20), not rerun; 169 native negative-control jobs reported, not rerun. Bundle: 2,000 files in 20 SHA256SUMS, all match (the receipts manifests list paths from the repository root).',
      roles={'O2': 'C', 'O3': 'S', 'O4': 'P'}, missing='O2 attachment is supplied by the trusted issuer.',
      novelty='2^r + 1 is the standard minimal-automaton count for the language in which each of r letters occurs exactly once (subsets plus one dead state; my reading).',
      change='The price holds only inside the supplied monitor model (N14-26).'),
 dict(id='R5', label='entropy', lane='entropy-geometric-frontier (Report 37)', commit='501948c398fe9a21cdd55bf1f5a75d75e3af059a',
      headline='A complete inventory tends to equal shares on connected, told-apart families with more than three meanings; without lower-partner checks any limit law is possible.',
      quote=('converges to equal shares of the meanings', 'R17-01'),
      premises='Each process\'s ingredients: S0 to S5 or the repeat-round list, readings W and I, P2, produce, persistence, enlistment, individual counting (R17-04, N14-21).',
      evidence='Written proof of the limit (Appendix A); Lean for the ratio steps only: "The formal check ends at the two-step comparison." (R17-03). The limit is in Lean elsewhere for the framework\'s own round process (EveryRound.lean, Dec 30, N14-03); for Report 37\'s processes the passage is written (A.3). Census.obl native run reported, not rerun.',
      roles={'O4': 'D', 'O1': ''}, missing='O4 as experienced measure: which completed expressions are experienced is not derived. "Even demanding eventual use of every positive individual pair once permits" any limit law (R17-05).',
      novelty='A second route to the framework lane\'s Dec 27 ratio (Settle.lean); the limit also in EveryRound.lean. Not new to the collection as a result.',
      change='The deep pass\'s convergence item: answered on stated terms. Equal weight needs a supplied order (N14-04).'),
 dict(id='R6', label='hidden return', lane='hidden-return (Report 19)', commit='2dea1b93648c52dce8ec7322b332930272285d80',
      headline='A round can keep the right sign and label while losing history; unrestricted history needs unbounded memory.',
      quote=('For unrestricted successful repetition the history demand is impossible at finite capacity.', 'R17-42'),
      premises='A fixed resident label set; the native mounted read (R17-38, R17-41).',
      evidence='Written proofs A to D with finite controls (not rerun); Lean 4.36.0 for 14 results (Time.lean), not rerun here; 8 of them, including lemmas behind the order-16 group, trust bv_decide\'s native evaluation, an extra axiom beyond the standard three (R17-43, R17-46); 43 pinned source triples (R17-44). Bundle: 2,935 files in 19 SHA256SUMS, all match.',
      roles={'O2': 'C', 'O3': 'D', 'O4': 'C'}, missing='Authentication of an occurrence: a replayed result is not an occurrence (the lane\'s next task).',
      novelty='"The two full actions generate the dihedral group of order 16." (R17-46): new in the collection.',
      change='None to primitive status.'),
 dict(id='R7', label='Check What to Pursue Next', lane='integrative (Integration Report 20)', commit='5bf2c2f29e0f30b9cc725363e4b3609330d2ecf5',
      headline='Exact live-record size b[N+(M-1)d] for a monitored service; zero extra replies is optimal under the changed rule.',
      quote=('Let $N$ be the number of distinguishable successful values', 'R18-43'),
      premises='A supplied access contract (rosters, replies); a reversible realization cannot merge pasts with the same futures (R18-42).',
      evidence='Written proofs (Theorems 20.1, 20.5); Lean for supporting arithmetic only (report-20/Joint.lean).',
      roles={'O4': 'P', 'O2': 'S'}, missing='A common authenticated joint-acquisition contract (the lane\'s next task).',
      novelty='Counting in a supplied model; new in the collection.', change='None to primitive status.'),
 dict(id='R8', label='Review Codex Sessions', lane='deterministic-acquisition', commit='906b027e0ab2a9d23849a20e2f9049f567698cbd',
      headline='Rank eight: optimal adaptive deadlines 13, 17 and 20 calls for zero, one and two damaged answers.',
      quote=('Rank eight is exact for zero, one and two damaged answers.', 'R16-64'),
      premises='"Both releases require the same public binary chart, orthonormal stable bank, complete role set, trustworthy status, compulsory once-only use" (R16-68).',
      evidence='Computed certificates (finite.py, certify.py, not rerun); written proof of Theorem 1; Lean for local arithmetic only (Cost.lean, Grid.lean). Bundle: 549 files in 10 SHA256SUMS, all match.',
      roles={'O2': 'S', 'O4': 'P'}, missing='Attachment authentication is supplied: "trustworthy status" is a stated premise (R16-68).',
      novelty='An instance of search with lies (adaptive queries with damaged answers, a classical setting; my reading); the exact values are new in the collection.',
      change='None to primitive status.'),
 dict(id='R9', label='Review Symmetry and Entropy Papers', lane='frontier-symmetry (paper-frontier 11, 12)', commit='087f97e09f5e6d818fccd2baf853c656a5950077',
      headline='Pairwise compatibility does not give three-way closure; complete refusal partitions by present answers.',
      quote=('Three roles with all off-diagonal blocks $(0,8,8,6)$ have a valid rank-eight Gram and every two-role restriction works forever.', 'R18-47'),
      premises='Its own scope: fresh projected advances, the dirty role test keeps the residual; neither gives a physical source (R18-45).',
      evidence='Written proofs with exhaustive enumeration (closure.py, census.json, not rerun); Lean present.',
      roles={}, missing='A dimension-independent closure test (the lane\'s next task). Not one of the four obligations: a result about composing roles in a supplied transport model.',
      novelty='New in the collection.', change='My reading, by analogy only: in one supplied transport model, pairwise compatibility of three roles does not give a joint solution (R18-47), so pairwise success of the four supplies would not by itself show that they compose.'),
 dict(id='R10', label='Ground in Obelisk research', lane='pairfold-arithmetic (joint service)', commit='560c721dd4dfafa05f01aecf28b5fd124dedafd0',
      headline='At a fixed deterministic seal, and in the release\'s supplied plant, the separate optima compose exactly when the two success regions share a supporting distribution.',
      quote=('At a fixed deterministic seal the separate optima compose exactly when the two correct-probability regions share a supporting distribution.', 'R18-49'),
      premises='"Written derivations and finite tests under explicit paid premises." (R18-48) Success probabilities are supplied: a measure the handoff forbids inventing.',
      evidence='Written proof; rational computations (game.py, witness.json), not rerun.',
      roles={'O2': 'S', 'O3': 'S', 'O4': 'S'}, missing='Everything it prices is supplied.',
      novelty='A minimax composition condition (standard game-theory form; my reading).', change='None to primitive status.'),
 dict(id='R11', label='Papers', lane='correspondences 07 and 08', commit='977036eaad551b1e066db17b3b3c0fa0f81f4b78',
      headline='Quadratic total acquisition on every dense binary orthogonal chart at fixed surplus, given a genuine common comparison space (08); native .obl cannot certify both width and endpoint identity from the 06 interface (07).',
      quote=('Native .obl cannot independently certify both physical width and original endpoint identity from the 06 interface at any cost.', 'R18-38'),
      premises='The original-root cut, completeness of the event stream, END, role-to-actuator attachment, clean capture (R18-40).',
      evidence='Written proofs (Theorems A to F); Lean present; standard results cited (R18-37). Bundle: 281 files in 16 SHA256SUMS, all match.',
      roles={'O2': 'C', 'O4': 'P'}, missing='O2: identity stays supplied.',
      novelty='Cites its standard sources (reversible automata); the dense-chart result is new in the collection.', change='O2 countermodel inside native .obl.'),
 dict(id='R12', label='Explain current state and priorities', lane='open-exploration (Finster)', commit='11444cb06630c38c6c6591ee2e5edfff05edd375',
      headline='The Finster crossing stays open; a partner system reaches 47/2752 at kappa = 7/172.',
      quote=('The unrestricted crossing is still open.', 'R17-34'),
      premises='Its own normalizations; native Signs.obl reported.',
      evidence='Written proofs (Reports 107 to 118) with exact finite checks; Lean for selected scalar steps.',
      roles={}, missing='Not a primitive-closure item; the handoff keeps it apart from entropy.',
      novelty='New in the collection.', change='None.'),
 dict(id='P1', label='coherent-contact cover', lane='joint-acquisition-frontier', commit='32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c',
      headline='In the even-rank, all-anticommuting (all-positive) chart, literal contact lifts form a double cover of the signed actions; coordinate-disjoint contacts carry a sign that conjugation cannot see (not silent sides).',
      quote=('The availability of these unit lifts and actual legal controls remains a hypothesis.', 'M-71'),
      premises='The even-rank independent all-positive-comparison chart (every pair of generators anticommutes); unit lifts as legal acts (M-71); an explicitly supplied common two-sector control for readout (M-72).',
      evidence='Exact JavaScript enumeration in the study ("No fresh Lean, native runtime or laboratory replay.", M-74). Reproduced here by own code: the relations; the K4 counts 384 / 192 / 24 (M-75); two disjoint edges 8 / 4 / 4; and the totals over all 64 four-mark graphs and the six-mark K6, path and star (coherent_contact_check.py (7)).',
      roles={'O3': 'D'}, missing='"If ordinary conjugations are the only admitted probes, the two phases remain exactly indistinguishable." (M-73)',
      novelty='"No worldwide novelty claim." (M-76) The counts have the orders of classical reflection groups (n! and n! 2^(n-1); my reading, not checked beyond the replayed cases).',
      change='Restricted by the handoff to coordinate-disjoint supports, not silent sides (M-70); silent sides carry no sign (checked here).'),
 dict(id='P2', label='mixed-contact concurrency', lane='joint-acquisition-frontier', commit='32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c',
      headline='For a simple graph with one fixed literal lift per edge and real coefficients, the kernel is {+1, -1} exactly when two contacts are disjoint or two incident contacts have the same coefficient at their shared mark (parallel contacts can add central relations); disjoint contacts compose by a graded law.',
      quote=('Exactly 15,472 charts possess a two-element scalar kernel; 153 have trivial kernel.', 'M-78'),
      premises='"Literal normalized unit enactment and anchored readout are still explicit conditions." (M-77) The dimension bound assumes a linear realization (M-80).',
      evidence='Exhaustive JavaScript replay in the study ("not a Lean replay", M-79). Reproduced here by own code on all 15,625 charts, with the same totals (4,132,273 and 2,066,545).',
      roles={'O3': 'D'}, missing='Whether .obl\'s native semantics keeps the common algebra for jointly enacted contacts (the note\'s own next target).',
      novelty='The Clifford algebra and its representation size are standard (the note cites them); the graph kernel classification is new in the collection.',
      change='Before: the study\'s exhaustive replay, "not a Lean replay" (M-79), and the shared ledger\'s own reproduction (C1, aa0f78587). Now: a third, independent implementation here gives the same result on all 15,625 charts, with the same totals. Derived, exact, for four marks; for every even rank, a written proof.'),
 dict(id='C09', label='Review attached file (running)', lane='correspondences 09', commit='b09fba2571efaa3c7c5f9cdf3f22aeb63056a72b',
      headline='One marked central sector fixes all eight twists; the unmarked wall fixes only three orbits; a grade-only observer can miss C76.',
      quote=('A grade-only native observer can nevertheless miss the difference between C76 and the zero twist for its entire history.', 'M-82'),
      premises='"This conclusion uses the v6 spin lift, a specified compactification and the pointed model." (M-81)',
      evidence='Written proofs; Lean Wall.lean (5 theorems) rechecked here: compiles on Lean 4.15.0 with no axioms. Bundle: 47 files in 2 SHA256SUMS, all match.',
      roles={'O3': 'D'}, missing='"The next decisive experiment is independent identification of the marked central sector with a stable reference." (M-83)',
      novelty='Uses established fusion-category results (Xu; Turaev-Virelizier, as its README names them); the cone recovery is new in the collection.',
      change='Wall.lean: reported before, rechecked here.'),
]
NODES = [
 # id, obligation, status, label, rests on (sources), evidence, checked here
 ('S-lift', 'O3', 'supplied', 'Unit contact lifts are legal acts', 'P1 (M-71)', 'stated hypothesis', ''),
 ('S-acc', 'O3', 'supplied', 'The even-rank all-anticommuting (all-positive) chart', 'P1', 'stated setting', ''),
 ('S-ref', 'O3', 'supplied', 'An anchored two-sector reference with a same-action competitor', 'P1 (M-72)', 'stated hypothesis', ''),
 ('S-amb', 'O3', 'supplied', 'Independent parent grades in a nondegenerate ambient', 'handoff (M-69)', 'stated condition', 'coherent_contact_check.py (1): without it, M = 6, 9 give central commutators'),
 ('S-lin', 'O3', 'supplied', 'A complex-linear realization of the contact relations', 'P2 (M-80)', 'stated hypothesis', ''),
 ('S-c09', 'O3', 'supplied', 'v6 spin lift, compactification, pointed model', 'C09 (M-81)', 'stated premises', ''),
 ('S-iss', 'O2', 'supplied', 'A trusted issuer: installation, association, revocation', 'R4 (R16-21)', 'stated premises', ''),
 ('S-chart', 'O2', 'supplied', 'Public chart, stable bank, trustworthy status', 'R8 (R16-68)', 'stated premises', ''),
 ('S-proc', 'O4', 'supplied', 'Process ingredients: rounds or the repeat list, W, I, P2, produce', 'R5 (R17-04)', 'named ingredients', ''),
 ('S-prob', 'O4', 'supplied', 'Success probabilities', 'R10 (R18-48, R18-49)', 'stated', ''),
 ('S-prog', 'O1', 'supplied', 'A progress promise: an explicit law and issuer', 'R3 (R17-28)', 'stated requirement', ''),
 ('H-disc', 'O3', 'derived', 'UV is a scalar times VU iff the cross matrix is constant', 'handoff (M-69)', 'exact check; peer Lean cross_law', 'coherent_contact_check.py (1); joint_lean_replay.py (cross_law: propext)'),
 ('P1-cover', 'O3', 'derived', 'Double cover: disjoint lifts anticommute, conjugations commute', 'P1', 'study replay', 'coherent_contact_check.py (2), (3)'),
 ('P1-blind', 'O3', 'countermodel', 'Conjugation-only probes cannot see the relative sign', 'P1 (M-73)', 'written', ''),
 ('P1-read', 'O3', 'derived', 'With the supplied reference the sign is read with no probability; F09 defect = P', 'P1', 'written', 'coherent_contact_check.py (6): the F09 example only; the two-sector readout was checked by the ledger lane, not here'),
 ('P2-kernel', 'O3', 'derived', 'Kernel {+1,-1} iff disjoint or equal shared coefficient (simple graph, fixed lifts, real coefficients)', 'P2 (M-78)', 'study replay', 'coherent_contact_check.py (4): all 15,625 charts'),
 ('P2-graded', 'O3', 'derived', 'Disjoint contacts compose by a graded (Clifford) law', 'P2', 'written, study replay', 'coherent_contact_check.py (5)'),
 ('P2-dim', 'O3', 'derived', 'A linear realization needs dimension at least 2^floor(k/2) (a faithful one, for odd k, twice that)', 'P2 (M-80)', 'written proof (standard)', ''),
 ('silent', 'O3', 'control', 'Negative control: silent sides (all-zero cross matrix) carry no sign', 'handoff (M-70)', 'stated', 'coherent_contact_check.py (1): M = 0 gives UV = VU'),
 ('C09-mark', 'O3', 'derived', 'One marked central sector fixes all eight twists (pointed model, v6 spin lift, specified compactification)', 'C09', 'written (cohomology and categorical steps); Wall.lean formalizes the readout algebra only', 'partly: Wall.lean\'s five local lemmas compile here with no axioms; the categorical steps are not in Lean'),
 ('C09-blind', 'O3', 'countermodel', 'A grade-only observer can miss C76 for its whole history', 'C09 (M-82)', 'written; native', ''),
 ('R9-pair', 'O3', 'countermodel', 'In one supplied transport model, pairwise compatibility of three roles does not give a joint solution', 'R9 (R18-47)', 'written, enumeration', ''),
 ('R6-sign', 'O3', 'derived', 'A round can keep sign and label while losing history', 'R6 (R17-46)', 'written; Lean reported', ''),
 ('R3-force', 'O3', 'derived', 'Forced on a record iff fibre attained and answer constant', 'R3 (R17-26)', 'written; Lean Seam reported', ''),
 ('O1-happen', 'O1', 'countermodel', 'No evidence and no testable rule force a next act', 'framework step 274 (Happen.lean)', 'Lean', 'joint_lean_replay.py (no_evidence_forces_a_next)'),
 ('R1-adv', 'O1', 'countermodel', 'Selection without priority, but no advance', 'R1 (R18-01)', 'written; search', ''),
 ('R1-tenth', 'O1', 'countermodel', 'No tenth act in both rank-eight worlds', 'R1 (R18-02, R18-23)', 'Lean with native_decide', ''),
 ('R2-repl', 'O2', 'countermodel', 'A permanent equal-profile replacement of the whole source and its monitor defeats every internal test', 'R2 (R18-33)', 'written; native reported', ''),
 ('R4-subst', 'O2', 'countermodel', 'Value-only queries cannot identify the source under substitution', 'R4 (R16-12)', 'written; native controls reported', ''),
 ('R11-id', 'O2', 'countermodel', 'Native .obl cannot certify width and endpoint identity', 'R11 (R18-38)', 'written', ''),
 ('R5-conv', 'O4', 'derived', 'Equal shares on connected, told-apart families (>3 meanings)', 'R5 (R17-01); Settle; EveryRound', 'written; Lean steps and limit', 'joint_lean_replay.py (Settle steps); ratio_potential_check.py'),
 ('R5-any', 'O4', 'countermodel', 'One act at a time without lower-partner checks: any limit law', 'R5 (R17-05)', 'written', ''),
 ('R6-hist', 'O4', 'countermodel', 'Unrestricted history is impossible at finite capacity', 'R6 (R17-42)', 'written', ''),
 ('prices', 'O4', 'price', 'Prices in supplied models: 2^r+1, 2^n(h+1), b[N+(M-1)d], 13/17/20', 'R4, R11, R7, R8', 'written; Lean parts', ''),
 ('R10-comp', 'O4', 'price', 'At a fixed seal, separate optima compose iff the success regions share a supporting distribution', 'R10 (R18-49)', 'written; rational computation', ''),
 ('Q', 'all', 'countermodel', 'Primitive closure (handoff question): not forced by the existing primitives', 'this audit (join)', 'one countermodel per obligation', 'rechecked here for O1 (Lean) and O3 (own code); O2 and O4 reported'),
 ('Q-join', 'all', 'open', 'Whether the minimal supplies compose: open; partial compositions in supplied models', 'this audit; dawn (R24-36, R25-14, R24-38, R25-35)', 'open', ''),
]
EDGES = [('S-lift', 'P1-cover'), ('S-acc', 'P1-cover'), ('S-amb', 'H-disc'), ('H-disc', 'P1-cover', 'restricts'), ('H-disc', 'silent'), ('P1-cover', 'P2-kernel'), ('P1-cover', 'P2-graded'),
         ('P2-graded', 'P2-dim'), ('S-lin', 'P2-dim'), ('P1-cover', 'P1-blind'), ('S-ref', 'P1-read'), ('P1-blind', 'P1-read'), ('S-c09', 'C09-mark'),
         ('O1-happen', 'Q'), ('R1-adv', 'Q'), ('R1-tenth', 'R1-adv'), ('R2-repl', 'Q'), ('R4-subst', 'Q'), ('S-iss', 'prices'), ('R11-id', 'Q'), ('S-chart', 'prices'),
         ('S-proc', 'R5-conv'), ('R5-any', 'Q'), ('P1-blind', 'Q'), ('C09-blind', 'Q'), ('R6-hist', 'Q'), ('S-prob', 'R10-comp'), ('R9-pair', 'Q-join', 'analogy'),
         ('Q', 'Q-join'), ('prices', 'Q-join'), ('R10-comp', 'Q-join')]
# the lanes' replies to the handoff (Jan 1, "dawn round"; readers R20 to R26): one key record each
DAWN = [
 ('Chat casually in this fork', 'relational-origin', 'e0c7d2751', 'R25-05', 'Every absent implication among these predicates has a row falsifying it.', {'O1': 'C', 'O2': 'C', 'O3': 'C'}),
 ('Review math and physics plugins', 'observer-composition (Report 43)', '72a4c563a', 'R22-14', 'Thus an independent physical witness that remembers which arm was taken can defeat the intended comparator.', {'O2': 'C', 'O3': 'S'}),
 ('obl research', 'fork-beal', 'b2f029225', 'R25-48', 'A single word-valued native term, even at arbitrarily padded width, cannot implement the K4 parent action on a comparison-faithful rooted encoding.', {'O3': 'C'}),
 ('go ahead and boot up and familiarize with the obelisk work', 'shared-boundary (Blueprints 21, 22)', 'aa2bd2e08', 'R21-12', 'An interleaving receipt, or an equivalent joint measurement, is indispensable.', {'O2': 'C', 'O3': 'S'}),
 ('entropy', 'entropy (Reports 38, 39)', '0d69b63de', 'R20-02', 'The empirical birth law converges to the uniform completed-expression law if and only if both tests pass.', {'O4': 'D'}),
 ('hidden return', 'hidden-return (Report 20)', 'e2c9311ee', 'R24-44', 'The actual square cannot generate a pure relative minus sign with one fixed signed representative per live grade and positive exchange of the two parents.', {'O3': 'C'}),
 ('Check What to Pursue Next', 'integrative (Integration 21, 22)', 'd1683268c', 'R25-28', 'This statement needs linear combination and an accessible zero distinction. It needs no probability, scalar product or pre-existing occurrence law.', {'O3': 'S'}),
 ('Review Codex Sessions', 'shared-evidence (new branch)', 'cf2eac38b', 'R23-72', 'With an unbound sensor that moves with the copy the price is infinite.', {'O2': 'P'}),
 ('Review Symmetry and Entropy Papers', 'frontier-symmetry (paper 13)', '2897ceb24', 'R20-32', 'no dimension-independent testing depth works for the joint task of verifying that the complete signed action with role parity determines the literal under all compositions and reversals.', {'O3': 'C'}),
 ('Ground in Obelisk research', 'pairfold-arithmetic (paper 13)', '468dae888', 'R20-42', 'One such operand suffices even when only positive sums may be formed after obtaining it. This assertion concerns expressible grades and their producing hits. It does not assert that their physical ports are present.', {'O3': 'D'}),
 ('Review attached file (10, 11); nine-role gate (12)', 'correspondences (10 to 12)', 'c81cebcb7', 'R23-10', 'The primitives determine the relevant central pair and compute the signed dual. They do not independently bind either to installed hardware.', {'O2': 'C', 'O3': 'D'}),
 ('Papers', 'papers-cross (Papers 11, new branch)', '1bf0a661d', 'R23-51', 'Two contacts admit opposite literal words of the same multiset and identical full signed effect exactly when the cross map has binary rank one.', {'O3': 'D'}),
 ('Explain current state and priorities', 'open-exploration (Finster 119 to 126)', 'a6b90b8cc', 'R26-92', 'This is a countermodel to determining contact composition by the geometric labels, even supplemented by the two internal hits in each rank.', {'O3': 'C'}),
 ('(coordinating lane)', 'joint-acquisition-frontier (Jan 1 notes)', '2f2a5a5c5', 'R24-42', 'This proves exactly ten usable roles (one paid extra witness) in this terminal-only current invariant-product observation menu, for the preannounced target.', {'O3': 'P'}),
 ('claude/obelisk-framework-walkthrough', 'framework (closure audit, steps 278 to 286)', '35ed93aaf', 'R26-03', 'None of this depends on c. But the literal sign is +1 for c = 0 and −1 for c = 1.', {'O3': 'C'}),
 ('claude/lincoln-primitive-closure-20270101', 'Lincoln lane (merged into the framework walkthrough)', '35ed93aaf', 'R26-24', 'No law that treats the two makers alike depends on it.', {'O3': 'C'}),
 ('claude/obl-language-walkthrough', 'obl-language (later scoped to parents that are questions, R51-28)', '6f099f1d6', 'R26-74', 'So no new primitive is needed for what the lift does.', {'O3': 'D'}),
 ('claude/charming-lamport-jwhw0a', 'Beal pick-up (joint closure)', '90f560d8b', 'R26-65', 'retrieving which order occurred needs a coherent reference exactly when M is all one.', {'O3': 'D'}),
 ('claude/obelisk-algorithm-walkthrough', 'the shared proof ledger', 'aa0f78587', 'R26-84', 'Take two histories with the same native state and opposite literal sign (ab and ba, or a·b and a*·b).', {'O2': 'C', 'O3': 'C'}),
 ('claude/turok-files', 'turok (Common 8, 9)', '4e4757ef9', 'R22-33', 'an order record between silent sides can only be supplied.', {'O3': 'S'}),
]
NODES += [
 ('D-fixture', 'O3', 'countermodel', 'Jan 1: the actual rank-eight cycle is not the independent chart (marks sum to zero); an all-one profile chart at rank eight with a supplied witness', 'dawn (R21-07, R23-53, R23-12; R25-06)', 'written; arithmetic; the lanes read each other', ''),
 ('D-order', 'O3', 'derived', 'Jan 1: given the cross matrix the phase is fixed; the order is the missing datum', 'dawn (R22-32, R22-33)', 'written', ''),
 ('D-oddring', 'O3', 'derived', 'Jan 1: in a supplied signed lift, same hits can give opposite signs exactly on an odd ring, for a suitable start (from a fixed start on a chordless odd ring with no other actors: readings not all zero, of even weight)', 'dawn (R26-99; R24-33); midday (R35-31)', 'Lean (reported) and written', ''),
 ('D-rank1', 'O3', 'derived', 'Jan 1: opposite words with the same effect exactly at binary rank one (signed-lift hypotheses)', 'dawn (R23-51, R24-46)', 'written, replay', ''),
 ('D-least', 'O3', 'price', 'Jan 1: least additions in their models: interleaving receipt; retained child (ten roles); one act and one read bit; carrier (13 places on the bank)', 'dawn (R21-12, R23-41, R23-42, R26-13, R23-24, R23-45)', 'written, in supplied menus', ''),
 ('D-charge', 'O3', 'countermodel', 'Jan 1: charge-one wall: no scalar quarter turn from positive contacts; missing axes unreachable', 'dawn (R24-49, R25-10)', 'written', ''),
 ('D-shift', 'O2', 'price', 'Jan 1: in the local comparison model, shifts orthogonal to the square cost n-4 questions; clones stay invisible', 'dawn (R21-23, R21-24)', 'written', ''),
 ('D-excl', 'O2', 'countermodel', 'Jan 1: no built-in word grants the exclusivity a repair needs', 'dawn (R22-15)', 'written', ''),
 ('D-stop', 'O1', 'countermodel', 'Jan 1: axiom-free restatement (R25-02) and a written bridge (R26-05)', 'dawn (R25-02, R26-05)', 'Lean (reported); written', ''),
 ('D-exp', 'O4', 'open', 'Jan 1: completed measure derived where nothing is undone; the experienced measure is not derived', 'dawn (R26-07, R21-30, R24-37)', 'written', ''),
 ('D-indep', 'all', 'countermodel', 'Jan 1: at one cut, advance, payment, reference and comparison separate, except two definitional implications (no measure)', 'dawn (R25-05)', 'written, one model', ''),
 ('D-clash', 'all', 'countermodel', 'Jan 1: in one model a kept arm record defeats the comparator unless its work is compensated (R22\'s reading: a clash)', 'dawn (R22-14)', 'written, one model', ''),
 ('D-nobound', 'O3', 'countermodel', 'Jan 1: no fixed word length certifies literal descent (a global test exists); six calls for the fair label', 'dawn (R20-32, R20-31)', 'written', ''),
]
EDGES += [('D-fixture', 'H-disc', 'restricts'), ('D-rank1', 'H-disc', 'refines'), ('D-order', 'P1-read', 'refines'), ('D-oddring', 'P1-blind', 'refines'), ('D-least', 'Q-join', 'agrees'), ('D-charge', 'Q', 'agrees'),
          ('D-shift', 'Q', 'agrees'), ('D-excl', 'Q', 'agrees'), ('D-stop', 'O1-happen', 'agrees'), ('D-exp', 'R5-conv', 'refines'), ('D-stop', 'Q', 'agrees'), ('D-exp', 'Q', 'agrees'), ('D-indep', 'Q-join', 'agrees'), ('D-clash', 'Q-join', 'agrees'), ('D-nobound', 'Q-join', 'analogy')]
# later on Jan 1 (morning round; readers R27 to R31)
MORNING = [
 ('Review math and physics plugins (and the Jan 1 handoff dae901c9)', 'observer-composition (Report 44; O2: R28-04)', 'eef5118bd', 'R28-14', 'On the original-eight gate, specifying every actual signed target update, its inverse, the charge law, involutive pulses and a fixed signed reference still allows **two different relative phase tables**.', {'O2': 'C', 'O3': 'C'}),
 ('go ahead and boot up (and dae901c9)', 'shared-boundary (Blueprints 23, 24)', 'c1f933a58', 'R27-33', 'F22 gives the update on admitted interactions and leaves issuance open.', {'O1': 'C', 'O2': 'C'}),
 ('entropy (Report 40: ORIGINAL-EIGHT-TERMINAL-WITNESS; Report 41: dae901c9; Report 42: ALGORITHM-FIRST-NEXT-WAVE)', 'entropy (Reports 40 to 42)', '2f3426e25', 'R29-14', 'No occurrence law follows from the allowed words.', {'O4': 'O'}),
 ('Chat casually in this fork', 'relational-origin (Origin 71 to 75)', 'd633ebf51', 'R30-08', 'Perfect decoding of the relative sign still cannot establish a transfer on a bypassable route.', {'O1': 'C', 'O2': 'C', 'O3': 'D'}),
 ('Review attached file', 'correspondences (13)', '04bfd8876', 'R30-19', 'It does not derive covariance from the grade dictionary. The already signed `enact` product satisfies it on supplied words.', {'O3': 'S'}),
 ('Check What to Pursue Next (and dae901c9)', 'integrative (Integration 23, 24; the join: R30-32)', '71685c98a', 'R30-33', 'One can demand an actually joint act by specification. No truth table establishes this premise on a physical substrate.', {'O1': 'C', 'O2': 'C'}),
 ('claude/obelisk-framework-walkthrough (with Lincoln and Ellis)', 'framework (steps 290 to 298; Lincoln round 48, narrowed at midday: R32-13)', 'd4a6a8109', 'R31-06', 'No minus is there just when all acts keep to one line of who is named first:', {'O3': 'D'}),
 ('claude/obelisk-algorithm-walkthrough', 'the shared proof ledger (section K; this is row K5, the rank-eight square; PairFold: M-102)', '0915b4252', 'R31-30', 'So the cover\'s premise (real unit lifts of involutive parents) is not met by the actual receipts under any resident-uniform structure.', {'O3': 'C'}),
 ('claude/obl-language-walkthrough', 'obl-language (morning condition: lines differ, R28-28; at midday: lines of different grade, stated for independent grades, R33-12, R33-13; later scoped to parents that are questions, R51-28)', '444d25776', 'R28-27', 'So the two orders can differ by exactly a sign only when the sides share exactly one port.', {'O3': 'D'}),
 ('(coordinating lane)', 'joint-acquisition (11 notes)', 'a1bac9a87', 'R30-37', 'Three such children are sufficient by majority and necessary even granting all current terminal closed products, within the original nine-role grade bank plus k genuine retained ordered-product births.', {'O3': 'P'}),
]
NODES += [
 ('L-batteryK', 'O3', 'countermodel', 'Later Jan 1: ledger section K: no actual fixture supplies the cover\'s premises as they stand (square: K5; PairFold: lifts do not commute, K8; 512-phase: open); E6 derived', 'morning (R31-30, M-102, R31-32, R31-33, R29-31)', 'Lean rows, script, native under the ledger\'s evaluator (reported)', ''),
 ('L-signevent', 'O1', 'countermodel', 'Later Jan 1: on a bypassable route a perfect sign reading does not establish the act or the source', 'morning (R30-08, R31-12)', 'written; Lean (reported)', ''),
 ('L-covar', 'O3', 'supplied', 'Later Jan 1: the sign read needs the child\'s sign to depend on its parent\'s; not derived from the grade dictionary', 'morning (R30-19)', 'written', ''),
 ('L-tables', 'O3', 'countermodel', 'Later Jan 1: with every signed update and a fixed reference, two phase tables remain (one model)', 'morning (R28-14, R28-15)', 'written; scripts; Lean for the reduction', ''),
 ('L-issue', 'O1', 'countermodel', 'Later Jan 1: the bare gate cannot authenticate a silent comparison; F22 leaves issuance open', 'morning (R27-03, R27-33)', 'written; Lean parts (reported)', ''),
 ('L-nooccur', 'O4', 'open', 'Later Jan 1: no occurrence law follows from the allowed words', 'morning (R29-14)', 'written', ''),
 ('L-nocomp', 'all', 'countermodel', 'Later Jan 1: no scalar composition rule on separate minima; three lift requests clash, any two can be met (one model)', 'morning (R30-32, R28-06)', 'written; Lean (reported)', ''),
]
EDGES += [('L-batteryK', 'H-disc', 'restricts'), ('L-signevent', 'Q', 'agrees'), ('L-covar', 'P1-read', 'refines'), ('L-tables', 'P1-read', 'refines'),
          ('L-issue', 'Q', 'agrees'), ('L-nooccur', 'Q', 'agrees'), ('L-nocomp', 'Q-join', 'agrees')]
# midday of Jan 1 (readers R32 to R35)
MIDDAY = [
 ('claude/obelisk-framework-walkthrough (with Lincoln)', 'framework (steps 302, 306)', '5f94335fb', 'R32-08', 'An even share at every moment costs memory without a bound, or chance.', {'O4': 'P'}),
 ('entropy (ALGORITHM-FIRST-NEXT-WAVE)', 'entropy (Reports 42b, 42c)', '347f9d2ee', 'R34-16', 'No choice of waiting times makes every reusable cell fair.', {'O1': 'O', 'O4': 'C'}),
 ('go ahead and boot up (ALGORITHM-FIRST-NEXT-WAVE)', 'shared-boundary (Blueprint 25)', '89b0c458b', 'R34-09', 'On the abstract language with row order forgotten, no equivariant singleton root choice exists.', {'O1': 'C', 'O2': 'P', 'O3': 'P'}),
 ('Review attached file (dae901c9)', 'correspondences (14, 15)', '40883ea02', 'R35-09', '**every finite adaptive client has the same transcript on every realization**', {'O1': 'S', 'O2': 'C'}),
 ('Review Symmetry and Entropy Papers', 'frontier-symmetry (Paper 14)', '9aeae5a43', 'R35-30', 'Consequently **arity $t$ is necessary and sufficient** in this closed-test model. Sharing classical answers of many lower-arity tests does not help.', {'O3': 'P'}),
 ('claude/turok-files', 'turok (Common_10_Names)', '2be3a6f34', 'R32-25', 'Without a set of held things that adds up to nothing, the sign the order leaves is only a name.', {'O3': 'D'}),
 ('claude/obl-language-walkthrough', 'obl-language (reworded again in the afternoon, R39-29; later scoped to parents that are questions, R51-28)', '8c15be32d', 'R33-12', 'for contacts with independent grades, the two orders can differ by exactly a sign only when the contacts share exactly one port', {'O3': 'D'}),
 ('NEXT-BOUND-RELEASE (Jan 1, 00:44 UTC)', 'charming-lamport (Beal pick-up)', '2195c8425', 'R33-19', 'No read of the final bank, however complete, tells them apart.', {'O1': 'C', 'O2': 'C', 'O3': 'P'}),
 ('claude/obelisk-algorithm-walkthrough', 'the shared proof ledger (E8 in Report 19\'s coding model; F5, F7, E11)', '5916a44ce', 'R33-07', '**The bill reconciles exactly from its own stated prices.**', {'O3': 'P'}),
]
NODES += [
 ('MD-memory', 'O4', 'price', 'Midday Jan 1: in the framework lane\'s growing register, a supplied order rule keeps every share near even at every moment, against any order inside its levels, only if it reads the makers\' pasts without a bound, or uses chance (steps 302 to 306)', 'midday (R32-08, R32-05)', 'Lean for part, paper for part, a script for one condition (reported)', ''),
 ('MD-waiting', 'O4', 'countermodel', 'Midday Jan 1: on the supplied 512-phase tape, for a self-updating record that decodes the display, no waiting times make every reusable cell fair', 'midday (R34-16)', 'Lean for the general step (reported)', ''),
 ('MD-choice', 'O1', 'countermodel', 'Midday Jan 1: progress and a unique choice are separate supplies; on the abstract language with row order forgotten no equivariant single root choice exists', 'midday (R34-08, R34-09, R34-23)', 'written; Lean for the choice lemmas; native runs (reported)', ''),
 ('MD-transcript', 'O2', 'countermodel', 'Midday Jan 1: when each request returns the same value and the same visible next state, every finite adaptive client has the same transcript', 'midday (R35-09)', 'Lean, no axioms (reported)', ''),
 ('MD-arity', 'O3', 'price', 'Midday Jan 1: in one extremal family (signed operation installed) a sign spread over t blocks needs a joint read of all t', 'midday (R35-30)', 'written (reported)', ''),
 ('MD-parity', 'O2', 'supplied', 'Midday Jan 1: on a prepared chart, holds on the marker and the actor make one bit record the parity of uses; exactly one use needs a supplied never-decrease rule', 'midday (R35-20, R35-21, M-106)', 'written proof, scripts; Lean for the elementary steps (reported)', ''),
]
EDGES += [('MD-memory', 'R5-conv', 'refines'), ('MD-waiting', 'Q', 'agrees'), ('MD-choice', 'O1-happen', 'agrees'), ('MD-transcript', 'R4-subst', 'agrees'),
          ('MD-arity', 'Q-join', 'analogy'), ('MD-parity', 'O1-happen', 'refines')]
# afternoon of Jan 1 (readers R36 to R39)
AFTERNOON = [
 ('claude/obelisk-framework-walkthrough (with Ellis and Turok)', 'framework (section 14: items 1 and 2 withdrawn, item 3 corrected; steps 310, 314)', '9845b11b6', 'R36-08', 'H-all is supplied. Nothing shown so far forces it from decisions 1, 3, 4, P2 and D7.', {'O1': 'S', 'O3': 'S', 'O4': 'S'}),
 ('claude/lincoln-primitive-closure-20270101', 'Lincoln (round 48 corrected)', 'd3ab50630', 'R36-13', 'Then the sign is in the record, and nothing has to be added for it (step 100). What is supplied is that something *reads* it.', {'O3': 'S'}),
 ('entropy (NEXT-STRUCTURAL-REDUCTIONS)', 'entropy (its Report 43)', '032fcf1f3', 'R37-29', 'In particular no such joint record crosses.', {'O2': 'P', 'O4': 'P'}),
 ('go ahead and boot up (NEXT-STRUCTURAL-REDUCTIONS)', 'shared-boundary (Blueprint 26)', 'ba9faeeb1', 'R37-05', '**Theorem.** With binary quotas, one transparent prescribed cut makes fragment productivity NP-complete already on a matching.', {}),
 ('Check What to Pursue Next (NEXT-STRUCTURAL-REDUCTIONS)', 'integrative (Integration 25; the join: R38-20)', 'de92624e6', 'R38-22', 'Identical semantic outputs survive every further legal substitution. The actual past still requires its own address.', {}),
 ('obl research (ALGORITHM-FIRST-NEXT-WAVE, reader R38\'s reading)', 'fork-beal-saturation (Report 21)', '74b110733', 'R38-07', 'The minimum is **four more bits and one paid product**, simultaneously. Even with unlimited width, XOR alone fails.', {'O3': 'D'}),
 ('Review Symmetry and Entropy Papers (NEXT-STRUCTURAL-REDUCTIONS)', 'frontier-symmetry (Paper 15)', '969980674', 'R39-34', 'Conversely if the signed recipient survives and the matched closed product is readable, its sign distinguishes those two histories exactly.', {'O3': 'D'}),
 ('claude/obelisk-algorithm-walkthrough', 'the shared proof ledger (J10, section L)', '098ecbef2', 'R39-25', '**Compiler error and game loss, with paid resources.**', {'O3': 'D'}),
 ('claude/obl-language-walkthrough', 'obl-language (third wording; later scoped to parents that are questions, R51-28)', 'bbc6d86a1', 'R39-29', 'for contacts with independent grades, some choice of parents makes the two orders differ by −1 exactly when the contacts share exactly one port.', {'O3': 'D'}),
]
NODES += [
 ('AF-hall', 'O1', 'supplied', 'Afternoon Jan 1: the framework lane withdrew its claim that core decisions force progress; H-all (each two sooner or later compared, both orders as two acts) is supplied', 'afternoon (R36-03, R36-04, R36-05, R36-08)', 'written; Lean (reported)', ''),
 ('AF-signrec', 'O3', 'supplied', 'Afternoon Jan 1: given that a thing says who was first, the sign is in the record; only its reading is supplied (round 48 corrected)', 'afternoon (R36-13)', 'written', ''),
 ('AF-keptrec', 'all', 'price', 'Afternoon Jan 1: on the outward edit menu of the 512-phase packet, a truthful kept flag of each edit blocks the measure crossing (one model)', 'afternoon (R37-29)', 'written; exhaustive search (reported)', ''),
 ('AF-address', 'O1', 'price', 'Afternoon Jan 1 (placed under O1 by this audit; the records carry no obligation tag): the actual past needs its own address: 820, 292 or 28 label values with 0, 1 or 20 label-dependent replays of a supplied block (a fixed panel needs 299)', 'afternoon (R38-14, R38-22)', 'written; Lean for the counting step only, with the bank\'s counts as inputs (reported)', ''),
 ('AF-kept15', 'O3', 'derived', 'Afternoon Jan 1: Paper 15\'s sign read needs a retained recipient or a matched reference, and a readable closed product', 'afternoon (R39-09, R39-34, R39-07)', 'written (reported)', ''),
]
EDGES += [('AF-hall', 'O1-happen', 'agrees'), ('AF-signrec', 'P1-read', 'refines'), ('AF-keptrec', 'Q-join', 'agrees'), ('AF-address', 'O1-happen', 'refines'), ('AF-kept15', 'P1-read', 'agrees')]
# evening of Jan 1 (readers R40 to R45)
EVENING = [
 ('NEXT-DISCOVERY-AND-CERTIFICATION (new math stuff)', 'observable-act (new lane)', '0a2786361', 'R45-18', 'A progress law or trusted issued-act coupling remains an additional premise.', {'O1': 'S', 'O3': 'P'}),
 ('names no note (continues the Review Codex Sessions lane)', 'source-continuity (new lane)', '3301c195d', 'R45-02', 'The primitives alone cannot force continuity of a physical source. The smallest positive example uses two roles in rank two.', {'O2': 'C'}),
 ('NEXT-DISCOVERY-AND-CERTIFICATION (reducibility)', 'force-discovery (new lane)', '8826cd1a5', 'R45-30', 'No policy-free algorithm follows from the ontology alone.', {}),
 ('Review math and physics plugins (dae901c9)', 'observer-composition (Report 45)', '6b5d4dd87', 'R41-15', 'For any policy depending on all previous visible replies, couple identical requests.', {'O2': 'C', 'O3': 'C'}),
 ('claude/obelisk-framework-walkthrough (with Lincoln and Ellis)', 'framework (steps 244, 248, 318; Ellis runs 81, 82)', '0a1a07788', 'R40-03', 'So it never tells V = −U from V = U.', {'O1': 'S', 'O3': 'C', 'O4': 'S'}),
 ('entropy (its Report 44)', 'entropy (Report 44)', '5c6391e33', 'R42-12', 'This is a geometric information cost of enforcing balance. An observer denied those states can retain the original ambiguity.', {'O3': 'P', 'O4': 'P'}),
 ('Chat casually in this fork', 'relational-origin (Origin 76, 77; O1 countermodel: R43-11)', 'e3ae07159', 'R43-06', '**Theorem 1.** Under P, every admissible finite sequence leaves W continuously unchanged iff every initially hot resident is exposed.', {'O1': 'C', 'O2': 'D'}),
 ('Check What to Pursue Next', 'integrative (Integration 26)', '93a9ec576', 'R43-27', 'Thus 22 total contacts and 18,224 stops cannot coexist. This rules out combining even two sharp scalar optima on exactly the same interface.', {'O2': 'P'}),
 ('hidden return', 'hidden-return (21)', '16c7848fb', 'R43-36', 'Swapping the provider while retaining the tap leaves every public cut intact.', {'O2': 'C'}),
 ('Ground in Obelisk research', 'pairfold-arithmetic (paper 14 boundary)', '2e93c7437', 'R44-20', 'Then for every finite adaptive returning or nonreturning protocol the four answers have identical ordinary transcripts.', {'O2': 'C', 'O3': 'C'}),
 ('NEXT-BOUND-RELEASE', 'charming-lamport (Beal pick-up, E6)', '55ac57787', 'R44-35', '**Reads cannot buy history, and a record cannot buy the source.**', {'O1': 'P', 'O2': 'P'}),
 ('Review Symmetry and Entropy Papers', 'frontier-symmetry (paper 16)', 'cda60b132', 'R44-13', '**The uniform-minus problem is closed at every star size and layer in the total-call model.** The last independent relation is a separate problem.', {'O3': 'P'}),
 ('Review attached file', 'correspondences (16)', '3d2b07729', 'R43-14', '**One extra bit can turn the pulse in Correspondences 15 into a check of its own working conditions.** We can remove both assumed holds and the assumed monotonicity from the acceptance test. We cannot remove the need for observations of actual versions extending through handoff.', {'O2': 'D'}),
 ('(coordinating lane: NEXT-DISCOVERY-AND-CERTIFICATION and result notes)', 'joint-acquisition', '9482c83c9', 'R44-02', 'nevertheless not even the first nontrivial one-product extension can be uniquely determined equivariantly by the intrinsic demand and free observations.', {}),
 ('claude/obelisk-algorithm-walkthrough', 'the shared proof ledger (E11, F7 derived; F8 open then, derived at 0aba421ca, R53-37)', '4e55549d9', 'R44-30', '**Seven turns are necessary for the full extension** (the m + 2 case), checked exhaustively on all 1,024 inputs:', {}),
]
NODES += [
 ('EV-progress', 'O1', 'supplied', 'Evening Jan 1: a progress law or trusted issued-act coupling remains an added premise (observable-act)', 'evening (R45-18, R45-10)', 'a scope statement and an exhaustive script (reported); no Lean at this head', ''),
 ('EV-continuity', 'O2', 'countermodel', 'Evening Jan 1: the primitives alone cannot force continuity of a physical source (two roles, rank two; no copy needed)', 'evening (R45-02, R45-06)', 'written proof; small Lean lemmas (reported)', ''),
 ('EV-attach', 'O3', 'countermodel', 'Evening Jan 1: the sign is computable by unsigned turns on offered inputs, with supplied settings and orientation, but granting two lift models no adaptive unsigned policy tells their phase tables apart (one model)', 'evening (R41-08, R41-15)', 'written proofs; Lean for the gate\'s sufficient conditions and for the projected mixer (reported)', ''),
 ('EV-balance', 'O4', 'price', 'Evening Jan 1: enforcing balance on every walk costs the observer ambiguity; a sign-tracking credit cannot balance every walk (one model)', 'evening (R42-12, R42-14, R42-10)', 'written; Lean for the graph steps (reported)', ''),
 ('EV-adds', 'all', 'price', 'Evening Jan 1: reader R44\'s reading: in two single-model cases source identity adds to the sign, and to an occurrence record, at a summed price', 'evening (R44-20, R44-21, R44-35)', 'written counts; PairFold\'s policy lemma in Lean and its native controls, the Beal count by script (reported)', ''),
 ('EV-clash', 'all', 'price', 'Evening Jan 1: two price optima of one service cannot both be met; a joint parity check cannot certify its parts (single models)', 'evening (R43-27, R41-17)', 'written (reported)', ''),
]
EDGES += [('EV-progress', 'O1-happen', 'agrees'), ('EV-continuity', 'R4-subst', 'agrees'), ('EV-attach', 'P1-read', 'refines'), ('EV-balance', 'Q', 'agrees'), ('EV-adds', 'Q-join', 'agrees'), ('EV-clash', 'Q-join', 'agrees')]
# late evening of Jan 1 (readers R46 to R51)
LATE = [
 ('NEXT-DISCOVERY-AND-CERTIFICATION (new math stuff)', 'observable-act (progress under a supplied law)', 'eeb234717', 'R47-15', 'With N steps, storage C and loss allowance L, the exact guarantee is S > N−1+2C+L. A deliberate stall at equality defeats a weak inequality.', {'O1': 'S', 'O3': 'S'}),
 ('Review Codex Sessions (child of source-continuity)', 'continuation (new lane)', '7d38eda27', 'R47-02', 'A particular material occupant need never occur in the state description.', {'O2': 'C'}),
 ('hidden return', 'hidden-return (22)', 'ccdeb8214', 'R50-26', '**Theorem.** With at most eight effective writes after entry, a final grade triple $(X,Y,Z)=(7,122,58)$ forces the circuit $o,m,h,n,o$.', {'O2': 'D', 'O3': 'D'}),
 ('Chat casually in this fork', 'relational-origin (Origin 78, 79)', '70a9dba33', 'R50-05', '**Otherness and lawful composition do not force a refusal to persist at the same two roles.**', {'O2': 'C'}),
 ('claude/obelisk-framework-walkthrough (with Lincoln and Turok)', 'framework (steps 252, 256, 326, 334; Turok converse; step 268 later answers 256\'s open line no, by a written reading, R52-21)', '049c34e3a', 'R46-05', 'As the primitives stand, the literal action would be a new primitive.', {'O1': 'C', 'O3': 'S', 'O4': 'S'}),
 ('entropy (handoff entropy section)', 'entropy (Reports 44d to 45e)', '2927c299f', 'R49-15', 'Both together leave **zero** dimensions, so equal phase frequency follows on these fixed sites even without a stochastic premise.', {'O2': 'P', 'O3': 'D', 'O4': 'D'}),
 ('Ground in Obelisk research', 'pairfold-arithmetic (paper 15)', '4ffec6012', 'R50-39', '**The fourth-root repair breaks at the very next letter.**', {'O3': 'C'}),
 ('obl research (WHOLE-BOARD priority A)', 'fork-beal-saturation (Report 23: a prescribed chain needs b bits; synchronized composition, R48-12, bears on the join by analogy)', 'ce21ee528', 'R48-14', '**Sharp loss.** Exactly $2^b$ continuation classes remain. The largest class contains $2^{\\lfloor b^2/4\\rfloor}$ different intersections.', {}),
 ('Explain current state and priorities', 'open-exploration (Finster 136 to 148; at the night pins its directed proof covers 23/200 to 7/50 + 2/(5·2^35), R59-30)', '5d8a09da1', 'R48-23', '**The proposed wider interval $[23/200,3/20]$ remains open globally in this audit.**', {'O4': 'S'}),
 ('(coordinating lane)', 'joint-acquisition (closed-actor note; whole-board note)', '06d46946b', 'R51-16', '**Every subspace L of U=span(e1,...,en) has a legal positive-turn history whose entire unsigned roster returns to its initial state, whose per-ordered-role call counts are identical for every L, and whose visited target span is exactly span(x,m,L).**', {'O2': 'P', 'O3': 'P'}),
 ('claude/obl-language-walkthrough', 'obl-language (step 35 scoped; restated after its fifth review, R53-49)', '45883b4f5', 'R51-28', 'Everything below is derived for parents that are questions.', {'O3': 'S'}),
]
NODES += [
 ('LT-progress', 'O1', 'supplied', 'Late Jan 1: progress with exact thresholds under a supplied law (hybrid model; observable-act)', 'late (R47-15, R47-17)', 'written; Lean for the finite cuts (reported)', ''),
 ('LT-occupant', 'O2', 'countermodel', 'Late Jan 1: for the addressed unsigned turn dynamics no material occupant need occur in the state description (one model); reader R47 reads identity as returning only with an extra permission or output', 'late (R47-02, R47-04, R47-07, R47-10)', 'written (reported)', ''),
 ('LT-budget', 'O2', 'derived', 'Late Jan 1: given a supplied installation, menu, terminal occasion and a work budget of eight writes, terminal grades force which live version acted on each witness (a dependence order, not the bearer); the budget cannot be enforced passively (one model)', 'late (R50-26, R50-27, R50-32, R50-33)', 'written; Lean for the passive-observer obstruction (reported)', ''),
 ('LT-newprim', 'O3', 'supplied', 'Late Jan 1: as the primitives stand, the literal action would be a new primitive (step 256)', 'late (R46-04, R46-05, R46-38)', 'Lean for the act lemma; written for the rest (reported)', ''),
 ('LT-pinned', 'O4', 'derived', 'Late Jan 1: on the 512-phase fixture, given two supplied balance demands on every cycle (neither follows from the primitives) and a menu whose extra moves need not be native, no free direction is left, so the limiting phase frequencies are equal on every infinite walk (one model)', 'late (R49-15, R49-20, R49-21)', 'written proofs; exhaustive scripts (reported)', ''),
]
EDGES += [('LT-progress', 'O1-happen', 'refines'), ('LT-occupant', 'R4-subst', 'agrees'), ('LT-budget', 'R4-subst', 'refines'), ('LT-newprim', 'P1-read', 'refines'), ('LT-pinned', 'Q-join', 'refines')]
# night of Jan 1 to 2 (readers R52 to R61)
NIGHT = [
 ('NEXT-TEN-RESTORED-FRONTIERS, dispatch 9, by name', 'framework (midnight foundation, symmetry law, steps 260 to 272 and 338 to 362; with Ellis runs 86 to 88 and Turok Common_14)', 'c145f534e', 'R52-05', 'What is still supplied is that the expressions send at all, and go on.', {'O1': 'S', 'O3': 'S', 'O4': 'S'}),
 ('claude/lincoln-primitive-closure-20270101', 'Lincoln (round 55, caught out; round 56, the midnight audit; round 57, who acts)', 'b97c16225', 'R53-02', 'So if a rule leaves room for all of it, then all that those inside can ever find wrong of it, one or many, is who may act with whom', {'O1': 'S', 'O4': 'S'}),
 ('claude/obelisk-algorithm-walkthrough', 'the shared proof ledger (F8 derived; row 106; section M, whose numerical M5 note was withdrawn after the pins)', '0aba421ca', 'R53-45', 'The literal sign in polynomial time, for any number of marks.', {'O3': 'P'}),
 ('claude/obl-language-walkthrough', 'obl-language (step 35 restated after its fifth review; steps 36 to 38, revised after the pins)', '0c8d741f4', 'R53-49', 'Either way, on the actual fixtures, that parents are questions is a supplied signed structure.', {'O3': 'S'}),
 ('NEXT-TEN-RESTORED-FRONTIERS item 5, by content (Report 23; Reports 24 to 26 follow it)', 'hidden-return (23 to 26)', '257192600', 'R55-12', 'Nor can the terminal state certify actual chronology.', {'O2': 'C', 'O4': 'S'}),
 ('Chat casually in this fork (the restored charter\'s row for this lane, by content)', 'relational-origin (Origin 80 to 84)', '367df332e', 'R55-38', 'In the installed example this distinction costs exactly **one trit over the signed target**, and can be kept directly in two existing, changing operands. No record of the word is necessary.', {'O1': 'C', 'O2': 'P', 'O3': 'D'}),
 ('NEXT-TEN-RESTORED-FRONTIERS section 3 (Blueprint 31 by name, 30 by content; 29 continues its own line)', 'shared-boundary (Blueprints 29 to 31)', '99d7d10da', 'R56-14', 'No rule supplies chronology, stable private storage, availability or a physical cast.', {'O1': 'S', 'O2': 'S'}),
 ('Ground in Obelisk research', 'pairfold-arithmetic (papers 16, 17)', '1ae351cc5', 'R56-45', 'For the six mounted rank-eight panels on **all** ambient targets, the minimum common reversible controller has exactly **eight indices** plus sign.', {'O3': 'P'}),
 ('NEXT-TEN-RESTORED-FRONTIERS section 6 (lane 6, by name)', 'observer-composition (Observer 46, 47)', 'd0ab0f07c', 'R57-18', 'The phase reference is distributed across the two moving operands.', {'O2': 'C', 'O3': 'D'}),
 ('names no note (the joint lane files it under the session new math stuff)', 'observable-act (fourth and fifth studies)', 'f3f5749ee', 'R57-52', 'Every infinite legal sequence updates every fixed site infinitely often iff G is infinite.', {'O1': 'S', 'O2': 'P', 'O3': 'P'}),
 ('NEXT-TEN-RESTORED-FRONTIERS item 2 (obl research), by content', 'fork-beal-saturation (Reports 24 to 26)', '50d438997', 'R58-08', 'These four observations determine sign and do not identify the earlier spelling.', {'O2': 'C', 'O3': 'P'}),
 ('NEXT-TEN-RESTORED-FRONTIERS item 1 (entropy), by content', 'entropy (Reports 46, 47; the transport countermodel and its one-comparison price, R58-37, R58-39)', 'b672bc98c', 'R58-38', 'Both stocks survive, every signed cell changes from zero to $-4$.', {'O2': 'C', 'O4': 'S'}),
 ('Review Symmetry and Entropy Papers', 'frontier-symmetry (papers 18 to 20)', '12dec8f5f', 'R59-05', 'A sign receipt can identify a trace under the loop promise and still fail to authenticate that very promise.', {'O1': 'C', 'O3': 'P'}),
 ('Check What to Pursue Next', 'integrative (Integration 27, 28; MIP* = RE used as an external theorem)', '6b4a3ff57', 'R59-22', 'there is no algorithm separating the following two promises', {}),
 ('Explain current state and priorities', 'open-exploration (Finster 149 to 163; a directed computer-assisted proof, not in Lean; the part above 7/50 + 2/(5·2^35) still open, R59-32)', 'ce21deacd', 'R59-30', '**The price problem gives a different answer.** At every $$ 23/200\\le\\kappa\\le 7/50+2/(5\\cdot2^{35}) $$ the unique optimizer of $S+\\kappa T$ is W up to common unitary, with price $(1+9\\kappa)/80$.', {'O4': 'S'}),
 ('(coordinating lane: NEXT-TEN-RESTORED-FRONTIERS, boards and result notes)', 'joint-acquisition (41 notes)', '65a22bf09', 'R60-32', 'Consequently an anticommuting scalar monomial lift of these two commands **cannot** exist on this actual single-grade bank.', {'O1': 'P', 'O3': 'C'}),
 ('Papers', 'papers-cross (Papers 17, 18)', 'b0761fbac', 'R60-46', 'The same 527-turn binary motion admits signed behaviors that **no choice of the 527 actor signs can produce**.', {'O3': 'D'}),
 ('Review Codex Sessions (child of continuation)', 'cold-start (new lane)', '7d0803f78', 'R61-11', 'Even a perfect table scan at every cut cannot separate them.', {'O2': 'C'}),
 ('Review Codex Sessions (child of cold-start)', 'forced-joins (new lane)', 'b1f7e2ec3', 'R61-23', '**The primitives do not force passage of the relation from one separately enacted call to the next.**', {'O1': 'C', 'O2': 'C'}),
 ('Review Codex Sessions (child of forced-joins)', 'turn-closure (new lane; under a supplied closure of the allowed pairs, for two connected active banks)', '01cb11a56', 'R61-40', 'Thus a single impossible combination can force all comparisons, even the silent ones.', {'O2': 'D'}),
 ('MASTER-HISTORICAL-COMPOSITION (the joint lane\'s master handoff), then its incoming notes', 'master-unification (new lane; releases I and II)', '0de713baf', 'R61-84', 'The historical observations do **not** force a central sign.', {'O1': 'C', 'O2': 'C', 'O3': 'C'}),
]
NODES += [
 ('NT-caught', 'O1', 'supplied', 'Night Jan 1-2: in Lincoln\'s model, if a rule leaves room for all of it, inside evidence can catch only who may act with whom; progress, H-all, clocks and first-come orders can never be caught (round 55)', 'night (R53-02, R53-04, R53-08)', 'Lean for the round (reported); the five-sort table partly by hand', ''),
 ('NT-midnight', 'O1', 'supplied', 'Night Jan 1-2: in the midnight link model, where the supports agree, the end of an exhaustive run is forced and the next act is not; that expressions send at all and go on stays supplied', 'night (R52-02, R52-03, R52-05, R53-13)', 'Lean for the link model (reported); exhaustive runtime counts', ''),
 ('NT-fair', 'O1', 'derived', 'Night Jan 1-2: on a ray with a supplied gate set, initial phase pattern, write constraints and one coherent local sample per act, for serial or linearizable histories, every infinite legal sequence returns to every site iff the gate set is infinite; a separate one-seed theorem adds a uniform local rule and one seed, with reliable sampling, local commitment, bounded faults and an unbounded run of effective acts as premises; a complete stop stays possible (observable-act; one model)', 'night (R57-50, R57-51, R57-52, R57-53, R57-54)', 'written proofs; Lean for the cap arithmetic only (reported)', ''),
 ('NT-passage', 'O2', 'countermodel', 'Night Jan 1-2: the primitives do not force passage of the relation from one separately enacted call to the next; rigidity needs a supplied boundary demand or closure (forced-joins, turn-closure)', 'night (R61-23, R61-26, R61-28, R61-40, R61-43)', 'written proofs; small Lean lemmas (reported)', ''),
 ('NT-trit', 'O2', 'price', 'Night Jan 1-2: keeping which actor must answer costs exactly one trit over the signed target, in two existing operands, under a supplied lift, permissions and offers; a restored signed bank can leave three answers (Origin 80, 81; one model)', 'night (R55-38, R55-44, R55-45)', 'written proofs; Lean Factor.whole with the ordered lift as fields (reported)', ''),
 ('NT-literal', 'O3', 'supplied', 'Night Jan 1-2: an act between silent things cannot be derived (step 268, a written reading), so the literal action can only be added; the observations on the actual produced bank force no central sign (master-unification)', 'night (R52-21, R61-84, R61-85)', 'a written reading from step 256\'s Lean; a written argument (reported)', ''),
 ('NT-balance', 'O4', 'countermodel', 'Night Jan 1-2: on the 512-phase packet two preparations agree on every internal reply yet differ in the balance accounts behind the measure law; one additional comparison, given the public rank and an extra permission to see or act on the hit, is necessary and sufficient (entropy Report 46; one model)', 'night (R58-37, R58-38, R58-39)', 'exact recount by script; written induction (reported)', ''),
]
EDGES += [('NT-caught', 'O1-happen', 'agrees'), ('NT-midnight', 'O1-happen', 'agrees'), ('NT-fair', 'O1-happen', 'refines'), ('NT-passage', 'R4-subst', 'agrees'), ('NT-trit', 'Q-join', 'refines'), ('NT-literal', 'P1-read', 'refines'), ('NT-balance', 'LT-pinned', 'restricts')]
# early Jan 2 (readers R63 to R73)
JAN2 = [
 ("the lane's own map of three hard problems (audit 18, section 18)", "framework (audit 18 read in full: it lists a supplied decision as forced, R64-14; steps 276 and 366 to 378; with Ellis runs 89, 90 and Lincoln round 58)", '5c27af2f4', 'R63-03', "enactment is forced as the partial order of making (decision 3, steps 83 and 176)", {'O1': 'S', 'O4': 'S'}),
 ('claude/turok-files (merged into the framework head)', "Turok (Pauli.lean: on the two fixture forms the Pauli lifts, with a supplied phase i, meet the converse's hypotheses; Common_15_Kept)", '78f924697', 'R63-38', "`pairfold6` and `pairfold8`: on each fixture, if the two orders UV and VU act alike on every lift and the four grades do not add up to nothing, the cross matrix of `B` is constant.", {'O3': 'D'}),
 ('claude/obl-language-walkthrough', 'obl-language (steps 36 to 38 after the second review; a third review after the pins)', 'e751ea6e1', 'R64-22', "So, if the turns are real, R's lifts and the receipts' lifts are invertible in every allowed structure, and the double-cover bit follows for R.", {'O3': 'D'}),
 ('claude/obelisk-algorithm-walkthrough', 'the shared proof ledger (section M: M5 withdrawn, M8 to M11 added; a compile cost after the pins)', 'ec8442228', 'R64-35', 'A quantum-advantage claim from these primitives therefore needs two supplied premises: coherent two-sector control, and a non-real phase (or an encoding that avoids it).', {'O3': 'P'}),
 ('names no note (the lane\'s own questions)', 'observer-composition (Observer 48, 49)', '5c6077d23', 'R65-12', 'To force that last identity one needs at least one accessible distinction on each such shared positive and negative fibre.', {'O1': 'C', 'O2': 'P'}),
 ('NEXT-IDLE-WAVE item 5 (new math stuff), by pin', 'observable-act (the observable loop, sixth study)', 'aa4695564', 'R65-55', 'The stopped-prefix alternative remains. The first site can be unique while the history stays empty.', {'O1': 'C', 'O4': 'S'}),
 ('NEXT-IDLE-WAVE item 2 (go ahead and boot up and familiarize with the obelisk work), by name', 'shared-boundary (Blueprint 32)', '70c02c9b0', 'R66-28', 'Even perfect permutation control permits the empty continuation.', {'O1': 'S', 'O2': 'S'}),
 ('Ground in Obelisk research (paper 17\'s open case)', 'pairfold-arithmetic (paper 18)', '2861dd3ab', 'R66-38', 'The unrestricted minimum remains four or eight.', {'O3': 'P'}),
 ('NEXT-IDLE-WAVE item 8 (Explain current state and priorities), by pin', 'open-exploration (Finster bundle 26, Reports 164 to 173; the interval unchanged)', 'b84c0179c', 'R67-03', 'There is no proof here of the unrestricted $7/172$ bound or of a cheaper iid law.', {'O4': 'S'}),
 ('NEXT-IDLE-WAVE item 6 (obl research), by pin', 'fork-beal-saturation (Report 27)', 'ece1dbb3a', 'R67-34', 'Two fives remain at 4,453–4,454 shared binary products.', {'O3': 'P'}),
 ('NEXT-IDLE-WAVE item 1 (Unify Obelisk Foundations), by name', 'master-unification (releases III and IV; reused this deep pass\'s Theorem 1 proof)', 'b61464d7e', 'R68-14', 'A single moving reference bit repairs this.', {'O1': 'C', 'O2': 'P', 'O3': 'P'}),
 ('Review Codex Sessions (child of turn-closure)', 'full-reuse (new lane)', 'cccd56c7d', 'R68-35', 'One fixed two-role instruction gives all nine pairs across its preparations and a second application restores both inputs.', {'O2': 'C'}),
 ('Papers (the Dec 31 handoff\'s Papers section)', 'papers-cross (Papers 19)', '7692b19bf', 'R68-50', 'If permission to stop or to keep attempting misses forever is retained, neither system guarantees progress.', {'O1': 'C', 'O2': 'C'}),
 ('(coordinating lane: NEXT-IDLE-WAVE, result notes, FULL-RESEARCH-ROUTING)', 'joint-acquisition (26 commits)', '1aa2273bc', 'R69-12', 'A single supplied encoded H bridges the full charged grade algebra into a protected logical code, but the same canonical lift cannot simultaneously provide the demanded central sign and the full original eight.', {'O3': 'C', 'O4': 'S'}),
 ('Review Symmetry and Entropy Papers', 'frontier-symmetry (paper 21; paper 22 after the pins)', '1f2e2ac50', 'R69-45', 'A linear deficit or any particular sign of the correction for the worst roster remains unproved.', {'O3': 'P'}),
 ('names no note (continues Origin 80 to 84)', 'relational-origin (Origin 85, 86)', '42b3543e3', 'R69-52', 'The first act can be selected by what must survive. Its occurrence still needs a premise.', {'O1': 'C', 'O2': 'P', 'O3': 'S'}),
 ('NEXT-IDLE-WAVE item 3 (entropy), by pin', 'entropy (Report 48)', 'c1d727346', 'R70-18', 'An asymptotically conforming order is a consequence of a signal demand, never a consequence of comparing once.', {'O1': 'S', 'O4': 'S'}),
 ('hidden return (Report 26\'s open question)', 'hidden-return (27)', '2c3ba5b5f', 'R70-46', 'The occurrence law is an experimental input.', {'O4': 'S'}),
 ('NEXT-IDLE-WAVE item 4 (Check What to Pursue Next), by pin', 'integrative (Integration 29)', '00ca83bf6', 'R71-06', 'The F18 transformation itself cannot prove which physical sites shared the operation.', {'O2': 'C', 'O4': 'S'}),
 ('names no note before its first commit (two coordinating notes, by content)', 'quaternionic-descent (new lane)', '3d1d3a8c1', 'R73-05', 'This signed requirement is extra. The unsigned algorithm cannot discriminate among these f.', {'O2': 'C', 'O3': 'P'}),
]
NODES += [
 ('J2-select', 'O1', 'supplied', 'Jan 2: under supplied continuation tests, at bound one and in a supplied signed model, the first act is unique without names, while one more binary alternative per table makes both directions viable again (Origin 85, 86); one installed guard per arm leaves exactly one productive arm (Papers 19); in both, occurrence stays independent and a stop stays possible (one model each)', 'jan2 (R69-52, R69-60, R69-64, R68-48, R68-50)', 'written proofs; small Lean lemmas (reported)', ''),
 ('J2-forced', 'O1', 'supplied', 'Jan 2: the framework\'s audit 18, read in full, lists as forced that every act that can happen happens, by its decision 3, a supplied hypothesis, so this stays supplied', 'jan2 (R63-02, R63-03, R64-14)', 'a relabelling in the lane\'s map; no new proof', ''),
 ('J2-attach', 'O2', 'countermodel', 'Jan 2: in a supplied delivery model two encounters assign the roles relative to the opening orbit, but unrestricted substitution separates them from a material event; the least addition named is one accessible distinction on each shared fibre (Observer 48; one model); a simulator with the published outputs gives the same native transcript (quaternionic lane)', 'jan2 (R65-03, R65-09, R65-12, R73-51)', 'written proofs; exhaustive scripts; Lean lemmas (reported)', ''),
 ('J2-pauli', 'O3', 'derived', 'Jan 2: on the handoff\'s two fixture forms (rank 6 and rank 8) Pauli lifts with a supplied phase i meet every hypothesis of the converse, so equal action of the two orders gives a constant cross matrix there; the fixtures\' actual receipts are not shown to be these lifts (Turok)', 'jan2 (R63-38, R64-19)', 'Lean, standard axioms, with leanchecker and nanoda logs (reported)', ''),
 ('J2-univ', 'O3', 'price', 'Jan 2: because every literal coefficient is real, contacts with a supplied two-sector control and routing Hadamard close to USp or SO of 2^(k+1) for an even number of marks (universal in encoded form); all of SU needs one supplied non-real phase (the shared ledger, M8 to M11)', 'jan2 (R64-31, R64-32, R64-33, R64-35)', 'exact scripts; Lean for the induction step (reported)', ''),
 ('J2-descent', 'O3', 'countermodel', 'Jan 2: in a supplied signed model no sign table lets signed actions descend to grade words, and involutive repair breaks commutation on at least 3/7 of the silent pairs (quaternionic lane); a canonical protected lift cannot give both the demanded central sign and the full bank (coordinating lane)', 'jan2 (R73-05, R73-07, R73-12, R69-12)', 'written proofs; Lean for the ten-test identity (reported); exact scripts', ''),
 ('J2-demand', 'O4', 'supplied', 'Jan 2: on the actual eight, equal reader shares are the optimum of a declared signal or calibration demand, with exact prices for the original actors (Entropy 48, Integration 29); a declared independent redraw contracts at a certified rate (coordinating lane); one model each', 'jan2 (R70-17, R70-18, R70-21, R71-08, R71-09, R69-14, R69-17)', 'written proofs; Lean for arithmetic lemmas; exact scripts (reported)', ''),
]
EDGES += [('J2-select', 'O1-happen', 'agrees'), ('J2-forced', 'NT-midnight', 'agrees'), ('J2-attach', 'R4-subst', 'agrees'), ('J2-pauli', 'H-disc', 'refines'), ('J2-univ', 'P1-read', 'refines'), ('J2-descent', 'L-batteryK', 'agrees'), ('J2-demand', 'LT-pinned', 'agrees')]
EDGES = [e if len(e) == 3 else (e[0], e[1], 'rests') for e in EDGES]
ids = {n[0] for n in NODES}; assert all(a in ids and b in ids for a, b, k in EDGES)
# ---------------------------------------------------------------- data files
ROLE = {'D': 'derived under its supplied premises', 'C': 'countermodel', 'S': 'supplied', 'P': 'price', 'O': 'open', '': ''}
with open(os.path.join(here, 'releases.tsv'), 'w', encoding='utf8') as f:
    f.write('id\thandoff label\tlane\tcommit\theadline\tquote\trecord\tpremises\tevidence\tO1\tO2\tO3\tO4\tmissing\tnovelty\tstatus change\n')
    for r in RELEASES:
        f.write('\t'.join([r['id'], r['label'], r['lane'], r['commit'], r['headline'], r['quote'][0], r['quote'][1], r['premises'], r['evidence']] +
                [ROLE[r['roles'].get(o, '')] for o in OBL] + [r['missing'], r['novelty'], r['change']]).replace('\n', ' ') + '\n')
md = ['# The releases, one by one', '', 'Built by `build_dag.py` from its RELEASES list (the same list gives `releases.tsv`, the plates and the interactive view). '
      'Each quote is exact and names its record: R.. records are the night round\'s readers (`../backfill-20261231/readers/`), M-65 to M-83 are quotes taken by script '
      'from the handoff, the two proofs and Correspondences 09 (`../backfill-20261231/readers/M.jsonl`). "Not rerun" means I read the claim and did not run its check. '
      'Obligations: O1 progress, O2 source identity and attachment, O3 signed reference and control, O4 time and measure. *Derived under its supplied premises* means derived in the release\'s own model; no release derives an obligation from the primitives alone.', '']
for r in RELEASES:
    md += ['## %s · %s' % (r['id'], r['label']), '', '- **Lane and commit:** %s, `%s`.' % (r['lane'], r['commit']),
           '- **Result:** %s "%s" (%s)' % (r['headline'], r['quote'][0], r['quote'][1]), '- **Premises:** %s' % r['premises'], '- **Evidence:** %s' % r['evidence'],
           '- **Obligations:** %s.' % ('; '.join('%s %s' % (o, ROLE[r['roles'][o]]) for o in OBL if r['roles'].get(o)) or 'none of the four'),
           '- **Missing:** %s' % r['missing'], '- **Novelty:** %s' % r['novelty'], '- **Status change:** %s' % r['change'], '']
md += ['# The lanes\' replies to the handoff (Jan 1, dawn round)', '', 'Read by readers R20 to R26 (`../backfill-20261231/readers/`); one key record per pinned lane (the Ellis lane is read with the framework), quoted exactly; corrected after audit N16. The section *The answers, obligation by obligation* of `../BACKFILL-20261231.md` section 9, and AUDIT.md section 6, give the rest.', '',
       '| Handoff section | Lane | Head | Key result | Obligations |', '|---|---|---|---|---|']
for lab, lane, head, rid, q, roles in DAWN:
    md.append('| %s | %s | `%s` | "%s" (%s) | %s |' % (lab, lane, head, q, rid, '; '.join('%s %s' % (o, ROLE[roles[o]]) for o in OBL if roles.get(o))))
md += ['', '# Later replies (Jan 1, morning round)', '', 'Read by readers R27 to R31; one key record per lane that bears on the four obligations, quoted exactly (open-exploration and charming-lamport add nothing to them this round). The lanes read each other within minutes; four answer a later coordinating handoff of the same day (dae901c9), and the entropy lane\'s Reports 40 and 42 answer two other Jan 1 notes of the joint lane. Corrected after audit N17.', '',
       '| Handoff section | Lane | Head | Key result | Obligations |', '|---|---|---|---|---|']
for lab, lane, head, rid, q, roles in MORNING:
    md.append('| %s | %s | `%s` | "%s" (%s) | %s |' % (lab, lane, head, q, rid, '; '.join('%s %s' % (o, ROLE[roles[o]]) for o in OBL if roles.get(o))))
md += ['', '# Later replies (Jan 1, midday round)', '', 'Read by readers R32 to R35; one key record per lane, quoted exactly (the joint lane\'s midday notes price compilation inside declared grammars, one of them hidden sign bits with the sign supplied; finster-ten-words minimizes a supplied action at supplied prices, O4 supplied). The lanes read each other; the entropy lane and Correspondences 14 now pin this deep pass or this audit.', '',
       '| Handoff section | Lane | Head | Key result | Obligations |', '|---|---|---|---|---|']
for lab, lane, head, rid, q, roles in MIDDAY:
    md.append('| %s | %s | `%s` | "%s" (%s) | %s |' % (lab, lane, head, q, rid, '; '.join('%s %s' % (o, ROLE[roles[o]]) for o in OBL if roles.get(o)) or 'none of the four'))
md += ['', '# Later replies (Jan 1, afternoon round)', '', 'Read by readers R36 to R39; one key record per lane, quoted exactly (the joint lane\'s afternoon notes price compilation and same-case parity tests in declared contracts, O3 and O4 prices; the Beal pick-up\'s atlas bears on none of the four; turok-files is read in the framework row). Four lanes answer the day\'s fifth coordinating note (NEXT-STRUCTURAL-REDUCTIONS, 18:09 UTC); the lanes read each other.', '',
       '| Handoff section | Lane | Head | Key result | Obligations |', '|---|---|---|---|---|']
for lab, lane, head, rid, q, roles in AFTERNOON:
    md.append('| %s | %s | `%s` | "%s" (%s) | %s |' % (lab, lane, head, q, rid, '; '.join('%s %s' % (o, ROLE[roles[o]]) for o in OBL if roles.get(o)) or 'none of the four'))
md += ['', '# Later replies (Jan 1, evening round)', '', 'Read by readers R40 to R45; one key record per lane, quoted exactly (the Finster and Blueprint 27 changes bear on none of the four; the Beal fork, papers-cross and Turok changes price or derive O3 in supplied models and get no row of their own). A sixth coordinating note of the day (NEXT-DISCOVERY-AND-CERTIFICATION, 19:00 UTC) directs four lanes; three lanes read this deep pass first (Correspondences 16, observable-act and the coordinating lane), and paper 16 and PairFold list it among their pins.', '',
       '| Handoff section | Lane | Head | Key result | Obligations |', '|---|---|---|---|---|']
for lab, lane, head, rid, q, roles in EVENING:
    md.append('| %s | %s | `%s` | "%s" (%s) | %s |' % (lab, lane, head, q, rid, '; '.join('%s %s' % (o, ROLE[roles[o]]) for o in OBL if roles.get(o)) or 'none of the four'))
md += ['', '# Later replies (Jan 1, late-evening round)', '', 'Read by readers R46 to R51; one key record per lane, quoted exactly (the Beal pick-up is number theory outside the four; Blueprint 28, force-discovery, paper 17 and observer-composition price, derive or restate O1 to O4 items in supplied models and get no row of their own). The coordinating lane\'s whole-board note read this audit before restating its verdict; Report 22, paper 15, paper 17 and the entropy lane list this deep pass among their pins, and Report 23 answers the board note that read it.', '',
       '| Handoff section | Lane | Head | Key result | Obligations |', '|---|---|---|---|---|']
for lab, lane, head, rid, q, roles in LATE:
    md.append('| %s | %s | `%s` | "%s" (%s) | %s |' % (lab, lane, head, q, rid, '; '.join('%s %s' % (o, ROLE[roles[o]]) for o in OBL if roles.get(o)) or 'none of the four'))
md += ['', '# Later replies (Jan 1 to 2, night round)', '', 'Read by readers R52 to R61; one key record per lane, quoted exactly (the Beal pick-up is number theory and an F18 price outside the four, with one credit corrected; force-discovery prices the Blueprint word sign on a supplied controller and gets no row of its own; the Ellis and Turok heads are read in the framework row). A seventh coordinating note of Jan 1 (NEXT-TEN-RESTORED-FRONTIERS, 21:12 UTC) proposes a dispatch for each of ten sessions; three studies answer it by name and four by content. The coordinating lane read this deep pass at version 111 and the Jan 1 candidates, master-unification read the candidates, and hidden-return, Observer 46 and 47, PairFold, papers 18 to 20 and the entropy lane list this deep pass among the branch heads they record. Steps 36 to 38 of obl-language and section M of the ledger were revised after the pins (`../BACKFILL-20261231.md` section 15).', '',
       '| Handoff section | Lane | Head | Key result | Obligations |', '|---|---|---|---|---|']
for lab, lane, head, rid, q, roles in NIGHT:
    md.append('| %s | %s | `%s` | "%s" (%s) | %s |' % (lab, lane, head, q, rid, '; '.join('%s %s' % (o, ROLE[roles[o]]) for o in OBL if roles.get(o)) or 'none of the four'))
md += ['', '# Later replies (Jan 2, early morning)', '', 'Read by readers R63 to R71 and R73; one key record per lane, quoted exactly (the Ellis head and Lincoln round 58 are read in the framework row; the Beal pick-up is an F18 price, force-discovery an engineering interface and the visual atlas\'s note concerns fermionic Gaussian states, all outside the four, and they get no row of their own). Seven studies answer items 1 to 6 and 8 of the coordinating lane\'s NEXT-IDLE-WAVE (00:49 UTC), whose item 7 is addressed to this deep pass; reader R72\'s transcripts show that the note reached the seven Codex sessions as one generic text that links it. Master-unification reused this deep pass\'s THEOREM-1-PROOF.md, the coordinating lane read the candidates, and the observable loop, Finster bundle 26 and Entropy 48 pin the visual atlas, which is built from this deep pass\'s records. After the pins obl-language revised steps 37 and 38 again and replaced the phase i by a spare pair (step 39), the ledger added a compile cost and the visual atlas rewrote its note (`../BACKFILL-20261231.md` section 16).', '',
       '| Handoff section | Lane | Head | Key result | Obligations |', '|---|---|---|---|---|']
for lab, lane, head, rid, q, roles in JAN2:
    md.append('| %s | %s | `%s` | "%s" (%s) | %s |' % (lab, lane, head, q, rid, '; '.join('%s %s' % (o, ROLE[roles[o]]) for o in OBL if roles.get(o)) or 'none of the four'))
open(os.path.join(here, 'RELEASES.md'), 'w', encoding='utf8').write('\n'.join(md) + '\n')
data = {'title': 'Joint primitive-closure audit: dependency DAG (deep pass, 2027-01-01)', 'obligations': OBL, 'releases': RELEASES,
        'replies': [dict(label=a, lane=b, head=c, record=d, quote=e, roles=f) for a, b, c, d, e, f in DAWN],
        'later_replies': [dict(label=a, lane=b, head=c, record=d, quote=e, roles=f) for a, b, c, d, e, f in MORNING],
        'midday_replies': [dict(label=a, lane=b, head=c, record=d, quote=e, roles=f) for a, b, c, d, e, f in MIDDAY],
        'afternoon_replies': [dict(label=a, lane=b, head=c, record=d, quote=e, roles=f) for a, b, c, d, e, f in AFTERNOON],
        'evening_replies': [dict(label=a, lane=b, head=c, record=d, quote=e, roles=f) for a, b, c, d, e, f in EVENING],
        'late_replies': [dict(label=a, lane=b, head=c, record=d, quote=e, roles=f) for a, b, c, d, e, f in LATE],
        'night_replies': [dict(label=a, lane=b, head=c, record=d, quote=e, roles=f) for a, b, c, d, e, f in NIGHT],
        'jan2_replies': [dict(label=a, lane=b, head=c, record=d, quote=e, roles=f) for a, b, c, d, e, f in JAN2],
        'nodes': [dict(id=i, obligation=o, status=s, label=l, sources=src, evidence=ev, checked_here=v) for i, o, s, l, src, ev, v in NODES],
        'edges': [dict(source=a, target=b, kind=k) for a, b, k in EDGES]}
json.dump(data, open(os.path.join(here, 'dag.json'), 'w', encoding='utf8'), indent=1, ensure_ascii=False)
# ---------------------------------------------------------------- DAG plate
COL = {'supplied': '#b8860b', 'derived': '#2e7d32', 'countermodel': '#c62828', 'open': '#1565c0', 'price': '#6a1b9a', 'control': '#757575'}
cols = ['O1', 'O2', 'O3', 'O4']; pos = {}
for c, o in enumerate(cols):
    for r, n in enumerate([n for n in NODES if n[1] == o]): pos[n[0]] = (40 + c * 340, 90 + r * 56)
rows = max(sum(1 for n in NODES if n[1] == o) for o in cols)
for k, n in enumerate([n for n in NODES if n[1] == 'all']): pos[n[0]] = (40 + k * 340, 90 + rows * 56 + 30)
W, H = 1420, 90 + rows * 56 + 30 + 44 + 70
def wrap(s, n):
    out, line = [], ''
    for w in s.split():
        if len(line) + len(w) + 1 > n: out.append(line); line = w
        else: line = (line + ' ' + w).strip()
    return out + [line]
svg = ['<svg xmlns="http://www.w3.org/2000/svg" width="%d" height="%d" font-family="sans-serif" font-size="11">' % (W, H),
       '<defs><marker id="m" markerWidth="8" markerHeight="8" refX="8" refY="4" orient="auto"><path d="M0,0 L8,4 L0,8 z" fill="#999"/></marker></defs>',
       '<rect width="100%%" height="100%%" fill="white"/><text x="20" y="30" font-size="16">%s</text>' % html.escape(data['title'])]
for c, o in enumerate(cols): svg.append('<text x="%d" y="64" font-size="13" font-weight="bold">%s: %s</text>' % (40 + c * 340, o, html.escape(OBL[o])))
for a, b, k in EDGES:
    (x1, y1), (x2, y2) = pos[a], pos[b]
    dash = '' if k == 'rests' else ' stroke-dasharray="4,3"'
    if x1 == x2 and y2 - y1 > 56:
        svg.append('<path d="M%d,%d C%d,%d %d,%d %d,%d" fill="none" stroke="#999"%s marker-end="url(#m)"/>' % (x1 + 280, y1 + 20, x1 + 318, y1 + 20, x2 + 318, y2 + 20, x2 + 282, y2 + 20, dash))
    elif x1 == x2 and y2 < y1:
        svg.append('<path d="M%d,%d C%d,%d %d,%d %d,%d" fill="none" stroke="#999"%s marker-end="url(#m)"/>' % (x1, y1 + 20, x1 - 30, y1 + 20, x2 - 30, y2 + 20, x2 - 2, y2 + 20, dash))
    else:
        svg.append('<line x1="%d" y1="%d" x2="%d" y2="%d" stroke="#bbb"%s marker-end="url(#m)"/>' % (x1 + 140, y1 + 40, x2 + 140, y2, dash))
for n in NODES:
    x, y = pos[n[0]]
    svg.append('<rect x="%d" y="%d" width="280" height="40" rx="6" fill="white" stroke="%s" stroke-width="2" data-id="%s"/>' % (x, y, COL[n[2]], n[0]))
    for k, ln in enumerate(wrap('%s: %s' % (n[0], n[3]), 48)[:3]):
        svg.append('<text x="%d" y="%d" pointer-events="none">%s</text>' % (x + 6, y + 13 + 12 * k, html.escape(ln)))
for k, (s, c) in enumerate(COL.items()):
    svg.append('<rect x="%d" y="%d" width="14" height="14" fill="%s"/><text x="%d" y="%d">%s</text>' % (20 + k * 150, H - 30, c, 40 + k * 150, H - 19, s))
svg.append('</svg>')
SVG = '\n'.join(svg)
open(os.path.join(here, 'dag.svg'), 'w', encoding='utf8').write(SVG)
# ---------------------------------------------------------------- obligations plate
RC = {'D': '#2e7d32', 'C': '#c62828', 'S': '#b8860b', 'P': '#6a1b9a', 'O': '#616161'}
ob = ['<svg xmlns="http://www.w3.org/2000/svg" width="900" height="%d" font-family="sans-serif" font-size="12">' % (150 + 28 * len(RELEASES)),
      '<rect width="100%" height="100%" fill="white"/><text x="20" y="28" font-size="15">What each release does for each obligation (audit reading; see RELEASES.md)</text>']
for j, o in enumerate(cols): ob.append('<text x="%d" y="62" font-weight="bold">%s</text><text x="%d" y="76" font-size="10">%s</text>' % (430 + j * 110, o, 430 + j * 110, html.escape(OBL[o][:18])))
for i, r in enumerate(RELEASES):
    y = 92 + 28 * i
    ob.append('<text x="20" y="%d">%s · %s</text>' % (y + 15, r['id'], html.escape((r['lane'])[:52])))
    for j, o in enumerate(cols):
        v = r['roles'].get(o, '')
        ob.append('<rect x="%d" y="%d" width="96" height="22" fill="%s" opacity="%s" stroke="#888"/>' % (430 + j * 110, y, RC.get(v, '#ffffff'), '0.75' if v else '1'))
        if v: ob.append('<text x="%d" y="%d" fill="white" font-size="11">%s</text>' % (436 + j * 110, y + 15, ROLE[v] if v != 'D' else 'derived*'))
yl = 100 + 28 * len(RELEASES)
for k, (v, c) in enumerate(RC.items()): ob.append('<rect x="%d" y="%d" width="14" height="14" fill="%s"/><text x="%d" y="%d">%s</text>' % (20 + k * 140, yl, c, 40 + k * 140, yl + 11, ROLE[v] if v != 'D' else 'derived*'))
ob.append('<text x="20" y="%d" font-size="11">derived* = derived under the release\'s own supplied premises; no release derives an obligation from the primitives alone.</text>' % (yl + 32))
ob.append('</svg>')
open(os.path.join(here, 'obligations.svg'), 'w', encoding='utf8').write('\n'.join(ob))
# ---------------------------------------------------------------- discriminator plate (from the check's definitions)
d = ['<svg xmlns="http://www.w3.org/2000/svg" width="780" height="440" font-family="sans-serif" font-size="12">',
     '<rect width="100%" height="100%" fill="white"/><text x="20" y="28" font-size="15">The 16 cross-comparison patterns M (rows x, y; columns z, w)</text>',
     '<text x="20" y="48">Checked exactly (tools/coherent_contact_check.py (1)): UV = lambda VU iff M is constant. Green: lambda = +1 (silent sides). Red: lambda = -1.</text>',
     '<text x="20" y="66">Grey: mixed, no scalar relation. Dashed border: inside the four parents alone the commutator is central (M = 0, 6, 9, 15).</text>']
for m in range(16):
    M = [[m >> 0 & 1, m >> 1 & 1], [m >> 2 & 1, m >> 3 & 1]]
    x0, y0 = 30 + (m % 8) * 92, 96 + (m // 8) * 160
    const = len({M[0][0], M[0][1], M[1][0], M[1][1]}) == 1
    fill = '#2e7d32' if const and M[0][0] == 0 else ('#c62828' if const else '#bbbbbb')
    dash = ' stroke-dasharray="5,3" stroke-width="2"' if m in (0, 6, 9, 15) else ''
    d.append('<rect x="%d" y="%d" width="72" height="72" fill="%s" fill-opacity="0.25" stroke="#333"%s/>' % (x0, y0, fill, dash))
    for i in range(2):
        for j in range(2): d.append('<text x="%d" y="%d" font-size="16">%d</text>' % (x0 + 18 + j * 30, y0 + 30 + i * 30, M[i][j]))
    d.append('<text x="%d" y="%d">M = %d</text><text x="%d" y="%d">%s</text>' % (x0, y0 + 90, m, x0, y0 + 106, 'lambda = +1' if const and M[0][0] == 0 else ('lambda = -1' if const else 'mixed')))
d.append('</svg>')
open(os.path.join(here, 'discriminator.svg'), 'w', encoding='utf8').write('\n'.join(d))
# ---------------------------------------------------------------- interactive page
page = '''<!DOCTYPE html><html><head><meta charset="utf-8"><title>Joint primitive-closure audit</title>
<style>body{font-family:sans-serif;margin:20px;max-width:1460px}#g{border:1px solid #ccc;overflow:auto}.k{display:inline-block;width:12px;height:12px;margin:0 4px 0 12px}
#info{margin:10px 0;padding:10px;border:1px solid #ddd;min-height:90px}table{border-collapse:collapse;font-size:13px}td,th{border:1px solid #ccc;padding:4px 6px;vertical-align:top}
td.D{background:#c8e6c9}td.C{background:#ffcdd2}td.S{background:#ffe0b2}td.P{background:#e1bee7}tr.sel{outline:2px solid #1565c0}</style></head><body>
<h2>Joint primitive-closure audit</h2>
<p>Lane claude/modest-ramanujan-xt1cwm. Handoff commit 20f037ea, proofs 32e210f9, Correspondences 09 b09fba25. Click a node for its sources and checks; click a release row to light up its nodes.
Filter: <select id="f"><option value="">all</option><option>derived</option><option>supplied</option><option>countermodel</option><option>price</option><option>control</option><option>open</option></select>
<span class="k" style="background:#2e7d32"></span>derived<span class="k" style="background:#b8860b"></span>supplied<span class="k" style="background:#c62828"></span>countermodel<span class="k" style="background:#6a1b9a"></span>price<span class="k" style="background:#757575"></span>control<span class="k" style="background:#1565c0"></span>open.
Solid edges: rests on. Dashed: restricts, refines, agrees or analogy. In the table, derived* = derived under the release's own supplied premises; no release derives an obligation from the primitives alone.</p>
<div id="g"></div><div id="info">Select a node or a release.</div>
<table id="t"><tr><th>id</th><th>release</th><th>commit</th><th>O1</th><th>O2</th><th>O3</th><th>O4</th><th>status change</th></tr></table>
<script>const DATA = __DATA__; const SVG = __SVG__;
document.getElementById('g').innerHTML = SVG;
const rects = {}; document.querySelectorAll('#g rect[data-id]').forEach(r => rects[r.dataset.id] = r);
const byId = {}; DATA.nodes.forEach(n => byId[n.id] = n);
function showNode(n) { const up = DATA.edges.filter(e => e.target === n.id && e.kind === 'rests').map(e => e.source).join(', ') || 'none';
  const down = DATA.edges.filter(e => e.source === n.id && e.kind === 'rests').map(e => e.target).join(', ') || 'none';
  const rel = DATA.edges.filter(e => e.kind !== 'rests' && (e.source === n.id || e.target === n.id)).map(e => e.source + ' ' + e.kind + ' ' + e.target).join('; ') || 'none';
  document.getElementById('info').innerHTML = '<b>' + n.id + '</b> (' + n.obligation + ', ' + n.status + ')<br>' + n.label + '<br><i>Sources:</i> ' + n.sources +
    '<br><i>Evidence:</i> ' + n.evidence + '<br><i>Checked here:</i> ' + (n.checked_here || 'no') + '<br><i>Rests on:</i> ' + up + '<br><i>Used by:</i> ' + down + '<br><i>Other relations (dashed):</i> ' + rel; }
Object.entries(rects).forEach(([id, r]) => { r.style.cursor = 'pointer'; r.addEventListener('click', () => showNode(byId[id])); });
const names = {D: 'derived*', C: 'countermodel', S: 'supplied', P: 'price'}; const t = document.getElementById('t');
DATA.releases.forEach(r => { const tr = document.createElement('tr');
  tr.innerHTML = '<td>' + r.id + '</td><td>' + r.label + '<br><small>' + r.lane + '</small></td><td><code>' + r.commit.slice(0, 9) + '</code></td>' +
    ['O1', 'O2', 'O3', 'O4'].map(o => '<td class="' + (r.roles[o] || '') + '">' + (names[r.roles[o]] || '') + '</td>').join('') + '<td>' + r.change + '</td>';
  tr.style.cursor = 'pointer';
  tr.addEventListener('click', () => { document.querySelectorAll('#t tr').forEach(x => x.classList.remove('sel')); tr.classList.add('sel');
    Object.values(rects).forEach(x => x.style.opacity = 0.2);
    DATA.nodes.filter(n => n.sources.split(/[ ;,()]+/).includes(r.id)).forEach(n => rects[n.id] && (rects[n.id].style.opacity = 1));
    document.getElementById('info').innerHTML = '<b>' + r.id + ' ' + r.label + '</b> (' + r.lane + ', ' + r.commit + ')<br>' + r.headline + '<br><i>Premises:</i> ' + r.premises +
      '<br><i>Evidence:</i> ' + r.evidence + '<br><i>Missing:</i> ' + r.missing + '<br><i>Novelty:</i> ' + r.novelty; });
  t.appendChild(tr); });
document.getElementById('f').addEventListener('change', e => { const v = e.target.value;
  DATA.nodes.forEach(n => { const r = rects[n.id]; if (r) r.style.opacity = (!v || n.status === v) ? 1 : 0.15; }); });
</script></body></html>'''
page = page.replace('__DATA__', json.dumps(data, ensure_ascii=False)).replace('__SVG__', json.dumps(SVG))
open(os.path.join(here, 'index.html'), 'w', encoding='utf8').write(page)
print('releases %d, nodes %d, edges %d' % (len(RELEASES), len(NODES), len(EDGES)))
