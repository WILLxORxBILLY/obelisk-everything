# Session accounting (tracker #131)

Agent-written 2026-11-11 by the Claude Code session `62d1a55c`, seal, applying `review.md` finding 8 (tracker #131).

**The raw turn files' `kind` labels are unreliable; the ledgers are authoritative.** In `raw-turns.jsonl`, `raw-part1.jsonl` to `raw-part3.jsonl` and `../20261111-seal/raw-turns-178-on.jsonl`, the `kind` field is the extractor's guess, and it is wrong for about 120 turns: task notices and agent hand-backs are labelled "typed (mid-turn)"; turns 178, 179 and 181 are labelled "typed"; and Will's typed text after a side-session reminder is labelled "system" (turns 69, 99, 100, 103, 116, 152, 154 to 157 and 163). The ledgers (`LEDGER-part1.md` to `LEDGER-part3.md` here, `../20261111-seal/LEDGER-part4.md`) correct every one in their turn headers and Trigger lines, and their label governs. The raw files' `user` text is faithful to the session transcript (`review.md`, "What I checked"); only the `kind` field is unreliable. The raw files are left as extracted and are not rewritten.

Other corrections made under the same review: turn 1 is a prompt drafted by session `346801cb` and pasted by Will (note in `LEDGER-part1.md`); turn 151's quoted line is the session's sentence (note at the end of `LEDGER-part4.md`, since part 3 was left as written); turn 205's misquote and turns 207 and 208 are in `LEDGER-part4.md`.
