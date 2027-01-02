# One case from comparison to returned bit

[Generated .obl program](composition/composition.obl) · [32 case receipts](composition/receipt.json) · [Orchestrator](tools/compose.py) · [Lean transfer](fixture/Composition.lean) · [Original dictionary](registry/THEOREMS.md#n32)

Run `python3 -I canonical/tools/boot.py` from the [sparse checkout](BOOT.md). The compiler is invoked in two passes. A second pass is needed because Fundamental takes an explicit case domain. Python supplies that domain from the first native evaluation. Rust derives the formula, searches for collisions and compiles the transition quotient. The checks compare the results with the archived four-case program, guarded receiver and signed matrix model. The Rust build uses the documented replacement for the missing v8 Space and receipt interfaces.

```mermaid
flowchart TD
  A["Sixteen native orbit cases"] --> B["Calibrate four comparison columns"]
  B --> C["Two change operations give h and k"]
  C --> D["Current target h AND k"]
  C --> E["Host lifts to grade 2h + (h XOR k)"]
  E --> F["Fundamental compiles three reversible states"]
  F --> G["Guarded receiver consumes one offer"]
  D --> H["Check equality with the offered value"]
  G --> H
  I["Native ports A, B, C, S"] --> J["Signed matrices Z, −Z, X, −X"]
  I -->|"closed pair loops, then reduce mod 2"| G
  J --> K["Supplied coherent quarter and return"]
  H -->|"select known test return"| K
  K --> L["Sector XOR prepared sign"]
  L -->|"must recover native target"| D
  B -. "assume orthogonal spectral records" .-> M["Walsh loss and R046 motion"]
```

## Read cases 0, 3, 15 and 31

Run `python3 -I canonical/tools/explore.py trace 31` to print a case with its prerequisites, evidence and a conflicting case. The [machine-readable routes](composition/routes.json) identify each edge by its role. A scope comparison brings in an independent theorem for comparison and contributes no operand to the calculation.

The 32 rows are the sixteen four-bit patterns with each of two preparations. The [32 words](registry/THEOREMS.md#n32) are a separate count of language tokens. The full group operands remain correlated. This is a complete table of selected character values, a restricted subset of group tuples.

* In [the first pass](tools/compose.py), the initial phase program generates the J8 orbit from probe four. Native `compare` reads x, x, y and a on four arguments. `other` subtracts the origin offset over the binary field. `change` computes h and k as pairwise conjunctions and then computes their conjunction.
* In [the second pass](EXECUTION-JOIN.md), the original input index is 2h+k. The guarded grade must encode h and **h XOR k** before the turn, so the second comparison equals k after the turn. This transposes grades 2 and 3. The receiver offers a value, consumes it once and rejects a second delivery. A cold offer has mathematical value zero and makes no write.
* In [the geometric model](GEOMETRY-JOIN.md), the same four native port directions determine Z, −Z, X and −X in the admitted positive chart. The matrix checker acts on all eight basis arrows. [The annulus calculation](ANNULUS-JOIN.md) uses the C or S eigenline according to the native preparation sign. An odd quarter, the selected return and the inverse quarter give the observed sector. The decoder needs the preparation sign.

Case | Characters | Profile | Grade before → after | Class | Reads | Write | Preparation | Sector | Decoded
---:|---|---:|---|---:|---:|---|---:|---:|---:
0 | 0000 | 0 | 0 → 0 | 0 | 1 | none | 0 | 0 | 0
3 | 1100 | 2 | 3 → 2 | 1 | 2 | 0 | 0 | 0 | 0
15 | 1111 | 3 | 2 → 3 | 2 | 2 | 1 | 0 | 1 | 1
31 | 1111 | 3 | 2 → 3 | 2 | 2 | 1 | 1 | 0 | 1

Cases 0 and 3 agree now and differ after one turn. This is why retaining the answer alone fails. Cases 15 and 31 have different sectors and give the same decoded answer. Cases 0 and 31 share a sector and have opposite answers. Across the 32 initial offers the receiver pays 40 comparisons, makes eight writes and writes one twice. These counts exclude the orbit construction, compiler, host lift and measurement. [K01](registry/THEOREMS.md#k01) gives the quantifiers needed for a complexity statement about growing inputs.

## The same turn from closed port loops

[Core CXXV](registry/THEOREMS.md#c125) supplies a constructive bridge under a common-frame assumption. Let A=(1,0), B=(0,1) and C=(1,1) be the actual vectors checked in the native port fixtures. Form three oriented bases (A,B), (A,C) and (C,B). For each basis (u,v), follow the square on u, v, u+v and (1−t)u+v. The checker generates primitive representatives by the historical T,J words and multiplies the four shared-vector transport matrices. In that basis the product acts by t and 1/t. It checks the action on **both** vectors, retaining the sign.

Write D for the AB square. The BC square followed in matrix notation by multiplication on the right by D(t)⁻¹ gives the lower shear F(t) of parameter 1−1/t². Set s=5/4, t=−3/4. The difference s²−t² is one. Then F(1/t)F(1/s)⁻¹ gives L(1). The AC and AB squares similarly give U(1). The actual AB triangle J gives an independent route J U(1)⁻¹ J⁻¹ = L(1). The checker verifies both routes in exact rational arithmetic. [See the addresses and words](composition/receipt.json) under `loops`.

**Reduce only the final integral matrix.** Individual rational paths can have even denominators. L(1) sends (h,p) to (h,p+h), which reduces to the receiver's (h,p XOR h). The checker compares that result against all 32 native successor grades and rejects the transposed shear. Two iterations give the integral shear L(2), which acts trivially modulo two but moves (1,0) to (1,2) before reduction. This is a concrete loss of history in the finite record. [The Lean proof](fixture/Composition.lean) establishes reduction for every finite iterate on nonnegative integer coordinates.

Both path families assume that closed paths at different pairs may act successively in the **same signed frame**. The calculation derives the transition under that assumption. The receiver alone cannot establish the availability or physical occurrence of a frame switch.

## Which information survives

[Composition.lean](fixture/Composition.lean) proves that the guarded bit agrees with the four-character conjunction, that the three classes simulate every finite number of turns, and that fewer states cannot preserve those answer traces. The proof of decoding takes the sector relation as a premise. The proof of delivery takes a valid pending offer. Neither theorem assumes a slot number can authenticate an external event. See [the delivery contract](DELIVERY.md) and [the occurrence counterexample](registry/THEOREMS.md#u52).

[Core CXXI](registry/THEOREMS.md#c121) gives a second interpretation of these very same cases. **Add** a uniform coherent preparation of 32 orthogonal case vectors and let the actual running generator resolve just the indicated blocks. The receipt computes each block weight, each available Walsh bias and the overlap lost under spectral pinching. If the counts are nᵢ, this loss is 1−Σnᵢ²/1024.

Resolved record | Counts in successive blocks | Overlap loss | Normalized pure-state motion
---|---|---:|---
Characters and sign | 32 singletons | 31/32 | 31/32
Characters | 16 pairs | 15/16 | 15/16
Pair profile | 18, 6, 6, 2 | 39/64 | strictly greater than 39/64
Reusable class | 24, 6, 2 | 51/128 | strictly greater than 51/128

For the first three partitions, Walsh orthogonality equates mean F09 defect and pinching loss. The three-state quotient has no full binary character chart. Its loss follows directly from the block counts. R046 motion is 1−exp(−H) in the declared pure preparation, using natural entropy. Jensen gives equality to the overlap loss exactly for uniform occupied blocks. The state count alone cannot give the motion.

## Limits that the tests enforce

1. [C76 and the higher junction](registry/THEOREMS.md#c112) use calibrated characters. The generated exponent selects a **known** test return. The Rust phase evaluation supplies no unknown physical twist. The 16 native and 32 compatible signed operators share eight elements. [G87](registry/THEOREMS.md#g87) checks all 255 nonzero actors. Both 64 and 84 flip a, but only 64 preserves the center. Neither observation supplies a two-amplitude coherent quarter.
2. [Continuous ports and higher fusion](PORTS-AND-FUSION.md) supply the transport and categorical hypotheses. [C118](registry/THEOREMS.md#c118) proves that entropy orthogonality forces maximal dyadic fusion. The generated pairs with first direction (1,0) and second direction (1,1) or (9,1) have identical bracket one and different signed biases. The shared finite index cannot recover the entropy.
3. [Master XIII](registry/THEOREMS.md#u77) changes the detector when hidden memory remains. A pure hidden overlap of 99/101 gives optimal success 100/101 and zero exact conclusive yield for distinct rays. A returned register with known coherent control restores the detector. [Master XIV](registry/THEOREMS.md#u81) gives the channel condition when later access changes the law.
4. The next experiment needs a source-bound realization of the coherent quarter and unknown return on this same carrier, with an authenticated preparation sign and recorded accessible memory. Hide the sign, withhold the memory or repeat the slot to reproduce the corresponding failure before accepting a new implementation.

The [closed-loop quaternion calculation](ANNULUS-JOIN.md#closed-loops-on-the-same-signed-carrier) identifies the generated signed basis with the native orbit operators. The [receipt](composition/receipt.json) includes the Rust judgments and machine, rejected reversals, seven damaged-column controls, a transposed-shear control, five annulus controls, case rows and model assumptions. The [audit](AUDIT.md) records the separate corpus review. A successful run covers this composition only.
## Three experiments on the same cases

The [receipt](composition/receipt.json) records these under `laws`. [The checker](tools/compose.py) takes the character values, preparation, transition and classes from the run. Only the first identification below is independent of the sampling or measurement law.

### The three states are the ideals of a chain

Use the failure of the first pair test as the top activation and the failure of the second as the bottom activation. Downward closure sets the bottom whenever either fails. Read bottom first. The two bits are **(¬(h ∧ k), ¬h)**. They tell us whether the receiver answers zero and whether it is cold.

| Ideal | Class | Answers now and next | Uniform case count |
|---|---|---|---:|
| 00 | hot one | 1, 0 | 2 |
| 10 | hot zero | 0, 1 | 6 |
| 11 | cold | 0, 0 | 24 |

[Lean](fixture/Composition.lean) proves equality of ideals iff equality of compiled classes and iff equality of the two answers. It also identifies the bits after any number of turns. Thus three ideals require two bits of fixed binary storage. Now weight the 32 preparations uniformly. Each pair fails with probability 3/4 independently, as the two pairs use disjoint coordinates of a full binary cube. [F03 and CXXXII](CONTINUATIONS.md#historical-questions-on-the-compiled-cases) give entropy **(1 + 1/4) h₂(3/4)** bits, about 1.014. The top bit always costs its binary entropy. The bottom is free to vary only when the top is off. This distribution is for the initial cases. A fixed turn swaps the counts of the two hot classes.

### One private bit for the preparation coordinate

Keep all five binary coordinates x, including the preparation bit. Supply a separate [S12 experiment](registry/THEOREMS.md#b55) in which the four characters pass through independent crossover at 1/5. The 16 public reports g omit preparation. Ask any binary shift after the measurement. The minimum private alphabet for simultaneous saturation in [CXXXI](registry/THEOREMS.md#c131) has **two symbols** here.

For private bit b use the row indexed by a = (g,b). Its amplitude at x is (−1) to the binary dot product a·x times 2 to the number of matching public coordinates, divided by 25√2. This is a product of four tilted bases and a two-point character basis. Its columns are orthonormal. Squaring and summing over b gives the required crossover law. Answer a shift s by the sign of a·s. Every product now has positive sign, giving affinity (4/5) to the number of changed public coordinates. The replay checks calibration and all 1,024 ordered column pairs with integer numerators. For a shift changing only preparation, forgetting b reduces the score from one to zero.

For minimality, saturation and strict positivity force one character per active accessible flag by CXXXI. Even if several unobserved rows share a flag, they must be proportional because the requested shifts generate the domain. Completeness has rank 32. Sixteen reports with one symbol each can supply rank at most 16. Two suffice by the construction. This bit pays for the specified readout. The compiler’s extra bit for reversible reuse answers a different question.

### Fixed turn and independent redraw disagree

Use the four grades in the order zero, p0, p1, p0+p1. The native comparison columns with p0 and p1 give the sum actor’s comparison by XOR. The checker verifies the p0 action against every actual successor. For the alternative [U1 experiment](registry/THEOREMS.md#b57) it weights each ordered pair of grades by the product of the two initial counts.

| Experiment | Zero | p0 | p1 | p0+p1 | Denominator |
|---|---:|---:|---:|---:|---:|
| Initial | 18 | 6 | 2 | 6 | 32 |
| One native p0 turn | 18 | 6 | 6 | 2 | 32 |
| Redraw both inputs independently | 576 | 168 | 112 | 168 | 1,024 |

The fixed turn has period two. Redraw preserves zero mass 9/16, while the other three grades start with conditional masses 3/7, 1/7, 3/7. [CXXXIII](registry/THEOREMS.md#c133) gives the all-time contraction bound 13/16 and local factor 9/16 including zero actors. The initial nonzero minimum gives θ = 3/7, so the conditional bound before adding zero actors is 4/7. Substituting one law for the other would predict mixing for a permutation that just swaps two grades.
