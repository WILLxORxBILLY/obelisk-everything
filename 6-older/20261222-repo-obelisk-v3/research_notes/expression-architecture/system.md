# Lane: system/ (the vault)

2026-11-25. Lane question: how do vaults preserve without editing, and how do they rank what they hold?
Current layout observed (read-only): `system/{cases,ledger,prior-art,words}`, no README yet.

## 1. Answer

1. Keep the held items fixed: prior-art copies, the owner's verbatim words, closed cases. Nothing in them is ever rewritten. Every item gets a permanent ID and a fixity hash when it comes in.
2. An item's standing (in force, superseded, demoted, deprecated) does not live inside the item. It lives in later records that point at the item's ID: a case, a superseding item, a treatment note. Whether an item is "in force" is a computed view over those records, never a field someone edits by hand. RFC Obsoletes headers, Datomic retractions, Shepard's/KeyCite, Crossmark notices and Wikidata ranks all work this way, or nearly.
3. Give IDs to statements, not only to whole documents. Partial demotion of a founder statement needs a target smaller than a session: KeyCite's "red-striped" flag for partial overruling, Wikidata's per-statement rank, Stacks Project tags per lemma.
4. The ledger and the tag list are finding aids. They are generated and they change, so they sit beside the vault, not inside it. OAIS separates Archival Storage from Data Management for this reason. Only the frozen snapshots the cases cite are held inside.
5. Tags do apply inside `system/`, but as treatment tags recorded in cases, each with a reason, an awarder and a date. They are not edits to the item.
6. Retrieval must surface standing every time an item is read. Retracted papers keep being cited with no sign of the retraction about 95% of the time. Context files that agents follow verbatim make stale instructions an active hazard.
7. If the words and ledger stay git-ignored, commit at least their hash chain, so a change in standing has a reviewable trace without exposing content.

## 2. Findings

### F1. Archival separation: the record stays fixed, the finding aid changes
- The OAIS reference model splits the archive into functional entities. Archival Storage holds Archival Information Packages (AIPs). Data Management holds the descriptive information, the catalogue, and updates it independently. Ingest turns a SIP (Submission Information Package) into an AIP, and Access builds DIPs (Dissemination Information Packages) for consumers. Each AIP carries Preservation Description Information: Reference (the ID), Provenance, Context, Fixity and Access Rights. Source: CCSDS 650.0-M-3 / ISO 14721:2025, https://ccsds.org/Pubs/650x0m3.pdf. [memory] The PDF fetch returned encrypted binary, so the definitions here are from my own knowledge and well established, but not re-read today.
- Respect des fonds and original order: keep records grouped by the body that created them, in the order that body kept them. Arrangement and description are done in separate finding aids that can be revised. ICA ISAD(G) 2nd ed., 2000. [memory]
- The records continuum model (Upward, 1996, *Archives and Manuscripts*) treats a record as being created, captured, organized and pluralized across four dimensions. The record is fixed at capture, and its contexts keep growing. [memory]
- **Bearing:** OAIS treats the ledger and the tag list as Data Management/Descriptive Information, which sits beside the AIPs. A case may cite a dated snapshot of the ledger, and that snapshot becomes an item in the vault.

