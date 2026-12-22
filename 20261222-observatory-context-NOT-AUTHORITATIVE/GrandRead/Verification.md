# Evidence for the new reading

The disputed edition used abbreviated readings and carried earlier assignments forward. The new edition starts from the same 150 Codex IDs, verifies their 169 original segment prefixes, and extends the three histories that grew through the user correction at 21:59:12.587 UTC on 20 December 2026. The cutoff excludes work done in response to that correction, preventing the reading from recursively adding its own progress.

|Provider|Histories|Positions|Public bodies included|Excluded|
|---|---:|---:|---:|---:|
|Codex|150|27,814|26,419|1,395|
|Letta|24|3,946|3,946|0|
|Hermes|4|748|748|0|
|Total|178|32,508|31,113|1,395|

Codex includes 24,201 local positions and 3,613 inherited appearances. A fork receives the history available at its boundary. Repetition counts for chronology. Repetition of a proof is not an independent proof. User messages, visible progress and public answers are included. A reference to an external paper, image, tool trace or file is not a reading of its contents. This is a local, private edition.

## The 2,197 old omissions

I compared the reconstructed old projection to every recorded digest before releasing additional text. A pattern intended to catch authentication tokens also matched the end of “Obelisk” followed by a long hyphenated filename. The two missing H1 closing responses both used such filenames. The new Hermes extraction restores the repeated bodies, long inline materials and completion notices as stored in the database. It checks each message ID and original digest. The earlier H1 package report and the actual final responses can now be compared.

Of the 2,197 Codex omissions, 802 are restored. Four histories once entirely masked now supply 162, 46, 252 and 127 bodies respectively, including their safe inherited material. The remaining exclusions concern cryptanalysis or related hardness investigations. I cannot develop those lines. Excluded positions keep their place and are unavailable for substantive inference. Their ledger entries preserve provenance without reproducing the text.

|Source|Excluded positions, inclusive|
|---|---|
|18|163–383|
|21|1–481|
|22|47–685|
|67|115–118|
|133|54–62|
|135|54–62, inherited|
|136|1–32|

The Letta scan considered 3,400 local transcript files and 30,246 user and assistant records. Searches for the project name and characteristic phrases produced 428 candidates. I separated user-facing research, historical recovery and directly relevant work on the repository from logistical mentions, file moves, unrelated projects and automated status exchanges. The selected set contains the original nine plus fifteen additional histories. Only the selected set is counted as individually read. The [scan](letta-scan.json) records per-position source indices, fingerprints, lengths and match counts. The [source register](Register.md) identifies every selected history. The scope does not imply access to unexported hosted conversations.

[Original cutoff](../GrandFinal/end.json) · [Reconstruction](inventory.py) · [Assembly](assemble.py) · [Additional Letta selections](more.py) · [Extensions](extend.py) · [Position ledger](corpus.json) · [Reconciliation](source.py)

## What the checks establish

The [page log](coverage.json) compares the actual page strings with the codes in each reader’s report and the local read markers, accepting paired half pages where necessary. A code attests to the page returned by the helper. It cannot demonstrate comprehension or exclude a model error. The separate [position verifier](source.py) rebuilds the merged bodies in their original positions, checks each length and full digest, and checks the digest of each complete projection. The first three large readers used supplements for restored positions. Three readers also returned to read the later closing turns.

The [timeline programs](timeline.json) use one case per position. They test equality of utterance, role, successor, public output and a refined record that can predict its own update. The terminal self-loop is a convention. In 33 histories equal body fingerprints have different successor keys. Each excluded body receives a distinct placeholder. These are tests of ordering under the stated projection. They do not infer intention, prove claims in the messages, or establish how people would respond under intervention.

|Execution set|Runs|Expected judgments|
|---|---:|---:|
|[Earlier work replayed](replay.json)|544|8,884|
|[New position tables](timeline.json)|178|1,424|
|[Inspection schedules](duty.json)|229|3,731|
|[Recipient interventions](use.json)|624|10,572|
|[Integrated recipient](policy.json)|1|23|
|Hermes H1 archive|42|257|
|Hermes H2 archive|4|40|
|Hermes H3 archive|185|452|
|Hermes H4 archive|823|4,375|
|[Private recovery](diagnostic-runs.json)|6|90|
|[Additional archived sources](downloads/native.json)|254|9,203|
|[Triangle](triangle.json)|1|8|
|[Return on the triangle](cycle.json)|1|16|
|[Labeled four-site comparison](four.json)|1|7|
|Total successful|2,893|39,082|

For the successful runs all expected outcomes matched, including expected refutations. Counting each source digest only once gives [2,360 distinct programs and 32,347 judgments](totals.json). Repeating the same program under another policy entry or replaying an unchanged history does not create a new theorem. The [kernel](../house-29203/network/sovereign/kernel.py) checks the pinned binary digest, input digest and satisfaction of the emitted judgments. I changed no native rule. Enumeration, source acquisition, user grants, attribution and persistence are host responsibilities in these tests.

Another three archived programs failed before a successful receipt. The [rejection log](downloads/rejected.json) records an intentionally collapsed line, a 256-case truth mask exceeding the limit of 64, and a scalar bit where a case vector was needed. The latter two files are marked as controls in the packet. [Reproduction](reject.py)

