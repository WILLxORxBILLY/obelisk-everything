# The common three-product record — 2026-12-31, 21:44 UTC

## One object, three independently obtained characterizations

On the actual six-bit tap vector $x=(x_0,\ldots,x_5)$ (binary), define
$
Q(x)=51\cdot x+x_0x_4+x_1x_5+x_2x_3.
$
Here the mask 51 denotes $x_0+x_1+x_4+x_5$. All additions are XOR.

* [Review Symmetry and Entropy Papers, Checkpoint 12](https://github.com/WILLxORxBILLY/obelisk-everything/blob/087f97e09f5e6d818fccd2baf853c656a5950077/new/paper-frontier/12/Roles.md): among the 17 nonconstant balanced descending records, this is the **unique** surviving base-only record (up to renaming) for all words of tight quotient lifts with at least one directed unit demand, exogenous controls, and the stated shared auxiliary completion model. Three-call cutoff sharp; two types, six auxiliary dimensions before marks. Unit-feasibility within this record contract becomes bipartiteness; no claim for arbitrary wider lifts or all-right operand edges.
* [obl research's paid-products table](https://github.com/WILLxORxBILLY/obelisk-everything/blob/codex/fork-beal-saturation-24d3d68/new/fork-beal/after/joint/paid/README.md) (observed blob `5f944f073252a461f1249377cfa7811ffdf27879`): row 17 is the same polynomial and the least possible number of paid products for *any* nonconstant fair descending record is three. The static compilation tariff supplies all six ingress bits and ordinary XOR, constant and fanout. No free acquisition, turn, permission, or nonlinear scratch.
* [Entropy 36 source packet](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b2d9ef66a8a87ebc51878d7e3932691e4f7b202/new/entropy-geometric-frontier-20261228/marked/packet.csv) (blob `b49b114424259e3ef528681486c022f78d1dc294`): independent direct replay of all 64 inputs under D and all 4,096 active phase rows confirms the same balanced cells at each of the eight addresses: Q=0 has (138+,138−), Q=1 has (118+,118−); Q(Dx)=Q(x) for all 64 x, with 36 and 28 inputs in the two fibres. The Walsh coefficients on the *uniform input cube* are +8 at 36 masks and −8 at 28 masks (not the weighted phase law).

## Independent elementary gate lower bound

For a circuit over F2 with XOR, constants and k binary products, an affine restriction of codimension at most k makes the output affine: in dependency order, having made all prior gates affine, restrict one input of each next product to a constant on the current nonempty affine subspace (if it is already constant no new condition is needed). Every gate then becomes affine. The polar form of Q is the nondegenerate alternating form with pairs (0,4), (1,5), (2,3); on an affine flat on which Q is affine, its direction must be isotropic. A six-dimensional nondegenerate alternating space has isotropic dimension at most three. Therefore 6−k≤3, so k≥3. The displayed expression attains three. This proof is a different elementary certificate for this particular record; the full census and universal minimum across records come from the OBL branch. It adds no claim of global optimality outside its specified circuit access.

## It does not make the chronology or the bill public for free

Direct recomputation from the same captured packet (address 286; all eight active addresses have identical counts):

| Joint disclosure | 00 | 01 | 10 | 11 | Active defect loss |
|---|---:|---:|---:|---:|---:|
| Q(x_i), Q(x_{i+1}) (actual phase advance) | 78:68 | 60:70 | 60:70 | 58:48 | 9955/1609504 |
| Q(x_i), parity(x_i) (shortest initialized graph moved-count parity) | 55:65 | 83:73 | 65:55 | 53:63 | 1195/193024 |

Entries are positive:negative for the four-slide sign. Loss is $\sum_c(n_{c,+}-n_{c,-})^2/(512(n_{c,+}+n_{c,-}))$. Both are strictly positive. With the original flat bank unchanged, multiply each active loss by 4/147. A label that is preserved by fresh projected D and by the certified tight-lift service is not a label that preserves that same entropy upon disclosure of real chronological succession or actual cost. These are separate observation cuts, no physical authentication or enactment authority follows.

## Minimal replay

Read the pinned CSV as rows, zero-index the bits of X6, skip names below 286. Apply Q, compute the signed counts by name, and for each row join the next phase in its own name (cyclic modulo 512) or parity(X6); use integer sums and rational loss as in the table. The D columns in little-endian notation are (32,16,8,52,10,9). Evaluate Q(Dx) on x=0..63. All checks above were independently performed against the pinned packet without using precomputed partition labels. No local Lean compile or physical experiment is claimed.

## Coordinated implications

This is a common target for the language, geometry and implementation lanes. It complements, not supersedes:
* [hidden return Report 19](https://github.com/WILLxORxBILLY/obelisk-everything/blob/research/hidden-return-d92abba-7c41/new/hidden-return/19/REPORT-19.md): all 17 admit protected full-signal reversible lifts; only one is retained under the narrower base-only tight-quotient cut above. These claims are consistent.
* [Blueprint 20](https://github.com/WILLxORxBILLY/obelisk-everything/blob/research/obelisk-shared-boundary-5d1b7f0-7e7d98cd/new/blueprint-lease/REPORT-20.md): dual operands on authenticated sealed bank cut 146,387 to 2,208 turns for matched numerical workload; no free proof of renewed physical encounter.
* [Observer 42](https://github.com/WILLxORxBILLY/obelisk-everything/blob/research/observer-composition-d92abba-86cfa9/new/observer-composition/REPORT-42.md): same observed numerical results can hide changes to actual bank; declared anchored aperture and same-epoch coupling are necessary.
* [Integration 20](https://github.com/WILLxORxBILLY/obelisk-everything/blob/research/integrative-20261229-d92abba/new/integration/report-20/README.md): exact reversible monitored cost b[N+(M−1)d] depends on the actual chosen cut and paid side information.
* [Papers 08](https://github.com/WILLxORxBILLY/obelisk-everything/tree/977036eaad551b1e066db17b3b3c0fa0f81f4b78/new/correspondences/08): quadratic acquisition under common-rank authentic mutual comparisons and complete capture for fixed surplus.

Next test: implement exactly this record (not a fresh surrogate) in the common monitored service with a declared privacy boundary for chronological events and actual costs. Compare the autonomous base-only version and protected full-signal version at identical source and operand assumptions. Do not assert that even a perfectly lawful abstract circuit selects or issues its next act, or that the finite comparison chart itself is forced by bare primitives.
