# Scratch files of the deep-pass session, saved on 2027-01-02

Agent-written. On 2027-01-02 the user asked that everything be saved, committed and pushed, with nothing left behind. The deep pass's results were already committed. This folder keeps the rest of its working files: the scripts, logs, reader and audit drafts and notes in its temporary scratch folder that were in no Git object of this repository.

- `session-scratch-20270102.tar.xz` (6.7 MB; SHA-256 `6c6d4d8342f456136a80024881d722f9d754b66c2b77100506b2c99dd5668a84`): 2,010 files, 43.9 MB unpacked, under `scratch/`. Unpack with `tar -xJf session-scratch-20270102.tar.xz`.
- `MANIFEST.tsv`: every packed file with its original size, the SHA-256 of the packed bytes, and whether it was redacted.

**Redacted.** In 668 files, local paths on the MacBook, the machine's name, e-mail addresses, temporary-folder paths and scratch paths were replaced by `[MacBook path]`, `[the MacBook]`, `[email removed]`, `[tmp path]` and `scratch`. A recheck found none of them, and no credential pattern, in the packed files. Scripts may need their `scratch` paths set again before they run.

**Not packed, and why.**
- 12,739 scratch files are already in Git objects of this repository (this branch, `main`, or the lane branches on GitHub), byte for byte.
- Copies of material kept elsewhere: unpacked collection archives (the archives are in this repository), Drive downloads and transcript copies (the originals are on the Drive; their receipts and manifests are in `backfill-20261231/`), Lean build folders (rebuildable; the evidence is in `candidates-20270101/lean-rebuild/` and the audit folders), downloaded papers and their text, copies of peer branch files, and third-party libraries.
- Derived index files over 1 MB (word and quote indexes over the collection); the scripts that build them are in the archive.
- 12 files, for privacy: two that contain transcript turns, and ten transcript indexes or user-message extracts whose sources are on the Drive.