Lean 4.36.0 accepted the [15 closing language files](lean.json), with 5,234 top-level theorem and lemma lines under the stated text count, including generated checks. A declaration count is not a count of independent discoveries. The [new return argument](Receipt.lean) also passed, with [dependencies](lean/Receipt.log) on quotient soundness for necessity and classical choice for selecting representative returns. Other historical claims retain their stated evidentiary status.

I repeated the [restoration rehearsal](restore.py) in a fresh location. Temporary item, working plan, certificate and compressed continuation matched the recorded reference bytes. Each absent and changed copy was detected. I tested the present user correction independently as an additional item. The original archive's notes table still has zero entries, so an independent manual-note restoration remains untested. [Result](restoration.json)

To reproduce the core checks locally, start in this study directory. The scripts use adjacent study directories in the existing workspace. Run `python3 -B source.py`, `python3 -B verify.py`, `python3 -B replay.py`, and `python3 -B traces.py`. Then run the Python scripts `continuation.py`, `independent.py`, `proof.py`, `agency.py`, `labels.py`, `recipient.py` and `actproof.py` in order. Use `python3 -B leancheck.py` and Lean 4.36.0 on `Receipt.lean` for the formal checks.


## Hermes package audit

The [archive verifier](packages.py) reads the four actual Downloads packages in place. It checks ZIP integrity, every top-level manifest digest and the exact member set, then runs each contained .obl source on the pinned interpreter. This checks 228, 48, 826 and 1,270 file entries in order, excluding each manifest itself. The [results](packages.json) include source hashes and native receipt digests. The package verifier did not run bundled executables or rely on their previous logs.

H1 row 28982 distinguishes the limited referee scope, the 72- and 80-word reduced witnesses, and a separate historical reconciliation of 4,860 passes, nine errors and a timeout. The intermediate 4,774 passes plus 86 pending are reconciled there. Its 2,002 identities, 36,770 visible occurrences and 29,658 overlapping projection entries measure different things. No total is obtained by adding them. H4's previous optional native rerun timed out. This pass completed every packaged H4 model. Neither result settles the historical failures or extends the referee's scope.

## PLAN and RECOVERY

The two pasted exports and the corresponding session recordings are distinct sources. I verified the original paste digests, normalized quoting and whitespace, and checked each new message body against the paste. PLAN has 374 whole-body matches, 23 edge matches and 29 with neither. RECOVERY has 312, 40 and 22 respectively. An edge match needs only the first or last 100 normalized characters of a longer message. Absence of a match can reflect formatting or a later arrival. It does not on its own prove a lost turn. The [position comparison](pastes.json) preserves the discrepancies. The readers used all 426 and 374 public source appearances respectively.

## Downloads expansion and reader sequence

A fresh individual reader was assigned to each of the 178 histories and each of the first 31 [additional transcript witnesses](downloads/extra.json). The latter span 10,881,510 exported characters in 335 pages. They include eight selected Claude conversations, two public session exports, 20 archive transcripts and the 178-turn steering continuation found in the local repository. They overlap one another and the base histories. The joint check found 209 review files and 1,571 pages with no missing code or read marker. Exported text may already include summarized or missing material. The register separates such coverage from independent theorem checking.

The [file screen](downloads/coverage.json) records 393 archive traversals, 12 without a scope signal and three mixed exports handled separately. It fingerprinted 53,305 candidate files and members, representing 17,606 distinct contents. Relative to the earlier screen 8,374 fingerprints were new, partly because the filters changed. The [text scan](downloads/screen.json) classified 17,411 by content. The [document screen](downloads/docs.json) included 195 candidates and additional standalone documents. Of 236 records, 219 yielded text for topic screening, 16 were excluded by subject or privacy filters, and [one partial PDF](downloads/recovered-doc.json) was byte-for-byte the prefix of an excluded fuller file. Two mixed memory exports contain identical data. Their project note corroborates the correction on the cone and attribution. These scans are discovery aids. Only the selected transcript projections received full individual readings. Unrelated personal files, secret material, excluded research, unexpanded archives and media content are outside the coverage claim. The results do not certify every theorem or every file on disk.

I reopened the five archives with generic member names inside project folders. Their 69 entries include 65 files already fingerprinted and four more objects, namely three launch scripts and a sound file. The [supplement](downloads/secondary.json) records the comparisons separately. In particular the bench packet describes an electrical replay of simulated fields. An acoustic stimulus is packaged separately. Neither supplies evidence of a completed physical cone experiment by itself.

Lean 4.36.0 also accepted [the common-return theorem and the triple obstruction](CommonReturn.lean). The [dependency output](lean/CommonReturn.log) distinguishes choice and propositional extensionality from the direct finite proof. [All 64 return cases](native/CycleReturn.obl) draw on a separate supplied change menu. The [emitter](returncycle.py) and [receipt](cycle.json) test 16 judgments. The sign-convention table and the action table each use 64 cases.

A final extension picked up [11 PDF texts and six other transcript records](downloads/extended.json), 1,651,079 extracted characters in 56 blocks. These 17 additional individual readings bring the [checked totals](coverage.json) to **226 reports and 1,627 blocks**. PDF page numbers in the text refer to the original document. The extracted order, notation and text layer can differ from the page as seen. Images, omitted attachments and screenshots remain outside that textual reading. The same three integrators received all 32 blocks of the first integration and the three-block supplement covering the additional 17 reports, common-return result and onset derivation. Their [checks](integration.json) are distinct from individual reader coverage. The four-site calculation was added in the final pass.
