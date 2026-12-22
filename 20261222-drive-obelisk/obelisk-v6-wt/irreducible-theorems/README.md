# What local observation leaves out

The [research note](output/pdf/native-extension.pdf) proves a classification for finite, independent projective binary words. All input states are allowed. A native Heisenberg channel is a unital completely positive endomorphism of its own interface algebra. Only static existence of a global channel is required.

- **Page 1** gives the combined obstruction to exact erasure and universal extension.
- **Pages 2–4** reduce universal state extension to cross-commutation of maximal contexts and a condition on ordinary character laws.
- **Pages 5–7** prove the converse for channels via the separator lemma and give an explicit gluing construction.
- **Pages 8–9** give the exact sharp-memory bound and an operational interpretation of the planar boundary.
- **Page 10** separates a prescribed shared channel and the outstanding history question.

## Status

The extension to an arbitrary finite family is a mathematical derivation in this note. A separate model reviewer checked the argument, including the signed maximum calculation, the central conditioning, and the reduction from states. No Lean certification or claim of literature priority is made. The finite checks do not search over channels or states and are not the proof.

The input was the 13-turn Branch · comp archive. The extracted 39 files agreed with its ZIP. The SHA-256 of the verbatim transcript was `e450e312f4c7ad138a801ba365b5118831427c20df9e27212046ecba1e514274`. Lean source references use Obelisk v6 revision `0a19c8a3ee1db7dd6c70941b2d842401a32665c4`. No existing worktree is needed to read or run this note.

The external matroid convention is [Oxley, *On Crapo’s Beta Invariant for Matroids* (1982), equations (1.1)–(1.7)](https://www.math.lsu.edu/~oxley/Crapos-beta-invariant.pdf). The needed case is proved on page 6. The singleton nonloop is handled separately.

## Exact controls

Run `python3 check.py` with CPython 3.10+ and assertions enabled. The checked run used CPython 3.12.16. Its contract, results and validated provenance record are [contract.json](contract.json), [results.json](checks/results.json) and [manifest.json](checks/manifest.json).

The script enumerates all 416 antichains of nonzero subspaces spanning the binary three-space. Of those, 85 pass the minimal positive-support test. It checks the 294 resulting branch intersections and the obstruction labels for all eight alternating forms on each passing family. It also checks the sign-weighted maximum identity for all 791 nonempty multisets of up to five nonzero columns in that three-space. Five additional explicit ordered inputs are checked by maximizing the actual objective over every pair of sign strings and all eight conditioning labels. This includes repeated and disconnected columns and the seven nonzero columns of the Fano plane. In the script, large bit indices have priority, reversing the display order of the weights in the proof.

## PDF build

The typesetting source is [proof.tex](proof.tex). Run `python3 build.py` with Tectonic on PATH and the Python packages ReportLab and pypdf installed. The supplied PDF uses ReportLab 4.4.9 and pypdf 6.21.4. The script checks the page count and typesetting warnings, creates bookmarks and adds the running headers and footers.
