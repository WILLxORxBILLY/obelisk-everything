# Extraction and replay record

Both fresh extractions reproduced the exact ZIP bytes by running python -IB pack.py after python -IB replay.py. The base extraction had no optional inputs. The full extraction used all five optional inputs in [Replay](../Replay.md). Both passed, including byte comparison of each reconstructed archive. The PDF text reader emitted three font warnings. The separate Chromium test passed all 19,845 controller traces, the link and metric controls and viewport checks at 360 and 1160 pixels.

~~~text
PASS 213 repository sources
PASS surface
PASS wiring
PASS control
PASS native
PASS metric
PASS Lean 5 declarations
PASS both v6 pins
PASS 351 pages processed, three primary source archives, three prior PDFs
38 payload files plus manifest
b339d828a6a7a56234f4b1c382f930cce23f6492f9be54fe4ae6edff0705b669  Obelisk-Correspondences-22.zip
~~~

See [source audit](../Audit.md) for exactly which mathematical claims were checked.
