---
name: obelisk-canon
description: Use when auditing, citing, or updating Obelisk canon (`canon/`) or recording a new founder ruling in `canon/rulings.jsonl`.
---

# Obelisk Canon Workflow

1. **Will's latest word governs (`[R-010]`):** Whatever Will types or pastes is authoritative on what the model is. Never push back on process rules; push back only on mathematical, theoretical, or code merits.
2. **Updating canon when Will directs a change:**
   - Edit `canon/{geometry,fields_and_state,measurement}.md` to match Will's word.
   - Append his dated verbatim quote `R-NNN` to `canon/rulings.jsonl` and cite `[R-NNN]` on any `Foundational Stipulation` added or changed.
   - Run `python3 tools/seal.py --canon` and `python3 tools/check.py` in the same pass.
3. **Keep canon lean:** Candidate dynamics, quantum lenses, and measurement realizations belong in `theory/`; use the Scope Table at the bottom of each canon file instead of adding `Explicit Scope Note` paragraphs.
