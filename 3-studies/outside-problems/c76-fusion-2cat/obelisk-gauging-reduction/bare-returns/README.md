# C76 with the two invariant interactions removed

**The bare planar boundary detects C76 in its click rate. It cannot certify either world in a finite record of fresh trials.** In the two-cut experiment below the exact minimum for changing the rate is **four elementary vacuum reflections**. Even an arbitrarily long adaptive sequence of fresh trials cannot stop with zero error on any reachable finite history.

[Interactive experiment](index.html) · [Circuit](circuit.svg) · [Rate and lower bound](Minimum.lean) · [Click, miss and stopping](Bounds.lean) · [Interaction test](Strip.lean) · [Native audit](audit.log) · [Receipts](SHA256SUMS)

![Search and probabilities](result.png)

## Which operations remain

The competing worlds are the untwisted and C76 twisted sampled-return instruments, indexed by t = 0, 1. The first cut acts on wires 0 through 3 without turning. The second acts on 2 through 5 with a turn of two. Eight alternating oriented wires cross each cut. There are three planar strips, before, between and after. Within them allow matched dual cups, caps, identities and adjacent non-wrap reflections Rⱼ = I − Eⱼ/4, with Eⱼ the unnormalized cup-cap and Eⱼ² = 8Eⱼ. Auxiliary strands may be created and removed within a strip. A trial ends in a single vacuum cap. The event is joint success. Any rejection or cap failure counts as a miss. There is no resolved intermediate measurement, wrap gate, independently supplied coherent sum, selected charge, gate 0001 or 0110, sampled inverse, bypass, or access to a draw. Each retry starts fresh. Classical settings may depend on all previously observed bits.

The fixed geometry is the [earlier bare experiment](../bare-cuts/continuation/README.md). Its rate and positive-click obstruction were already known. The new results here are the reflection minimum, quantitative control of **both** terminal outcomes, the stopping obstruction, and a direct check of the deleted gates. This is a test of the specified boundary model. It does not derive the available operations from the bulk class alone.

![Circuit diagram](circuit.svg)

## Rate witness and physical convention

Start and end with nested partners (0,7), (1,6), (2,5), (3,4). Use R₀, R₂, the first draw, R₃, the second draw, then R₁ in the output order 4,5,2,3,6,7,0,1. Both normalized vacuum vectors have 8192 equal entries before division by √8192. The instrument accepts an active word with offset XOR zero if the prefix moved by the turn has XOR equal to Y of the sampled label. For fixed g the compatible map has amplitude 1/2 and translates active tags by quaternion left multiplication. For an elementary tag a and offset e, the relative sign is (−1) raised to t e X(g) X(a). The guarded check is Cups.multiplier in [Strip.lean](Strip.lean). Indices 0 through 7 denote 1, i, j, k, −1, −i, −j, −k. X and Y are the low two bits in that order. A common lift change X(a) ↦ X(a) XOR e cancels on every supported active word. [Direct replay](replay.py) checks both lifts and every draw pair.

The draw environments are orthogonal. Add amplitudes **within** a row and square before summing over rows. The amplitude denominator is 8192 × 4⁴ × 4 = 8388608. Half the preparations fail at the first cut, none of the survivors fail at the second. The rates below are unconditional.

| Record | Untwisted | C76 | Recovery |
|---|---:|---:|---|
| First rejection | 1/2 | 1/2 | Collision |
| Click | 49521 / 536870912 | 49265 / 536870912 | Exact rates separate |
| Miss | 536821391 / 536870912 | 536821647 / 536870912 | Exact rates separate |
| Possible observed bits | 0, 1 | 0, 1 | Collision |
| Any fixed transcript of this witness | Positive | Positive | Collision |
| Single-diagram squared amplitudes | Identical | Identical | Collision |

The gap is 2⁻²¹, about 0.477 extra clicks per million trials for the untwisted instrument. One exact probability determines t. A single physical shot does not supply that probability. As one illustration, for independent trials and ideal calibration the empirical mean threshold halfway between the rates has error at most 4p(1−p)/(n × gap²) in either world by the variance inequality. At n = 2³⁸ that bound is below 0.006. This is a sufficient budget, with no optimality claim.

## Why the minimum is four

