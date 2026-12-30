# Realization test and proof ledger

[Proof](README.md) · [Reading copy](Selection.pdf) · [Fork return and geometry](../fork/README.md) · [Archive receipts](../history/README.md)

This continuation begins at `9a57ebb3b496b86e2f0af5b5d21f0dabda6ba886` on the study branch based on `5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d`. The previous [block ledger](../fork/sources.log), [verbatim evidence](../../../recovery-20261228/reports/Codex-verbatim-load-bearing-excerpts.md), [midnight chain](../../../recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md) and [source notes](../fork/Replay.md) identify the recovered December claims and gaps. The exact T04 native-view identity and the original cited Return file bytes remain unverified. The programs here are new tests. The construction uses the previous [reconstructed return](../fork/ReturnRead.obl), preserving its actual input convention.

[Starting heads](heads.txt) · [Recheck](rechecked.txt) · [Algorithm pin](https://github.com/WILLxORxBILLY/obelisk-everything/blob/49e0d6c47ba0b443bc09b6a0a95d5cd546166986/algorithm-20261223/ALGORITHM.md#L1221-L1263) · [Steps on recheck](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9253f88470f7ace843a2fb365b26ddf6df435c53/algorithm-20261223/ALGORITHM.md#L1224-L1266). A direct comparison gives identical instructions at these ranges. The independent evaluator digest also agrees. See the [register](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/), [dictionary](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md) and [prior obligation review](../necessity/sources/README.md). No sampling word, law or physical control has been added to Obelisk.

## Scope of the Lean checks

[Replayer](replay.sh) · [Digests and all dependencies](lean.log). Lean 4.36.0 and Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` in two fresh directories. Nine successful compilation steps in each run, with both implicit options off and warnings fatal. The first file is [ReturnRead](../fork/ReturnRead.lean) from the previous study. There are 51 printed dependency reports, six in that file and 45 in the eight new files. All report subsets of `propext`, `Classical.choice` and `Quot.sound`. No placeholder, new axiom or `native_decide` occurs in these proof modules.

| Source | Checked statements and hypotheses |
|---|---|
| [Coincidence](Coincidence.lean) | `identify` works on arbitrary nonempty fibres. The record law is positive and normalized, the sign is binary, forced means are correct and varying records have common mass. Any map within each fibre is allowed. `split`, `gap`, `flat` and `curved` give the error algebra. `minimum` takes the cap as input. `packet` verifies the exact chart numbers. |
| [Match](Match.lean) | `energy_gap` and `reflection` for finite positive normalized laws, `blind_filter` for match and redraw, `universal_failure` for fine and coarse equalities and `two_not_three` for the collision example |
| [Regroup](Regroup.lean) | `product_gate` evaluates the two accepted blocks using the imported Boolean return. `slack`, `gap` and `regroup` prove the all-size inequalities and equality cases, requiring positive masses, a common mass on varying records and nonzero signal for the gate comparison |
| [Count](Count.lean) | `block_size` for dependent sums of tuples, `repack` for positive integer sizes and any common nonempty finite auxiliary, `literal_count` on the unpadded instance |
| [Replica](Replica.lean) | `conserved` and `gauge` for bijective fibres of sizes given by the replication formula, `tensor` and `asymmetric` for the product calculations |
| [Endpoint](Endpoint.lean) | `classification` by kernel evaluation on every Boolean endpoint rule, with the two integer equations displayed in the proof after division by common factors |
| [Concealed](Concealed.lean) | `forced` under injectivity, group symmetries, motion and odd visible readings. `no_code`, `must_two` and `error` check the conditional moment and support arguments and quantitative inequalities |
| [Split](Split.lean) | `cannot_hide` for products with a common positive label law, `divisible` for relatively prime elements in a commutative ring with a decomposition monoid and an integer evaluation, `endpoints` for the three cube sums and `unavoidable` for strict loss |

The probability interpretations, estimator degree lower bound, character reductions, histogram relaxation, prime factor and five-label arguments, sorted entropy optimum and limiting devices are written proofs. The explicit finite certificates below use exact Python integers and fractions. The full 3,988 cap is a written proof with exhaustive calculation. The analysis does not claim a kernel derivation of the enumeration, admission of a new physical action or a new replay of the entire historical archive.

## Native and arithmetic checks

[Driver](native.py) · [Generated inputs and checks](words.py) · [Native output](native.log) · [Independent evaluator](independent.log)

* [Choice](Choice.obl) takes the star pairing unchanged from [Glide](../fork/Glide.obl). There is one inert profile, followed by the eight hidden words in integer order. Three named leaf turns implement the commands. The formulas for the compound actions are checked against integer flips. `compile` tests the full future of the three single turns. The low-bit collision is cases 0 and 1. The high-bit disagreement behind activity and low bit is 1 and 4. Reuse of both bits fails on 2 and 3.
* [Endpoint](Endpoint.obl) orders the 32 attainable combinations by visible excess pairs then by the three hidden minus bits as an integer. The current and next columns encode the minus counts after subtraction of the known number of odd visible triples. All 4,096 paths are checked. Case order and multiplicity have separate roles. The missing high bit has two witnesses in class 2. Case 3 has it and case 8 lacks it. A single named supplement still fails on 6 and 8.
* [Trial](Trial.obl) uses the lexicographic order of five Boolean inputs. These are the before, after and fresh signs encoded by minus bits, followed by two record equalities. This is a circuit test over the full input cube. The distribution on it is computed separately. Each of the four dropped-input failures has a collision in the log. Joint `force` indices use first appearance. The specified signs and register agreements are externally acquired reads. Arithmetic on signed contributions and averaging live outside `.obl`.
* Native judgments total 16, 12 and 10. All 38 isolated reversals exited 2 with just the selected failure. The independent checker verified all 38 with zero skips and six derived formulas. As in the [earlier setup](../native/README.md), the archived evaluator uses the repository core stand-in. Unmodified `certify` exits 2 on the unavailable `StandardComplexity` import. The emitted copies check after the driver deletes just that unused import in temporary files. No change to the recorded source or to the standalone mathematical Lean modules is involved.

[Action check](action_check.py) and [results](action_check.log) verify concentration, the bare histogram cap, majority update and bias. [Cap](cap.py) and [certificate](cap.log) enumerate a necessary relaxation including all multiplicity partitions, then check the explicit bit and raw involution independently on all words. The strings are construction witnesses, supplied for the sharpness proof. No search engine or optimizer is needed to verify them. [Partner](partner.py) and [log](partner.log) check all 1,048,576 ordered states, 573 moments at each answer and profile, the deterministic quotient, prime factors, cube sums and all five-label reorderings.

[Experiment](experiment.py) and [results](experiment.log) use native columns of both Trial and ReturnRead, rerun the actual [incidence calculation](../intrinsic/packet/check.py) and integrate the signed estimator conditional on its first word. The endpoints of the double and triple translations and the optimized lift are evaluated on every active word. The two independent copies share only their first occurrence. The test also checks the exact shell, changed flat weights, the gate ratio and a nonuniform law invisible to the first matching step.

## Replay

Run in this directory with the Mathlib and native builds prepared as in [the existing build notes](../native/README.md#reproducing-the-checks). Use absolute paths, the archived evaluator in `$WORKDIR/verified`, and the working algorithm commit fetched. The logged interpreter is Python 3.12.14. Binary digests may depend on the build. The proof, native, arithmetic and independent checks were repeated and their outputs compared.

~~~bash
set -eo pipefail
export MATHLIB WORKDIR
bash replay.sh | diff -u lean.log -
python3 -I words.py
python3 -I native.py "$WORKDIR/verified" | diff -u native.log -
python3 -I experiment.py "$WORKDIR/verified" | diff -u experiment.log -
for f in action_check cap partner; do
    python3 -I "$f.py" | diff -u "$f.log" -
done
tool=$(mktemp)
git show 49e0d6c47ba0b443bc09b6a0a95d5cd546166986:algorithm-20261223/checks/obl_eval2.py > "$tool"
echo "4b0ac2414d5e29bb77823b81e0a350afbd544ad51dc76d72bc12c1680d5c24a0  $tool" | sha256sum -c -
python3 -I "$tool" . | diff -u independent.log -
python3 -B render.py
~~~

[Rendering](render.py) uses the existing report builder, XeLaTeX, Pandoc, TikZ, pdfpages, Liberation fonts and DejaVu Sans Mono. The 27-page continuation includes seven new diagrams and appends the four earlier atlas plates. The study-only ZIP requires the repository for archive imports and the separate toolchain for rebuilds.
