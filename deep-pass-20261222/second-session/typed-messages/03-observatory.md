# 03-observatory: notes

## Where Billy's own words are
- Codex session data inside the Observatory folders: `Observatory-01a289a3/sessions/*.js`, `Pass62/sessions/*.js` (rows marked "U"), `conversation/messages.jsonl` (role=user), `Five-01a289a3/*/data/?.json` and `WholePicture/sources.json` (role "U"). The speaker is the U/user marker. Messages already in `01-codex-sessions.jsonl` (2,362 matches) were not repeated.
- Rendered sessions in `GrandRead/history` and `Grand150` (letter names): H are Hermes, L Letta, C Claude Code, E Claude. Speaker is the "user" or "human" row. Hermes dates come from `Grand150/hermes.json`.
- ChatGPT, Claude Code lane, Cursor, Grok and Claude transcripts in `GrandRead/history` (D4, D5, D6, D7, D8 to D15, D18 to D21, D24, D30, D31, D34, D35, M1 to M4, M6): speaker is a "User" heading.
- `references/hermes/20260918_122813_40e191bd.md`: a Discord session from Sept 18. Rows tagged WILL (class will-discord-typed) are his.
- PDF chat prints (P7, P10, P14, P17, P47, P48): prompts picked out by hand or by the "=== Will ===" label.
- `WholePicture/Notebook.jpg`: handwritten page, transcribed by eye (one record). `WholePicture/P5893-0.png`: one typed word read from a Gemini screenshot.
- `WholePicture/voices.json`: 15 quotes marked [Billy], kept as quoted-by-ai because the originals (Sept 8, 21, 22) are not here.

## Counts
- 1,447 records: typed 1,237, pasted 194, quoted-by-ai 15, handwritten 1.
- Machine entries left out (tool notices, delegation notices, system text, agent-sent messages, empty attachment rows): 1,138.
- Dates: 2026-09-08 to 2026-12-21. 512 records have no date (Letta, Claude Code and rendered files carry none).

## Doubtful calls
- Letta and Claude Code rows mix Billy's chat with messages sent by other agents. I kept short chat-style rows as typed and left out agent-style openings as machine. Long polished prompts are marked pasted with UNSURE in note.
- Messages with a typed lead-in and a pasted block are split into a typed and a pasted record where the split was clear.
- One line holding an API key was cut out of a Hermes message (see its note).

## Checker
76 codex records come from `.js` files whose text is JSON-escaped, so the checker cannot match them. I decoded them with a JSON parser from the same file and noted this in each record. The Gemini screenshot record cannot be checked by script. Everything else is exact.

## Not read or not done
- `GrandRead/history/M5` (AI summary of exchanges, user lines paraphrased), `P11` (Codex chat print; same session as records in file 01), `P1`, `P4`, `P42`, `P51` (assistant text or pasted briefs): skipped.
- `Five-01a289a3/*/Book.html`, `Reader.html`, `WholePicture/index.html`: copies of data already read, not parsed again.
- `conversation/*.md`: rendering of messages.jsonl, not parsed again.
- `GrandRead/corpus.json`, `positions.json`, `Pass62/turns.json`: hashes and counts only, no text.
- Survey zips and "earlier" survey folders: AI-written catalogues. PDFs (Observatory.pdf, Five sources): AI output, not read.
- Other PNGs: folder views and sidebars, no words of his.
- D35 "User attachment" rows and Hermes "Attached Context" bodies: not Billy's typing, left out.

## Most important for "what is the Obelisk algorithm"
03-observatory-01446 (notebook page), 03-observatory-00005, 03-observatory-00012, 03-observatory-00014, 03-observatory-00582
