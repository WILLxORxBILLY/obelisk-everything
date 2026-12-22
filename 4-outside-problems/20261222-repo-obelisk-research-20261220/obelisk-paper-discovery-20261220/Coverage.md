# What the search covered

[Research library](index.html) · [269 linked entries](Catalogue.md) · [Result changes](Reconciliation.md) · [Catalogue CSV](Papers.csv) · [Source hashes](Locations.csv)

The deliverable is a local research catalogue. Keep the HTML and library.js together. The reader requires no server. Its catalogue is embedded in the HTML, and its wider search uses the adjacent JavaScript data file. The source buttons use original local paths and repository links. Some require the original mounted drive or repository access. Treat the collection as private. It includes unpublished drafts, research history and local paths.

## How to count it

|Section|Records|What is counted|
|---|---:|---|
|Manuscripts|159|Written works, substantial editions, standalone chapters, collections and drafts. All 159 have different primary-file hashes.|
|Branch editions|13|Eleven article sources, an ISIT version and a sign-action note. These overlap nine earlier article families.|
|Further results|37|Additional arguments, individual results, source chapters, proposed studies and corrections.|
|Conversation sources|29|Selected original reports, findings and project records with recoverable locations.|
|Archive sources|31|Historical papers and research notes, including two unresolved pointers.|
|Total|269|Linked entries. No inference of 269 independent theorems, publications or priority claims.|

The [comparison](manuscripts/comparison.csv) is against the [previous register](../obelisk-results-20261220/index.html) and its typeset inventory. Eighteen of the 159 have previous manuscript entries. Another 73 have an earlier register path, 22 a typeset path and 23 a byte match in the typeset inventory. The remaining **23** have none of those matches. The latter group may still overlap earlier claims. Identity of files is easier to establish than identity of results.

The joined [location manifest](Locations.csv) has 424 checked local references and 19 GitHub references, counting repeat appearances and companions. The primary local references cover 231 different file hashes across the entire catalogue. Recovered material from the archive can be read locally in [the Seagate folder](archives/recovered-seagate/). The source number can denote a line, page, message or beginning of a document. The location is shown separately because ordinary local file viewers handle line jumps inconsistently.

## Screening and evidence

**Computer and documents.** The [first manuscript search](manuscripts/scan-trace.md) independently enumerated 293,353 eligible paths, screened a partial content pass, handled 3,890 TeX paths and examined 332 targeted PDFs. The [follow-up](direct-counts.json) completed a fresh enumeration of 293,354 eligible paths across 255,190 directories, with no traversal errors in that enumeration. It retained 42,883 text signals and 7,291 binary name or header signals in the [direct index](direct-index.csv). It examined up to the first 98,304 bytes per eligible text. It screened binary names and selected headers, skipped eleven sensitive paths and did no general OCR. It used the same [document and directory definitions](manuscripts/scan.py) as the earlier pass. The counts overlap. They do not describe a full read of every byte or every document.

**Local research.** Across [181,568 matching paths](study-paths.csv), the [study index](works.csv) retains 14,140 distinct content hashes with a selected excerpt. It includes 6,819 Lean sources, 5,649 study excerpts, 1,473 Obelisk language sources and 199 typeset texts. Of the hashes, 8,915 have the “outside old study list” classification. [983 source groups](study-folders.csv) include 952 with selected text and 31 with no selected excerpt. The reader exposes those 31 as locations. The [named claims](named.csv) are 10,475 automatically extracted headings or paragraphs from 1,705 of these texts. The [440 additional leads](extra.csv) comprise 149 Git objects and 291 disk texts. Source text can quote earlier work, report a refutation, be an external reference, or describe a proposed proof.

**Formal evidence.** [150 selected files](formal.csv) carry 115 historical pass labels and 35 compile failures. The current bytes of 121 files match the recorded audit input. Use the match column separately from the historical outcome. [4,347 extracted declarations](formal-declarations.csv) inherit file context only. The source audit has 151 rows. One was excluded by the topic filter. No Lean builds or fixture replays were run. [Six-mode arithmetic](six-mode-check.txt) was independently checked using a new calculation.