[The census](census.py) expands each reflection into its two resolutions solely to compute the amplitude. Removing internal loops leaves a noncrossing matching on each strip boundary, with a common scalar for removed loops. Matching endpoint zero to each possible odd partner and recurring on the inside and outside gives 14 × 1430 × 14 = 280280 triples. The middle boundary runs along the reversed input and forward output. In [bridge.py](bridge.py) matched endpoints and the two translations form label loops. A nonidentity holonomy has no fixed tag. For identity holonomy the four choices of initial tag at fixed Y have the same sign, since the traversed X coordinates sum to zero. Offsets are constant around each loop. The seam equations are binary linear constraints, and the twist gives a signed sum over their solutions. The two outer site choices supply the remaining factor. [span.py](span.py) checks a representative of each of 12 resulting profiles with explicit site and tag loops and cross-checks the full witness with the word calculation.

Index a draw by i = 8g+h. Only the eight rows with g in {1,5} and h in {2,3,6,7} can change. On any such row just two columns survive, numbered from zero. Column 10 flips sign, column 11 keeps its sign. A nonzero change in squared amplitude needs both.

Overlay each matching with its reference matching, nested on each end and identity in the middle. Define d as the sum over strips of the number of pairs minus the number of alternating loops in the overlay. The [integer histogram](hist.json) has exactly one sign-flipping triple, at d = 0. Every sign-preserving contributor has d ≥ 4. Exactly 21 occur at d = 4.

Changing one resolution changes d by at most one. To see this, cut out that local box after overlaying the reference. Its four free ports are paired by the rest of the graph. Reconnecting them makes either one loop or two, with all remote loops unchanged. For an internal loop created by the local change, the induced outer matching is unchanged. Equivalently the outer matching stays fixed or exchanges two partners. This argument allows arbitrary planar auxiliaries confined to the strip. Any two resolutions of n reflections are connected by at most n single changes. Thus n < 4 cannot contain both contributors. The only possible change is a common sign, which disappears on squaring. [Minimum.lean](Minimum.lean) proves this implication for real coefficients, all n, the histogram and the single-change premise. The physical matching reduction and generation of the histogram are separate combinatorics and Python checks.

![Witness expansion](terms.png)

At four reflections the all-identity term contributes 16384 and the four cup-caps contribute 64 on each exceptional row. The amplitudes change from 16448 to −16320. The other 14 resolutions vanish there. The difference of the two squared sums is 8 × 4194304 before dividing by 8388608². [Independent circuit search](minimum.py) tries all 14² endpoint choices, all allocations of n reflections across three slots, and 7ⁿ ordered bond choices for each allocation. It counts syntactic settings, including equivalent ones. [Search log](search.txt) finds 135 successes at n = 4, none in the 734216 settings below four. This search uses the same loop evaluator as the census. The independent raw tag calculation checks the attaining circuit.

## Why even missed clicks cannot certify a world

Let e be the common click mass on Y(h) = 0. Write a,b,c for untwisted amplitude rows 8,32,34 respectively. The eight exceptional rows equal c before twisting and d = 2a − 2b + c after twisting. Rows 8 and 40 both contribute a and row 32 contributes b to the even sector. Consequently (d−c)² ≤ 6e. With r the common remaining odd mass, the exact probabilities are

    p₀ = e + r + 12c²
    p₁ = e + r + 4c² + 8d².

[Bounds.lean](Bounds.lean) derives these equations from the 64 × 12 row tables. It checks p₁² − 50p₀p₁ + 17p₀² ≤ 0 by completing squares. In particular p₁ ≤ 50p₀ and p₀ ≤ 3p₁. These implications include zero rates.

The last turn preserves offsets and puts the moved pair at output positions 2,3. Its XOR equals Y(h), so the two output sectors are orthogonal before the final strip. Pull the one normalized vacuum effect back through that common contraction. Its squared projection lengths on the sectors are at most α and 1−α for some α in [0,1]. For each world let u,v be the sector masses before the final strip, including the sampled branch weights. Then u+v ≤ 1. Cauchy–Schwarz on each branch gives e ≤ αu and o ≤ (1−α)v, where o = p−e. This is the explicit Cap premise in Lean. It implies (1−p)² ≥ 4eo. The row identity also gives

    (p₁−p₀)² ≤ 144 e (p₁−e).

Use the world with larger p on the right, then combine the inequalities. The larger miss probability is at most seven times the smaller. Hence even a deterministic click in one world must be deterministic in both. The constants 50 and 7 suffice for support and are not asserted optimal.