### F2. Supersession without editing: where standing lives
| System | What is immutable | Where standing lives | Granularity | Source |
|---|---|---|---|---|
| IETF RFCs | Published RFC text | In the newer RFC ("Obsoletes:/Updates:" header). The reverse "Obsoleted by" appears in the RFC index, which is computed. Errata are a separate database with statuses Reported, Verified, Held for Document Update and Rejected | Per document; errata per passage | RFC 7322 §4.1.4, https://www.rfc-editor.org/rfc/rfc7322.html [read]; errata statuses, https://errata.rfc-editor.org/ [read: status list only] |
| Python PEPs | Text after Accepted/Final/Rejected/Superseded ("historical records") | **Inside** the item: a Status header plus Superseded-By/Replaces. The Steering Council or a PEP-Delegate awards Accepted/Rejected, and the author awards Withdrawn | Per document | PEP 1, https://peps.python.org/pep-0001/ [read] |
| ADRs (Nygard 2011) | The old decision is kept | **Inside**: the status is edited to "superseded" with a reference to the replacement. Numbers are never reused | Per decision | https://cognitect.com/blog/2011/11/15/documenting-architecture-decisions [read] |
| Wikidata | The statement is kept; deprecated statements are retained "so others don't re-add the value" | On the statement: rank (preferred / normal / deprecated) plus a "reason for deprecated rank" (P2241) qualifier. Deprecated is for errors or outdated knowledge. It is not for correct history, which uses start/end-time qualifiers instead. The query service returns best rank only, so deprecated statements are never returned unless a query asks for them | **Per statement** | Help:Ranking, https://www.wikidata.org/wiki/Help:Ranking [read] |
| Stacks Project | The tag is permanent and never changed. A wrong result is removed, but its tag stays, with an explanation recorded | Beside: the tags file | **Per lemma** | https://stacks.math.columbia.edu/tags [read] |
| Shepard's / KeyCite | The opinion | Beside: the citator's editorial treatments (followed, distinguished, criticized, overruled). KeyCite's red-striped flag marks partial overruling | Per case, per point of law (headnote) | LexisNexis/Thomson Reuters guides (via search results) [abstract]. Hellyer, "Evaluating Shepard's, KeyCite, and BCite," *Law Library Journal* 110 (2018): the citators often disagree on negative treatment [memory] |
| Crossref Crossmark | The article | Update metadata the member registers (correction, retraction) and shows through a button near the title | Per DOI | https://www.crossref.org/documentation/crossmark/ [read; the page does not say whether the notice is stored in the item's record or in a separate notice] |
| W3C PROV-O | The entity | prov:wasInvalidatedBy (an activity), prov:invalidatedAtTime ("no longer usable"), prov:wasRevisionOf. A prov:Bundle is a named set of provenance that is itself an entity | Per entity | https://www.w3.org/TR/prov-o/ [read] |
| Nanopublications | Each assertion, with its provenance and publication info, as a signed graph. Trusty URIs make it content-addressed. A retraction is a new nanopub | Beside: a new nanopublication | **Per assertion** | Kuhn et al., "Decentralized provenance-aware publishing with nanopublications," *PeerJ CS* 2016 [memory] |

- **Bearing:** the systems that never edit (RFC, Stacks, Datomic, nanopubs, citators) keep standing beside the item. The systems that do write it in (PEP, ADR) edit a status header in place, which breaks never-edit at the metadata layer. Wikidata sits in between: the rank is a mutable property of an immutable statement, and its edit history is versioned. The owner's rule is "never edited". The clean fit is standing-beside plus a computed in-force view.

### F3. Append-only and content-addressed stores
- Datomic: a datom is "an immutable atomic fact" (E, A, V, Tx, Op). A retraction is a new datom with Op=false. An as-of query rebuilds any past state, and a db value "will never change." https://docs.datomic.com/whatis/data-model.html [read]
- Certificate Transparency (RFC 6962): an append-only Merkle log with signed tree heads. Consistency proofs show the log was only extended, and inclusion proofs show membership. The log *does not* detect bad entries ("The logs do not themselves detect misissued certificates"), and detection depends on monitors actually running. https://www.rfc-editor.org/rfc/rfc6962 [read]
- Zep/Graphiti: a bi-temporal knowledge graph for agent memory. Each edge carries an event time and an ingestion time, plus a (t_valid, t_invalid) interval. A conflicting new fact *invalidates* the old one rather than deleting it ("non-lossy"). Rasmussen et al., arXiv:2501.13956, 2025 [abstract + search excerpt]
- Git objects are a content-addressed Merkle DAG. Event sourcing keeps state as a fold over an immutable event log (Fowler, 2005) [memory].
- **What they give:** integrity (tampering is detectable), replay, and as-of queries ("what was in force when this case was decided?").
- **What they cost:** storage grows without bound. Reads need a computed view, or readers drown in superseded material. Integrity is not correctness: CT shows a perfectly kept log can still hold wrong entries. Erasure (privacy, a mistake) needs a separate mechanism, such as git-ignore or crypto-shredding.

