---
name: obelisk-theory
description: Use when writing, updating, or reviewing theoretical notes, theorems, dead ends, or mathematical lenses in `theory/` or `lean/`.
---

# Obelisk Theory Workflow

1. **Check prior ceilings first:** Read `theory/DEAD_ENDS.md` and `theory/INDEX.md` so you don't repeat a settled impossibility.
2. **Lightweight frontmatter:** Start each `theory/**/*.md` file with YAML frontmatter containing `title:` and `status:` (`proved-theorem` | `conditional-result` | `candidate-model` | `lens` | `dead-end-registry`), plus optional `layer:`, `sources:`, `breaks_ceilings:`.
3. **Lean proofs (`lean/`):**
   - Zero-Mathlib canonical proofs live in `lean/Canon/`; lens proofs in `lean/Lenses/`; Mathlib proofs in `lean/Mathlib/`.
   - Keep zero `sorry` across `lean/`.
4. **Verify:** Run `python3 tools/check.py` (which auto-regenerates `theory/INDEX.md`).
