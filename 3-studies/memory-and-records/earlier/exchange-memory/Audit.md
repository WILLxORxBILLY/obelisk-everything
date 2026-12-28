# Proof and computation audit

**Claim audited.** For any $2^{64}$ distinct rational starts $s(x)$ after a single simultaneous partner round, exact recovery of $x$ with at most ten ternary exchanges per fixed label requires at least 53 fixed auxiliary bits. [Original written argument](evidence/prior/Recovery.md) · **Verdict — proved as written.** This is a mathematical assessment. The original analytical argument has no full kernel formalization.

**Revision and review.** The original note has SHA-256 `fbc86b7e5c5553bceb027b89462783a29d61cd6203f1c300cabaa45163b9dd70`. A fresh reviewer agent read the local note and sources separately from the author. The original test reran with matching output. Additional review within the same model family checked the parameter argument, degree refinement and four-class derivative argument. These are internal reviews. Review of the original does not certify later extensions. The working dependency checkout for the replay was `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8`.

## Dependencies and decisions

| Obligation | Status | Basis |
|---|---|---|
| Accepted input and allowed operations | Passed | Rational projective partner family, fixed label and schedule, four returned wires, free constants and copying. No side computation at execution. |
| Simultaneous update and injectivity on this family | Passed | Projective conjugation gives $u=x^{-3}$. The rational cube kernel is trivial. Earlier unrestricted collisions do not occur on this slice. |
| Ordinary degree bound | Passed | Trilinearity plus the three distinct input functions needed to create a new value gives degree at most 653 after ten gates in the original proof. Repeating a wire contributes no new rational function. |
| Skips and poles | Passed | Coprime homogeneous pairs cover infinity. Identically equal anchors skip everywhere outside earlier exceptions. Every other new skip lies on the determinant zero set. There are at most 1,198 exceptions. |
| No identity on a generic path | Passed | The complex coordinate change makes the input invariant under a nontrivial cube root of unity. The desired output varies. This excludes equality as a rational identity. |
| Per-program successes to backup bits | Passed | At most 1,960 ordinary and 1,198 exceptional successes. Even at an exceptional record a fixed program gives only one answer. $2^{52}(3158)<2^{64}$. |
| Initial small-case checks | Passed in stated range | [Saved results](evidence/prior/checks.txt) compare two exact implementations on 8,836 partner pairs. The grid checks are integer computations. |
| Full analytical formalization, novelty and thermodynamics | Outside scope | The [formal scope](Formal/README.md) marks each assumed cap. No external priority search or physical identification enters the proof. |

The original implication graph is exchange definition → partner iteration → rational degree and skip counts → bound on successful starts → bound on a union of success sets. No step uses the answer it is meant to prove. The improved [degree proof](Uniform.md) exploits repeated frames and counts exceptions in pairs. The [all-round proof](FourClasses.md) also counts ordinary successes using coefficients modulo powers of three. A preliminary normalization in the chain argument did not preserve integer coefficients. The final [chain proof](Chain.md) scales the input by three before iterating and proves the corrected recursion modulo nine.

## Exact one-gate decision procedure

[one_gate.py](one_gate.py) decides the smallest number of labels at budget zero or one on **any supplied finite list of distinct rational slopes**. The general justification for completeness follows.

A zero-gate program is a constant or one of four projections. At one gate the all-constant case adds no new nonempty success set. Otherwise enumerate the operand slots with zero, one or two unknown rational port constants. Swapping the two anchors preserves the operation. The iterator includes every arrangement up to that symmetry, assigning a separate parameter per constant slot and allowing equal values. All wire repetitions are included.

For any row and fixed wiring, success is a Boolean combination of three determinant equalities. The anchor determinant decides the skip. The target must equal the desired answer on a skip. Otherwise the raw harmonic pair must equal the answer projectively. Away from a skip that pair is nonzero. In finite slope coordinates $s,t$ for the two constants, every tested expression has form

$$a+bs+ct+dst.$$