Along any fixed adaptive path with c clicks and m misses the probability in either world is at most 50ᶜ 7ᵐ times its probability in the other. Choices at equal histories agree, so including a common randomized setting or forgetting it preserves the conclusion. Every reachable finite stopping history is ambiguous. A zero-error decision procedure with almost-sure finite stopping would require a reachable terminal history, which is impossible. This differs from the [earlier two-gate detector](../hidden-forward/README.md) whose setting can be certified on a rare click. With retained quantum memory across arbitrarily many returns, [Forward.lean](Forward.lean) still excludes certainty by any fixed deadline via a common mass of at least 2⁻ⁿ. That weaker statement alone cannot exclude a zero-error unbounded stopping rule.

## Can the stripped gates be compiled inside an ordinary strip?

No, as operators on arbitrary inputs. [Strip.lean](Strip.lean) checks two closed words of four elementary (tag,offset) pairs, with alternating orientations. They are ((0,0),(1,0),(0,0),(1,0)) and ((0,0),(3,1),(2,0),(1,1)). Neither has a matched adjacent pair. In a planar four-input, four-output term any bottom arch has an innermost adjacent bottom arch and kills both. Without a bottom arch the only matching is the straight identity. Thus any linear combination acts by the same scalar on both. The odd filter would keep only the second. The block phase 0001 would act with opposite signs. The mixed gate 0110 on the first pair shifts the first tag of the second word by the nonidentity central element, producing an unavailable off-diagonal entry. The proof covers ordinary straight strips without additional sampled calls. An implementation confined to a smaller reachable subspace is a different question.

## Audit and replay

Use `bash audit.sh` for the pinned local checks and `bash replay.sh` for the longer replay in this folder on the original host. The replay uses the two frozen native executables, existing Lean cache, Python with NumPy for transitive imports, Node for interface logic and macOS Core Graphics for the plots. It runs no builds. [verify.py](verify.py) sends 28 matching finite inputs to the two engines and pins the core reply. The finite encoding maps each distinct exact record to an integer. A minimum of 1 means the one proposed probe distinguishes the targets in that case. It is not the reflection count. [Native output](verify.txt) · [Core receipt](checked.json) · [Guard inputs](sources.sha256) · [Full manifest](SHA256SUMS).

All seven Lean runs used 4.36.0 with `lean -j1 -DwarningAsError=true`. The logs contain standard axioms only. [Bare](Bare.txt) checks the inherited arithmetic and Obelisk decoder. [Bounds](Bounds.txt), [Minimum](Minimum.txt) and [Strip](Strip.txt) check the new results. [Moving](Moving.txt), [Forward](Forward.txt) and [Probe](Probe.txt) check inherited premises and broader lower bounds. The formal proofs take finite profiles, the distance histogram, diagram locality and the sector norm inequalities as indicated above. There is no kernel translation of arbitrary physical circuits into those inputs. The [interactive view](index.html) contains integer amplitudes and a rotating projection onto three orthogonal groups of draw rows. Its log odds and coordinates are illustrative floating-point evaluations. The controller receives only a bit.

## What the record forced

The bare two-cut experiment retains rate information. Four reflections are necessary and sufficient in the stated geometry. Positive support is shared for both outcomes at arbitrary planar depth and for every finite history of adaptive fresh trials.

## What it did NOT force

The all-miss history of any finite length for the displayed witness occurs with positive probability in both worlds. So does every other finite binary history. The gate availability, sampler, exact reflection calibration and reset convention are model inputs. This proof does not settle larger cut geometries, extra strands carried across a cut, multiple resolved effects, or unbounded coherent memory.

## Exact minimum repair

For the exact rate, keep the two hidden returns and supply four elementary reflections. Deleting any one of these four in the witness eliminates the gap. Moving.below also rules out zero or one sampled call in the inherited balanced-history model. For a zero-error answer, no number of reflections or fresh trials repairs this record. Restoring the two invariant interactions is a known sufficient change. Minimality of that change among other geometries is unresolved.

## Next foundational reduction

Keep the label channel erased and allow a third return before the cap. Test whether the two worlds still have the same amplitude kernel on the resulting planar diagrams. A formal action on arbitrary sums would still need compilation into one physically allowed circuit before it could establish a detector.
