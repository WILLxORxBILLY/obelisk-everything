# Handoff for the Haar error estimate

[Statement and proof](README.md) · [Ledger](LEDGER.md) · [Transcript](replay.txt)

This increment supersedes the numerical ten- and eleven-call worst-case floors. It strengthens the quantifier to Haar average for the stated input. The precise deadline remains a separate question. Section 4 gives a terminal rule with the same quantitative guarantee at equality. Neither of the completed deadline proofs needs the new rule.

Repository WILLxORxBILLY/obelisk-everything, isolated branch research/native-signed-sections-0de3535d. Parent 1ab71c0b69ab7cf0110ecb231954634294e1a22c, new/phase-lift. The weighted argument replaces the estimate at 458500888f4a48bee258c117362e6234bbca50a7, new/phase-deadline/ERROR.md. The operational model is from 3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b, new/correspondences/27. See the [parent instructions](../phase-lift/HANDOFF.md) for rebuilding the pinned Rust interpreter and source references. No update to main.

With B pointing to that interpreter and Lean 4.24.0 on PATH, use Python 3.12 and Matplotlib. Run from new/haar-gap with new/oriented-contact present.

~~~bash
set -eu
sha256sum -c SHA256SUMS
out=$(mktemp)
bash replay.sh > "$out"
diff -u replay.txt "$out"
~~~

Lean reduces three finite maxima by kernel computation and checks a scalar half-threshold implication. The Python calculation independently integrates all beta moments through degree twelve as fractions, checks an exact commutator integral, generates the plot and exercises the native sign logic. The interpreter uses the previously documented Space stand-in. Raster bytes may vary across fonts. The Haar argument, tableau transport and full controller theorem are mathematical proofs outside Lean. The twelve-call denominator in the replay is conditional on a successful game. It makes no assertion that the twelve-call game succeeds.
