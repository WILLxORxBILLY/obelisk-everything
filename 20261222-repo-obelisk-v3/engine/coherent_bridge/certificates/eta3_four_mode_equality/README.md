# Exact four-mode full-pair equality at spectral diameter three (`F₄(3) = F₃(3) = Q*`)

Self-contained in-repo proof notes and rational/outward-interval checkers unpacked verbatim from `obelisk-eta3-full-pair-F4-equals-F3.zip` (SHA-256 `bfd6baa5d25beb5cdfbc6cd4be904dc733cd522b053eec040edd2fb5d191ff8a`).

- **Owning theory note:** [`theory/acquisition/eta3-four-mode-equality.md`](../../../../theory/acquisition/eta3-four-mode-equality.md)
- **Independent audit:** [`reviews/20261124-eta3-four-mode-equality-audit.md`](../../../../reviews/20261124-eta3-four-mode-equality-audit.md) (**PASS**)
- **Canon adoption:** [`canon/measurement.md`](../../../../canon/measurement.md) §4.3 (`[R-048]`)

## Replay from repository root

With Python 3, `mpmath`, and `sympy` installed in `.venv` (assertions enabled):

```sh
sh engine/coherent_bridge/certificates/eta3_four_mode_equality/replay_repo.sh
```

The wrapper sets the import path for the sibling `verify_eta3_three_mode.py` checker and stops at the first failure. Pass an alternate Python interpreter as its first argument if needed. The pinned `FINAL-REPLAY.txt`, `FACE-REPLAY.txt`, and `REPLAY.txt` describe the original archive layout under `lab/eta3-finite-challenge`. Use the wrapper for the closing checks in this repository layout.
