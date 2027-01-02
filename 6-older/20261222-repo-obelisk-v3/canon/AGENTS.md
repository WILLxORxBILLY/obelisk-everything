# canon/

Approved foundational commitments (`geometry.md`, `fields_and_state.md`, `measurement.md`) + `rulings.jsonl`.

- `LOCK.sha256` prevents *accidental* agent drift. When Will directs a change to canon, update the file, append his verbatim quote to `rulings.jsonl`, and run `python3 tools/seal.py --canon` in the same pass.
- Every `Foundational Stipulation` in `canon/*.md` cites `[R-NNN]` from `rulings.jsonl`.
- Candidate dynamics, quantum lenses, and measurement realizations live in `theory/` so `canon/` stays clean.
