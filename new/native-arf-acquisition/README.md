# J8 Arf acquisition

This note records a finite native check on the J8 chart. It does not claim a physical readout, a sector selection, or a result beyond the stated banks.

The chart rows are `[22, 41, 73, 134, 97, 146, 148, 104]`. A refinement label `c` has basis square signs `q_c(e_i) = c_i`. On this chart the Arf invariant of that refinement equals the base square sign `q_0(c)`.

Fixed linear observations of the label force Arf only when they recover the whole label. Eight independent square signs suffice. Any seven leave two labels with the same record and opposite Arf. The Fundamental interpreter checks that collision on explicit 64-case banks, and it derives Arf from the eight reconstructed square signs. Adaptive linear queries force Arf in worst-case depth 5.

The same replay recomputes the Core LXXXVII cut numbers: every oriented 4+4 partition has `lambda = 0`, 14 have `rho = 2` and 56 have `rho = 4`, the M20 split has rank 1, and the overlapping panels have rank 16. Those ranks stay the same for an Arf 0 refinement and an Arf 1 refinement.

Replay, from the repository root, after the native interpreter is built:

```sh
python3 -I new/native-arf-acquisition/replay.py
gcc -O3 -o /tmp/arf-adaptive new/native-arf-acquisition/adaptive.c
/tmp/arf-adaptive > new/native-arf-acquisition/adaptive.json
```

The plates are in `plates/`. Source pins are in `pins.json`.
