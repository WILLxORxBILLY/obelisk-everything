# SPDX-License-Identifier: MIT
"""ERA: history. Not the current model; kept runnable and tested as software. Rests on a picture a later ruling
ended: worlds built from moving cells and the archived drawing rules (see each world below). Rulings: W-090
(2026-11-10, "a fixed place"); W-091 (2026-11-10, "the angle test from A has no meaning"); W-085 (2026-11-10,
"the tent is dead"). Agent-written 2026-11-14 (tracker #231); it adopts and retires nothing. The current model
is stated in theory/CURRENT-POSITION.md (theory/current.md opens with it in plain words); this module's group
and evidence are in package/ERAS.json.

Synthetic worlds for instrument qualification and hypothesis tests.

W1 (planted): known truth by construction; ``planted.generate_cells`` is the
cell world of theory/changes/TC-020 (pure Python), ``planted.generate`` the
pre-TC-020 fixed-ray world. W2 (sorting): self-sorting arrays, elements
placed as labelled cells by a declared mapping. Readings (``reading``) and
W2 need the optional extra ``worlds`` (numpy, scipy). Nothing here is a
theory claim; each world declares its own application mapping.
"""
