# Can the entire future answer whether a first act happened?

**[Independent occurrence and return tests](RETURN.md)** · [Interactive replay](Lab.html) · [Lean arguments](Witness.lean) · [Archive](Obelisk-First-Witness.zip)

![Operational equality for all three pasts](Preview.png)

**No.** There is an exact collision even when the future query separates every current grade. With all static comparisons and all prospective answers fixed, a structure with no past hits, a structure with a first hit and a structure with hits arbitrarily far back can give the same answer to every continuation.

## Native derivation

Use a positive pair P,Q. The four local profiles are 0, P, Q and P+Q. The observable is the conjunction of the two contact bits. The permitted tests here are the two candidate turns and all their finite compositions. F20 gives finite trace syntax and F21–22 compare histories by the answers available after continuation. The [original algorithm](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6bf8554b3575d9fd3a58b436213f76febf75fe90/algorithm-20261223/ALGORITHM.md#L313) keeps enactment distinct from the definition of the update. The local pair is a counterexample model, with no prescribed historical preparation, initial charge or fixed observed resident trajectory.

1. [Compile.obl](data/Compile.obl) uses the original Rust compile, reuse and reversible. The present Boolean is insufficient under future turns. Compilation yields **four** reusable classes for four grades. Even this lossless account of the current grade will not settle the past.
2. [AskMaps.obl](data/AskMaps.obl) asks native force for every successor bit on those classes. [residual.py](residual.py) reads the answers and closes their transformations under composition. The two maps exchange Q with P+Q, and P with P+Q respectively. Zero is fixed. The [six maps](data/cases.json) represented by ε, P, Q, PQ, QP and PQP exhaust the closure. [Action.obl](data/Action.obl) checks the answers and their reversals.
3. Point at Q. Consider the empty past, a two-hit past ending at Q, and the alternating chain through Q extended indefinitely to the left. Consecutive P actions on Q and P+Q are always hot. P is the actor label. It is the current value Q or P+Q that changes. All three pasts have identical present grade, hence identical answers to all finite future words. Induction on equal transcripts covers adaptive interrogations too. Subsequent tests are hypothetical continuations. Issuing one would be a new act outside the past being tested.

| Past up to the cut | Any hit | Finite past | Has a first hit |
|---|---:|---:|---:|
| ε | 0 | 1 | 0 |
| Two hot hits | 1 | 1 | 1 |
| Left-infinite hot hits | 1 | 0 | 0 |

[Pasts.obl](data/Pasts.obl) refutes covers for all three targets. The third column of cases uses Q as the present representative. The infinite model is justified by the alternating construction, never evaluated as an infinite native word. F20 alone admits ε and makes every positive finite trace begin by its syntax. The left-infinite model tests whether a boundary is forced by the **local** laws independently of adopting that syntax for the entire past. The table uses a discrete unbroken chain ending at the cut. It makes no claim about dense orders or global time outside this chain.

Both extra readings together determine firstness in this model. Either alone fails. Swift Core independently prices that particular two-probe menu at two. This is a diagnostic of missing premises, not an answer obtained by asking a free oracle for the past. A direct firstness bit could trivially replace the menu. Static F2 positivity permits a valid pair in the empty expansion. Taking "witnessed" to mean performed would insert occurrence. [Prior audit](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e115008890b52701df533105693509b1f03bb58d/deep-pass-20261222/open-questions/WHY-A-STEP.md) · [Independent anonymous shape control](../no-origin/ONSET.md).

## What the first-act test needs

The sufficient test adds two independent facts. First, real evidence must rule out every zero-act explanation. Second, every route into an indefinitely long past must pass through some place with no infinite descent. [The return theorem](RETURN.md) proves a sharp 2K bound from a finite separation condition on marked visits. It makes no claim that the native language guarantees these facts.

## Handoff

* Actuality and physical bridge — Try to defeat the passive re-expression control with a physical contract justifying the provenance of reports. An actual evaluator invocation is evidence of work by the auditor. It supplies no execution law for the represented object.
* F21 and retention — Test a record against the two hidden-register lifts in [RETURN.md](RETURN.md). If it observes only visible futures, the projection lemma preserves the collision. Identify what would prevent an earlier marked visit from being forgotten or counted twice.
* Anonymous graph — Improve the 1,072–1,091 site interval only with checkable certificates. The transition-type minimum is exact. The included census is an input from [the preceding study](../no-origin/README.md). Its independent audit and native derivation are documented there.

## Reproduction

Preserve the extracted sibling directories. In first-witness run these commands with [the tested tools](Replay.txt) and access to locked Cargo dependencies. Set SWIFTC for a custom Swift compiler.

```sh
sha256sum --quiet -c CONTENTS.sha256
bash replay.sh
python3 lab.py
```

The script rebuilds the Rust engine and Swift Core, verifies the published integer certificates, runs Lean, regenerates the native cases and compares evidence bytes. [Lean axiom report](Witness.log). There are no admitted proofs. Rust checks reverse the expected verdicts and require exit 2 and failure of every judgement. AskMaps is a deliberate query with mixed truth values. The three past models and the graph bounds use additional mathematical arguments.

Lab.html runs offline. The optional ui_test.py needs Chromium and Python Playwright. It tests two widths and writes a screenshot, so use a copy. The optional find_sites.py needs SciPy and writes a separate time-limited candidate. It is excluded from the proof pipeline. Use python3 bundle.py on an unchanged extraction to reproduce the archive on the same Python and zlib versions. External historical links refer to the repository.
