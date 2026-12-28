# Full-uniform one-turn cylinder: the previously open sharp case

**December 26, 2026 UTC. Independent constructive continuation; not archived native dialogue or new physical evidence.**

The earlier Beal continuation explicitly left the n=8 non-coset path and cylinder one-tick constructions open. This package supplies them, at the exact half-mass upper bounds, without altering the full-uniform preparation, without bundles, and with no search over arbitrary partitions.

- `PROOF.md`: general counting construction and proof of sharpness.
- `path8-GF2-6.json`: 64-state one-turn path at τ=1/4, non-coset.
- `path8-sharp-GF2-8.json`: 256-state path at the exact τ=2/7 bound, non-coset. It lies in one of the two ambient dimensions previously searched only under coset restrictions.
- `cylinder8-GF2-16.json`: complete 65,536-state site label map, two-actor law, all 112 edge budgets, one- and two-tick exact matrices.
- `verify_sharp.py`: independent exact Python construction and enumeration. It neither executes nor imports archived code.
- `verification.json` and `verification.log`: exact receipts, including allocation success for n=8,16,32,64.
- `sources/`: exact pinned archived Beal argument, coset search, and host definition, with Git SHA-1 and SHA-256 in `SOURCE-MANIFEST.json`.
- `MANIFEST.sha256`: every member except the manifest itself.

### Results
| Model | Support | Tick | Exact result |
|---|---|---|---|
| n=8 path | full GF(2)^6 | one actor, τ=1/4 | exact one tick |
| n=8 path | full GF(2)^8 | one actor drawn per tick, τ=2/7 | sharp upper bound attained |
| n=8 cylinder | full GF(2)^16 | one actor drawn per tick, τ=1/7 | sharp upper bound attained |
| n=2^k, k≥3 cylinder | full GF(2)^{2m}, sufficiently large m | one actor drawn per tick | sharp upper bound n/[8(n−1)] attained |
| n=8 cylinder | full uniform, same one-turn mixture | unreset two ticks | mismatch (provably unavoidable) |

The true host τ=1/4 still cannot be matched by a single elementary transvection in the full-uniform n=8 model. The previous selected-orbit/bundled construction reached that different tick under different assumptions. This package specifically answers the originally open *one-tick* full-uniform question; it does not undo the full-uniform temporal obstruction. See prior host-clock synthesis, SHA256 a518b40f1b818ce06b9959b5c9d30e405c676ac3c91130fe9e10f8df5de5e7df.

**Recovery status:** checked all 12 tracked repository refs, unchanged from December 25 20:00 UTC. No new native transcript bytes, 121 visual continuity boundaries and 44 historical index-only refs unchanged. Drive remains signed out; queue this verified ZIP and Markdown for the designated owner-only folder. The Mini remains untouched until Jan 3.


# Sharp one-step realization by a non-coset record

## 1. Exact source problem, not a change to the original specification

