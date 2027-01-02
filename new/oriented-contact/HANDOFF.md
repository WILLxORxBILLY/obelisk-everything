# Handoff · oriented contacts and signed port order

[Protocol theorem](README.md) · [E/U theorem](CODES.md) · [Evidence ledger](LEDGER.md) · [Search and proof transcript](replay.txt) · [Shared-order transcript](shared.txt)

For the integration owner, this branch adds only new/oriented-contact. Keep main and the published pin of Core LXXXVI intact. Suggested registry entries are the ten-contact failure of marked extraction, the 14/42 restricted optima, and the joint E/U ordering frontier. The unrestricted physical deadline remains 10–42. A useful next target is a certificate coupling several forbidden amplitudes of the **same** cat instrument, since testing each marked fibre separately is defeated at ten. Do not count the triple as a pair.

## Source cut

Repository WILLxORxBILLY/obelisk-everything. Parent 0de3535d34019ebe814e36b064c8ee6f3dd7d755. Main subsequently inspected at 840619dfeb9d387c1fb0755d84dff08f9d314fe6. [Head pins](branch-pins.tsv) record the later 75-head cut, including preserved Claude heads. This was a partial Git clone with all advertised branch trees and targeted blobs, not a full historical or private archive audit.

* 8fc51d762f22f08218e857ce0f2c51ba7ccb8ccc, new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXXVI-ROBUST-SIGNED-TENSOR.md. Earlier interface and Smith laws at 5a363469c2d6299126110a03ff41b209dc01e9b5 and 7ddad50f43da01452d6d3fca78b8f291d14db1ac. Core XX, XVII, restored charter, takeover and checkpoint manifests and algorithm-20261223/ALGORITHM.md inspected at the latter. See also Core LXXXVII at 6693e758092f4857ca15c89f7414cd52f3446cdc.
* 3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b, new/correspondences/27. 813ebe5b179ab4e027eb8b3bf1a471dea8849e90, new/correspondences/26 and 28. Follow-up 29 at 05813d2eddd6cabaa4643e2317c2d71d5e479f1c studies a different linear gate representation.
* d92abba426b55635cc47e15e88d22c280556e9bf, recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md and the compiler paths below. Canonical ORIGINS, ATLAS, registry and tools on the parent connect Blueprint and its implementation audit, v7 Recovery.lean and v6 Bridges/ConeQuaternionMemory.lean. See [ledger](LEDGER.md) for the boundary of those connections.
* openai/math at a2bbc6fd79ca59f967fa6599169d1e688ca75185. Family 382, preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex, especially lines 432–527 and 6991–7360. The two-error minor method and unsigned projection-order construction are prior work.

## Reproduce from the isolated branch

Use Bash, Git, Python 3.12.14, Matplotlib 3.10.8, g++ 14.2, Rust/Cargo 1.88.0, Lean 4.24.0. Use a fresh build location. Keep assertions on. The following starts in the repository root and assumes the checked-out branch includes these files. With a sparse checkout, include new/oriented-contact. On a complete checkout the fetches for existing objects are unnecessary.

~~~bash
set -eu
repo=$PWD
work=$(mktemp -d)
p=3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b
u=813ebe5b179ab4e027eb8b3bf1a471dea8849e90
r=d92abba426b55635cc47e15e88d22c280556e9bf
git fetch --filter=blob:none --depth=1 origin "$p" "$u" "$r"
mkdir "$work/src"
export SRC="$work/src" NINE="$work/nine.py" CATALOGUE="$work/CONTENTS.md"
for f in E.obl U.obl physical.py inject.py triad.py factory.py Deadline.lean native-build.sh
do
  git show "$p:new/correspondences/27/$f" > "$SRC/$f"
done
git show "$u:new/correspondences/26/nine.py" > "$NINE"
curl -fLsS https://raw.githubusercontent.com/openai/math/a2bbc6fd79ca59f967fa6599169d1e688ca75185/CONTENTS.md -o "$CATALOGUE"
test "$(git hash-object "$CATALOGUE")" = 89355037a3d6f344f8492c1ed63ff59bf2e1099c
export RUSTUP_TOOLCHAIN=1.88.0
bash "$SRC/native-build.sh" "$work/build" "$repo"
export B="$work/build/w/fundamental/rust/target/debug/obelisk-lang"
cd new/oriented-contact
sha256sum -c SHA256SUMS
bash replay.sh
~~~

This run copied the pinned Rust src and Cargo files and stand-in into the build layout of native-build.sh and ran cargo build --locked. The Rust tree is fb4005dcd47245e9395014c049f1dfdba70d6698, historical stand-in d3fa6b7f50383c662c439463be8903eea9ac8aa5. The missing v8 Space/receipt dependency prevents an untouched v8 replay. The .obl programs test signs, grades, report logic and collisions. They do not themselves execute physical contacts. Review source before running. The replay regenerates the four derived .obl files, catalogue and plot. Raster bytes can vary with fonts. The quick argument skips the large pair search and the previous nine-call proof. The full run compares both word lists byte for byte. The additional command python support.py --plain reproduces the slower symmetry-free check. No Lean Mathlib download is needed. No model or hardware service is contacted by the verification code.
