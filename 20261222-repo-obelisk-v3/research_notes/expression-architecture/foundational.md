# Lane: foundational/ (2026-11-25)

Lane question: how do mature things keep contending without the base breaking?
Current layout observed (read-only): `foundational/README.md`, `foundational/_invariants/README.md` ("each idea's own invariants must not conflict or must be reconciled"; reconciliations go to `system/cases/`; check not yet written).

## 1. Answer

1. An expression is foundational when its invariants are written as checkable statements, each with its declared assumptions and its scope (which cells, fields or coordinates it constrains), and they have passed a cross-check against every standing expression they share scope or dependencies with. How many expressions depend on it does not decide whether it gets in. Dependents decide how hard it is to displace.
2. Define "conflict" as a recorded attack: a case in `system/cases/` that says A's invariants plus B's invariants, under their joint assumptions, are inconsistent. Two machine-checked results in one consistent system cannot conflict. Conflicts live in assumptions, definitions and modelling choices, so those are what the check must expose.
3. "Currently standing" should be computed from the attack graph of cases, never set by hand. Dung's grounded extension fits: unique, sceptical, and computable in polynomial time. An expression that loses stays in the graph and comes back automatically if whatever beat it is itself beaten. Dying is not deletion.
4. "Reconciled" means a case that does one of three things: narrows a scope so the two no longer overlap (distinguishing), adds a defence that defeats the attacker, or records a preference with a reason (supersede). Nothing is ever edited. Records point at it, the way RFC Obsoletes headers do.
5. "Keep contending" should mean anyone can challenge at any time, through a filed case. It should not mean everything is re-checked all the time. Checks follow dependencies, not the whole library. Displacing something should take more the more it is relied on. A standing challenger role keeps incumbents honest and stops a wrong one locking in.

## 2. Findings

### F1. Argumentation frameworks give the cleanest definitions of conflict, reconciled and standing
- Dung's abstract argumentation: arguments plus an attack relation.
  - A set is *conflict-free* if no member attacks another.
  - It is *admissible* if it is conflict-free and defends each member against every attacker.
  - The *grounded* extension is the least fixed point of the "defended by" function. It is unique and sceptical: it holds only what survives every way of reading the conflict.
  - A *preferred* extension is a maximal admissible set. There can be several (credulous readings).
  - *Reinstatement*: an argument whose attacker is defeated comes back.
  Source: P. M. Dung, "On the acceptability of arguments and its fundamental role in nonmonotonic reasoning, logic programming and n-person games", *Artificial Intelligence* 77(2), 1995 [memory; the ScienceDirect page returned 403].
- Complexity for finite frameworks: the grounded extension is computable in polynomial time. Credulous acceptance under preferred semantics is NP-complete, and sceptical acceptance is Π2p-complete. Sources: Dimopoulos & Torres 1996, *Theoretical Computer Science*; Dunne & Bench-Capon 2002 [memory]. A 2026 arXiv paper extends this to infinite "finitary" frameworks ("Complexity of Grounded Semantics and Preferred Semantics in Finitary Argumentation Frameworks", arXiv 2610.12008 [abstract]).
- Preferences and values decide which attacks succeed: Amgoud & Cayrol 2002, *J. Automated Reasoning*; Bench-Capon 2003, value-based AFs, *J. Logic Comput.* [memory]. This is how a recorded reason ("superseded because X") enters the formalism.
- **Fit to the design:** expressions are arguments, cases are attack and defence edges, and standing is the grounded extension. This is the only formalism here where "nothing is ever finally safe" (any new attack reopens the question) and "the dead can return" (reinstatement) are both built in.

### F2. Belief revision: minimal change plus an entrenchment order
- AGM postulates for expansion, contraction and revision: give up as little as possible to restore consistency. Alchourrón, Gärdenfors & Makinson, *J. Symbolic Logic* 50, 1985 [memory].
- Epistemic entrenchment: contraction removes the least entrenched beliefs first, and the most entrenched ones are the last to go. Gärdenfors & Makinson, TARK 1988 [memory].
- Two known weak spots:
  - AGM needs a total ordering, and it does not handle repeated revision well (Darwiche & Pearl 1997, *AIJ* [memory]).
  - Revision over a full propositional theory is Π2p-hard (Eiter & Gottlob 1992, *AIJ* [memory]).
