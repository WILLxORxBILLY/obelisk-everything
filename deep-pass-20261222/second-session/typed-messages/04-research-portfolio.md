# 04-research-portfolio (research portfolio repo, Dec 20)

## Sources with Billy's words
- `Pass62/sessions/*.js`: Codex sessions. Speaker = entry marked "U". Nearly all are also in family 01 (noted per record).
- `conversation/*.md`: "## User" headings; only those not already in Pass62.
- `sources/packets/*/REPORT.html`: ledger of excerpts labelled Will/user (mostly Hermes chats, includes early theory and a pasted Discord chat). Marked quoted-by-ai.
- `sources/packets/*/checks/*.json`: two raw Hermes "user" rows.
- Theory files under `sources/` (CURRENT-POSITION, MISSED.md, claim maps, Lean comments): direct quotes attributed to Will/Billy.

## Counts (3192 records)
typed 2209, quoted-by-ai 553, pasted 430, handwritten 0. 511 carry an UNSURE note.
By source: sessions 2610, ledger 369, theory quotes 196, conversation 15, checks 2.
Left out: 243 "[metadata only]" user entries with no text.
Dates: 2026-09-21 to 2026-12-21 (ledger entries are undated).

## Important for whoever merges
- Many of his "YES. DERIVE ..." / "Pursue that." messages contain a question copied word for word from an earlier AI answer. These are split: his words = typed, copied part = pasted. Family 01 marks 123 messages as typed that are pasted here in whole.
- Unmatched formal questions of the same style stay typed with UNSURE.

## Checker
3011 exact, 28 loose, 153 "missing". All 153 are limits of the checker: it cannot decode the one-line JS pages (or an escaped row) when the text has non-ASCII characters. `scripts/04_verify.py` confirms all 153 as exact substrings of the decoded source. So the checker does not exit clean.

## Not read or not mined
- The 243 metadata-only entries (text absent here).
- CSV/index files (studies.csv, passages.csv, Files.csv and others) may hold more quotes of him; not extracted.
- Quote extraction from theory files is pattern based; unmarked or oddly formatted quotes may be missed. `.html` indexes not mined.
- PDFs: only Sessions.pdf was sampled and 9 report PDFs searched for chat markers; the rest not opened. docx, xlsx, git packs not read.
- PNGs not viewed (look like page renders). `inputs/companion-screenshot.jpg` shows an unsent draft starting "Now, after allllll the turns in t..."; not recorded.
- Ledger lines by Brian Moore and ARCH entries "recorded by Groves" (prose not his) left out.

## Messages that look most important
04-research-portfolio-02626, -02628, -02629, -02224, -02223
