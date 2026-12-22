# A common click survives coherent memory

**No finite terminal bit certifies the world for the four-reflection C76 detector followed by any number of whole-block sampled returns, with arbitrary local reflections and matched projections inside the four blocks.** The number of extra returns can grow without bound. In both worlds the unconditional probability obeys

```
593 / 2^53  ≤  P(joint click)  ≤  1/2.
```

The lower bound is independent of the number of draws. It is a guaranteed contribution from specific histories. The true infimum of the click rate may be larger. A different result holds for a supplied sum of joint diagrams. Four terms suffice to create a C76-only amplitude at the three cuts below. The distinction is operationally important because a controller cannot set joint coefficients by classically mixing circuits.

[Interactive laboratory](index.html) · [Lean proof](Probe.lean) · [Axiom log](Probe.txt) · [Native tests](verify.txt) · [Manifest](SHA256SUMS)

![All continuations and the two-history certificate](cover.png)

## Physical experiment and conventions

I keep the [earlier detector](../bare-returns/README.md) fixed through its last reflection. Its external assumptions are the guarded C76 instrument, the same phase calibration and matched duals as before. This study concerns that instrument. It does not derive an experimental gate set from the cohomology class alone.

* Eight alternating oriented elementary wires start in the normalized nested cup (07)(16)(25)(34). Each word has coefficient 1/√8192. A wire has tag a in quaternion order 1, i, j, k, −1, −i, −j, −k and offset e in {0,1}. X and Y are the two low bits of the tag in that order. The start site of leg j is Y(a) XOR ((j mod 2)e). Its end site is the start site XOR e. Matched pairs have identical tags and offsets.
* E on a matched adjacent pair sums over its eight allowed replacements at the same outer site. It vanishes on an unmatched pair. E² = 8E, P = E/8 and R = I − 2P. A projection here is a joint successful cap and cup. Any failure ends the trial as a miss.
* In a cut (a,l,k), rotate the incoming list so that position a starts it. Move the first k of the active l wires to the back of that active interval. The rest are parked. The active XOR must vanish. The prefix of length k must have XOR Y(g). Each compatible g acts by left translation on the active tags with factor 1/2. For twist t, its sign exponent is t X(g) times the sum of e X(tag) on the active wires modulo two. A simultaneous shear X(tag) ↦ X(tag) XOR e adds zero by the active constraint. Different draws are orthogonal in the environment. All reported probabilities pool squared amplitudes.
* The fixed sequence is R₀, R₂, cut (0,4,0), R₃, cut (2,4,2), R₁. Its output order is 4,5,2,3,6,7,0,1 in the incoming coordinates. The next four blocks are consecutive pairs in this new order. Half the input is rejected at the first cut. The first two reflections preserve that cut's parity. The direct check recovers the earlier nested-cap probabilities 49521/2²⁹ and 49265/2²⁹.
* Append any finite list of cuts with start in {0,2,4,6}, length in {2,4,6,8} and any even turn below the length. The 40 choices include whole-word turns as an enlargement. All four blocks stay live. They may move. Insert R or P inside any current block at any stage of this continuation. End with any of the 14 planar vacuum caps. The outside sees joint success or pooled failure only. Fresh attempts may depend on the preceding bits.

This continuation permits no gate joining legs from two different blocks, no change of width and no intermediate outcomes. The fixed prefix itself has gates across blocks. The earlier arbitrary-strip theorem concerned only the original two cuts. The present theorem adds unbounded memory depth for this prefix and this continuation. Neither theorem includes the other's full grammar.

## Why an arbitrarily long return sequence has a common part

### 1. Compress the gates and the cap

The operator P commutes through a sampled cut on its block, following the block to its new position. Both legs are active or both parked. Matched replacements have XOR zero and the sign on a matched pair cancels. Translation permutes the replacement set. The same is true of R. With P²=P, R²=I and RP=PR=−P, any sequence reduces up to a common sign to one of I, R, P on each block. This gives 81 settings.

First set every extra draw to identity. Pull the vacuum cap back through the cuts, removing the known factors 1/2. Its description consists of a pairing q together with a set S of admissible eight-bit offset words. At the cap all paired offsets agree. Pullback permutes both q and S and imposes zero parity on the active interval and moved prefix. These are homogeneous constraints. [exact.py](exact.py) starts from all 14 caps, applies all 40 transitions until closed, and checks every resulting restriction. The 72 reachable descriptions use 24 pairings. Their shortest depths have histogram 14, 39, 18, 1 at lengths 0, 1, 2, 3. This is a finite closure argument for every length. A longer route enters the same set.

Pulling P back through such a description reconnects the two partners. If the operated legs were already paired, each allowed discarded offset contributes four free tags at its site. If they were paired elsewhere, the partners determine the discarded labels. Divide by eight in either case. The resulting description stays among the 72 states. Subtraction gives R. All the transition values and the 5,832 cases are in [orbit.json](orbit.json). The indices use the matching recursion in exact.py and lexicographic order on four trits I, R, P.

