# Session continuity and repository operation

This runbook makes each session change the current workspace rather than merely accumulate another handoff. Optimus owns integration; Will does not maintain the register or repeatedly ratify his own instructions. *Note 2026-11-14 (agent-written, tracker #228): arkenOS, and with it Optimus, is retired as lead (W-061, 2026-10-29: "retire it but i want things to be set up such that arkenOS can pick up new work as i see fit"); the head session Will names integrates, as `CLAUDE.md` says.*

## Start from the current state

1. Read [CURRENT](../CURRENT.md), the [complete session/decision ledger](history/README.md), [system requirements](system-spec.md) and the relevant theory/question files before choosing work. Check unprocessed/new/changed history coverage; retrieve and reconcile relevant prior work rather than asking Will to repeat it. Check the [direction/readiness register](operating-state.json), not only private memory or the last chat.
2. Inspect the actual artifacts and relevant open issue comments. A prior completion message is not verification. Extend existing work; do not reopen settled source-audit searches or old proposal approval questions without new evidence.
3. If instructions conflict, recover the primary statement and record the exact conflict. Do not silently pick a convenient older summary. Later explicit corrections supersede incompatible agent interpretations, not untouched source bytes.

## Integrate a direction in the same session

A direction is not a proposal awaiting another generic approval. For every consequential owner correction or decision:

1. Preserve its primary locator and a bounded, attributed statement. Label it **confirmed direction**, **proposal**, **inference** or **open choice**; do not collapse these categories.
2. Update the authoritative current file that the next worker will read. For operational directions, add/update a stable row in [operating-state.json](operating-state.json), including evidence, affected integration paths and disposition. Substantive meaning still belongs in [theory/decisions.md](../theory/decisions.md), not in a workflow status pretending to prove theory.
3. A confirmed direction can be integrated while its required implementation is still open. Say so in readiness/issue state. Do not label the underlying system implemented because its requirement is written down. If integration is deferred, give an owner and concrete reason; never drop it into an unowned handoff.
4. Update affected current instructions and put a visible historical notice on any superseded proposal still reached from the repo. Do not rewrite preserved sources or recorded runs. Do not require blanket adoption of an old document to act on an explicit new direction.
5. Regenerate and verify:

   ```sh
   python3 tools/operating_state.py render
   python3 tools/research.py check
   ```

6. Close only reviewed/verified assignments; link their result in the issue. End with what changed, what passed, and what remains unknown. A sealed partial result must leave assignments explicitly partial, canceled or superseded—not falsely complete.

## One home for each kind of state

- **Direction disposition, historical-document standing and readiness:** `research/operating-state.json`. `CURRENT.md` is generated from it; do not edit the generated view by hand.
- **Theory meaning:** `theory/current.md` and `theory/decisions.md`, preserving source distinctions.
- **Research questions and instrument linkage:** `research/registry.json` and its thread files.
- **Live assignments:** workspace issues. Use one issue per independently finishable output, a distinct owner and an objective finish condition. File artifacts remain usable without mistaking an old issue state for current scientific truth.
- **Results:** immutable records under `.arkenos/runs/`. Reviews state exactly what they cover. A hash proves identity, not meaning; passing structural controls do not prove scientific validity.
- **Private memory:** pointers and lessons only. A binding project direction must also reach shared current instructions.

## Readiness is scoped

`python3 tools/research.py check` checks software, source/catalog/link integrity and operating-state consistency. It does not certify the entire language, compiler correctness, scientific validity, archival completeness, recovery or reduced personal burden.

The gate register must keep absent implementation **not implemented**, untested claims **unverified**, and design choices **open**. A verified gate needs actual evidence. All gates verified is a necessary bookkeeping condition for `production_ready: true`, not automatic proof that the evidence is adequate. Independent substantive review remains required.

No publication, external-service write, dependency installation, Git initialization, destructive operation, bulk source migration or new theory adoption is authorized by this runbook. Ask only for genuine consequential choices; do not ask Will to restate confirmed premises or manage our process.
