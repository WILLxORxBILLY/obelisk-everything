# Origin — September 2026

The Obelisk project began before this repository existed.

On 2026-09-19 a question was raised about Gödel's diagonalisation and whether
"the eternal residual" is forced by the structure of a formal system. Within a
day that question became the Obelisk conjecture, expressed as a multi-workstream
Lean proof bundle. On 2026-09-23 a session seal recorded what had been settled —
that efficiency means residual minimisation, that stability means balance and
alignment, that a four-cornered scaffold does not require permanently flat
faces — and what remained open.

None of it had a repository. The work lived as downloads and zip bundles until
2026-10-20, when it was squashed into this repo as a single "initial import"
commit. Its own history did not travel with it.

This directory restores the beginning.

## What is here

A **distinct set** of the September material: 515 files, 11 MB.

- the founding note, `Obelisk conjecture.rtf`, dated 2026-09-20 09:59
- the proof bundle generated that same morning, `obelisk-proof-2026-09-20_072235`
  (23 workstreams, 74 Lean sources)
- the session seal, `obelisk-session-seal-2026-09-23-v2`, with its
  `DETERMINED-AND-OPEN.md`, provenance and verification scripts
- the earlier `obelisk-research-20261011` tree, including the `Obelisk.Deep`
  and `Obelisk.Deep2` Lean developments

`MANIFEST.json` records a SHA-256 for every file present.

## What is not here

Byte-identical duplicates were collapsed: the archive holds 1,282 files of which
only 543 are distinct, because the same proof bundle sits in four of the five
source locations. One canonical copy of each distinct file is included.

Also excluded: two `.DS_Store` files and 26 render-check PNGs (5.4 MB, viewport
screenshots from the seal's visual verification), which are not source.

The complete archive, with all five provenance folders and the full duplication
that shows how the material spread, is at:

    /Users/will/Documents/Archives/Obelisk/origin-2026-09/

## Provenance

The material was recovered from five independent locations: a pre-reset home
tree, a founder Downloads folder, a job-hunt folder, an external drive, and a
recovery collection. See `MANIFEST.json` and the archive's `INDEX.md`.

Nothing was destroyed or moved. Copies remain at all original locations.

## A note on completeness

The live proof tree (`theory/proofs/`) contains no `sorry`. **This historical
bundle does**, and that is the correct record rather than a defect.

Three `sorry` tactic lines remain:

    Deep/L06Interior.lean:111      reported UNPROVED
    Deep2/G1.lean:433              STATED and NOT PROVED
    Deep2/G1.lean:441              STATED and NOT PROVED

`G1.lean` says so itself in its own header, and adds that every consequence
below takes them as explicit hypotheses, so nothing depends on `sorry`. Two
later developments close them: `Deep/F7.lean` proves the two-sided span
theorem that discharges `L06Interior.lean`'s placeholder, and
`Deep2/Breakthrough2.lean` is a verbatim copy of `G1.lean` minus its two
`sorry` statements.

Stated here so the origin material is never mistaken for the current state of
the proofs: the argument began with open obligations and closed them.
