# Obelisk · What must survive a meeting?

Open [Book.html](Book.html) from this folder for the complete research edition. The book works locally. Keep its lib folder and the study directory in place. The reader contains private session text. The older Reader.html one directory up belongs to the previous edition.

Start with [the grand synthesis](Foundations.md) and [the common equations](Kernel.md). For a direct route between any two investigations use [the fifteen connections](Dependencies.md).

| Derivations | Cross-session proofs |
|---|---|
| [Otherness](chapters/O.md) · [Prior art](chapters/P.md) | [Algebra](bridges/Algebra.md) |
| [Joint records](chapters/J.md) · [CLOCK](chapters/C.md) | [Physical history](bridges/Physics.md) |
| [ONE BIT](chapters/B.md) · [COPY](chapters/X.md) | [Information](bridges/Information.md) |

The new calculations are in [Joins](Joins.md), [Carrier](Carrier.md) and [Renewal](Renewal.md). The late [order-of-repair report](Order.md) is included separately from the advisory problem. See [scope and evidence](Scope.md) before interpreting historical claims.

The turn register is [Turns.tsv](Turns.tsv). The textual indexes are [Declarations.tsv](Declarations.tsv) and [Sections.tsv](Sections.tsv). The raw files represented by the index are stored by content hash under sources, mapped back to original paths in [files.json](data/files.json).

The scripts use Python 3 and Node. From the original folder, verify.py requires the original log prefixes and the neighboring native Obelisk launcher. It compares the logs, projection files, source snapshots and 14 exact receipts. controls.py independently checks scheduled counts and both clock polynomials. build.py generates the local book from the saved materials. mathcheck.cjs and check-reader.cjs validate its expressions and references without a browser. The capture and gathering scripts are historical tools for assembling a snapshot. Executing them can replace the captured data with newer material.
