# One backup across multiple horizons

[Persistent labels](Persistent.lean) · [Quantized readouts](Precision.lean) · [Verification log](check.log) · [Replay script](replay.sh)

[Admits](Persistent.lean#L14) chooses a single encoder on the finite set of starts. At recovery time the horizon and the stored label choose a fixed program. The only other input is the record at that horizon. The encoder cannot depend on the requested horizon. A bank of $k$ programs at each horizon uses at most $b$ fixed backup bits when $k\le 2^b$.

## The Crossed Pairings Theorem

[Crossed.crossed_pairings](Persistent.lean#L360) proves that two programs suffice and are necessary at each horizon separately, while four labels are necessary and sufficient for one encoder serving both. The decoder may change with the horizon.

The [mask hypotheses](Persistent.lean#L298) require every success set to lie in one of the listed pairs, and the two displayed covering pairs to be attainable at each horizon.

| Horizon | Allowed containing pairs | Required attainable pairs |
|---|---|---|
| First | 01, 12, 23 | 01, 23 |
| Second | 02, 13 | 02, 13 |

Lean checks every pair intersection. Each contains at most one index. Therefore two different starts cannot share a persistent label. The [rational example and mask calculation](../Crossing/README.md) supply the evidence for these assumptions separately. The Lean result alone does not classify all rational exchange programs.

## The One-Bit Horizons Theorem

[one_bit_horizons](Persistent.lean#L250) assumes $N\ge2$ starts and a horizon for each start $i$. At horizon $i$ a common wire recovers every start except $i$, while none of the four wires recovers $i$. Zero exchanges permit projections and constants. The only decoder capable of recovering $i$ on that horizon is the constant $i$, which cannot also recover another start. Each horizon separately needs two labels. One encoder serving all horizons needs exactly $N$ labels, or $\lceil\log_2 N\rceil$ fixed bits.

[subset_labels](Persistent.lean#L211) proves the precise count for any requested subset $H$ of the exceptional starts. It is $|H|$ if every start is exceptional somewhere in $H$, otherwise $|H|+1$. The exception property is a hypothesis on the observations.

## The Common Divisor Theorem

[Divisor.common_divisor](Persistent.lean#L570) uses four observed wires $G_i(F^n(x))$, zero exchange gates, and arbitrary fixed constants. The [wire laws](Persistent.lean#L475) require one identity wire, closure under composition, involutivity of each $G_i$, and commutation with $F$. Neither invertibility of $F$ nor an order on the starts is required.

For the **same fixed encoder**, success at $a$ and $b$ is equivalent to success at $\gcd(a,b)$. The [construction](Persistent.lean#L494) handles each label. If one program is constant, it still works on all starts sharing that label. Otherwise the composition of the two projections serves at the sum and at the nonnegative difference of their times. Euclidean division gives the [fixed-label result](Persistent.lean#L554).

[successful_times](Persistent.lean#L602) proves a stronger characterization. For each encoder there is a single integer $d\ge0$ such that its successful horizons are exactly the multiples of $d$, including the case $d=0$ when only horizon zero works. [all_horizons](Persistent.lean#L632) reduces even an infinite horizon set to one horizon $g$ given the defining property $d\mid g$ iff $d$ divides every requested horizon. The four laws must be verified separately for a concrete dynamics.

## The Intersection Cover Theorem

[intersection_cover](Persistent.lean#L49) equates persistent feasibility with a cover of the starts by $k$ intersections. One intersection contains the starts solved by the chosen program at every requested horizon for one label. [horizon_mono](Persistent.lean#L397) shows that enlarging the horizon set cannot decrease minimum label count at fixed program budget.

## The Finite Witness Theorem

[finite_witness](Persistent.lean#L110) proves that if $k$ labels fail for a possibly infinite set of horizons on $N$ starts, they fail on at most $k^N$ of those horizons. Choose one failed horizon for each possible encoder. This existence bound requires no finite restriction on allowed programs.

## The Ten-Direction Theorem

[ten_directions](Persistent.lean#L448) checks the ten directions modulo ten. Each step multiplies the index by seven. At $u$ the recorded wires are $u,u+5,-u,-u+5$. Assuming $S(u,u+5,-u)=3u$, the minimum persistent cost is **four bits** if the budget is zero and at least one requested horizon is odd, and **zero bits** otherwise. [ten_slots](Persistent.lean#L424) gives the exact counts of nine labels or one. The same eight constants and one projection work at all horizons in the nine-label case. An exchange is needed only for the one-label solution on odd horizons. This is an indexed model.

## The Quantized Pairings Theorem

[Precision.quantized_pairings](Precision.lean#L174) proves the exact backup costs for the **eight-start, seven-time instance** with arbitrary lookup. One fixed bit is necessary and sufficient for each time separately. A single label for all seven times requires three bits. The only charged data are the bits in that label. Knowing the time makes its corresponding lookup table available.

The check starts with the [eight integer numerators and denominator](Precision.lean#L12), using units of $\pi/D$ with $D=(3^{33}-1)/2$. [encoding](Precision.lean#L90) rebuilds the 33-digit ternary words by appending the guard and bin blocks, tag and parity digit. It verifies that each word represents twice the specified numerator. [injective_exact](Precision.lean#L92) proves injectivity of the unquantized first coordinate for every natural round number using cancellation modulo $D$. [exact_cost](Precision.lean#L111) therefore uses a single label, or zero bits, even when every nonnegative round is an option.

At times $2,6,10,14,18,22,26$ the [integer evaluator](Precision.lean#L25) calculates the residue of the signed power of three for each start and quantizes all four wires independently. [readings and margins](Precision.lean#L60) check all 224 wire values against the prescribed signatures and prove the scaled distance from every bin edge exceeds $1/18$ bin. [paired](Precision.lean#L118) shows every start has exactly one other start sharing its full readout at each time. [once](Precision.lean#L129) proves that each distinct pair coincides at exactly one time. [individual](Precision.lean#L135) and [joint](Precision.lean#L157) prove exact feasibility for all label counts using those collisions and a one-bit decoding rule.

The passage from projective angles to the integer evaluator, the interpretation of the margin as a bound on circular perturbations, and the general extremal formula for arbitrary numbers of times are [written arguments](../Precision.md). This finite Lean result takes the modular update and binning rule as its definitions.

## Replay

Run from this directory with a built Obelisk v6 checkout and its Lake dependencies. The replay uses the bundled [Backup.lean](Backup.lean) by default. Its source digest matches the earlier exchange-memory proof. An optional second argument selects another copy for comparison.

~~~sh
bash replay.sh /Users/will/Developer/obelisk-v6
~~~

The script copies all three sources into a temporary directory. It checks Backup.lean, Persistent.lean and Precision.lean in order with warnings treated as errors. The log records source hashes, the checkout revision, Lean version and selected axiom reports. The standard proof dependencies in these reports are propositional extensionality, classical choice and quotient soundness.
