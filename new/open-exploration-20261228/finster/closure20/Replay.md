# Reproducing Reports 119–126

[Results](README.md) · [Return ledger](Ledger.md) · [Core checks](verify.sh) · [Expected output](verification.log) · [Previous replay](../partners/Replay.md)

Use the writable audit archive with relative paths intact. The archive contains Native, the pinned Claude-b0e26f1e source, the joint proofs under Joint and the continuing research tree. The documented obelisk-core stand-in is used for the unavailable original v8 dependency. See [native notes](../../REPLAY.md). Neither the native tests nor the Lean lemmas certify physical execution.

This replay used Python 3.12 with assertions enabled, SymPy 1.14, python-flint 0.9.0, zstandard 0.25.0, Node 24, Lean 4.36 with matching Mathlib, Rust and Cargo 1.90, GCC 14.2 with OpenMP on little-endian x86-64 Linux, Playwright and Chromium 156. Set LEAN_PATH to the absolute Mathlib and dependency build paths, for example by making the entries of lake env printenv LEAN_PATH absolute in the Mathlib checkout. Keep hardware support for directed binary64 as described in the [bulk proof](../residual/proof/README.md). No fast math or disabled assertions.

## Native, formal and exact checks

From the extracted root run

~~~sh
set -eu
export src="$PWD/Claude-b0e26f1e/finster-20261230"
export joint="$PWD/Joint"
(cd Native/w/fundamental/rust && cargo build --locked)
export B="$PWD/Native/w/fundamental/rust/target/debug/obelisk-lang"
cd finster/closure20
sh verify.sh > replay-local.log
cmp verification.log replay-local.log
sh audit/peers.sh "$joint" > joint-local.log
cmp audit/peers.log joint-local.log
sh audit/more.sh "$joint" > more-local.log
cmp audit/more.log more-local.log
~~~

The new readers run before their generators. The scripts compare all logged outputs. Some generators rewrite committed CSVs deterministically. There are 33 successful new-bundle native judgments including the earlier actual fixtures, 33 separate reversed checks, one refusal and twelve formal scalar lemmas with printed dependencies. The peer scripts verify all source digests and replay both coherent-contact proofs, the selected-square theorem and the later outside-seed computation. No assertion depends on executing unpinned remote code.

## Directed endpoint certificates

From the same directory with the same environment run

~~~sh
export OMP_NUM_THREADS=2
sh audit/full.sh "$src" > full-local.log
cmp audit/full.log full-local.log
REBUILD=1 sh extend/proof.sh "$src" > refine-local.log
cmp extend/proof.log refine-local.log
~~~

[Full comparison](audit/full.sh) runs the original independent Gram, local, native and selected source Lean checks, plus all three bulk passes. The inherited initial upper pass is **supposed to exit 1** with 6,283 holes. Its stderr reports this. The wrapper requires the expected status, the identical hole report and the independent successful supplementary cover. All other checks require success. The [refinement proof](extend/proof.sh) then replays the new directed certificate, regenerates the uncompressed graft byte stream for comparison, verifies the two new Gram and contact calculations and replays the directed local enclosures. Omitting REBUILD saves the search but skips the rebuild line in the output. It does not waive any earlier cover. [Matched bulk totals](audit/full.log) · [Refinement counts](extend/proof.log) · [Graft stream](extend/delta.zst).

## Offline atlas

~~~sh
cd atlas
python3 -B build.py
sha256sum -c images.sha256
python3 -Bu render.py > render-local.log
cmp render.log render-local.log
sha256sum -c images.sha256
~~~

[Builder](atlas/build.py) · [Renderer](atlas/render.py) · [Log](atlas/render.log) · [Hashes](atlas/images.sha256). These checks exercise 125 views, 122 narrow layouts, slider values, earlier interactions and the eight new static plates. Browser and font versions can change image bytes. Graph coordinates use rounded displays of the exact data.

## Source retrieval in a checkout

The supplied source copies can also be obtained from local Git objects. Set src as in the [earlier checkout instructions](../bridge/Replay.md). From the repository root prepare an empty scratch directory for joint, with the four hashes below already fetched. This does not switch branches.

~~~sh
u=new/joint-acquisition-frontier
export joint=$(mktemp -d)
for item in \
 '20f037ea12ac5a8a34aeb5f2e763295319472c98 NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md FOUNDATIONAL-SYNTHESIS-20261231.md PRIORITY-RECONCILIATION.md UNPUBLISHED-THEOREM-REGISTER-20261231.md' \
 '32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c COHERENT-CONTACT-COVER-20261231.md MIXED-CONTACT-CONCURRENCY-20261231.md coherent-contact-cover-replay.js coherent-contact-cover-replay.json mixed-contact-concurrency-replay.js mixed-contact-concurrency-replay.json' \
 '4a19003d204fd74139ce31b0fbce31a70ff7b97e SELECTED-SQUARE-DUALITY-20270101.md selected-square-duality-replay.js selected-square-duality-replay.json' \
 'c72524da4c11f245a63c50893699448d907458cc FALSE-GEOMETRIC-BRIDGE-20270101.md seed-enlistment-replay.js seed-enlistment-replay.json'
do
 set -- $item
 h=$1
 shift
 for file in "$@"; do git show "$h:$u/$file" >"$joint/$file"; done
done
~~~
