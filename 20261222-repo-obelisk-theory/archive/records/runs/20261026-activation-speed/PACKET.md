# Packet: if activation set the speed, the product would count it twice

```text
owner: researcher (Fable research session, worktree cranky-ritchie-6f2cda)   reviewer: starscream
tracker: #32     branch: claude/research-packet-905ad9     base: main 20830bb
occasion: Will, 2026-10-26: "find a bunch of stuff to work on autonomously". Evidence for the
  identifiability scope's fourth question to Will (SCOPE §6: "Should a cell's activation set its
  speed?"), which is open. Standing fact: activation's relation to shape is unspecified; the
  package's activation="speed_factor" is "an assumption not accepted by Will" and is used here
  only to see what it would do.
law: W-030 (declared synthetic law, test worlds only). Nothing adopted.
numbers: check.py, check-output.txt (obelisk.flow, obelisk.regions).
```

## 1. The answer in two paragraphs

If every cell's speed were multiplied by the same activation x, nothing about where cells go would change; only the clock would. Proved: the law's velocity is −x·(pull), so the path with activation x is the unit-activation path run x times faster, position(t; x) = position(x·t; 1), and therefore the drawn region's gap obeys gap(t; x) = gap(x·t; 1) exactly. The package reproduces this exactly for x = ½ and ¼ (powers of two, where the rescaling is exact in floating point; at x = 0.3 and 0.7 the differences are about 1e-11): largest position difference 0 at five times for a lone cell and for a pair, landing time 10.09 at x = ½ against 5.05 at x = 1. With cells of unequal activation the identity fails and the paths themselves change, because a slower neighbour pulls differently (check A3).

The consequence for the product is the point. Over a window of length T, the raw change in the gap at activation x is the unit-activation change over the shorter time x·T; for short windows that is x times the unit change (ratios 0.50 and 0.25 at T = 0.05 for x = ½ and ¼), and for any window it rises with x. So the number read from the motion already carries x. If activation also supplies L2 (W-019: "activation is what L2 is measuring"; D10: "L2 is a degree"), then V = L2 × L3 multiplies x by a quantity that already grew with x: at first order V grows like x², and under any normalization that rises with the raw change it grows faster than x. Nothing here says activation should or should not set speed; it says that if it did, the product form would count activation twice; unless that is intended, one of three things would have to give: the speed assumption, the reading of L3 as a change per window rather than per unit activation, or the product.

## 2. Findings

### T1. The time-rescaling identity. [proved; checked to the bit]

**Statement.** Under the law velocityᵢ = −xᵢ·∇ᵢ gap with one common x for every cell (and the same boundary treatment at the floor and the cone), the motion from a start σ satisfies σ(t; x) = σ(x·t; 1) for all t, and so gap(t; x) = gap(x·t; 1) and landing times scale as 1/x.

**Proof.** If σ₁(τ) solves dσ/dτ = −∇gap(σ) from σ₁(0) = σ, then σ_x(t) := σ₁(x·t) satisfies dσ_x/dt = x·σ₁′(x·t) = −x·∇gap(σ_x(t)) with the same start: it solves the activation-x law. The floor and cone constraints are conditions on positions and velocity directions, unchanged by a positive time scaling. Uniqueness of the solution gives the identity wherever the law has unique solutions; the package's step-size rule scales the same way, so its discrete paths coincide step for step (check A1, A2: differences 0.00·10⁰). ∎

### T2. The product counts activation twice. [proved at first order; computed over long windows]

**Statement.** Let Δ(T; x) = gap(0) − gap(T; x) be the raw change over a window of length T. Then Δ(T; x) = Δ(x·T; 1), which is non-decreasing in x (the gap never rises under the law, protocol C1), and Δ(T; x) = x·T·|∇gap|² + O(T²) for small T. With L2 = x and any strictly increasing normalization n, V = x·n(Δ(x·T; 1)) rises with x faster than x itself; to first order V ∝ x². (Check A4 reads the unit-activation run at x·T, so it illustrates T1's identity rather than testing it; the identity itself is checked in A1 and A2.)

**Check A4** (lone cell from (2, 0, 0.6), tent, unit-activation trajectory read at x·T):

| T | Δ at x = 1 | x = ½ | x = ¼ | ratio ½ | ratio ¼ |
|---:|---:|---:|---:|---:|---:|
| 0.05 | 0.01564 | 0.00785 | 0.00393 | 0.502 | 0.251 |
| 0.20 | 0.06113 | 0.03104 | 0.01564 | 0.508 | 0.256 |
| 0.50 | 0.14556 | 0.07582 | 0.03865 | 0.521 | 0.266 |
| 1.00 | 0.26562 | 0.14556 | 0.07582 | 0.548 | 0.285 |

The ratios tend to ½ and ¼ as the window shortens and rise slowly above them for longer windows (the gap falls faster early in the descent). With L2 = x the product V = x·n(Δ) is then, at T = 0.05, 0.251 and 0.063 of its unit-activation value for x = ½ and ¼ under any normalization proportional to Δ: the square of the activation.

### T3. Unequal activations change the paths, not only the clock. [computed]

With a at 1.0 and b at 0.5 in a 60° pair under the tent, b's position differs from its position under a common 0.5 by 5.5·10⁻⁴ at t = 0.4 and 2.3·10⁻³ at t = 0.8, and by the same amounts from its position under a common 1.0 read at half the time (check A3): the faster neighbour changes b's route, not only its clock. The #20 review's F5 said this would happen; the check gives the sizes, small at this separation because the sideways pull is weak (#30).

## 3. What this means for the open questions

- SCOPE §6 question 4 ("should a cell's activation set its speed?"): if yes, either L3 must be read per unit activation (divide the change by x, or by the window's activation), or V must not multiply by L2, or the double counting is intended. That is a choice for Will; this packet only shows the consequence.
- The identifiability design (#27/#29) assumes a common unit activation. By T1 a common activation x would rescale its clock by x: clock-known observables would be confounded with x unless x is known, and clock-free ones (direction, route, landing place) would be unaffected. Unequal activations would also change routes (T3).
- D5 (L2 supplied or computed) is untouched: whether x comes from the record or from the cells, T2 holds for whatever x multiplies the speed.

## 4. What this packet did not do

- Did not propose a normalization or a reading of L3 per unit activation.
- Did not test unequal activations beyond one pair.
- Did not touch the question of what activation is (D12).

## Reproduce

```bash
python3 -u records/runs/20261026-activation-speed/check.py
```

A few minutes (lone-cell runs to landing at max_step 0.002; pair runs to 400 steps).

## Review

Starscream, 2026-10-26, as part of the set review of #30, #31 and #32 (`records/runs/20261026-research-packet-review/review.md`): pass with changes. Every required finding is applied above as worded; the list is in `records/runs/20261026-research-packet-review/errata-applied.md`. The review's own reruns and adversarial cases are recorded there. Nothing is adopted; the set goes to main only on Will's word.
