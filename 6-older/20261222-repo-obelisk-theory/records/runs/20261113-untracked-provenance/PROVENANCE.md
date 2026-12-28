# Provenance of four untracked items in the main checkout (tracker #211, workstream F)

Agent-written 2026-11-13 by Skyfire (subagent of the head session b7231f99). Read-only inspection of /Users/will/Developer/obelisk and of the Claude Code transcripts under ~/.claude/projects/-Users-will-Developer-obelisk*/. Nothing in the main checkout was changed. Searched: all .jsonl transcripts for the file names, for Write/Edit tool calls on them, and for shell commands that create or move them; .gitignore; repository text for links to viewer-dist; the ledger research/history/decisions.jsonl. Not covered: Antigravity or Gemini-side logs (not on disk in the places searched), so authorship of items 2 to 4 rests on the files' own headers.

## Finding common to items 2 to 4
No Claude Code transcript holds a Write or Edit call creating any of them. They were not written by a Claude Code session.

## 1. records/runs/20261108-link-disposition-checks/viewer-dist/
- Metadata: 960 KB, 8 files (index.html, flow.html, 6 files in assets/, a three.js licence text); directory mtime 2026-11-08 23:46.
- What: a Vite production build of package/viewer, written outside the project root.
- Who: the committed log viewer-build.log in the same run folder records the command (vite build from package/viewer with outDir set to this folder), so it came from the 8 November link-disposition check run. The run folder itself is committed (ef50064c); this subfolder was left out. Which session ran it I did not pin down.
- Will asked: no word of his on it found. Agents' notes record leaving it uncommitted "on purpose" (quoted in transcripts d37b11a3, 84cd99e6, e0a2d70d from STATUS.md; the head's own note of 2026-11-13 says leave alone unless he says otherwise).
- Ignore status: .gitignore has `dist/` (a directory named exactly dist) and `records/runs/*/work/`. Neither matches `viewer-dist`, hence the repeated "??".
- Links: nothing links to it as a deliverable. References are plain-text mentions (STATUS.md, run summary.json, events.jsonl, viewer-build.log, some proposal and ledger text).
- Privacy tests (counts): not run on built JS bundles as content; none expected. Absolute /Users/will paths appear only in the committed log, not here.
- Recommendation: add a .gitignore line for it (`records/runs/*/viewer-dist/`), as a build artifact, since it is regenerable from package/viewer and the log already documents the command. That is a bookkeeping edit; the head may do it alone.

## 2 and 3. research/proposals/polarity-catuskoti-ontology-2026-11-12.md and polarity-catuskoti-transcript-2026-11-12.md
- Metadata: ontology 34,836 bytes, mtime 2026-11-12 17:25:01 local; transcript 94,923 bytes, mtime 17:24:48 local.
- What: (2) an unadopted design proposal to replace the two horizontal axes with one polarity generator and a fourfold structure; its notice says it changes no theory text, ledger, register or Lean. (3) its companion: a turn-by-turn transcript of the working session that produced it.
- Who: the transcript's header names an Antigravity session `29991098-f8f6-44a8-b576-3d1e50de48ac`, model setting Gemini, covering 14:54 to 17:20 CST on 2026-11-12, and says Turn 14 was Will's request to include the transcript. So Will's session with a Gemini agent wrote both, saved into the workspace. This is from the files' own text; I did not verify it elsewhere.
- Will asked: the transcript says its Turn 14 was his request to include the transcript; his request for the proposal itself is in that Antigravity session, which I cannot read. No ledger row holds it (grep for catuskoti, polarity, 29991098 in decisions.jsonl: none).
- The word appears in Claude transcripts only as untracked-file listings or reads: 58aa4fb9 (git status listings, 23:35Z and 00:46Z), e13cf057 (status listings), b7231f99, and 783014d6 (the worker session in the cone-state-space worktree). In 783014d6 a message arriving 2026-11-13 01:01Z, marked as external pasted content, directed that session to read both files in a read-only theory session; I take that as Will carrying text across, but cannot confirm from the transcript. The brief's list of sessions 86df4ae0, d4e1903d and eb32d43f is not borne out: the exact file-name string `polarity-catuskoti` appears only in 783014d6, 58aa4fb9, b7231f99 and e13cf057; none created either file.
- Privacy tests (counts): ontology: email pattern 0, "sk-" 0, "api key" 0, "key=" 0, "/Users/will" 0. Transcript: email 0, "api key" 0, "key=" 0, "/Users/will" 0; "sk-" 2 (substring inside ordinary words, not credentials). The transcript reproduces Will's typed words, so it is his private conversation text and is already labelled "unadopted".
- Recommendation: leave untracked pending Will for both. They are Will's own Gemini-session output and a theory proposal; filing them in a held-source folder (like research/handoffs/gemini-thread-20261112/, with PROVENANCE.md, byte-copy, CHECKSUMS) is the right eventual home, but the house pattern files such material on Will's word, and the transcript contains his words (the ledger practice records them as statements, not rulings). If he says yes: file the pair together, unedited, as a held source; the proposal's links to ../../theory files would need checking by the repository link checks.

## 4. gemini-code-1794542414874.md (checkout root)
- Metadata: 16,431 bytes; mtime 2026-11-12 22:00:22 local (2026-11-13 04:00:22Z). The number in the name, 1794542414874 ms, is 2026-11-13 04:00:14Z, the export time. First seen by a Claude session at 05:51Z (b7231f99).
- What: a Gemini-tool export of a 23-turn conversation in which Will and a Gemini agent review the Obelisk sessions of 2026-11-12, close with the head's retirement, and Will asks for a prompt for a new Gemini session. It restates the stand-up prompt in the Gemini thread.
- Who: a Gemini coding tool, not a Claude session (no tool call in any Claude transcript creates it; the name is the export tool's pattern). Will's typed turns are in it.
- Will asked: his requests are inside the export; no ledger row covers the file. Ledger rows dec-20261113-onboarding-brief-pasted and dec-20261113-gemini-head-prompt-objections concern the neighbouring request for a new-head prompt, not this file.
- Privacy tests (counts): email pattern 1 (a personal-mail-provider address, not copied here), "api key" 1 (a sentence saying zero keys were found, no key present), "sk-" 0, "key=" 0, "/Users/" paths 10 (none personal beyond the home folder name).
- Recommendation: leave untracked pending Will. It holds an email address, so it must not be committed as is. If he wants it kept: file as a held source with that address redacted and the redaction stated in PROVENANCE.md, or move it out of the checkout root.

STATUS #211-F: done (read-only; one file written; no commits). Authorship of items 2 to 4 inferred from the files' own headers; Antigravity logs not searched.
