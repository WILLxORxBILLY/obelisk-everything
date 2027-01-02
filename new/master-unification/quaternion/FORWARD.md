# Thirty positive pulses for five independently returning settings

[Native order search](data/Forward.obl) · [Controller trials](data/Clean.obl) · [Exact signed decoders](data/roster.json) · [Search and checks](forward.py) · [Synthesis log](logs/synthesis.log) · [Lean components](Shared.lean)

## Experiment and result

Start with the eight supplied comparisons and refinement of [the machine](MACHINE.md). Retain the 120 positive productions, the 480-case controller, all 512 moving reference positions and arbitrary real two-cell data. A command a performs the controller involution for a, the signed reference permutation by conjugation, and the **positive** rotation Rₐ=(I+Jₐ)/√2 on the data. The setting is a fixed word with one designated local observation cut. Each setting starts at the same base. Demand that the entire word with the observation omitted implements identity on every input including relative phase against a coherent idle branch. No adjoint, sign correction, extra rotation or local change of basis is available for free. We grant the local measurement panel at the cut, externally chosen settings and repeatable preparations as in [the acquisition theorem](tomography/TOMOGRAPHY.md). Count each nominal pulse once. A measurement need not preserve the specimen.

**Theorem.** A specified joint command takes exactly **five positive commands** to undo. The least total length for complete tomography, with one independent exact return per additional setting, is **30 pulses**. Five settings suffice, each with three commands on each side of the cut. Five, six per setting and maximum side length three are all sharp. These bounds hold with the entire interface live. They also hold for the data alone. If only conjugation is tested, three commands undo one. That shorter sequence leaves the opposite central sign.

## The lower bound sees the spin

No nonempty positive word of length below six equals +I on the data. In the basis of the 256 linearly independent signed grade matrices, a word of length n has integer numerator divided by 2^(n/2). The identity coefficient excludes odd n. A repeated pair gives Jₐ. A distinct pair gives four nonzero terms. Neither is identity.

If a four-letter word returned, one positive pair would equal another pair's adjoint. Two repeated pairs would have to equate Jₐ and −Jᵦ. One repeated and one distinct have different support. For distinct a,b the numerator

    (I+Jᵦ)(I+Jₐ) = I + Jₐ + Jᵦ + JᵦJₐ

has positive coefficients at two distinct nonzero grades. In an adjoint of a distinct pair, the two linear coefficients are negative. At most the product can have a positive coefficient away from zero. This contradiction disallows four, including when the actors overlap across the two pairs. The [finite comparison](logs/forward.log) takes all 14,400 pairs. Their 8,380 distinct numerators have empty intersection with their adjoints. [Lean](Shared.lean) checks the two coefficient contradictions given the displayed sign and support facts, and the inverse implication from the six-step equality and surjectivity.

