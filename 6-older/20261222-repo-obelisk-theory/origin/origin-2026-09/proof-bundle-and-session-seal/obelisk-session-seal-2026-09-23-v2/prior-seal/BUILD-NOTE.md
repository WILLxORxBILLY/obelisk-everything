# Seal build recovery

The first snapshot build stopped before sealing because it treated every audit-bound baseline file as UTF-8. A bound PNG began with byte0x89 and raised UnicodeDecodeError at build-seal.py's baseline copy loop. No canonical file was changed.

Correction: preserve binary files byte-for-byte, screen textual copies for recognized token/private-key patterns, and permit resuming only the unsealed staging directory. A packet containing MANIFEST.json remains protected from overwrite. The subsequent command output and final manifest/verifier establish the actual completed result; this failed attempt is not relabeled as a pass.