Pinned Beal [NEW-RESULTS §7g](https://github.com/WILLxORxBILLY/obelisk-everything/blob/01c9b2d8d0ff8af199b712cb1de0ddcd7f6aa8f5/beal-pickup-20261223/NEW-RESULTS.md), blob e0551a02f8449915c13840e6a0a73f92b9481335, states that n=2 and n=4 work, but n=8 was open: path blocks which are cosets of a subspace were excluded by the search in GF(2)^6 and GF(2)^8; non-coset partitions were not searched. The preserved [coset-search source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/01c9b2d8d0ff8af199b712cb1de0ddcd7f6aa8f5/beal-pickup-20261223/cylinder_f18_cosets.py) is explicit about this restriction and unrestricted actor-law LP.

The pinned [MatchedCylinder host](https://github.com/WILLxORxBILLY/obelisk-everything/blob/01c9b2d8d0ff8af199b712cb1de0ddcd7f6aa8f5/20261222-repo-obelisk-v6/engine/arena/hosts.py) has radial volume weight r_i=(2i+1)/(2n), radial face (i+1)/n, and vertical conductance r_i. The desired row-from one-step kernel Q=I+τL has rates

$$L_{(i,j),(i+1,j)}=\frac{2(i+1)}{2i+1},\quad L_{(i,j),(i-1,j)}=\frac{2i}{2i+1},\quad L_{(i,j),(i,j\pm1)}=1,$$

with valid neighbors only. Stationary mass π(i,j)=(2i+1)/n³. For n≥3 the largest valid visible tick is τ=1/4. An elementary turn moves exactly half the whole uniform space, so a compressed mixture can move at most half the mass across sites. Since the stationary expected exit rate equals 4(n−1)/n, its necessary bound is τ≤n/[8(n−1)]. At n=8 this is 1/7.

The construction below attains that bound. It uses all vectors of a binary symplectic space with uniform measure, arbitrary site partitions of correct sizes, a fixed mixture of **one** elementary turn per tick, and uniform preparation within the selected site for the one-step comparison. It does not assume the partition is strongly lumpable.

## 2. General component allocation

In V=GF(2)^{2m}, N=2^{2m}, use standard alternating pairings of consecutive coordinate bits. Let A be the transvection about bit vector 1 and B about bit vector 4. They are independent and orthogonal. A toggles bit 0 iff bit 1 is set; B toggles bit 2 iff bit 3 is set. Thus the full uniform carrier decomposes by the two activation bits:

| Activation | Number of points | Components |
|---|---:|---:|
| neither | N/4 | N/4 singletons |
| A only | N/4 | N/8 pairs |
| B only | N/4 | N/8 pairs |
| both | N/4 | N/16 squares |

We assign each active component to one undirected visible graph edge {u,v}. For an A-only or B-only pair assign its endpoints u and v. For a both-active square assign opposite corners u, remaining corners v. Every active elementary turn then crosses a legitimate visible edge, never an internal or nonneighbor edge. A square contributes two cross-pairs for each actor and two points per endpoint.

For edge e denote:
- h_e an even nonnegative integer, twice the number of squares assigned to e;
- a_e,b_e nonnegative counts of A-only and B-only pairs.

Require Σh=Σa=Σb=N/8. At each visible site v with prescribed block size s_v, active components consume

$$\sum_{e\ni v}(h_e+a_e+b_e)$$

points. If that is at most s_v, fill the residual with inactive singletons. Summed residual is N/4, exactly the singleton supply. This is an explicit partition of the *whole* vector space, not selected support.

Choose the fixed actor law A with probability 1/(n−1), B with probability (n−2)/(n−1). The weighted transition count from u to v along e is

$$(n-1)h_e+a_e+(n-2)b_e,$$

with common denominator n−1. Divide by s_u to get the uniform-within-site one-tick probability. All nonedge counts vanish, and diagonal probabilities follow from row sums.

## 3. Sharp n=8 path, including original GF(2)^8 dimension

The uniform path with unit rates has expected exit 2(n−1)/n. Its one-turn bound is τ≤n/[4(n−1)], or 2/7 for n=8. On all 256 points of GF(2)^8 use equal site sizes 32 and the actor mixture above. Each path edge requires weighted count 64 since (64)/(7·32)=2/7. In order along the seven edges choose:

| Counts | Values |
|---|---|
| h (shared) | 6,6,4,4,4,4,4 |
| a (A only) | 4,4,6,6,6,6,0 |
| b (B only) | 3,3,5,5,5,5,6 |

Each sums to 32=N/8. Every edge satisfies 7h+a+6b=64. Site singleton residuals are 19,6,4,2,2,2,7,22, sum 64=N/4. Hence the target Q is exact. All 512 actual actor transitions were independently enumerated; both actors move and cross exactly half of the points. The site partition is not the cosets of any common subspace, checked by translating each block to contain zero and comparing.

A smaller independent solution exists in GF(2)^6 (64 points) at τ=1/4: one deterministic transvection about actor 1, allocate two moving pairs per path edge, assign remaining two pairs internally, fill the eight equal blocks with fixed states. All 64 transitions were checked; the partition is non-coset.

So the original eight-step path is resolved inside both previously considered ambient dimensions, and at the exact upper bound in dimension eight.

## 4. Sharp n=8 cylinder and general power-of-two result

Let n≥8 be a power of two. The cylinder's prescribed block size at site (i,j) is

$$s_{i,j}=N(2i+1)/n^3.$$

Write c_e=2(i+1) for an edge between radial shells i,i+1 and c_e=2i+1 for a vertical edge in shell i. The stationary one-way cross-site flow at the desired τ*=n/[8(n−1)] is τ*c_e/n³. Thus choose the integer budget

$$K_e=\frac{Nc_e}{8n^2}.$$

Choose 2m sufficiently large so N makes all s and K integers; n being a power of two guarantees this. Then ΣK=(n−1)N/4. Set ideal

$$z_e=K_e/[2(n-1)],\quad \sum_ez_e=N/8.$$

Choose h_e as a rounding of z_e to even integers, preserving sum N/8: floor all z_e to an even integer, then add 2 to enough largest fractional remainders. Likewise choose b_e by integer floor-and-largest-remainder rounding preserving sum N/8. Then

$$|h_e-z_e|<2,\quad |b_e-z_e|<1.$$

Define the remaining counts by

$$a_e=K_e-(n-1)h_e-(n-2)b_e.$$

Summing gives Σa=N/8 exactly. Its deviation from z_e is bounded by 2(n−1)+(n−2), independently of N. Since each c_e>0 and z_e grows linearly in N, all a_e≥0 for sufficiently large N.

At each site the active demand per incident edge is

$$h_e+a_e+b_e=3z_e-(n-2)(h_e-z_e)-(n-3)(b_e-z_e).$$

Deviation from 3z_e is bounded by 2(n−2)+(n−3). The ideal demand summed over edges incident to (i,j), divided by s_{i,j}, equals

$$\frac{3n}{16(n-1)}\,\text{exit-rate}_{i,j}
\le\frac{3n}{4(n-1)}<1\qquad(n\ge8).$$

The strict slack scales linearly with N; there are at most four incident edges, and total rounding error is bounded independent of N. Thus for sufficiently large N all active demands fit. The residual singletons fill exactly. The resulting one-tick probabilities are

$$\frac{K_e}{(n-1)s_{i,j}}
=\frac{n}{8(n-1)}\frac{c_e}{2i+1},$$

exactly Q at τ*. This proves sharp attainment for every power-of-two n≥8 in a sufficiently large finite ambient space. Together with the pinned n=2,4 results it covers every nontrivial power of two (the earlier two cases were not replayed here). The power-of-two condition is necessary: if the compressed connected target is matched with uniform microstates, its stationary masses must have denominator dividing N=4^m. The site (0,0) has mass 1/n³, impossible if n has an odd prime factor.

For smaller τ mix the same law with identity in ratio τ/τ*. Thus all positive subcritical ticks and the sharp endpoint are attainable for the permitted n.

### Explicit n=8 receipt

Ambient space GF(2)^16, N=65,536. Use actors 1,4 with probabilities 1/7,6/7. The deterministic largest-remainder plan in `verify_sharp.py` has minimum A-only edge count 4 and minimum fixed residual 24. Exactly:
- 4,096 shared squares,
- 8,192 A-only pairs,
- 8,192 B-only pairs,
- 16,384 fixed singletons.

All 65,536 microstates are assigned. Each actor moves 32,768 states, all of those transitions cross site boundaries. Directly enumerated 131,072 actor transitions and checked every one of the 4,096 visible matrix entries against exact host fractions at τ=1/7. The full assignment, edge counts and matrix are in `cylinder8-GF2-16.json`. No optimization solver or statistical tolerance used.

Allocation checks at n=16,32,64 also succeed in dimensions 20,24,28 respectively (1,048,576; 16,777,216; 268,435,456 points); these are exact integer allocation checks, not full point-level enumerations. The all-n result follows from the general rounding proof, not inductive extrapolation from those instances.

## 5. What this closes, and what remains impossible

The exact sharp full-uniform n=8 one-tick question, as formulated with arbitrary record partitions and free actor law, is closed constructively. The formerly open non-coset path is also solved at the sharp tick. This does not imply the record is natural or parsimonious. The partition is constructed to match desired transition counts; its complete map is explicit, not derived from an intrinsic geometry or endogenous actor selection. There is no claim of minimal required microscopic dimension.

The earlier no-reset obstruction still holds. The two actors commute and individually are involutions, so their fixed mixture is symmetric and fixes zero. If the visible target has positive exit in every site, the exact two-tick defect has a positive diagonal in the block containing zero. For this explicit cylinder partition the independently enumerated 262,144 ordered two-actor words give:

- zero site (0,0), visible Q² return 55/147;
- actual unreset two-tick return 1409/1568;
- excess 2467/4704; its own-block stay variance alone is 87/448.

This is consistent with the earlier projection-defect formula: the entire diagonal contains a weighted sum of variances over all blocks, not just the return-block variance. Even at the one-tick half-mass optimum, exact recurrence is not automatic. If a fresh uniform block reset is permitted, iterating the compressed kernel is exact by construction, but that is a different microscopic experiment.

At n=8 the actual host τ=1/4 exceeds the original elementary-turn half-mass bound 1/7. The previous selected-orbit and bundled-turn model reaches 1/4 with no reset, but changes both preparation support and the allowed operation per tick; it is not a counterexample to the bound or the temporal obstruction. This package preserves the distinctions.

## 6. Reproduce

```sh
python3 verify_sharp.py
```

All arithmetic is exact integer/Fraction; the code explicitly applies binary transvections, creates every label for the n=8 path and cylinder, checks all one-tick entries, and enumerates the two-tick counterexample. All archived files are retained only as source evidence, not executed. Independent proof, not Lean kernel replay, historical reconstruction, hardware result, or claim of novelty relative to literature.
