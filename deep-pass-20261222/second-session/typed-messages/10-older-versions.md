# Notes: 10-older-versions

**11,143 records**: typed 8,245; quoted-by-ai 2,520; pasted 378; handwritten 0. Checker: 11,038 exact, 105 loose (multi-line markdown quotes or CSV quote doubling), 0 missing. Dates 2026-09-02 to 2026-12-09; 185 undated.

## Sources and speaker markers
- `Obelisk_real/index/founder-message-locators.jsonl` (8,253): 3,303 from his verified Discord account; 4,950 Hermes "user"-role rows. **2,265 records are cut at 180 characters or by the ledger at 300** (note says TRUNCATED; most are these index rows). Full payloads are in private release assets, not here.
- v3 `WORKFLOW-output.json.gz` items (1,067) and word ledgers: quotes of his message archive, which is not in this copy.
- v3 72-hour turn ledger (936, "YOU:" lines); handoff `rulings.csv` (280); DECISIONS, rulings lists, canon rulings, WILL-WORDS.
- Three Antigravity transcripts ("User" headings), mixed turns split into typed and pasted; Gemini, Claude, Grok captures in v4; meridian Discord transcript, terminal capture, notes; podcast session transcript.

## Judgment calls
- 3,477 records carry UNSURE. Hermes rows without a Discord or [Billy] prefix are not verified as human; long capitalised ones are marked pasted.
- Excluded by pattern (some of his may be among them): 2,253 Hermes system or relay texts, 286 agent coordination, 308 delegated prompts, 85 cron, 569 ledger machine lines, 1 Grok notice, 26 command lines.
- Duplicates skipped: 7,809 Hermes database copies, 2,426 Hermes copies of Discord, 1,971 repeated quotes. Dedupe is text containment, so near-variants with different cuts remain.
- 159 decision-record quotes not clearly his were left out.

## Not read or not mined
- Theory-repo files identical to the excluded repo (other workers), including files inside `obelisk-theory-main.zip`.
- Data: `.gz` model outputs, `.tab`, `.csv` datasets, `.xlsx`, `.docx`, `.npz`, `.pkl`, `.pyc`, git internals. Nested `.zip`/`.tar.gz` contents only where unpacked text was listed.
- Code, logs, Lean and most agent reports: searched only by pattern or for directly attributed quotes, not read. Unattributed quotations there may be missed.
- 11 JPGs viewed as a sheet: app screenshots, no handwriting.
- `Obelisk_real` catalogs hold locators, not words. `gemini-thread-20261108.md` repeats the first transcript.
- Inline-quote pass (small share) can catch wrong fragments; check the "inline quote" records before relying on them.

## Most important for "what is the Obelisk algorithm"
10-older-versions-10579, 10-older-versions-10585, 10-older-versions-07137, 10-older-versions-10884, 10-older-versions-11034
