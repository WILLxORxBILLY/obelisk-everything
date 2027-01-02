# Cross-cut: claim graphs and computed standing (N1, Forks 1/4/6/7)

Started 2026-11-25 15:16, ~10 min box. Marks: [read] primary text read (via fetch-and-summarise,
so partial); [abstract]; [memory] unverified.

## Verdict on N1
HOLDS as Implement, restated. The "no system computes standing of research claims" limit is now
false: one 2026 system does exactly this with grounded semantics (Lara, below), but it has no
deployment, so the precedent is a design + mechanised metatheory, not field use. Deployed claim
graphs (Discourse Graphs, scite, micropublications) show the real risk is the edge-labelling
burden, not the rule. Proposed wording:

> **N1. A conflict is a filed case naming one attacker, one target and a reason. Standing is
> computed from the cases by the grounded rule, with four outcomes: stands (its support survives
> every case), beaten (every support is overturned), contested (caught in an unbroken mutual
> attack), unsupported (nothing complete backs it). Support is not filed as an edge; it is the
> expression's own dependency list. Only attacks are filed, by hand, and rarely.**

## Systems surveyed
- **Lara: an agent-native language for autonomous science** (He & Liu, arXiv:2609.25421, Sep 2026)
  [read, html partial]. Unit: claim = (prose, formal target, human-signed binding). Arguments are
  checked support terms built from rules and evidence leaves (kind: observed/attested/assumed/
  certified, provenance, sources). Attacks typed: rebut (contrary conclusion), undercut (rule
  exception), undermine (leaf). Attacking a subterm defeats every argument containing it.
  Standing COMPUTED by grounded semantics (least fixpoint), deterministic, polynomial; other Dung
  semantics a parameter. Statuses justified / defeated / contested / gap. "Two arguments that only
  attack each other remain undecided" -> contested. Verdicts pinned to a replay identity (artifact
  digest, policy version, backend, core version). ~117k lines Lean 4 metatheory, sorry-free.
  Limit: case studies only, no deployment or user numbers; update calculus (sec 6.6) not read.
  This is the direct precedent N1 lacked, and it uses support + attack (structured, ASPIC-like),
  not attack-only.
- **Discourse Graphs** (Chan et al., "Steps Towards an Infrastructure for Scholarly Synthesis",
  arXiv:2407.20666, 2024) [read, html]. Nodes Question/Claim/Evidence/Source; relations
  informs / supports / opposes (Obsidian plugin adds derivedFrom). Status not a field; an
  experimental "discourse attributes" feature computes user-defined weighted sums over relations
  to flag "robust" claims (computed, ad hoc, no formal semantics). Scale: ~30 daily active users
  (Nov 2022), 41-response survey, 5 interviews, 4 data exports averaging ~1.4k nodes/yr.
  What limited it: users made NODES, not typed EDGES. One export had essentially no discourse
  relations; a lab graph had far more informal links than encoded relations; relation editing
  "can disrupt the flow"; relation overlays slow and mostly unused; earlier deployments died on
  funding/incentives; Roam lacked version control (a reason a team left). Not widely adopted.
- **scite** (Nicholson et al., QSS 2021, doi:10.1162/qss_a_00146) [abstract]. Unit: citation
  statement; labels supporting / mentioning / contrasting by classifier; per-paper tallies, not a
  standing. Independent check (Bakker et al., Hypothesis 2023) [abstract]: 324 citations, 98
  classified; scite called 2 supporting/96 mentioning where humans found 42/39/17; F 0.0-0.58,
  contrasting mostly mislabelled as mentioning. Rebuttal (Rife, Nicholson et al. 2025) says the
  definitions differ [abstract]. Lesson: machine-filed contrasting edges are the least reliable
  label; the classifier defaults to "mentions".
- **Micropublications** (Clark, Ciccarese, Goble, J Biomed Semantics 5:28, 2014) [abstract].
  Claim + support graph (data, methods, statements) + challenges/disputes; OWL vocabulary; used in
  a drug-drug-interaction evidence base (Schneider et al.). Standing set by curators, not computed.
  Limit: heavy annotation; stayed in curated pilots [memory for the "pilots" judgement].
- **Nanopublications** (Kuhn et al.; trusty URIs arXiv:1401.5775) [abstract]. Immutable,
  hash-named assertions; any change = new nanopub linked to the old; opinions as
  meta-nanopublications. Retraction is by a new record pointing at the old [memory: npx:retracts /
  supersedes]. Standing not computed. Supports S1's append-only model, not N1's rule.
