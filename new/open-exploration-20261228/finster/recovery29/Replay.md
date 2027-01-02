# Replay and scope

The increment is [191–197](README.md). [Full deterministic transcript](verification.log) · [File hashes](data.sha256) · [Source commits and blobs](sources.tsv). The standalone archive adds this tree to release 28, retaining native sources and its earlier readings. The large prior global certificates remain in their historical releases. Replay here checks the new increment, using earlier theorems as cited.

## Run from the ZIP

Linux x86-64, Python 3.12 with assertions, python-flint 0.9, SymPy 1.14, NumPy 2.3.5, Lean 4.36 with matching Mathlib on LEAN_PATH, and the compatible Rust evaluator. The atlas replay uses Playwright 1.62 and Debian Chromium 156.0.8078.79 with the same installed fonts. Renderer or font substitution can change screenshot bytes.

~~~sh
set -eu
sha256sum --quiet -c MANIFEST.sha256
(cd Native/w/fundamental/rust && cargo build --locked)
export B="$PWD/Native/w/fundamental/rust/target/debug/obelisk-lang"
cd finster/recovery29
sh verify.sh >my-replay.log
cmp my-replay.log verification.log
sha256sum --quiet -c data.sha256
~~~

In the checkout start in this folder with B set to the compatible executable. The driver verifies hashes before and after, checks every group’s exit status and compares its captured output. To regenerate the ZIP at the release commit run `python3 bundle.py /path/to/28-Audit.zip /path/to/29-Audit.zip`. The script checks the exact parent digest and reads the committed files, verifies checkout equality and reopens every member.

## Checks

* 191 uses 10,402 closed cells with independent fixed-point replay. Its endpoint impossibility proof has separate Arb and rational certificates.
* 192 and 195 include matrix products, graph propagation, sparse rank checks, distant counterexamples and native tests of explicit schedules. The native interpreter runs both good and individually reversed judgments.
* 193 checks 100 exact matrix pairs and the scalar bounds. 194 uses 2,329 radius cells, 2,764 on replay and separate near-hinge slope covers. The full Pauli controls include noncommuting directions. Duplicate or missing cells must fail.
* 196–197 check rational examples against the actual independent-product price where claimed. Their threshold and calculus checks include exact identities and two-site obstructions to the scalar certificate.
* Six Lean files check selected scalar implications, algebraic identities, sign and Boolean steps. The full matrix, integral, compactness and rigidity proofs are written mathematics. The interval certificates run outside Lean. The result is not an end-to-end formalization.
* Fourteen plates are regenerated offline, checksummed and tested at desktop and narrow widths. Static plots show selected formula evaluations. All proofs use exact comparisons or directed enclosures independent of display rounding.
