# Replaying the participation study

[Reading copy](Participation.pdf) · [Proofs](README.md) · [Source decisions](sources/README.md) · [Branch snapshot](heads.txt)

This continues the [previous study revision](https://github.com/WILLxORxBILLY/obelisk-everything/tree/351636c7c76e6db2618cad3bf2e1f4552727a48c/new/entropy-geometric-frontier-20261228) on the dedicated research branch. The archival base stays at 5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d. The source note uses the pinned public texts for comparisons of premises, without claiming a fresh replay of a different branch's proofs. The original [recovery index](../history/README.md), [atlas](../atlas/Obelisk-atlas.pdf) and [report](../Report.pdf) remain in place.

## What was checked

* [Survival](Survival.lean) proves the exact observable actor table criterion, the two crossing cost results and their propagation along any connected chain. [Rigidity](Rigidity.lean) proves the linear implications of the incidence identities at binary ranks ten and six, plus the general local-to-global implication. [Compiler output](lean.log).
* [Ordered products](slot/README.md) proves necessity and sufficiency of the triangular criterion, the inverse to the full firing-pattern map, the two transported bits and unmasking in Lean. [Sensors](reach/README.md) proves shortest discrepancy witnesses and boundary simulation. [Signed extension](trace/README.md) proves the coefficient and balance identities. The four resulting Lean logs contain 39 axiom reports. No sorryAx, native decision oracle, or new foundational axiom occurs. The structures explicitly carry their algebraic hypotheses.
* The complete proofs are written arguments. The counting, extension to larger spaces, sharp diagnostic costs, tree contraction and orbit coverage, seven-position parity obstruction in the charged case, Hermitian interpretation, integral phase identities and their lift, spectrum and positivity arguments are not a single formalized theorem. [Charged planes](charged/README.md) and [source and rotation note](sources/README.md) give the longer proofs.
* [Shortest word enumeration](histories.py) iterates over unit upper triangular lists. Necessity is proved independently. It checks every candidate on every target in the indicated three dimensions over the four-element field, and traverses adjacent forward crossings. It checks the eight-turn connected word on all 256 targets. Integral phase multiplication uses pairs of integers. The order of the two signs is a convention. [Output](histories.log).
* [Incidence and rewrite checks](frames.py) verify the local matrix entries by counting neighbors, count complete frames in the base cases, and recompute short prefixes of three crossing orbits, followed by simultaneous conjugation. The depth bounds certify coverage and do not assert shortest paths to each name. [Output](frames.log). The independent [window search](slot/ports.py) and [sensor search](reach/check.py) optimize different tasks. Their input spaces and stopping rules are in the accompanying notes.
* [Triad](Triad.obl) tests two six-turn words on six basis inputs by all six independent comparisons. [Again](Again.obl) checks the four attainable pairs of readbacks, the lost answer and specific derivations. [Seven](Seven.obl) tests the longer presentation and a parity change at the indicated crossing. Additivity of each turn extends the basis checks to all targets. The auxiliary crossing probe in Seven has its own four inputs. No .obl judgment by itself quantifies over all words or upgrades a generated profile to an admitted command.

## Native qualification

[Runner](native.py) · [Log](native.log) · [Archived evaluator setup](../native/README.md#reproducing-the-checks)

The archived evaluator with the documented v8 stand-in accepted 31 judgments. For each judgment the runner swaps prove and refute in a temporary file and checks that exactly this index fails. All 31 isolated reversals gave the required failures. All three unmodified certificate attempts exited 2 at the missing StandardComplexity module. For each generated file Lean accepted a temporary copy with exactly that unused import removed. The runner checks the axiom lists. No proof lines were replaced and no archival file was modified. The raw certify command remains blocked.

## Replay

Follow the [setup guide](../Verification.md#reproduce) with absolute MATHLIB and WORKDIR paths and the prepared [Mathlib revision](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842). Python 3.12.14 and Lean 4.36.0 at 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9 were used. From the parent study run `python3 -I native/replay.py "$WORKDIR/verified"` once to prepare the evaluator. Then use Bash from this directory. All eleven comparisons matched in this checkout. Binary hashes may differ across tool builds.

~~~bash
set -eo pipefail
export MATHLIB WORKDIR
bash replay.sh | diff -u lean.log -
for name in histories frames; do
    python3 -I "$name.py" | diff -u "$name.log" -
done
python3 -I native.py "$WORKDIR/verified" | diff -u native.log -
for lane in reach slot trace; do
  (cd "$lane" && bash replay.sh | diff -u lean.log -)
done
for lane in reach trace charged; do
  (cd "$lane" && python3 -I check.py | diff -u check.log -)
done
python3 -I slot/ports.py | diff -u slot/ports.log -
~~~

For the reading copy use `python3 -B render.py` with Pandoc, XeLaTeX, TikZ, Liberation Serif and Sans, and DejaVu Sans Mono. The diagrams use the exact examples in the text. The first plate shows the comparison graph of positions in each starting word. Its counts refer to the distinct names available after crossings. The last plate displays conditional variance at zero bias. Only radial distances are encoded.