- **Fit:** entrenchment is the right idea for "the bar to displace exceeds the bar to enter". It should be computed (dependents, tags held) rather than declared.

### F3. Truth maintenance: each belief carries its justifications; each conflict is a minimal nogood
- Doyle's justification-based TMS (*AIJ* 12, 1979 [memory]): each node is IN or OUT according to its justifications. Retracting one node propagates to everything resting on it.
- de Kleer's ATMS (*AIJ* 28, 1986 [memory]): each datum carries a *label*, the minimal assumption sets under which it holds. A *nogood* is a minimal assumption set that is inconsistent.
- **Fit:** an expression's invariants hold under declared assumptions. A conflict is a nogood over those assumptions. The cases record nogoods.
- **Cost warning:** ATMS labels can grow exponentially in the worst case [memory].

### F4. Formal libraries already track assumptions automatically and transitively
- Lean 4 reference, "Axioms" [read]: "automatically tracks the axioms that each proof depends on so that they can be audited". `#print axioms` "displays all the axioms that a definition transitively relies on". `sorryAx` "can be used to prove anything", and three standard axioms are listed. https://lean-lang.org/doc/reference/latest/Axioms/
- Metamath, `mmset.html` [read, first half]: every proof step cites earlier results down to the axioms. `show trace_back ... /essential` lists the full dependency tree (2p2e4 has 2,913 subtheorems). Choice-dependent results (`ax-ac`) can be traced. https://us.metamath.org/mpeuni/mmset.html
- Isabelle AFP submission policy [read]:
  - authors must maintain their entry or nominate a maintainer;
  - "updates should be mostly monotone" and major non-monotone changes require a new entry;
  - entries that build on yours "should not be affected", or you must coordinate with their authors first;
  - no `sorry`, no oracles.
  https://www.isa-afp.org/submission/
- mathlib deprecation practice [abstract: Zulip archive excerpts via search]:
  - renames ship a `@[deprecated (since := date)]` alias;
  - aliases are kept for roughly 3 to 6 months, at least past the next stable Lean bump;
  - bots remove expired aliases by date range.
  I found no single official written rule.
- **Fit:** the invariants check can and should compute an expression's assumption footprint mechanically rather than trusting a declaration. The repo's Lean side already has this through `#print axioms`.

### F5. A checkable invariant names a predicate, a scope and a checker
- TLA+: an invariant is a state predicate true in every reachable state. An *inductive* invariant is preserved by every step. TLC checks it by exhaustive model checking over a finite instance, and TLAPS proves it. Source: Lamport, *Specifying Systems*, 2002; inductive-invariant note on lamport.azurewebsites.net [memory; the PDF fetched but could not be rendered].
- Design by contract: preconditions, postconditions and class invariants, checked at runtime. Meyer, *IEEE Computer* 1992 [memory].
- Property-based testing: universally quantified properties checked on random and shrunk inputs. Claessen & Hughes, QuickCheck, ICFP 2000 [memory].
- Refinement mapping: a lower spec implements an upper one when it preserves the upper's invariants. Abadi & Lamport, *TCS* 1991 [memory].
- **Automatic detection of conflicts between items:** load both sets of invariants over their *shared* variables and check that they can hold together. This can be done three ways: one Lean file importing both and building; one property run on the product state; or an SMT satisfiability query on the conjunction.
- The check only needs the variables the two share. That is what makes a check limited to dependencies and shared scope possible.