### 2. Two prefix histories cover the entire table

Take the two hidden prefix rows (g,h) = (0,0) and (0,2). Their X bits vanish so both worlds have the same amplitude on them. For a fixed continuation description and setting, write the two signed amplitudes as a/2²¹ and b/2²¹ before the extra 1/2 factors. The raw replay constructs the words, translates them, applies all four reflections, then contracts the cap. The original denominator 2²³ includes both normalized ends, the two samples and the four reflection denominators. After reduction every pair has the stated common denominator. There are 54 distinct pairs.

| Surviving prefix rows | Number of cases |
|---|---:|
| Both | 5,074 |
| Only (0,0) | 32 |
| Only (0,2) | 726 |
| Neither | 0 |

The minimum of a²+b² is **1,186**, attained at cap 9, no further returns and local settings I,P,I,P with numerators (31,−15). The minimum without P is 921,600. These minima apply to the two-row contribution before the continuation sampling factors.

[lower.py](lower.py) reconstructs all 64 prefix rows in each world for the two separating caps. State 5 requires Y(h)=1. State 41, obtained from cap 9 with (0,6,2), requires Y(h)=0 on the common continuation described here. Both require Y(g)=0. The supports are disjoint. Thus **two is the exact minimum number of fixed prefix rows covering the aligned continuations**. It is a proof resource. Neither row can be selected or read by the device.

![Two disjoint supports](rows.png)

### 3. Count the other continuations with the same action

Using only identity draws would cost 4⁻ⁿ in probability for n extra returns. Instead fix Y=0 throughout the continuation and consider all 4ⁿ assignments of independent bits X and Z to the draws. This is a sub-sum of the instrument, with Kraus factors already specified. No conditioning or renormalization is performed. The required parity restrictions are exactly S.

For each original block follow its itinerary. Let x be the sum of its X bits mod two, z the sum of its Z bits mod two and c the sum of products of all unordered pairs of its X bits mod two. The last bit is the second binary digit of the X count. On an elementary tag with bits (a,Y,b) and offset e, the new low and central bits and accumulated exponent are

```
(a + x, b + z + c + xa, t e (xa + c))      over F₂.
```

Adding a draw with bits u,v increments x by u, z by v and c by xu. The formula includes the carry even in the twisted world. The Lean checks addLeg and matched verify the bit update and the cancellation on paired legs. If **all four triples agree**, the terminal pairing tests exactly the original tag equalities and the phases cancel in pairs. This gives the same contraction as the identity continuation for every compatible word. The controller supplies no phase reference.

Equality of one block with block zero has indicator (1+Δx)(1+Δz)(1+Δc), of degree at most four. Multiplying three indicators gives degree at most twelve. It equals one on the zero assignment. A nonzero binary function of finite-difference degree d has support fraction at least 2⁻ᵈ. To see this, either the function is everywhere nonzero, or translate a zero to a nonzero value. The resulting nonzero difference has degree one lower and support at most twice the original support. Induct. [Live.density and Live.alignDensity](Probe.lean) prove this argument. The proof works with dependent linear forms as well.

The fraction **1/4096 is sharp for this alignment predicate**. Leave one block parked. Apply three one-block returns to each of the other three blocks. To match the idle block, each X count must be divisible by four and therefore zero. Central parity must be even. Each active block succeeds on 1/16 of its assignments, independently. Block starts are updated to follow the original pair.

More generally on m preserved blocks the same calculation gives 2⁻⁴⁽ᵐ⁻¹⁾ by comparing with a reference block. Three calls per nonreference block attain equality for this predicate. The generic finite-difference bound is in Lean. The specific four-block instantiation is formalized. The m-block extension follows by the displayed product argument.

### 4. Pool the mass and apply Obelisk recovery

At least 4ⁿ/4096 disjoint assignments each contribute (a²+b²)/(2⁴² 4ⁿ). Thus their total is at least 1186/2⁵⁴. Initial rejection gives at least half the mass to a miss. Every finite transcript of adaptive fresh trials has positive probability in both worlds whenever the sequence of settings is available on that transcript. A sound optional decoder must abstain there. The floor also survives classical mixtures and any convergent limit of these click probabilities.

The two native engines check a covering problem with setting as public record and a duplicated target separated by each available nonzero row. Then they check the physical world target on support, actual bits and histories. The two problems give different answers. The exact unextended probability separates. The single-shot record collides. See [native output](verify.txt), [pinned request](expected.json) and [core reply](checked.json).

## How far can the linear argument go?

I also removed the fixed-prefix condition in a separate three-cut calculation with cuts (0,4,0), (2,4,2), (6,4,2). Each of the four planar strips may be expanded into matchings with arbitrary joint coefficients in this formal test. Label loops without external endpoints contribute a common scalar. Joining the first cup and first middle matching along parked legs leaves 1,430 distinct external matchings from 14 × 1,430 choices. Joining the last cap and last middle matching does the same. This leaves 2,044,900 combinations, accounting for 400,800,400 uncollapsed tuples. [census3.py](census3.py) retains one representative per external matching. Tracing each loop tests quaternion holonomy. Binary elimination solves for its offsets and evaluates the signed character sum. This is the same loop argument as the [two-cut derivation](../bare-cuts/continuation/README.md). The formal test is a different calculation from the physical continuation above.

