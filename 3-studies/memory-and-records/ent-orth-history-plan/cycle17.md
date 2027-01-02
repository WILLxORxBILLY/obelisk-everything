# Cycle 17 in the whole series

[Return to reconstruction](README.md) · [Earlier proof audit](../pnp-resume-01a29159/context/README.md) · [All 24 Python source entries](evidence/scripts.tsv) · [Cycle 17 original report](../pnp-cycle17/REPORT.md)

**The strongest numerical comparison in Cycle 17 reproduced.** On the enumerated side the largest middle rank is 6. On the target side the smallest is 16. The remaining issue is whether the derivation placing a hypothetical circuit into that enumeration covers it with the required rank preserved.

## Two orthogonalities in the same investigation

For a two-dimensional binary plane W and basepoint q on which the three-indicator parity is everywhere one, shift the basepoint by u. On the four inputs w in W, record the parity of the number of zero two-bit blocks in q+u+w.

[Cycle 17](../pnp-cycle17/HC4D0Cycle17.lean#L784) proves the shifted table is all true exactly when u belongs to W. [Cycle 18](../pnp-cycle18/HC4D0Cycle18.lean#L384) characterizes constancy by symplectic orthogonality to W. These statements have different conclusions. I checked the two predicates and the distribution together over every marked plane using [an independent finite check](evidence/crosscheck.py).

| Shift | Number per marked plane | True entries | Shannon bits of the reply on a uniform input |
|---|---:|---:|---:|
| In W | 4 | 4 | 0 |
| In the symplectic perpendicular but outside W | 12 | 0 | 0 |
| Outside the symplectic perpendicular | 48 | 2 | 1 |

All 1,260 marked planes have this same distribution. The [original shift test](evidence/shifts.log) finds 15,120 outside-plane constant cases, exactly 12 per marked plane. These are all false, so they do not contradict the all-true theorem. The 1,260 count includes different marked basepoints. It is not a count of 1,260 distinct linear planes.

The [original report](../pnp-cycle17/REPORT.md#L25) already gives the 4/12 split. What becomes clear next to the fork is that entropy alone cannot distinguish those two constant cases. For a fixed shift in the perpendicular, a single actual answer distinguishes them. The number 1 for the remaining 48 is entropy of the reply under a specified sampling rule. It is not the cost of the circuit or the entropy of an unknown shift. Symplectic orthogonality here is a binary bilinear condition. Balance of a signed reply is a real inner-product condition on a different pair of objects.

## What the two last dimension-one exclusions use

**[3,1].** The [report](../pnp-cycle17/REPORT.md#L28) argues that dimension saturation leaves four unconstrained blocks and an all-active symplectic form of rank eight against a target of rank six. The [dimension lemma](../pnp-cycle17/HC4D0Cycle17.lean#L873) takes the sum bound as a hypothesis. The [all-active lemma](../pnp-cycle17/HC4D0Cycle17.lean#L929) sets all coefficients true and checks eight distinct nonzero rows. Distinct nonzero vectors alone do not certify independence. Here the actual matrix is four exchange blocks, so each row is a different unit vector, enough for rank eight. What still needs a common derivation is why the hypothetical circuit forces that matrix on that subspace. The numerical split of constant shifts does not supply this fact.

**[1,1].** [Triangularity](../pnp-cycle17/HC4D0Cycle17.lean#L958) gives the two zero outputs under the stated kernel equality. [The six-term identity](../pnp-cycle17/HC4D0Cycle17.lean#L1372) treats one wedge pair. A sum of several such terms requires a separate constraint. The [verifier](../pnp-cycle17/verify_exhaustive_100pct_all_11_orbits.py#L85) classifies six local states chosen from five types up to sorting, scans the allowed plane pairs and splits, then compares evaluated forms. The log counts configurations passing its polarization conditions. It does not count all nine-gate circuits.

I reran the two sides separately.

| Cycle 16 target rank triple | Hyperplanes |
|---|---:|
| (4,16,12) | 9 |
| (4,22,18) | 54 |
| (6,24,12) | 36 |
| (6,26,18) | 540 |
| (6,30,18) | 3,456 |

The [target source](../pnp-cycle16/build_cycle16_certificates.py#L6) generates the sign table from six directed cycles and the rank data from the 4,095 nonzero normals. I executed only lines 1–122, before trials and writes. [Output](evidence/target.log).

The [Cycle 17 run](evidence/census.log) counted 16,115,200 polarization-matched configurations across 210 sorted descriptions. It returned (4,0,6), (6,0,14) and (6,6,10). The [comparison](evidence/crosscheck.log) found no overlap. The hardcoded target set at line 269 matches the regenerated one exactly.

**The count discrepancy.** [Lines 66–74 and 266](../pnp-cycle17/verify_exhaustive_100pct_all_11_orbits.py#L66) print an obsolete 218,736. The count computed in the loop is 364,560, consistent with the report. Fix a two-plane. In the four-dimensional quotient there are 35 choices of image plane and 16 linear lifts to a complementary plane for each. Hence 651 × 35 × 16 = 364,560 ordered disjoint pairs. The stale string is not the loop bound.

**The scope of the certificate.** [The certificate builder](../pnp-cycle17/build_cycle17_certificates.py) writes a literal dictionary of results. Its hash verifies recorded bytes. The Python enumeration supplies a separate check. Its embedding into eleven coordinates truncates or pads the kernel basis according to dimension. The geometric argument must justify that this preserves the comparison for the relevant cases. I did not establish that full correspondence.

[The final theorem](../pnp-cycle17/HC4D0Cycle17.lean#L1399) removes the two names by inequality in a filter. I recompiled the source with Lean 4.36.0. Its 15 axiom reports matched the archived output byte for byte, and all three report hashes matched. [Verification](evidence/reconcile.log). No variable in this final theorem ranges over a DAG. Proving a filtered list empty and proving every circuit absent have different inputs.

## The sequence of research questions

| Work | What changed and what stayed open |
|---|---|
| [Before the numbered series](../force-complexity-01a288cc/README.md) | Force across feasible completions, recovery on record fibres, formula cost and shared-program cost were separated. I did not identify a distinct Cycle 1 report. |
| [2](../completeness-pnp-cycle2/) | Six branches include multicut reuse, SQS top-three, orbit 9222, HC₄ triangle work, quadratic reuse and a standard complexity bridge. |
| [3](../pnp-cycle3/REPORT.md) and [4](../pnp-cycle4/REPORT.md) | Query-mixing depth limits matter. One gate can participate in 922 of 924 cuts. Summing separate cuts may repeatedly charge one operation. |
| [5](../pnp-cycle5/REPORT.md) and [6](../pnp-cycle6/REPORT.md) | Shared outputs and simultaneous lifts bring joint compatibility into the cost question. The number of observations is distinct from the shared work producing them. |
| [7](../pnp-cycle7/StandaloneComplexityBridge.lean#L1255) | The conditional bridge returns to escaping pairs and persistent one-bit entropy. No witness to its general premise was produced. |
| [8](../pnp-cycle8/REPORT.md), [9](../pnp-cycle9/REPORT.md#L29), [10](../pnp-cycle10/REPORT.md) | Vector targets, execution fibres and Walsh measurements. Reported vector costs do not transfer to one verdict. A ceiling on a method does not upper-bound actual cost. |
| [11](../pnp-cycle11/REPORT.md), [12](../pnp-cycle12/REPORT.md), [13](../pnp-cycle13/REPORT.md) | Orbit 9222, 64 charts through budget 460, with rank-changing corrections still qualified. The [quadratic correction](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/CORRECTION.md) is a separate branch. |
| [14](../pnp-cycle14/REPORT.md#L10) | The [four-bit counterexample](../pnp-resume-01a29159/context/Indicator.lean) defeats the report's general integer-degree inference. The conditional Lean lemma and terminal-gate branch remain separate. |
| [15](../pnp-cycle15/REPORT.md#L29) and [16](../pnp-cycle16/REPORT.md) | Corrected odd entries and terminal-wire dimension reduction. [Independent list audit](../pnp-resume-01a29159/context/profiles.txt) finds an additional raw partition under parity and size alone. It fails the subsequent length bound. Four profiles remain before explicit exclusions. |
| [17](../pnp-cycle17/REPORT.md) | Two dimension-one profiles. Shift, rank and census results above. |
| [18](../pnp-cycle18/HC4D0Cycle18.lean#L1028) | Two dimension-zero profiles. [Handoff audit](../pnp-resume-01a29159/README.md) distinguishes the repaired file and unavailable reported verifier. The concluding filter is not circuit coverage. |

The [earlier bound audit](../pnp-resume-01a29159/context/README.md) still supports **9 ≤ J₁(HC₄) ≤ 14**. The parity of directed Hamiltonian cycles is the specified target. There is no justified upgrade to 10 from these profile counts. Even a successful exclusion of the full injective branch would leave the other kernel dimensions discussed in the [kernel split](../multi-cut-complexity/hc4-kernel-and-scaling/REPORT.md#L60). A fixed twelve-input result has no asymptotic separation consequence by itself.
