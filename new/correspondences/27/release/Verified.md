# Papers 27 · Verification receipt

Two fresh extractions, each with the 39 payload files and inner checksum manifest. Python 3.12.14 isolated portable and full replays and both repacks exited zero. The archives compared identical. The second extraction also passed the Chromium check. Full replay output follows.

~~~text
PASS 313 repository sources
PASS factory
PASS physical
PASS triad
PASS native
PASS witness
PASS stress
PASS Lean eight audited declarations
PASS both v6 pins
PASS Bravyi and Navascues PDF byte digests
39 payload files b8228f260b0cd75ddbbc64f047e36bf790f967c3460081dfd5bb1ecf9bcbca34  Obelisk-Correspondences-27.zip

PASS 56 slots, 362 angle and middle-bit combinations, 64 sign words, cost, drift, SVGs and both widths
~~~

The Lean 4.24.0 declarations passed with trust zero and warnings as errors. Both native cases returned success and the six deliberate mutations each returned status 2. See [Replay](../Replay.md) for commands and scope. This is an archive and model verification only.

Git CLI authentication was unavailable. The connected GitHub provider published the proof as 9639128b755247704740d903c4b766d9932f336b from the same tree as local b6c95b1931510bcf52b55de307cca963aa70097d. Its account identifiers matched the owner. All 17 proof files were downloaded and byte-compared. The provider creates its own commit metadata.