- Clinical-trial argumentation (Hunter & Williams line; J Biomed Semantics 2022, PMC9166347)
  [abstract]: Dung attack graph over trial results with an acceptance semantics; the 2022 authors
  say an explicit attack/support distinction "is needed". Research prototype.
- Not reached in time: ORKG, Kialo, Carneades, Argdown, SEPIO, Polymath, legal citators beyond
  the report's existing note, Lean blueprint (already in report).

## Cost of typed edges
- Humans: Discourse Graph users largely did not file typed edges (above) [read].
- Citation function: coarse schemes reach kappa ~0.85, fine ~0.71 (one scheme, 2 annotators,
  421 items) [abstract]; biomedical citation-function study reports poor agreement on some
  categories incl. contrast/conflict [abstract]; Teufel et al. 2006 12-class scheme [abstract].
- Machines: scite contrasting labels near-useless in the 2023 check [abstract]. PaperQA2
  (arXiv:2409.13740) found ~2.3 claimed contradictions per biology paper against the literature,
  ~70% validated by experts [abstract]. FLAWS (arXiv:2511.21843): best model 39.1% at finding
  inserted claim-breaking errors at k=10 [abstract].
- Reading: an attack edge is the expensive, low-agreement label; support is cheap only when it is
  a byproduct (a dependency/import list, a citation). So: derive support, file attacks, require a
  reason and a pointer for each attack, and let a second party (T2) confirm machine-proposed ones.

## Formal semantics in use
- Grounded semantics for claims: Lara [read]. Weighted sums: Discourse Graph attributes [read].
  Nothing found deployed with preferred/stable, bipolar or ranking semantics for research claims.
- Attack-only vs support: both systems that compute status use support. In Lara support is
  structural (argument = complete support term) and attacks propagate down it; "gap" (no
  support) is distinct from "defeated". An attack-only graph cannot tell "unsupported" from
  "unattacked", so N1 needs support -- but it can be the dependency list (N2 already uses it),
  not a filed edge.

## Forks
- **Fork 4 (mutual conflict)**: SETTLED toward the pick, with a refinement. Grounded semantics,
  as in Lara, leaves a pure mutual attack UNDECIDED, i.e. "contested", not "beaten". So both lose
  standing (neither stands) but are labelled contested, distinct from defeated. Showing the two
  preferred extensions as alternative worlds is an optional view on top, awarding nothing.
- **Fork 7 (granularity)**: leans per statement. Lara: unit is the claim, and attacking a
  subterm defeats every argument built on it (so a session-level claim falls automatically when
  a statement in it falls). Discourse Graph users split conclusions from atomic propositions;
  non-atomic nodes were a reported quality problem. scite/micropubs: per statement. No system
  regretted going finer; Discourse Graphs regretted coarse/non-atomic nodes. Not fully settled.
- **Fork 1 (unversioned local history)**: evidence against unversioned. Lara pins every verdict
  to a replay identity (digest + policy + checker version); nanopublications make every change a
  new hash-named record; a Discourse Graph team left Roam partly for lack of version control.
  Supports the pick (local content, committed hash chain) at minimum.
- **Fork 6 (admit principles by reliance)**: nothing found that admits claims by reliance count;
  scite tallies and Discourse Graph weighted sums are the nearest and neither is used to admit.
  Lara admits only by complete support surviving attack. Unsettled; evidence leans to admitting
  by standing, with reliance as a displayed reading only.

## Minimum case record
Following Lara's attack record and Discourse Graph burden evidence:
`case_id` (permanent), `attacker` (expression ID + statement), `target` (expression ID +
statement), `kind` (rebut | undercut | undermine), `reason` (one sentence + pointer: file/line,
check output, or source), `filed_by` (pair or checker + version), `confirmed_by` (T2 awarder,
required if machine-proposed), `against` (content hashes of both statements), `resolves` (optional:
earlier case IDs this one beats). Support is not in the case; it is read from dependencies.

## Tools
Worked: WebSearch, WebFetch on arxiv.org/html and abs pages, journals.indianapolis.iu.edu.
Failed: journals.iupui.edu (cert mismatch). Not used per instruction: Lune, Firecrawl, Semantic
Scholar. emergent-mind-papers skill not tried (time).
