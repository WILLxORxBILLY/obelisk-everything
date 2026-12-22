# 11-core-and-proofs: Core and proofs (v6, v7, Palomar)

## Sources holding Billy's words
- One Claude Code session log (`2-core-and-proofs/earlier/claude-science/.../8247b2d2-....jsonl`, 11 Dec): 3 human messages (`type=user`, `origin.kind=human`, not sidechain). 2 marked typed, 1 pasted (reads as an AI-drafted handoff prompt). All three are marked UNSURE about who composed them. They concern the build and handoff, not the theory.
- AI-written Lean comments in the v6 repo, `archive/ObeliskArchive/V1/`: short quotes of Billy. One research JSON quotes his spelling of a name.

## Important fact
The v6 repo has been redacted: 441 places in current Lean files read "[the owner's words; kept in the source repository]". The originals (ledger `research/history/decisions.jsonl`, `theory/changes/`) are not in this scope. They should be looked for in obelisk-v5 / obelisk-v1 material. I searched the unpacked git history (bundle and pack) and found no unredacted copies.

## Counts
21 records: typed 2, pasted 1, quoted-by-ai 18, handwritten 0. Checker: 21 exact.
Machine user-role entries left out: 101 in the session log (tool results, meta, command text, queued task notices) plus 1 compaction prompt in the subagent record.
Dates: 2026-10-29 to 2026-12-11. Several quotes have no date.

## Gaps and limits
- Six short quotes exist only in git history, so the checker cannot read them. They are in `raw/11-core-and-proofs_git-only.jsonl`, not in the main file: "matrix and submatrix", "we measure by 2s" (Tables.lean, side chat 5 Dec), "not needed", "undecided", "ought", "no geometry" (old OPEN.md).
- Paraphrases of Billy are not recorded: old OPEN.md section "Said by the owner, not ruled" (commit 27758689), the "Antirule (Will, 8 Dec)" in AGENTS.md, "the owner's 01:00 overlap conjecture" in v7 verification notes.
- Skipped as not clearly his: "bridges" (CellRules.lean), quoted approved theory text ("line 15", "the same for every A", H1 wording).
- Git commit messages under his account name were not treated as typed; only a sample was read.
- Quote finding was by patterns (his/Will/owner near quote marks) plus a full list of quoted strings in V1 Lean. Unmarked quotes elsewhere could be missed. PNG figures were not opened (their names indicate computed plots).

## Most useful for "what is the Obelisk algorithm"
11-core-and-proofs-00006 (cells in terms of state of expression), -00009 (inside of cone and surface as the 'project'), -00012 (high potential perceived for two way persuasion), -00014 (highly excited and still not update its priors), -00007 (sliding straight out would constitute another A).