### F6. Law and standards keep old items on the books and rank them by later records
- *Janus v. AFSCME*, 585 U.S. (2018) [read, LII]: lists the stare decisis factors for overruling: quality of reasoning, workability, consistency with related decisions, developments since, and reliance. Reliance means dependents, and it raises the bar. https://www.law.cornell.edu/supremecourt/text/16-1466
- Distinguishing (narrowing a precedent's scope) is the ordinary way to reconcile, and it is far more common than overruling [memory].
- Constitutional amendment needs supermajorities (US Constitution, Art. V) where ordinary law needs simple majorities [memory]. The bar to displace the base is set structurally higher than the bar to enter.
- RFC 2223 §12 [read]: *Updates* means the new RFC supplements the old one and cannot stand alone. *Obsoletes* means it replaces the old one. The back-pointers "Obsoleted-by" and "Updated-by" exist only in the RFC index, never on the published RFC, which is never modified. RFC 7322 §4.1.4 [read] gives the header format only.
- **Fit:** standing lives in later records that point at a fixed item. This matches the system lane's answer. Two typed relations (supplements vs replaces) are the minimum vocabulary.

### F7. Scientific foundations: a protected core, with honesty judged by progress
- Lakatos, "Falsification and the methodology of scientific research programmes", 1970 [memory]:
  - the hard core is shielded by a negative heuristic;
  - anomalies are absorbed by the protective belt;
  - a programme is *progressive* when its belt adjustments predict novel facts, and *degenerating* when they only patch.
  This gives a test for reconciliation cases: did the reconciliation produce a new checkable consequence, or only an exception?
- Quine, "Two Dogmas of Empiricism", 1951 [memory]: any statement can be kept "come what may" by adjusting elsewhere in the web. Centrality means how much would have to change if it went. That is a dependency measure.
- Kuhn, *Structure*, 1962 [memory]: anomalies build up before a crisis. Counting the cases open against an incumbent is the observable.
- Noether 1918; Coleman–Mandula 1967; Bell 1964 [memory]: conservation laws and symmetries, and no-go theorems, act as constraints every candidate theory must respect. In physics, invariants are *entry filters* on newcomers, not just properties of incumbents.

### F8. Evolutionary dynamics: what keeps incumbents honest and prevents lock-in
- Van Valen 1973, Red Queen [memory]: fitness is relative. Standing still means falling behind.
- Maynard Smith & Price 1973, ESS [memory]: an incumbent is stable only if rare challengers cannot invade. Stability is *defined* by surviving challengers, not by age.
- Arthur 1989, increasing returns and lock-in [memory]: dependency counts can entrench a worse incumbent. This is the direct risk in using dependents as the foundational criterion.
- AlphaStar league (DeepMind blog [read]; Vinyals et al., *Nature* 575, 2019 [memory; paywalled redirect]):
  - "main agents whose goal is to win versus everyone";
  - exploiters "focus on helping the main agent grow stronger by exposing its flaws";
  - fictitious self-play against the historical population prevents forgetting and strategy cycles.
- Population-based training (Jaderberg et al. 2017, arXiv 1711.09846 [memory]): exploit-and-explore against a live population.
- **Fit:** honesty comes from a *dedicated challenger role* and from checking against the whole history. Majority opinion does not provide it.

### F9. LLM-agent systems, 2023-2026
- Cohen et al., "Evaluating the Ripple Effects of Knowledge Editing in Language Models", TACL 2024, arXiv 2307.12976 [abstract]: editing methods "fail to introduce consistent changes" to dependent facts. A change to one item has to be pushed to its dependents explicitly, as a TMS does.
- Xu et al., "Knowledge Conflicts for LLMs: A Survey", EMNLP 2024, arXiv 2403.08319 [abstract]: three kinds of conflict: context-memory, inter-context and intra-memory.
- Mem0 / Memory-R1 (arXiv 2508.19828 [abstract via search]): memory writes are LLM-chosen ADD / UPDATE / DELETE / NOOP, and contradictions trigger overwrite or delete.
- Qin & Lu, "MoM: Memory of Memory", arXiv 2609.25054 (2026) [abstract]:
  - it keeps displaced values as provenance, with one current value per key ("active frontier");
  - typed relations: support, supersede, contest, reject, revoke, resolve;
  - stale-answer rate on knowledge updates falls from about 19.4% to 10.9%;
  - it can recover from committed errors that overwrite-based CRUD cannot.
  This is supersede-not-delete with a small typed vocabulary, arrived at independently in agent memory.
- Wynn, Satija & Hadfield, "Talk Isn't Always Cheap: Understanding Failure Modes in Multi-Agent Debate", ICML MAS workshop 2025, arXiv 2509.05396 [abstract]: debate can lower accuracy over time even when stronger models are the majority, because models switch from correct to incorrect answers to agree. "The Cost of Consensus" (arXiv 2605.00914, 2026) and M3MAD-Bench (arXiv 2601.02854) report conformity and "collective delusion" as the main failures [search excerpts only].
- Bai et al., Constitutional AI, arXiv 2212.08073, 2022 [memory]: a fixed list of principles steers revisable behaviour. This is the hard-core/belt split again.
- **2031 outlook [extrapolation]:**
  - agent memories will standardise on provenance graphs with typed supersession (the MoM direction);
  - autoformalisation will turn more prose invariants into checkable ones;
  - conflict checks will follow dependency graphs the way package-ecosystem tools already do.
  Systems that settle conflicts by agent vote will keep failing on conformity unless a checker or a designated adversary arbitrates.

### F10. What placing in `foundational/` should mean: dependents vs declared invariants
- Ochoa et al., "Breaking Bad? Semantic Versioning and Impact of Breaking Changes in Maven Central", EMSE 2022, arXiv 2110.07889 [abstract]:
  - 119,879 upgrades and 293,817 clients;
  - only 7.9% of clients are affected by breaking changes;
  - "most breaking changes affect code that no client uses".
  So the damage from changing the base is concentrated along actual dependency edges.
- Keshani et al. 2023 (Maven, method level) [search excerpt]: popular methods break about as often as others. Popularity does not certify stability.
- A 2026 systematic review of breaking changes, arXiv 2605.24397 [search excerpt]: in npm, about 95% of breaking changes that actually surface ship in non-major releases, and 57.8% come from indirect dependencies. Declared promises (semver) are weaker than checked ones.
- **Reading:** dependency count measures *reliance*, and so raises the cost of displacement (Janus reliance, entrenchment). It does not measure *soundness* (lock-in, Hyrum's law). Declared invariants that passed a check measure soundness but not importance. Use the check as the entry criterion and dependents as a modifier on the displacement bar.

## 3. Counter-case

**Strongest argument against the design:** perpetual contention is too expensive, and a global consistency check does not scale.
- (a) Stare decisis exists because re-arguing settled questions costs too much and destroys the reliance that lets dependents build (Janus's reliance factor; AFP's rule that dependents "should not be affected").
- (b) Global consistency maintenance is intractable: AGM revision is Π2p-hard, ATMS labels can blow up, and sceptical preferred acceptance is Π2p-complete. Re-checking each new expression against everything grows quadratically or worse.
- (c) Churn in the core hurts real ecosystems: mathlib's deprecation machinery and bot cleanups exist because renames break dependents, and npm breaking changes surface mostly in minor releases.
- (d) When contention is settled by agents talking it out, accuracy drops (Wynn et al. 2025 and related work).

**Does it stand?** Only against a literal reading. If "keeps contending" means continuous global re-checking or open re-debate, the counter-case wins. It does not stand against a reading the evidence supports:
- challenge is always *possible* but must be *filed* as a case;
- checks are limited to shared scope and dependencies (most breaking changes touch nothing downstream, per Ochoa et al.);
- standing is the polynomial-time grounded extension, not preferred semantics;
- the bar to displace grows with dependents;
- arbitration is by checks and a designated challenger, not by consensus.

With those mitigations the design is consistent with every precedent above. Without them it fails as (a) to (d) predict.

## 4. Implement candidates

1. **Supersede, never edit. Standing is computed from typed records that point at fixed items.**
   - Chains from: "nothing moves without a tag changing"; "status deduced from tags"; the vault is never edited.
   - Precedents: RFC Obsoletes/Updates with back-pointers only in the index; AFP's new entry for non-monotone change; mathlib deprecated aliases; legal overruling and distinguishing; MoM's typed supersession.
   - What follows: a case carries one of {attacks, defends, narrows-scope, supersedes, supplements}. The standing view is generated.
2. **Track assumptions mechanically and transitively for every invariant.**
   - Chains from: "invariants must not conflict or must be reconciled". You cannot detect a conflict without knowing what each invariant rests on.
   - Precedents: Lean `#print axioms`; Metamath `trace_back`; TMS justifications; ATMS labels.
   - What follows: the `invariants` check emits an assumption footprint (axioms, canon elements, parameter regime) and refuses `sorryAx` or undeclared axioms.
3. **Limit the conflict check to shared scope and dependencies, never run it globally.**
   - Chains from: "an expression's invariants must not conflict with others'"; the purpose of fast disposition.
   - Precedents: AFP's dependents rule; Maven (7.9% of clients affected); TMS propagation along justifications; incremental builds (Lake).
   - What follows: a new or changed expression is checked only against standing expressions it imports, is imported by, or shares a declared scope coordinate with.
4. **Standing challenger role. Contention is arbitrated by checks, not votes.**
   - Chains from: "nothing is ever finally safe"; one agent per expression.
   - Precedents: AlphaStar exploiters; ESS (stable only if it resists invaders); Lakatos's novel-prediction test; debate-failure evidence against consensus.
   - What follows: an exploiter expression whose target is to attack one foundational incumbent is a legitimate expression type. Each attack it files is a case.
5. **The bar to displace rises with reliance.**
   - Chains from: "mature expressions keep contending".
   - Precedents: Janus reliance factor; Art. V supermajority; epistemic entrenchment; AFP coordination rule.
   - Kept honest by: candidate 4, which addresses the lock-in counter-case (Arthur 1989).

## 5. Forks

- **A. Standing semantics: grounded or preferred.**
  - Grounded is unique, cheap and conservative. When two expressions attack each other with no other input, *both* fall out of standing.
  - Preferred lets several consistent standings coexist (several "worlds", which suits possibility-space) but costs NP to Π2p.
  - What flips it: if symmetric unresolved conflicts become common and keep useful work out of standing, add preferences (value-based AF) or show the preferred extensions as alternatives.
- **B. Entry criterion: checked invariants alone, or checked invariants plus a minimum number of dependents.**
  - The evidence favours checked invariants for entry (soundness) and dependents only for the displacement bar (reliance).
  - What flips it: if `foundational/` fills with sound but unused expressions and loses its meaning as "the base".
- **C. Is `invariants` a yes/no tag, or graded (entrenchment score)?**
  - AGM and law both use orderings. The repo's tag model is yes/no.
  - A middle path: a yes/no tag, with entrenchment *computed* from the dependency graph and never stored.
  - What flips it: if displacement decisions keep needing finer ranking than yes/no plus dependent count.
- **D. Who may attack a foundational expression: any expression, or only through a filed case with a stated burden** (a new checkable consequence, in Lakatos's sense)?
  - The low-bar option risks re-arguing the same thing repeatedly. The high-bar option risks lock-in.

## 6. Tag standards

**`invariants`** (existing)
- Criterion: the expression declares
  - (i) its invariants as checkable statements: a Lean proposition, a property test over a declared state space, or a model-checkable state predicate;
  - (ii) its assumptions: canon elements, axioms, parameter regime;
  - (iii) its scope: the coordinates, fields or cells constrained.
- Check, run by a script:
  - (1) compute the assumption footprint mechanically (`#print axioms`, import graph) and match it against the declaration; reject `sorryAx` and undeclared axioms;
  - (2) for every *standing* expression sharing scope or a dependency edge, run the joint check: a joint Lean build, a joint property run on the product state, or SMT on the conjunction;
  - (3) every conflict found is either absent or covered by a case in `system/cases/` of type narrows-scope, defends or supersedes.
- Awarder: the checker script, plus the existence of the case records. No person gates it. A case can itself be attacked, which reopens the tag.

**Proposed missing labels (three):**
1. **`dependents`** (reliance). Criterion: at least N standing expressions import, cite or build on it. Check: computed from the dependency graph. Awarder: graph script. Raises the displacement bar and cannot be awarded by hand. Precedents: the Janus reliance factor, entrenchment, AFP.
2. **`withstood`** (survived challenge). Criterion: at least one attack, filed by a different agent or an exploiter expression, was answered and the expression stayed in the grounded extension. Check: the case graph. Awarder: the standing computation over recorded cases. Precedents: AlphaStar exploiters, ESS non-invadability, Lakatos/Popper corroboration.
3. **`footprint`** (assumptions declared and machine-traced). Criterion: a complete transitive assumption set exists, computed rather than asserted. Check: `#print axioms` or import tracing. Awarder: script. Precedents: Lean, Metamath, ATMS labels.
   - This could be folded into `invariants`. Keep it separate if expressions outside Lean need a weaker route to it.

## 7. Tools reached / failed

- **Failed:**
  - Lune paper search (daily quota exhausted on the first call; resets 2026-11-26 00:00 UTC);
  - Firecrawl search (out of credits);
  - Semantic Scholar API (HTTP 429 after one query);
  - ScienceDirect for Dung 1995 (403);
  - Nature for AlphaStar (auth redirect);
  - Lamport's inductive-invariant PDF (fetched, but no PDF renderer installed).
- **Worked:**
  - WebFetch: Lean reference, Metamath, AFP submission, RFC 2223 and 7322, LII *Janus*, arXiv abstract pages, DeepMind blog;
  - WebSearch;
  - arXiv API with `ti:` queries;
  - Semantic Scholar, for one query.
- **Could not read in full:**
  - the classic AI papers (Dung, AGM, Doyle, de Kleer), cited from memory;
  - the full text of the LLM-memory and debate papers (abstracts only);
  - a canonical written mathlib deprecation policy (only Zulip excerpts).
- The emergent-mind skill was not tried in the time box.

## Round 2 (2026-11-25, 15:12)

### R2.1 Base definitions, now checked against open copies
- **AGM** (SEP, "Logic of Belief Revision", https://plato.stanford.edu/entries/logic-belief-revision/ [read via fetch, first 100k characters]):
  - Success: "K÷p should not imply p".
  - Inclusion: "the contracted set is assumed to be a subset of the original one".
  - Recovery: "everything will be recovered by reinclusion (through expansion) of p".
  - Entrenchment: "the beliefs with the lowest entrenchment should be the ones that are most readily given up".
- **Lakatos** (SEP, "Imre Lakatos", https://plato.stanford.edu/entries/lakatos/ [read via fetch]):
  - The hard core is "deemed irrefutable" by "methodological fiat".
  - "The negative heuristic of the programme forbids us to direct the modus tollens at this 'hard core'."
  - A programme is degenerating when its theories fail to predict novel facts, or when those predictions turn out false.
- **Dung** (SEP, "Non-monotonic Logic", https://plato.stanford.edu/entries/logic-nonmonotonic/ [read via fetch]):
  - "an argument is acceptable if it can be defended against argumentative attacks".
  - *Conflict-free*: no argument in S attacks another argument in S.
  - *Admissible*: conflict-free, and for every attacker of a member of S, some member of S attacks that attacker.
  - *Preferred*: an admissible set that is maximal under set inclusion.
  - The fetched part did **not** define grounded extensions or reinstatement. Nor did the visible part of SEP "Argument and Argumentation".
  - So *grounded* (the least fixed point of F(S) = {a : S defends a}, equivalently the least complete extension) and *reinstatement* (a is accepted again once every attacker of a is itself attacked by an accepted argument) stay [memory], following Dung 1995 and Baroni, Caminada & Giacomin 2011, *Knowl. Eng. Rev.* 26(4). No open copy was reached in time.
- **TMS:** the MIT DSpace memo page returned HTTP 429. Doyle and de Kleer stay [memory].

### R2.2 Scale: fork A is not about cost at this size
- ICCMA 2023 tracks page (https://www.argumentationcompetition.org/2023/tracks.html [abstract via search]):
  - the main track covers complete, preferred, stable, semi-stable, stage and ideal semantics;
  - the per-instance timeout is 1200 s.
- The overview is Järvisalo, Lehtonen & Niskanen, *AIJ* 342 (2025) 104311. The PDF was fetched but could not be decoded: no PDF extractor is installed in any toolbox environment.
- [memory] Competition instances are built hard, with thousands to hundreds of thousands of arguments, because frameworks of a few hundred are solved by SAT-based solvers (µ-toksia, CEGAR approaches) in well under a second.
- **Restated fork A** (not a question of cost): when two expressions attack each other and no case breaks the tie, either
  - (a) both lose standing until a case reconciles them (grounded), or
  - (b) both stand, as alternative worlds (two preferred extensions).
- The owner's rule "must not conflict *or must be reconciled*" matches **(a)**: an unreconciled conflict cannot stand.
- (b) still has a place as a *reading* of possibility-space: show the preferred extensions as "what would stand if this conflict were settled each way". Nothing should be awarded on the basis of (b).

### R2.3 Production systems that compute standing from later records
- **Wikidata ranks** (https://www.wikidata.org/wiki/Help:Ranking [read]):
  - statements can be preferred, normal or deprecated;
  - "deprecated statements will never be used unless that is specifically requested";
  - best rank is "preferred rank, if there is none: a statement with normal rank";
  - deprecated statements are kept so that others do not re-add them and so that history stays tied to sources.
  This computes a standing view over fixed statements, but ranks are set by hand. It is not computed from attacks.
- **Failure report:** in Mem0-style overwrite memory, the update step treats two preferences that each hold in a different context as a change of mind and deletes one (dev.to write-up and Mem0 GitHub discussion #4787 [search excerpts only]). A 2026 study reports the reverse error, keeping both when one should be superseded, with a 30-90 point loss on deletion-precision categories (arXiv 2606.15903 [search excerpt]).
  - Lesson: a conflict with no recorded scope gets "resolved" wrongly. This is the case for the narrows-scope case type.
- Kialo, Carneades, Debian's package solver, Cyc microtheories and legal citators: no primary source was reached in time [not verified].

### R2.4 Label budget: real labels vs computed readings
- **Real label (an expression does the work to earn it):**
  - `invariants`. Its work folder holds the stated invariants, the declared assumptions and scope, and the check outputs.
- **Computed readings (no work folder; they belong in the ledger):**
  - `dependents`, which is a graph count;
  - `footprint`, which is `#print axioms` or import tracing and is better folded into the `invariants` check;
  - standing itself.
- **`withstood` is real:** the expression's agent must answer a filed attack, and that answer is work. Its folder holds the replies and the defences.
- **If foundational gets only two labels: `invariants` and `withstood`.**

### R2.5 Area rule
An expression is in `foundational/` when all three of these hold:
- it holds `invariants`;
- it holds `withstood`;
- it is in the grounded extension of the case graph.

It leaves when any of the following happens:
- a new attack defeats it, so it drops out of the grounded extension;
- a change to its own invariants or to an expression it depends on reopens the `invariants` check and the check fails;
- it is superseded.

Dependents never decide entry. They only raise the burden a displacing case must meet.

Precedents:
- the AFP admits on refereed, checked content, and a non-monotone change requires a new entry;
- the ESS definition: stable means it resisted an invader;
- Janus: reliance raises the bar to overrule but plays no part in deciding a case the first time.

Open point: moving out of the area is driven by standing, which is computed. That fits the rule "area computed from tags" only if standing counts as a tag-derived reading.

### R2.6 Emergent Mind: worked
`emergentmind search` returned 15 results per query; about 6,990 requests are left this month.
- **Agent memory conflicts:**
  - "STALE: Can LLM Agents Know When Their Memories Are No Longer Valid?" (arXiv 2605.06527);
  - A-MEM (2502.12110);
  - AgentPoison (2407.12784).
- **Debate conformity:**
  - "Herd Behavior" (2505.21588);
  - "Do as We Do, Not as You Think" (2501.13381);
  - "Can LLM Agents Really Debate?" (2511.07784);
  - "Emergence of Biased Consensus" (2608.02827);
  - this confirms Wynn et al. and "The Cost of Consensus".
- **Belief revision with LLMs:**
  - "Fundamental Problems With Model Editing: How Should Rational Belief Revision Work in LLMs?" (2406.19354);
  - "Belief Revision: The Adaptability of LLM Reasoning" (2406.19764);
  - BeliefBank (2109.14723).

All [title only]. I had no time to read abstracts.

## Round 3 (2026-11-25, 15:15)

### R3.1 Systems that compute what stands from recorded conflicts

**1. Debian package relationships** (Debian Policy, ch. 7, https://www.debian.org/doc/debian-policy/ch-relationships.html [read])
- **Recorded unit:** a declared relation between packages: Depends, Conflicts, Breaks, Replaces.
  - Conflicts: dpkg "will refuse to allow them to be unpacked on the system at the same time".
  - Breaks is weaker. It "allows both packages to be unpacked at the same time", but blocks configuration.
  - Replaces decides which side is removed: "dpkg will automatically remove the package which is causing the conflict".
- **What is computed:** an installable, consistent set of packages.
- **Mapping:** Conflicts, Breaks and Replaces are close to typed case relations: hard attack, soft attack, supersede.
- **Failure mode** [memory]: apt's heuristic resolver can report no solution where one exists, or remove more than needed. The Mancoosi/EDOS work found this (Abate, Di Cosmo, Treinen, Zacchiroli, "Dependency solving: a separate concern in component evolution management", *JSS* 2012). That is why Debian added pluggable external solvers (EDSP).

**2. PubGrub** (Dart pub solver doc, https://github.com/dart-lang/pub/blob/master/doc/solver.md [read])
- **Recorded unit:** an *incompatibility*, a set of terms that cannot all hold. Incompatibilities are "context-independent".
  - New ones are derived by resolution: {t, q} and {not t, r} give {q, r}.
  - Derived ones are kept "to avoid exploring the same dead-end portion of the state space over and over".
- **What is computed:** a consistent set of versions. If none exists, the result is a derivation graph that "represents a proof that the terms in its root incompatibility are in fact incompatible".
- **Mapping:** recorded nogoods plus learned ones are close to cases, and the derivation is a ready-made explanation for the cases record.
- **Failure mode** [memory]: version solving is NP-complete in general (Russ Cox, "Version SAT", 2016). Explanations can become long, and resolution can be slow on adversarial constraint sets.

**3. Truth maintenance** (Wikipedia, "Reason maintenance" [read; secondary, flagged as needing citations])
- **Recorded unit:** a dependency network. Each arc stands for an inference step, with support-list or conditional-proof justifications.
- **What is computed:** the current IN/OUT status of each node. When a contradiction appears, the statements responsible are identified and records are updated ("dependency-directed backtracking").
- **Failure mode:** the page gives none. From memory: JTMS labelling can oscillate or have no consistent labelling when there are odd loops through OUT-lists; ATMS labels grow exponentially.

**Not reached:** Cyc microtheories, Wikidata constraint reports, libsolv, conda.

### R3.2 Grounded semantics and reinstatement, cited
From Wikipedia, "Argumentation framework" [read; secondary]:
- **Acceptable:** "an argument a∈A is acceptable with respect to E⊆A if and only if E defends a". Defending means every attacker of a is attacked by some member of E.
- **Conflict-free:** "there is no attack between its arguments".
- **Admissible:** "it is conflict-free and all its arguments are acceptable with respect to E".
- **Complete:** an admissible set where "every acceptable argument with respect to E belongs to E".
- **Grounded:** "the smallest element (with respect to set inclusion) among the complete extensions".
- **Reinstatement:** reinstatement labellings correspond one-to-one with complete extensions (citing Caminada). An argument attacked only by arguments labelled out must be labelled in.

The least-fixed-point characterisation (Dung 1995) stays [memory].

**Consequence, by definition:** take a and b that attack each other, with nothing else attacking either. Neither is defended by the empty set, so the grounded extension is empty and both are out of standing. {a} and {b} are each preferred. The coordinator's computation should confirm this.