This follows because the homogeneous formula is trilinear and each constant appears in at most one operand. Evaluating at the four corners $(0,0),(1,0),(0,1),(1,1)$ therefore gives all coefficients.

For a fixed finite $s$, each equality holds at all finite $t$, no finite $t$, or one finite $t$. As $s$ varies, the zero pattern of the coefficients and the coincidences between these singleton roots can change only at roots of linear coefficient polynomials or pairwise determinants of degree at most two. Include every rational root of each nonidentity such polynomial, using exact square tests. Outside them the list of attainable Boolean patterns is unchanged, so one additional rational $s$ suffices. For each selected $s$, try every finite root in $t$ and one unused value. Also try $t=\infty$ directly, where vanishing depends on the leading coefficient in the active slot or on the same test if that slot is absent. Recompute all expressions independently for $s=\infty$, so tests omitting $s$ are retained. Signs and inequalities never enter the decision.

Each stored mask carries an actual program. Coverage is minimized by picking one uncovered input and trying every mask covering it recursively, with memoization. Every cover contains such a mask and every step strictly decreases the number of uncovered inputs. The independent replay tests the minimum again by enumerating subfamilies of maximal masks. This algorithm is finite and can be expensive. No completeness assertion for higher budgets follows from it.

| Starts as slopes | Rounds | Minimum labels, no gate | Minimum labels, one gate | Fixed bits at one gate |
|---|---|---:|---:|---:|
| $2,\ldots,9$ | 1 and 2 separately | 8 | 8 | 3 |
| $\infty,-3,-2,-1,0,1,2,3$ | 1 and 2 separately | 5 | 3 | 2 |
| $17,34,\ldots,170$ | 1 and 2 separately | 10 | 10 | 4 |

The first two alphabets have the same size and distinct records. Their one-gate backup costs differ. This is why the study distinguishes a particular alphabet from the worst case.

## Reproduction and evidence

The [execution contract](contract.json) covers deterministic rational, integer and modular checks. [check.py](check.py) uses [the original slope rule](evidence/reference.py) to replay the constructed programs independently of the compiler's coordinate matrices and the solver's wedge products. The five-port pool contains infinity and four finite slopes. The loop over ordered injective source and target lists visits $\sum_{m=2}^5 (5!/(5-m)!)^2=32{,}800$ tables. The script separately rejects repeated inputs or targets. For the one-gate solver it replays every reported program and checks that a direct finite pool of constant choices gives no omitted nonempty mask. The algebra above supplies the extension beyond that pool.

The first run passed its model checks but failed a JSON round trip because the chosen masks were a tuple. Serializing them as a list fixed the mismatch. The final run used Python 3.12.16 with assertions on and no random draws, completed in 17.54 seconds, and passed the round trip and manifest verification.

* [Saved parameters and hashes](evidence/run/manifest.json) · [Results](evidence/run/results.json) · [Standard output](evidence/run/stdout.txt).
* In this directory run `python3.12 -B check.py`. To compare serialized outputs use a fresh path as the last argument and compare the file against `evidence/run/results.json`.
* The original checks use `python3 -B evidence/prior/check.py ..` from the workspace package. This needs the neighboring `forcing` studies.
* The [Lean replay](Formal/replay.sh) compiled the saved source in a temporary directory. A repeat matched all 42 axiom reports. See the [log](Formal/check.log) for the full list. The formal numerical theorems assume the written success bounds and the abstract interpolation input.
* The [browser check](check_view.cjs) uses Playwright and headless Chrome. It compared the displayed bounds with integer calculations on 305 parameter pairs at each width and exercised the round controls. [Output](evidence/view.txt).

**Smallest outstanding threshold in the main example.** At $N=2^{64},L=10$, an exact worst-case answer still needs either a universal $2^{60}$-program cover or an alphabet requiring more. The first additional circuit topology worth testing combines two changing inputs into one gate. It lies outside the one-wire proof and has fewer independent constants than a purely serial chain.