The 94 normalized diagram profiles have distinct untwisted supports. All contain row zero with amplitude +1. With one column per profile and 512 rows per world, exact rational elimination gives ranks **57 untwisted, 61 twisted, 63 stacked**. The old equality of amplitude kernels fails in both directions.

![A four-term formal certificate](formal.png)

For the normalized columns D in [profiles.json](profiles.json), the vector −D₃₀ + D₃₂ − D₆₇ + D₆₈ vanishes on all 512 untwisted rows. Under C76 it gives 32 rows of +2, 32 of −2 and 448 zeros. The raw scalar factors are 64,64,64,512 respectively. A normalized coefficient must be divided by its scalar to use the stored raw diagram. No three distinct binary support columns with a common all-one row can have a dependence with all coefficients nonzero. At any row separating the columns, a singleton coefficient or the sum of the other two vanishes. The root row then forces a coefficient to vanish. Duplicates merge. Thus four terms are necessary and sufficient for this direction in the **joint linear span**. A twelve-term reverse example has 16 nonzero untwisted rows. Its minimality is open. [formal.py](formal.py) verifies both witnesses and both ranks.

The four chosen raw tuples have two different preparations and four different remaining triples. Their coefficient matrix across that split has rank two. A single product of four independently chosen strip expansions has rank at most one. That rules out the literal coefficient array. Kernel-equivalent arrays could still exist. No coherent sum across different draws or physical compilation of this array is claimed.

## Checks and evidence

Run `bash audit.sh` from this directory on the original host. It regenerates the exact table, independent histories, finite cases, interactive file and single Lean source. It checks the pinned core response and both source digests. [Lean 4.36.0](version.txt) ran as `lean -j1 -DwarningAsError=true Probe.lean` using cached dependencies. The 14 printed axiom reports contain only standard axioms. No builds were run. The source uses the existing Obelisk recovery lemma.

* [Probe.lean](Probe.lean) checks binary updates, finite-difference density, the typed cut fold, extremal entries, 81 arithmetic links, the 54 energy bounds, pooling, finite-path collision, abstention, the formal four-term cancellation and the three-column lemma. Trial encodes the physical translation through onAligned, pool and rejection. In particular the physical-to-table derivation, completeness of the orbit, and construction of the 94 profiles are mathematical arguments and Python calculations outside the kernel.
* [check3.py](check3.py) independently evaluates 560 one-extra-return settings with all 512 draws each, using loop contractions. Both test rows agree with raw replay in all 560. Twelve exact rates change between worlds. The largest gap is 2⁻²¹. The [viewer](index.html) includes an orthographic projection of three signed coordinates with actual rates computed from all 512. Node tests exercise all routes, cells and 560 views. The PNG plots use local macOS Core Graphics via figure.py.
* [masks.py](masks.py) changes the prefix. As one stress test, replacing R₁ with R₃ loses both selected rows on 659 of 5,832 settings. Vanishing of these two rows alone gives no exclusive event. The original prefix has zero such failures.
* For the longer formal census use `python3 -B census3.py` followed by `shasum -a 256 -c census.sha256` and `python3 -B formal.py`. The inherited [fixture log](fixtures.log) includes prior receipt replays and two adjacent projects. The native core digest for the new batch is `0715208806bb845b19947d9f20a159a68a0b2320e0f071028911f76a7b1d969e`.

## What the record forced

The two-world terminal support is exactly {miss, click} at every finite continuation depth in the stated experiment. Retaining coherent memory through the extra returns cannot by itself turn this detector into a zero-error decision. The lower bound persists with arbitrary within-block R and P controls.

## What it did NOT force

A click and a miss each collide on every setting. The original rates differ despite that collision. Neither the two-row proof nor the three-cut formal rank calculation settles arbitrary new operations joining distinct blocks inside the live continuation. The sign, matched cap, phase calibration, fixed prefix, hidden-draw rule, allowed controls and decision to pool all failures are supplied choices.

## Exact minimum repair

No number of allowed extra returns repairs a zero-error terminal record here. Two fixed prefix rows are the exact minimum cover for the proof. The alignment fraction is sharp for its predicate. In the enlarged three-cut linear span exactly four normalized diagram terms suffice for C76-only support. These three minima have different operational meanings.

## Next foundational reduction

Allow an additional reflection crossing a block boundary between successive returns. Test whether a product of strip coefficient vectors can enter the untwisted kernel while escaping the twisted one, or the reverse. The exact 94-column system supplies a target for that test. A rank-two coefficient array and a failure of a particular support certificate each fall short of a physical detector.