**Conversation archives.** Three research agents handled the manuscripts, session and archive searches. The [conversation pass](sessions/report.md) screened 1,711 Codex streams including 468 compressed segments, 1,641 Claude Code streams, export snapshots, local ChatGPT project material, Cursor, Letta, Gemini and ArkenOS data. It used candidate windows, role filters, database records and selected reading. The [10,368 trace rows](sessions/trace.csv) count source passes. The [corpus table](sessions/coverage.csv) gives the units. An individual turn could be outside the selected windows.

**Archives and mounted volumes.** The [archive report](archives/report.md) covers Mini-Dump, Canonicle-Eval-Backup, Seagate and local backups. The manifest alone had 1,858,382 file rows. The [coverage table](archives/coverage-counts.json) records 4,354 container decisions including 3,684 ZIP listings and 429 other successful listings. About 1.88 million member entries were screened. The [28 recovered objects](archives/seagate-recoveries.csv) matched their recorded sizes and hashes. Limits include 26 deferred large streams, 23 partial or failed listings, one timeout, corrupt or encrypted members and recorded access failures. Repeated listings do not increase the paper count.

**Local Git.** The [114 selected root appearances](git-roots.csv) gave 53 initial walks, 12 shared, 46 unavailable and three empty or incomplete. Six distinct bundles opened directly. Three in the unavailable category were subsequently read using the earlier objects they depend on and yielded no additional selected paths beyond the base history. The temporary unpacking directories in the location column are staging paths. The originals remain under the source column. The [47,591 object path entries](git-files.csv) and [35,113 text metadata rows](git-text.csv) preserve the search evidence. Unavailable paths, incomplete clones and unreachable objects remain possible gaps.

**Remote repositories.** The read-only search covered the [default trees](tree-counts.csv) of thirteen Obelisk-named GitHub repositories and six adjacent projects, plus the [GitLab v3 inventory](gitlab.csv). It gathered [450 branch references](branchrefs.tsv) and [217 selected branch records](branch-log.csv), including repeats, four empty-tree resolutions and four initially truncated branch trees. A separate [subtree pass](overflow.log) addressed those and one truncated default tree. The [branch differences](branch-delta.csv), [repository shortlist](leads.csv), [selected source extracts](remote-evidence.json) and [136 issue and pull request records](reviews.json) provide the trace. The journal branch has [13 primary TeX records](branch-papers.json) linked to the inspected commit. General path sampling and branch enumeration were bounded, including a 100-branch listing cap per repository. A repository lead may point to a moving branch. No drafts were uploaded or sent.

## What remains unverified

- [ARC-013](index.html#ARC-013) identifies C-017, the October 13 reconciliation packet’s OPEN-ITEMS.md. [ARC-014](index.html#ARC-014) identifies C-021, the handoff’s REMAINING-SCOPE.md and REMAINING-SCOPE.json. The surviving references and related integrated work are linked. A similarly named Git object in the semantics tree is dated December 6 and concerns definitions. It does not resolve the October missing member.
- Scanned pages, unreadable or offline volumes, deleted records, inaccessible accounts, private cloud content outside the connected sources, generic untitled work, omitted extensions and filtered paths can conceal additional material. Sensitive content and unrelated private data were excluded from the research screen where identified.
- No literature-wide priority or publication audit was performed. Titles such as “complete proof” are source titles. A historical build, computed example, reduction, proposed model, negative result and open problem each have different evidentiary weight.

## Reader verification

The wider reader exposes 43,114 overlapping rows. These are the study texts, named claims, earlier 10,225 records, formal files and declarations, 440 additional texts, 983 study locations, 2,185 repository leads, 33 remote extracts and 136 review records. The main catalogue remains a separate scope. Start with an ID or phrase and select **All evidence** for the larger search. For a missing keyword, search word fragments separately. The search covers extracted text and paths, not full source contents.

[Reader tests](check.js) exercise the embedded data, every catalogue permalink, the wider dataset, pagination, filters and empty results in a simulated DOM. [Location checks](locations.py) hash the local primary and companion files. The final checks use Python and Node. No browser screenshot was taken.
