# Integration handoff

[Proof](README.md) · [Controller](decision.json) · [Replay](replay.txt) · [Ledger](LEDGER.md)

Publish the 38 upper bound and $197/8$ mean together. Keep the historical 42 construction and its optimality within the old decoder menu. The new step is a joint XOR of three signs with one **port** consumed in each block. The fresh packet promise game now has an exact 38 solution with a matching density lower bound. The instrument is unconditional in the closed stationary hidden-qubit model. The density lower bound has additional interface hypotheses.

## Pins

WILLxORxBILLY/obelisk-everything, branch research/native-signed-sections-0de3535d. Parent 458500888f4a48bee258c117362e6234bbca50a7. Inspected main at acde69717cbfd9a07463863d7b0ab8e35e03551e. No integration into main. See [previous pins](../phase-deadline/HANDOFF.md) and [foundational sources](../oriented-contact/HANDOFF.md).

* 3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b, new/correspondences/27. Paired model, 14-call issuance, two-port operation, return instrument and native build.
* 5b91444bc45e963bf6fa8af6c1248cf25177836c, new/oriented-contact. Ten-call T identity, prior decoder game, exact word arithmetic and comparison chart headers. The independent E/U code results and Core LXXXVI at 8fc51d762f22f08218e857ce0f2c51ba7ccb8ccc remain separate from the operator identity.
* 458500888f4a48bee258c117362e6234bbca50a7, new/phase-deadline. Paired half-overlap lemma and unrestricted ten-call obstruction.

## Replay

Use Python 3.12, Matplotlib 3.10.8, Lean 4.24.0, Rust/Cargo 1.88.0. From the isolated branch with both this folder and new/oriented-contact checked out, run the following.

~~~bash
set -eu
work=$(mktemp -d)
p=3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b
r=d92abba426b55635cc47e15e88d22c280556e9bf
git fetch --depth=1 --filter=blob:none origin "$p" "$r"
export SRC="$work/27"
mkdir "$SRC"
for f in physical.py inject.py Deadline.lean native-build.sh
do
  git show "$p:new/correspondences/27/$f" > "$SRC/$f"
done
export RUSTUP_TOOLCHAIN=1.88.0
bash "$SRC/native-build.sh" "$work/build" "$PWD"
export B="$work/build/w/fundamental/rust/target/debug/obelisk-lang"
cd new/triangle-decoder
sha256sum -c SHA256SUMS
bash replay.sh > "$work/output"
diff -u replay.txt "$work/output"
~~~

This replay regenerates the tree, diagram, Decision.lean and native programs in place. Pixel hashes depend on fonts. The original Rust interpreter used the historical core stand-in as documented in the sibling handoff. Its complete v8 Space dependency remains unavailable. The native runs evaluate the actual policy by other, change and force under the two chart headers. The same Boolean decision applies on both charts. They do not simulate hardware or infer the comparison code from the rank-three operator.

Decision.lean checks the finite sign decisions, unused ports at the output and arithmetic capacity. Triple.lean and Deadline.lean verify the operator identities. The Clifford reduction, finite search, action on references, proof of the density lemma and whole instrument are not end-to-end Lean formalizations. Local signs have an independent exact stabilizer check. Search enumerates supports and can grow exponentially or worse with the number of letters. The compiled seven-letter program has constant size, with twenty reachable leaves and a five-query cap.
