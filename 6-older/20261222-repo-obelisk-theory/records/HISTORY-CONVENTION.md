# How history is kept inside the repository

Agent-written by ratchet, 2026-11-14, tracker #229, on Will's typed direction of 2026-11-14 to the head session: "we
need the whole repo to be on the same page and not regressive and entropic". Bookkeeping: this page says where old
pictures may still be read, not what the model is. What the model is now: [theory/current.md](../theory/current.md) and
the approved text, [theory/CURRENT-POSITION.md](../theory/CURRENT-POSITION.md). The pictures a ruling has ended are
listed, each with its ruling and the approved sentence that replaced it, in
[theory/superseded-pictures.json](../theory/superseded-pictures.json). `make baseline` (`.github/scripts/check_baseline.py`)
checks this convention.

An ended picture may appear only where one of these says it is history:

1. **By location.** Any file under a folder named `history/` is history.
2. **A whole page.** A page that is history opens, directly under its title, with one line beginning
   `> **History, not current.**`, giving the date, the ruling that ended it and where the current statement is. For example:
   `> **History, not current.** As it stood on 2026-11-10; overtaken by W-105 (TC-044). The current statement is theory/current.md.`
3. **Inside a current page**, only:
   - in a paragraph (a list item and a table row each count as one) that carries a history marker: `(History:`, a
     leading `*History:*`, `**History:**` or `*History (...)*`, or a sentence or table cell that begins `History:` or
     `History.`;
   - in a section whose heading ends `(history)` or begins `History`, down to the next heading of the same or a higher
     level;
   - in the section "Superseded pictures: do not use as current" of `theory/current.md`;
   - in a sentence that states the ending: it quotes the ruling that ended the picture, or names that ruling's key with
     a word of ending ("withdrawn", "replaced", "ended", "history", "no longer", "ruled out", "reworded", "overtaken"),
     or the clause itself says the thing "is history", is "kept as history", "is withdrawn" or "was archived", is "no
     longer part of the theory" (or "no longer a candidate"), stays "as mathematics", or reports what an old row or
     line "read".

A link's target and a file path are addresses, not statements: a link whose target is the file `TC-032-archive-tent-and-envelope-measure.md` says
nothing about a tent, and `theory/history/x.md` states no ending.

Anything else that asserts an ended picture is a statement of it as current, and the check reports it with the file,
the line, the picture, the ruling and the replacement sentence. Fix it by rewording to the current statement, or by
marking it as history in one of the ways above.

Entry pages (`AGENTS.md`, `CLAUDE.md`, `README.md`, `CURRENT.md`, the top of `STATUS.md`, `theory/README.md`,
`.claude/agents/*.md`) point to `theory/current.md` and `theory/CURRENT-POSITION.md`, and call nothing else "current"
that is history by this convention or dated (by its own "As of" line or a date in its path) before the newest
approval. Such a pointer is history, and passes, under the same exemptions as a picture: a paragraph with a history
marker, a section headed "... (history)", or a statement of the ending in the pointer's own sentence or the sentence
right after it ("... the current state is X. *Overtaken 2026-11-14: ...*"). A word of ending elsewhere in a long
paragraph does not excuse a bare pointer. `CURRENT.md`'s "As of" date and the date of
`STATUS.md`'s top section (the part above the line "Earlier notices (history)") are not older than the newest dated row
of `theory/APPROVALS.jsonl`.

**A line an approved row binds word for word.** When a claims-list row that is still approved binds a line word for
word, and a later ruling ended only part of it, the line stays as it is, with a reading sentence naming that ruling
beside it (after the row, in the same section). It is listed in `bound_approved_rows` of
`.github/scripts/baseline_zones.json` (file, row id, ruling, reason); the check excuses only the ended words inside
that row's statement, only for a picture that ruling ended, and only while the row is approved and the reading
stands, and an entry that excuses nothing fails. Everything else is reworded or moved to history.

A new ruling that ends a picture adds an entry to `theory/superseded-pictures.json` (its key, a quote the check can
find in that row, the approved sentence that replaced it, and the wording that asserts it) and an item naming the
ruling's key in the "Superseded pictures" section of `theory/current.md`. Nothing here is pinned by hash, count or
line number.
