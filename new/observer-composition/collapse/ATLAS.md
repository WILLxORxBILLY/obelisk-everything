# From semantic closure to native execution

[25 · Exact collapse tests](../REPORT-25.md) · [26 · Primitive reversible execution](../REPORT-26.md) · [Explorer](index.html) · [Five plates](evidence/plates.pdf) · [Test log](evidence/replay.log) · [Checksums](../SHA256SUMS)

**Shortest path.** Start with 25 §2 for the pair test. For binary readings and permutation commands go directly to 26 §§6–7. A future that adds information to one literal output already precludes staying on two values in every recipient. A third value gives affine permutations. Four suffice for every permutation under the stated access rules. A temporary alphabet costs physical capacity.

| Prerequisite | Derived test or construction | Evidence and boundary |
|---|---|---|
| Actual initialized trials, shared pins, inverse obligations, forbidden pairs | Close once and once per additional pair. Test simultaneous compatibility or strict coincidence | [25 §2](../REPORT-25.md), [partial theorem](lib/PARTIAL.md), [Lean](lib/Partial.lean). Promised turns can encode graph coloring |
| Principal diagram and fixed probe menu | Minimum direct panels and common codes | [25 §3](../REPORT-25.md), [compiler](kit/compile.py). Acquisition can cost more than storage |
| Reusable input columns and declared operations | Generated table, NAND test, bare zero test and virtual row for exact budget | [Proof](cert/CERT.md), [term closure](cert/Terms.lean), [padding](cert/Pad.lean). No constant granted to bare D7 |
| Literal comparison action or separately permitted extraction | Loop displacements, section test, clean input and release rank | [Proof](physical/PHYSICAL.md), [Lean](physical/Section.lean), [synthesis](physical/synth.py). Eight labels can need ten original profiles |
| Permutation letters on one recipient, shared live controls | Two flip subspaces decide universality | [26 §§1–2](../REPORT-26.md), [group audit](kit/groups.py). General collection and localization argument in prose |
| Addressable profile turns and fixed names 3, 5, 8 | Rank and palette minimum, finite programs, direct native evaluation | [26 §§3–5](../REPORT-26.md), [Lean](proof/Toggles.lean), [native setup](kit/register.py). Arbitrary raw sensing needs a fourth fixed name in this interface |
| Full cube and one active recipient per block | Optimal internal range, explicit affine completion, arbitrary permutation compiler | [26 §§6–7](../REPORT-26.md), [peak compiler](kit/peak.py), [bounded search](kit/capacity.py), [native AND](kit/Narrow.obl). Charge alphabet, commands, routing and wires separately |
| Foundational interpretation | Distinguish comparison, term, evidence of dependence, gate count and issued action | [32 words](../operational/force/FORCE.md), [joint defect theorem](../REPORT-23.md), [hardware](../REPORT-24.md), [peer source pins](pins.tsv) |

## Use the compiler

From this directory with `B` the absolute path to the pinned historical executable, run the following. After archive replay use the printed fresh working directory and its `target/debug/obelisk-lang`. Run the commands in a fresh shell or subshell.

```bash
set -eo pipefail
cd kit
out=$(mktemp -d)
python3 -B compile.py example.json "$out"
python3 -B peak.py "$out/design.json" "$out/compact.json"
python3 -B deploy.py "$out/compact.json" 3 0 > "$out/forward.obl"
python3 -B deploy.py "$out/compact.json" 4 0 undo > "$out/back.obl"
python3 -B register.py advance 164 > "$out/packet.obl"
python3 -B deploy.py compact-packet.json 82 0 undo > "$out/reverse.obl"
for file in "$out"/*.obl; do
  echo "$file"
  "$B" run "$file" | python3 -c 'import json,sys; z=json.load(sys.stdin)["payload"]["result"]["values"]["code"]; print(sum(x<<i for i,x in enumerate(z)))'
done
```

The expected filenames and values are `back.obl` 3, `forward.obl` 4, `packet.obl` 82 and `reverse.obl` 164. The deployment harness inspects the little-endian **entire code** to test it. The designated observable in the cycle is only its upper bit, in the packet only its low bit. A word works from the supplied boundary code. Neither the inspection result nor the phase number is a free argument to it.

[Input example](kit/example.json) has one row per raw root in numeric order. `view` is a binary answer vector, `updates` a list of permutation arrays on the same rows, `pins` the number of offered binary readings and `panel` their packed values. `native_demo` additionally requests the small full-cube Bristol experiment described in 26 §5. Omit this option outside that scope. The compiler emits the ladder, selected probes, common load and display tables, and reversible command programs. A genuine non-wire loader or decoder still has to pass its own site test. `peak.py` optimizes the peak on full-cube completions at the **chosen** labels. Both emitters cap the register at nine bits. The 512-phase file is a specialized synthesis using the original chart, avoiding a large general swap decomposition.

## Reproduce

In the checkout, from here, export `B` and run `CHECK_REFS=1 bash verify.sh`. The archive has its own [immutable replay](offline.sh) and shipped Rust dependencies. See [scope and tested versions](../CHECKS.md). The [render tests](render.py) exercise the self-contained explorer offline at six widths. Its diagrams follow the test trajectories, including all three optimal small schedules.

[Opening heads](heads-start.tsv) · [Intermediate heads](heads-mid.tsv) · [Closing heads](heads-end.tsv) · [Exact peer hashes](pins.tsv). The local peer files are unedited extracts. For any peer-relative links outside the extracts use the repository path and commit listed in the pins.
