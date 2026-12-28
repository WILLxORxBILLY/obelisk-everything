# Reproduction

Run from this directory in the research checkout. [Output](replay.log) omits the varying temporary directory line. The consolidated checkout alone lacks the separate language branch object. Fetch it by its pin if needed.

```sh
set -eu
root=$(git rev-parse --show-toplevel)
pin=b8e969c9557e1bc8e88e1162436ba6d407d86ddd
git cat-file -e "$pin^{commit}" || git fetch --depth=1 origin "$pin"
tmp=$(mktemp -d)
mkdir -p "$tmp/w/fundamental" "$tmp/obelisk-v8/rust/crates"
cp -R "$root/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust" "$tmp/w/fundamental/"
cp -R "$root/obl-20261223/obl/obelisk-core-stand-in" "$tmp/obelisk-v8/rust/crates/obelisk-core"
(cd "$tmp/w/fundamental/rust" && cargo build --locked)
B="$tmp/w/fundamental/rust/target/debug/obelisk-lang" TMPDIR="$tmp" sh replay.sh
```

Rust and Cargo 1.90.0, Python 3.12.14, Lean 4.36.0. Build and replay both exited 0. The stand-in dependency follows the consolidated walkthrough. The six .obl files are explicit tables, with all 36 judgements also individually reversed and rejected. This is local evaluation, with no claim of replay against the unavailable original v8 crate or of Lean certification of the generated tables.

- [Capacity.lean](Capacity.lean) proves the gap invariant and interior maximization for any nondecreasing inward degrees with the stated endpoints, plus the common-path induction. [Agreement.lean](Agreement.lean) imports the original pinned Futures and proves compatibility under update and the adaptive iff. Printed dependencies are in the log. No sorry or custom axioms in these files or the imported Futures. The geometry, capacity construction, signed counting and status costs have written proofs.
- [verify.py](verify.py) checks totals against literal permutation machines with fixed displays for all nonempty start subsets, Boolean views, partial maps on two states with two letters or three states with one letter, horizons 0…2, predicted size ≤4. It enumerates candidate machines up to display ordering. It checks attainability and impossibility one slot lower (padding would preserve feasibility). It also tests the common-reply invariant for all compatible pairs and all questions through three wires, and searches trees and fixed probe subsets for one specified fibre per size.
- [signed.py](signed.py) constructs every successor and compares individual counts through four wires. It prints the source rows used for Fibre.obl. The displayed source IDs are enumeration indices, distinct from the .obl row positions. Finite checks do not confer the general results.
- [Families.py](Families.py) finds the four product states inside the direct three-wire graph and computes which pairs lose their last conflicting sign after a common reply. It checks the resulting 35 rows against Quartet.obl byte for byte. [The family arguments](Families.md) are written proofs.
- [Extra.py](Extra.py) checks the one-wire extensions and the five-wire protocol documented in [Extra.md](Extra.md). The necessity theorem is a written proof.
- [Action.py](Action.py) enumerates all starts of the protocol in [Action.md](Action.md), checks the winning tree and symmetry, and compares both new .obl inputs byte for byte. [action.log](action.log) gives each pair-safe failure's first failing reply and an obstructed quartet if present. Exhaustiveness relies on the written dimension bound. The native inputs test the computed tables, not the solver itself.
- [Unique.py](Unique.py) independently checks every first question in exact integer coordinates. [Selection.py](Selection.py) checks the signed tree on all seven states, the elimination of 56, consistency with all 32 forced signs per state and the transport enumeration. [ActionLaw.lean](ActionLaw.lean) checks general implications using Std. Printed dependencies are in replay.log, with no sorry or custom axioms. The signed geometry, tree reduction and numerical enumeration are not formalized by those implications.
- [Reports.py](Reports.py) tests all 203 report partitions using the integer solver and independently checks the minimal four-value witness and small reports on the 8/0 branch using signed supports. The table and general four-candidate proof are in [Joint.md](Joint.md).