Any inverse of a single command must thus have length at least five. Every setting exposing a hidden grade uses a nonempty loop. The [four-panel exclusion](tomography/TOMOGRAPHY.md#why-no-shorter-family-exists) applies at the observation cut whatever the suffix. Even the adjoint of a prefix acts on unsigned panels by a word in the same turns. Hence at least five loops are needed. This yields 30 independently of the synthesis method. The same lower bound holds on the zero-signal branch of an adaptive exact-expectation protocol. A missing grade g leaves the two positive normalized operators (I ± J_g/2)/16 indistinguishable there.

## Native minimum repair

First try the command itself as its inverse. The grade resets but a hit reverses the reference sign. Three further copies after the initial command yield −I, restoring conjugation and every controller start. One copy cannot do this, and length two for the inverse would give an odd-length scalar identity. Thus three is the exact projective inverse cost.

Keep a as target and ask the native table for b hitting a. Produce c by turning b with a, so c=a+b. Then c hits b. In the two orders b,c and c,b the target, unordered helpers and hit record agree. The signed correction changes because η(c,b)+η(b,c)=1. This is a two-case collision. Only one bit is missing. [The compiler](native.py) uses the produced B-dual comparisons to obtain each coordinate, then native change and other to evaluate the ordered product bit. It tests both orders on one selected helper pair for **every** target. The hot fibre is free before the bit, and the reversed bit and hit together force the order. This bit is computed from known actor names under the chosen multiplication convention. The comparison bank alone does not choose a physical sign.

Pick the order with η(c,b)=1. The chronological inverse is a,b,b,c,c. After the initial a the product is

    R_c² R_b² R_a² = J_c J_b J_a = −J_a J_a = +I.

The controller is a product of three adjacent squares and the reference sees identity conjugation. Swapping b and c changes the result to −I on every target. The [120 compiled inverses](data/undo.json) begin with 1,216,216,217,217 for a=1. Thus the obstruction to the old involutive interface does not prevent exact reversal with genuine positive rotations.

## A matching roster

For each row the prepare column acts first on the input, then the observation cut occurs, then the cleanup column acts. All entries are **forward** actors in chronological order. Cleanup is also the word transporting local tests to the measured grades. For example the second row maps local 169 to −J₅₉. Each row returns +I before any conditioning on an observed value.

| Prepare | Cleanup | Hidden grades | Negative coefficients | Lost if removed | Signed frame F18 attempts |
|---|---|---:|---:|---:|---:|
| 22 197 217 | 207 211 10 | 28 | 15 | 17 | 20,392 |
| 188 46 50 | 142 146 160 | 28 | 19 | 17 | 22,778 |
| 11 68 172 | 227 167 232 | 28 | 12 | 15 | 24,150 |
| 232 12 81 | 185 228 181 | 28 | 19 | 16 | 19,760 |
| 110 167 68 | 141 42 227 | 26 | 17 | 6 | 23,262 |

**How to reproduce the discovery.** Use the sign bit of the preceding repair to offer every cyclic cut of the triangle loops. To enlarge the visible panels look for triples whose eight numerator terms can be matched by another positive triple on the same span. In independent directions the support forces that span. One successful family is a silent pair a,b with η(a,b)=1 and common hot neighbour z with η(a,z)=η(b,z)=0. Offer both orders of a,b followed by z, a+b+z, a+z, b+z. The last three labels are charged by polarization. The inverse product is checked directly on the retained witnesses. Rotate each offered loop cyclically and collect panel images through the third step. Retain the shortest prefix found per mask and drop representatives containing the special controller actors 1 or 7. This leaves 3,020 of 3,425 candidates. Search for coverage by five triples using the earlier exact profile recursion, with every candidate eligible at the root. This restricted search is sufficient for attainment. No completeness of the proposed families is needed for exclusion.

**Independent verification.** Recompute each signed product by starting with coefficient 1 at zero, copying each coefficient at x and adding its signed copy at x+a with multiplier (−1)^η(a,x). Every six-pulse numerator is 8I. The two half products are adjoints. Conjugate each local grade by the last three commands and take the union of the results. It contains all 100 hidden grades. The least missed grades on deleting successive rows are 24,30,25,28,70. The replay checks all marked sign updates, all controller cases and each decoded sign. The native interpreter itself executes 600 grade returns through [Clean](data/Clean.obl). The host also replays the compiled F18 paths on all 2,560 signed frame starts across rows.

**Causal price.** None of the 30 actor names is 1 or 7. The controller therefore uses 30 elementary F18 attempts. With the nine-resident signed frame compilation the total is **110,372 F18 attempts** plus 30 physical rotations, excluding setup, metering and the measurement. This is an implemented word count, with no minimality assertion for F18 length. Replacing the signed frame by an abstract permuting device changes this bill. The panel proof uses exact expectations on repeated states. It gives no independent finite noise budget, copy count or physical rate. An output that distinguishes arbitrary input states while preserving them all would violate the residual-vector argument of the [acquisition theorem](tomography/TOMOGRAPHY.md#coherent-selection-and-reversal). An escaped path record also invalidates the coherent idle comparison.

**Complexity.** With m produced actors the two-pulse comparison costs O(m²) expected table operations with hashing, or O(m² log m) comparisons by sorting at fixed grade width. A positive inverse can be found by a single row scan. The optional search offers O(m³) words, scans each local panel, then searches fivefold combinations in the retained list. The [all-word lower bound](tomography/TOMOGRAPHY.md) has a separate finite orbit cost. No polynomial claim in the number of primitive axes follows.

Run `python3 -B forward.py` to verify or add `--search` to resynthesize. The full [replay](replay.sh) executes both after native production.