### F4. Case records: the minimum fields
- From ADRs: title, context, decision, status, consequences, with sequential IDs that are never reused [read].
- From PEP 1: an awarder for each status [read]. From the common law: the holding (binding, what was actually decided) versus obiter dicta (persuasive only). The ratio decidendi is the rule needed for the outcome [memory].
- From IETF and Debian: the Debian Technical Committee resolves disputes by a public vote recorded on the bug tracker, with the resolution text, and the IETF appeals chain records each appeal and response [memory].
- **Minimum case record** (each field is backed by at least two precedents):
  - `case_id`: permanent, never reused (ADR, RFC)
  - `date` and `decided_by`: awarder or quorum (PEP, Debian TC)
  - `parties`: IDs of the items or expressions in conflict, down to statement IDs (Wikidata, Stacks, nanopubs)
  - `question`: one sentence (court reporters, Debian TC)
  - `holding`: the rule decided, which binds (common law)
  - `dicta`: commentary that does not bind (common law)
  - `treatments`: a list of {target_id, treatment ∈ {follows, distinguishes, limits, supersedes, demotes, reconciles}, reason} (Shepard's/KeyCite, Wikidata P2241)
  - `consequences`: which tags changed, because of the ONE rule (ADR)
  - `in_force_snapshot`: a hash of the computed view after the decision (CT, Datomic as-of)
  - `supersedes` / `superseded_by`: kept only in later cases, so no case is edited

### F5. Prior art held as a benchmark
- Known results serve as tests in several places. Lean's mathlib keeps `Archive/` and the "100 theorems" list as targets. The "1000+ theorems" project tracks which textbook results are formalized. In physics, any new theory must recover known limits (the correspondence principle). Numerical codes run regression tests against literature values (the NIST CODATA constants, the Lennard-Jones reference data). [memory]
- **Bearing:** each prior-art item should carry two parts. One is a frozen *citation copy* (immutable, with fixity). The other is an executable *recovery check*, which lives in `works/` or `formal/` and points back at the item. "Recovers [prior-art X]" becomes a tag that expressions earn.

### F6. Verbatim words as a primary source
- Hansard keeps a substantially verbatim record with a separate index that is revised [memory]. In oral history, the recording is the primary source, and transcripts and indexes are derivative and revisable (Oral History Association, Principles and Best Practices) [memory]. Field-note practice keeps raw notes apart from write-ups.
- For demotion, the analogues are a Wikidata deprecation carrying a reason [read] and the legal rule that a statement can be dicta rather than holding [memory]. Either way, a later case marks the utterance `demoted` with a reason, and the words themselves stay as they were.
- This needs IDs at utterance or statement level (F2 granularity). An index of the words (search, topics) is a finding aid and sits beside the words.

### F7. Agent memory, 2023-2026
- Generative Agents (Park et al., UIST 2023, arXiv:2304.03442) keep a memory stream, "a complete record of the agent's experiences." Higher-level reflections are synthesized from it and retrieved alongside raw memories, so raw records and derived summaries coexist. [abstract]
- A-MEM (Xu et al., 2025, arXiv:2502.12110): new memories "can trigger updates to the contextual representations and attributes of existing historical memories." This is a rewrite-in-place design, the opposite of a vault. [abstract]
- MemGPT/Letta (Packer et al., 2023, arXiv:2310.08560) treats context as a memory hierarchy, with core memory the agent edits and archival/recall storage [memory]. Mem0 (2025) runs LLM-driven ADD/UPDATE/DELETE operations on memory items [memory].
- Zep/Graphiti invalidates instead of deleting (F3).
- Failure mode, poisoning: AgentPoison (Chen, Xiang, Xiao, Song, Li, NeurIPS 2024, arXiv:2407.12784) reached over 80% attack success with a poison rate below 0.1% and under 1% loss on normal tasks. https://arxiv.org/abs/2407.12784 [abstract] Rewrite-in-place memory makes poisoning both lasting and invisible. An append-only log with provenance at least lets you see when and where the poison came in.
- Context files: Gloaguen, Mündler, Müller, Raychev, Vechev, "Evaluating AGENTS.md: Are Repository-Level Context Files Helpful for Coding Agents?" (arXiv:2602.11988, ICLR 2026 workshop). Context files gave no general gain in success rate and cost "over 20%" more inference on average. Agents *do* follow the instructions, but repository overviews do not help, and the files are recommended only for non-standard practices. https://arxiv.org/abs/2602.11988 [abstract]
- **Bearing:** the context file should be a short pointer to a computed in-force index, not a dump of vault content. Agents obey what they are given, so a superseded rule left in context will be obeyed.
- **2031 outlook [extrapolation]:** the "spinal cord of context" looks like a bi-temporal, content-addressed fact log (vault plus cases). A computed in-force view sits on it and is served at retrieval time with a treatment flag on every hit. The context file only says where that view is and how to query it. I extrapolate this from Graphiti, Datomic, CT and the AGENTS.md result.

### F8. Do tags belong inside the vault?
- For: Wikidata ranks are per-statement tags [read]. PEP and ADR statuses are tags [read]. Citator signals are tags shown at retrieval [abstract].
- Against tags written *into* items: PEP and ADR edit a header, which breaks never-edit. Citators disagree with each other (Hellyer 2018 [memory]; the vendor study via search found 98.7% of cases flagged by Shepard's while 77.3% had no KeyCite flag [abstract]), so treatment is a judgment and needs an awarder and a reason.
- Resolution: tags inside `system/` are treatments recorded in cases, each with an awarder and a reason. The item's displayed standing is computed from them.

## 3. Counter-case

**Vaults that never edit mislead in practice, because readers retrieve the stored item and not its standing.**
- Hsiao & Schneider, "Continued use of retracted papers," *Quantitative Science Studies* 2(4), 2021/22, doi:10.1162/qss_a_00155. Of 13,252 citation contexts written after retraction, only 5.4% acknowledged the retraction, and 94.6% cited the paper as if it stood. Some databases did not label retractions at all. https://pmc.ncbi.nlm.nih.gov/articles/PMC9520488/ [read]
- Citators disagree on what counts as negative treatment (above), so "superseded" is a judgment, not a fact.
- Agents follow context-file instructions closely (AGENTS.md study), so a stale item that reaches context turns into an active instruction.
- CT: an append-only log guarantees the history is intact, not that its entries are correct.

**Does it stand?** It stands against *never-edit by itself*. It does not stand against never-edit plus standing computed and shown at retrieval time. The Hsiao & Schneider data show that the failures cluster where labelling was missing: PubMed labelled retractions well, and CINAHL labelled none. So the fix lives in the read path, not in editing the item.

**Second counter-case, on git-ignoring the ledger and the words:** if a status change has no reviewable history, nobody can audit who demoted what, when or why. The as-of question ("what was in force when case N was decided?") becomes unanswerable. Poisoning or a mistaken edit to a local file cannot be detected (cf. AgentPoison; CT's whole purpose). This stands unless a hash chain or fixity manifest is committed. With one, integrity and order become reviewable while the content stays local.

## 4. Implement candidates (2+ independent precedents, no standing counter-case)

1. **Standing lives beside the item; in-force is computed.** Chains from: "items are never edited; each either rules or is superseded." Precedents: RFC Obsoletes plus the computed index, Datomic retraction, Shepard's/KeyCite, Stacks tags file, nanopub retraction, Graphiti invalidation. What follows: each case appends treatments. A generated `in_force` view (a finding aid, outside the vault) resolves the current standing of every ID. The checker fails if any file under `system/` changes after ingest.
2. **A permanent ID plus fixity hash on every item at ingest, never reused, kept after removal.** Chains from: "permanent ID that is not its path." Precedents: OAIS PDI (Reference and Fixity), Stacks tags (kept even when a result is removed), ADR numbers that are never reused, git/CT content addressing.
3. **Statement-level IDs for the owner's words and for prior-art claims.** Chains from: "verbatim words can be demoted but never changed." Precedents: Wikidata per-statement rank, KeyCite partial (red-striped) overruling, Stacks per-lemma tags, nanopub per-assertion. What follows: demoting one sentence never demotes the whole session.
4. **Generated things (ledger, tag list, the in-force view) sit beside `system/`, with dated snapshots ingested only when a case cites them.** Chains from: "the vault holds what is preserved"; the generated things change. Precedents: OAIS Data Management kept apart from Archival Storage, finding aids under ISAD(G), and the Hansard index kept apart from the record.
5. **Every read of a vault item shows its treatment flag.** Chains from: "the next agent must know it exists," and know its standing. Precedents: Wikidata best-rank queries, Crossmark buttons, citator flags; the counter-case data show what happens without it.
6. **Commit a hash chain of the git-ignored words and ledger** (sequence, timestamp, sha256 of each entry, previous hash), and keep the content local. Precedents: CT signed tree heads, OAIS Fixity, git. This honours the owner's privacy wish and keeps status changes reviewable.

## 5. Forks

- **F-A: is a treatment edited into the item's metadata (PEP/ADR/Wikidata), or only added as a separate record (RFC/Datomic/citators)?** The separate record keeps never-edit absolute but needs a resolver. Metadata in the item is easier to read but bends never-edit. I pick the separate record. Two things would flip it: tooling cannot be guaranteed to show computed standing, or readers routinely open raw files.
- **F-B: what is a demotion's grain: per utterance/statement or per session?** Per statement is precise but needs segmentation at ingest. Per session is cheap but blunt. What decides it is how often the owner takes back part of a session rather than all of it; a sample of `will_said` hits would settle this.
- **F-C: git-ignore the words entirely, or commit hashes only?** The evidence favours hashes. The only thing that would flip it is the owner deciding that even the existence and timing of entries is private.
- **F-D: is a superseded item still "in force" for as-of reasoning?** Datomic and Graphiti say yes, by time interval. Wikidata says to keep correct history as normal rank with end-time qualifiers, and to use deprecated only for errors. This suggests two different tags, `superseded` (was right, replaced) and `demoted/deprecated` (judged wrong or weaker). Decide whether both are wanted.

## 6. Tag standards (treatments inside `system/`; every one is awarded by a case record, never by editing the item)

| Tag | Criterion | Check | Awarder |
|---|---|---|---|
| `held` (ingested) | The item has a permanent ID, provenance (source, date, who brought it) and a fixity hash | The checker recomputes the hash and finds a matching manifest entry | The checker, automatically |
| `in-force` | No case in force supersedes or demotes this ID | Computed by the resolver over cases. It is never stored on the item | Computed |
| `superseded` | A later item or case covers the same question, and the record names the replacement ID | The `superseded_by` target exists and is `held` | Case: the awarder named in the case (no single fixed gatekeeper); owner or quorum as the case records |
| `demoted` (owner's words) | A case holds that the statement is dicta, or is outweighed by a later statement, and gives a reason (cf. Wikidata P2241) | The target statement ID exists, the reason field is not empty, and the item's fixity is unchanged | Case; for the owner's own words, the owner's later word counts as the governing source |
| `deprecated` | Judged erroneous, not merely replaced | Reason plus evidence link | Case |
| `distinguished` | Still in force, but a case rules it does not apply to a named situation | The case names the distinguishing condition | Case |
| `reconciled` | Two conflicting items are both kept, under a stated condition that removes the conflict | The case gives the reconciling condition. For invariants: a foundational check passes on both | Case plus the foundational check |
| `benchmark` (prior-art) | A published external result that has an executable or formal recovery check | A check exists in `works/` or `formal/` that cites the ID and runs | The check's own CI |
| `recovered-by:<expr>` | An expression reproduces the benchmark | The recovery check passes against that expression | CI |

Minimum case record: see F4. It needs `case_id`, `date`, `decided_by`, `parties`, `question`, `holding`, `dicta`, `treatments[]`, `consequences`, `in_force_snapshot`.

## 7. Tools reached / failed
- **Worked:** WebFetch (Wikidata, PEP 1, RFC 7322, RFC 6962, Datomic docs, PROV-O, Stacks tags, Nygard ADR, PMC Hsiao & Schneider, and the abstracts of arXiv 2602.11988, 2407.12784, 2304.03442 and 2502.12110). WebSearch.
- **Failed:** the Lune search_papers_many quota was exhausted (402). The arXiv API curl returned empty results. The OAIS PDF came back as encrypted binary. The RFC errata page lists statuses only, and the Crossmark page does not say where the notice is stored.
- **Not reached (time box):** the Emergent Mind skill, Semantic Scholar, the ISAD(G) text, the Hansard and OHA primary texts, the Hellyer 2018 full text, the Mem0 and MemGPT full texts, and empirical studies comparing immutable episodic logs against rewritten summaries for agents. I found none directly, and that is a gap.

## Round 2 (2026-11-25)

### R2.1 Converting the load-bearing [memory] marks
- **OAIS.** The CCSDS 650.0-M-3 PDF and the DPC Technology Watch report both came back as compressed binary, and this machine has no PDF text tool (no pdftotext or pypdf). The best available text is the Wikipedia summary of OAIS, which I read [read, secondary]. It lists six functional entities. Archival Storage "stores, maintains, and retrieves AIPs." Data Management "coordinates the Descriptive Information of the AIPs." PDI "contains information necessary to preserve its affiliated content information," for example "a Checksum or other authentication data." https://en.wikipedia.org/wiki/Open_Archival_Information_System
  - Claim this supports: the stored record and the catalogue that describes it are separate functional entities. The verbatim wording of the standard itself is still unverified.
- **Already [read] in round 1, primary pages:**
  - Wikidata Help:Ranking: deprecated statements are kept, carry a P2241 reason, and are never returned by default queries.
  - RFC 7322 §4.1.4: "When an RFC obsoletes or updates a previously published RFC or RFCs, this information is included in the document header", i.e. the header of the *new* document.
  - Stacks Project tags: the maintainer will "never change the tag", and a removed result keeps its tag with an explanation recorded in the tags file.
  - Datomic: a retraction is a datom with Op=false; it states "an assertion no longer holds" and leaves the original assertion in place.
  - PEP 1 and the Nygard ADR post.
- **Still [memory]:** ISAD(G), the records continuum, Hansard, nanopublications, Hellyer 2018, mathlib targets. None of these is now load-bearing alone; each conclusion above has at least one [read] precedent.

### R2.2 What arXiv 2602.11988 actually measured [read, full HTML v3]
- **Benchmarks:** SWE-bench Lite (300 tasks, repositories without context files, so the files were LLM-generated) and the new CTXbench (138 tasks from 12 repositories that have developer-committed AGENTS.md/CLAUDE.md files).
- **Agents and models:** Claude Code with Sonnet-4.5, Codex with GPT-5.2 and GPT-5.1 mini, and Qwen Code with Qwen3-30B.
- **Success rate:**
  - LLM-generated files changed the average by about −0.5 points on SWE-bench and −2 points on CTXbench; neither is significant (p=0.87, 0.37).
  - Developer-written files gave about +2.4 points on CTXbench (p=0.21). They beat LLM-generated files significantly (p=0.038). They helped every agent except Claude Code: Sonnet-4.5 went 73.2% with no file, 70.3% with the developer file, 65.2% with the LLM file.
- **Cost:** +20–23% (significant) with LLM files, and up to +19% with developer files. Files added about 2.5–3.9 steps per task.
- **Followed?** Yes.
  - A tool named in the file was used about 1.6 times per task, against under 0.01 when it was not named.
  - Repository-specific tools: about 2.5 uses against under 0.05.
  - Agents with a file ran more tests and read more files.
- **Overviews:** they did not shorten the time to reach the relevant files.
- **Other studies:**
  - Chatlatanagulchai et al., arXiv:2511.12884 (2025): 2,303 context files from 1,925 repositories. The files "evolve like configuration code," growing through frequent small additions. [abstract via Emergent Mind]
  - dos Santos et al., arXiv:2606.15828 (2026), on 100 repositories: Lint Leakage in 62%, Context Bloat in 42%, Conflicting Instructions co-occurring with the others. [abstract]
  - Also arXiv:2510.21413 (2025) and 2509.14744 (2025), descriptive only [titles].
- **Consequence for "the next agent knows it exists":**
  - The context file should be short, human-written and limited to non-standard instructions plus *where the computed in-force index is and how to query it*.
  - It should not carry a repository overview or copies of vault content.
  - Agents obey what the file says, so a superseded rule left in it will be executed. The context file must itself be generated from, or checked against, the in-force view.

### R2.3 Emergent Mind: episodic logs vs rewritten memory (the skill worked, 7,000+ requests left)
- **An empirical comparison does exist.** I withdraw my round-1 claim that it was missing.
  - Zhang, Lin, Wu, Sun, Li, Li, Peng, "Useful Memories Become Faulty When Continuously Updated by LLMs," arXiv:2605.12978 (May 2026). [abstract]
  - When an LLM keeps rewriting memory, utility "first rises, then degrades, and can fall below the no-memory baseline."
  - Even when consolidating from ground-truth solutions, GPT-5.4 failed 54% of ARC-AGI problems it had solved with no memory at all.
  - An episodic-only control "remains competitive." Agents that kept raw episodes by default doubled the accuracy of forced consolidation.
  - The authors' advice: "treat raw episodes as first-class evidence and gate consolidation explicitly."
  - This is direct support for never editing the vault and holding derived summaries beside it.
- Yadav, "Temporal Validity in Retrieval Memory," arXiv:2606.26511 (2026). [abstract]
  - Plain RAG serves superseded values 15–40% of the time.
  - Cosine similarity separates a contradicted fact from a duplicated one with AUROC 0.59, close to chance.
  - A deterministic supersession rule over a bi-temporal ledger brings stale-fact errors to about 0%.
  - This supports in-force views computed from explicit supersession records, not left to similarity search.
- Chao et al., "STALE," arXiv:2605.06527 (2026): on 400 implicit-conflict scenarios, the best model reached only 55.2%. Models accept stale premises that are built into the query. [abstract]
  - So agents cannot be trusted to infer staleness themselves. Standing must be explicit.
- Zep/Graphiti, arXiv:2501.13956 (543 citations): invalidates facts rather than deleting them. [abstract]
- Memory security: a survey (arXiv:2604.16548), "Memory Provenance Laundering" (2607.29167), and "Eywa: Provenance-Grounded Long-Term Memory" (2605.30771). [titles] Provenance on every memory item is the emerging defence.

### R2.4 The Vatican Apostolic Archive as practised
- Official site, holdings page [read]: https://www.archivioapostolicovaticano.va/content/aav/en/patrimonio.html
  - It holds "the historical archives of different private and public institutions," "over six hundred fonds."
  - The fonds sit in six provenance categories: Curia offices, papal diplomacy, families and individuals, councils and synods, religious orders, and miscellaneous collections "in function of old archiving system criteria."
  - A "Collection Index" is published as a separate downloadable finding aid.
- Access is by pontificate, generally about 75 years after a reign ends. Pius XII (1939–58) was opened on 2 March 2020. A 1969 study called the cataloguing "inadequate." [read, secondary: Wikipedia, citing the official site]
- Schedario Garampi: not found in the sources I read. [memory] It is an 18th-century card index compiled beside the registers, not inside them.
- **Match:** yes. Provenance-based fonds keep the records as they were created. Indexes are separate, revisable instruments that were themselves judged inadequate and kept being improved. Access is a rule recorded beside the holdings, not a change to them. The image fits "never edited; catalogue and standing beside."

### R2.5 The sharpened fork: where the ledger and the tag list sit
First split the ledger into two different things. They have different answers.

| Thing | Option | Precedent | Verdict |
|---|---|---|---|
| **Ledger as an event log** (each tag change: when, who, which ID, from what to what, why) | `system/ledger/`, append-only and hash-chained | Datomic transaction log; CT log; the RFC series itself. The log *is* the record | **Inside the vault.** It is a primary record, the only witness to how standing changed. It is never edited, like the rest of the vault |
| **Ledger as a current-state table** (every expression, its tags, its area) | `works/` (e.g. `works/index/`), regenerated | OAIS Data Management; the RFC index (computed "Obsoleted by"); Wikidata's best-rank query service; MemStrata's in-force view | **Beside the vault, in `works/`.** It is a live shared tool, a finding aid. A dated snapshot enters `system/cases/` only when a case cites it |
| **Tag list** (the names of the standards) | Each tag's standard in its own label folder (`formal/_Lean/` etc.), plus a generated list of all tags in `works/` | Stacks tags file (an index beside the text); PEP 0 (a generated index of PEPs) | **Beside the vault.** When a standard changes, that change is an event in the ledger log and may be a case |
| Either one placed in `germs/`, `conceptual/` or `foundational/` | none | none | Rejected. They are not expressions |

- **The evidence favours** keeping the event log in `system/ledger/` and putting views in `works/`.
- **What would flip it:**
  1. The tag-change history can be fully rebuilt from git history, and the ledger is git-ignored. Then the local ledger is a cache: move it wholly to `works/` as a generated view, and the record is git.
  2. The owner keeps the ledger local and unversioned. Then the event log is the *only* record. It must stay in `system/` and commit its hash chain, or the as-of history is lost.
