# 15-recovery-additions: the two later Codex recovery zips

## Where Billy's words are
- Phone screen-recording images: user messages are right-aligned peach bubbles. I detected that colour in the PNGs and read the deduplicated crops by eye. Bubbles appear in 1.69GB `12-sprint30h/mosaics` (G00825, G00833) and in 3.26GB sprint30i/30j mosaics and S10, S12, S13 frames.
- `archive-matched-spans/*.md` (3.26GB): archive excerpts with "Request" / "## User" headers.
- `Atlas-native-rate-crosswitnesses.md`: quotes of on-screen user turns, checked against the images.
- One long prompt and one short line show only partly on screen. Their full text was copied from `4-outside-problems/.../conversation/Portfolio.md`, outside my part.

## Counts (checker: 20 exact, 1 loose, 2 missing)
- 23 records: typed 17, pasted 4, quoted-by-ai 2.
- Machine entries left out: 0. `obl-unified/tables/node.jsonl` has Message nodes with role user but only digests, no text.
- The 2 "missing" are image-only (G00825, G00833), transcribed by eye; no text copy was found by phrase search. The loose one differs only by quote marks.

## Dates
Dated records run 2026-12-20T17:54:34Z to 2026-12-21T00:33:01Z. The atlas-session and quoted-by-AI records have no provable date (the atlas screens show about 4-6 AM and mention a December 21 listing).

## Uncertain
- Records 00002 and 00003 (typed lines inside the AI-style prompt): judged by style only.
- Record 00023: the AI calls it Billy's statement, but it reads like AI prose.

## Not read or not decodable
- PNGs were screened by bubble colour, not each viewed. A message never captured in a frame, or cut off, is not here. The long prompt's lower part is below the screen edge.
- OCR `.txt` files were phrase-searched, not read through.
- The four PDFs in `13-sprint30i/portfolio-exact` and the `.xlsx` were only phrase-searched; no user turns found. SQLite tables: columns and samples only, no conversation text seen.
- `INDEX.md` mentions an "8:55 PM exact user directive" at S11/G00988; I found no bubble or text for it in these two zips.

## Most important for "what is the Obelisk algorithm"
15-recovery-additions-00013, -00012, -00010, -00016, -00006
