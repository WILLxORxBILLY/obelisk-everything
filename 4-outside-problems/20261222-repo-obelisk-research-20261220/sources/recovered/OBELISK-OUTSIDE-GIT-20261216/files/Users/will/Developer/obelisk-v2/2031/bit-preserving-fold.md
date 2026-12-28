# A bit-preserving interval fold for Obelisk

Status: candidate construction above canon, developed 2026-11-16. The proofs
below concern a specified finite binary model. They do not identify the earlier
sphere fold, derive a physical field law, or establish a new cryptographic
hardness assumption. No claim of literature novelty is made.

The operational result is an exact, one-bit family of joint field configurations
on Obelisk's two-setpoint intervals. Adjacent intervals compose by XOR. Arbitrary
finite subdivision and subsequent contiguous coarsening preserve the bit;
reflection preserves the candidate field values. A second, explicitly more
expensive model conceals the bit in relationships using random internal masks.

Implementation: [interval.py](../math/py/obelisk_fold/interval.py).
Verification: [check_bit_fold.py](check_bit_fold.py).

Follow-up on 2026-11-17: the [three-source literature pass](bit-fold-literature-2026-11-17/REPORT.md)
identifies the established cut-code and secret-sharing lineage and derives an
explicit access-graph criterion for the masked model: endpoint connectivity
determines recovery, and endpoint minimum cut determines logical error distance.
This supersedes the earlier narrow search status in section 9, not its proofs.

## 1. What comes from canon, and what is added

From [fields 3.1–3.2](../canon/fields.md), a cell
`P=(r,theta,h)` corresponds bijectively to a same-angle boundary interval

```
b = 1-r,  a = h,  0 <= b <= a < 1,
P_[b,a] = (1-b, theta, a),  d = a-b.
```

Choose a fixed angle and finite ordered boundary vertices
`0 <= t_0 < ... < t_n < 1`. An interval between any two vertices indexes a
canonical cell. These are mathematical indices for expression, not containers
of bits or moving cells.

**Added assumptions:** expressions in this candidate are binary; the public
geometry and encoding template are fixed independently of the encoded bit;
adjacent interval expressions obey the composition rule specified below. Reading
or applying that rule is a declared operation, not an observation capability
implied by equal projection arms. The bit is distinct from the fixed axiom A.

For `b <= c <= a`, the candidate fold is

```
(P_[b,c], x), (P_[c,a], y)  ->  (P_[b,a], x XOR y).       (1)
```

The child cells have coordinates `(1-b,theta,c)` and `(1-c,theta,a)`;
the parent is `(1-b,theta,a)`. Departures add: `(c-b)+(a-c)=a-b`.
On unrestricted binary inputs, (1) is many-to-one: `00` and `11` both fold to 0.
It is an algebraic fold of expressions. The canonical geometric reflection is
a separate, invertible map.

## 2. Exact one-bit construction

Fix a public threshold `tau` with `t_0 < tau <= t_n`, and let
`B ~ Bernoulli(1/2)`. Define a deterministic boundary pattern and interval field:

```
g(t) = 1{t >= tau},
c(a,b) = g(a) XOR g(b) = 1{b < tau <= a},
U_B(a,b) = B c(a,b).                                    (2)
```

Products here are binary scalar multiplication. The full joint state is the
field configuration `U_B`, not a collection of independent cell samples. The
ensemble is `mu = (delta_U0 + delta_U1)/2`. This is an atomic probability law;
no differentiable density or classical density gradient is assumed.

**Theorem 1 (exact bit, mass, and fold invariance).** On any finite collection
containing the root interval `[t_0,t_n]`:

1. The two configurations are distinct and equally probable. The full state has
   Shannon entropy exactly 1 bit, and its root expression recovers B exactly.
2. For all `b <= c <= a`,
   `U_B(a,b) = U_B(a,c) XOR U_B(c,b)`.
3. Every contiguous coarsening of a partition of the root preserves B, has
   exactly one bit of joint output entropy, and keeps the two logical masses
   equal to 1/2.
4. Every finite refinement is reconstructible from the parent expression and
   the public threshold, without new randomness or access to a hidden original B.

**Proof.** The root coefficient is 1, so its value is B. Every field coordinate
is a deterministic function of B, while B is a deterministic function of the
root coordinate. Consequently `H(U_B)=H(B)=1` and `H(B|U_B)=0`. In (2), the
two occurrences of `g(c)` cancel under XOR, proving composition. Iterating this
identity telescopes across any partition, independently of merge order. Exactly
one elementary interval crosses the fixed threshold, including when the
threshold is itself a partition vertex, under the half-open convention `(b,a]`.
Its value is B and all other elementary values are zero. Coarsening still has
exactly one crossing block. Refinement routes a crossing parent's value to its
unique crossing child and writes zero on the other child; a noncrossing parent
and both its children carry zero. The two point masses remain distinct and
retain their weights under these deterministic maps. QED.

The construction preserves the input/output coupling, not just fair output
marginals: `I(B;output)=1`. Replacing B with an independent fair coin also gives
one bit of output entropy, but gives `I(B;output)=0` and fails this theorem.

The unrestricted XOR map is non-invertible, but its restriction to this fixed
two-state code is invertible. This is essential. A map genuinely merging the
two allowed codewords cannot simultaneously preserve their 1:1 bit mapping.

## 3. Reflection and scale compatibility

For a point in the canonical swap domains, write `a=h`, `b=1-r`, without
requiring `a >= b` for this symmetric extension. Define the candidate expression

```
U_B(P) = B [g(h) XOR g(1-r)].                            (3)
```

The [canonical reflection](../canon/geometry.md) is
`Phi(r,theta,h)=(1-h,theta,1-r)`. It swaps a and b. Therefore

```
U_B(Phi(P)) = U_B(P).                                   (4)
```

Equation (4) supplies a reflection-symmetric candidate expression on the
exterior and off-axis interior domains. It is an added coupling choice for
these two fields, not a consequence that canon imposes on them. On the shared
boundary `a=b`, this candidate interval expression is zero. The boundary
pattern g is an auxiliary mathematical assignment; it is not being identified
with a nonzero boundary trace of U.

Under canonical contraction `T_lambda`, both endpoints transform as
`t' = 1-lambda(1-t)`. Transform `tau` by the same formula. The inequalities
`b < tau <= a` are unchanged, so reindexing the pattern commutes with contraction
and with interval merging. This is covariance of the declared model; contraction
with an untransformed threshold need not preserve the field.

Refinement can take place entirely inside `[0,3/4]`, or any fixed root below 1.
No operation needs the apex or an infinite scale coordinate. The theorem covers
every finite refinement; it does not posit an infinitely resolved physical device.

## 4. Classification: what all strict one-bit flat fields look like

Call a binary interval configuration *flat* when
`U(a,b)=U(a,c) XOR U(c,b)` and `U(a,a)=0`. On ordered vertices, every flat
configuration has a boundary potential: choose `v(t_0)=0` and
`v(t_i)=U(t_i,t_0)`. Then

```
U(t_j,t_i) = v(t_j) XOR v(t_i).                          (5)
```

This follows by applying composition to `[t_0,t_j]` split at `t_i`.

**Theorem 2 (classification).** Suppose a finite flat field F recovers a fair
bit B exactly and `H(F)=1`. Then, up to probability-zero states, there are fixed
binary vertex patterns `v_0` and g such that

```
U_B(a,b) = v_0(a) XOR v_0(b)
           XOR B [g(a) XOR g(b)].                       (6)
```

**Proof.** Since B is recoverable, the chain rule gives
`H(F)=H(B)+H(F|B)`. Hence `H(F|B)=0`: exactly one field configuration occurs
for each value of B. Apply (5) to those two configurations, obtaining potentials
`v_0,v_1`, and set `g=v_0 XOR v_1`. Substitution yields (6). QED.

Thus the strict one-bit construction is not limited to the threshold example.
The informative cells are exactly the intervals whose endpoints lie on opposite
sides of a fixed binary partition g of boundary vertices. Thresholds choose a
particularly simple partition with one crossing elementary interval.

**Obstruction.** Three intervals `[b,c]`, `[c,a]`, `[b,a]` cannot all be fair
under a flat, exactly-one-total-bit model. Every fair deterministic binary
function of B is either B or `B XOR 1`; XOR of two such functions is constant.
Equivalently, a three-vertex graph cannot have all three edges crossing a
two-part partition. This identifies precisely where "every polarity remains
at p=1/2" becomes incompatible with composition and the total-entropy budget.

## 5. Granularity gives redundancy, with an explicit distance

Suppose there are `n+1` boundary vertices and the threshold separates k lower
vertices from `n+1-k` upper vertices. Express the field on all `n(n+1)/2`
nondegenerate interval cells. Exactly

```
M = k(n+1-k)                                            (7)
```

cells cross the threshold. They all express B. Every other cell expresses 0.
The two complete codewords differ in exactly M coordinates, while their joint
Shannon entropy remains exactly 1 bit.

Consequently, nearest-codeword decoding corrects any `floor((M-1)/2)` arbitrary
binary coordinate errors. Equivalently, majority over the M known crossing
cells recovers B whenever fewer than half of those readings are wrong. This
is ordinary repetition-code protection organized by the interval geometry.
It consumes M readings or corresponding storage/measurement resources and
does not establish a cone-specific efficiency advantage. Correlated failures
can defeat it. A bare chain of elementary intervals has only one active share
in the threshold construction and supplies no such repetition protection.

Example: vertices `(0,1/4,1/2,3/4)` and `tau=3/8` yield elementary expressions
`(0,B,0)`. The four crossing cells correspond to
`[0,1/2]`, `[0,3/4]`, `[1/4,1/2]`, `[1/4,3/4]` and have canonical coordinates
`(1,theta,1/2)`, `(1,theta,3/4)`, `(3/4,theta,1/2)`, `(3/4,theta,3/4)`.
The full six-cell word has distance four and can correct one arbitrary
coordinate error. Its two possible configurations still carry just one bit.

The threshold, vertex positions, angle, and observation schedule are fixed
public protocol data in these entropy statements. Encoding additional random
information into their choice requires accounting for that information too.

## 6. A separate masked model: one logical bit, more total entropy

If every elementary share should remain unresolved even after B is specified,
use independent fair internal vertex masks `R_1,...,R_(n-1)`:

```
V_0=0,  V_n=B,  V_i=R_i for 0<i<n,
X_i = V_(i-1) XOR V_i,
B = X_1 XOR ... XOR X_n.                                (8)
```

For fixed B the map from masks to shares is a bijection onto the parity fiber
`C_B={x : XOR_i x_i=B}`, of size `2^(n-1)`. Indeed the inverse is
`V_i=X_1 XOR ... XOR X_i`. With B fair:

```
H(B)=1,  H(X|B)=n-1,  H(X)=n,  I(B;X)=1.                (9)
```

For any proper subset S of elementary shares and n>=2,
`P(X_S=x_S|B=b)=2^(-|S|)` for both b. Count completions: at least one omitted
share can always satisfy the remaining parity constraint, leaving
`2^(n-|S|-1)` possibilities. Thus `I(B;X_S)=0`. This is an exact passive
secret-sharing property for the specified observation class. It does not cover
access to the root aggregate, which immediately reveals B, or uncounted
cross-interval readings that together reconstruct that aggregate.

An internal potential flip toggles the two adjacent shares. Such flips preserve
parity and act transitively on each C_B. Averaging any distribution over all
`2^(n-1)` internal flips gives an idempotent, non-invertible operator E:

```
E^2=E,   E delta_x = uniform(C_XOR(x)),
XOR_* E mu = XOR_* mu.                                  (10)
```

This is a precisely defined non-invertible averaging operation compatible with
the internal flip symmetry and preserving the logical bit distribution. It
does not assert a topological non-invertible defect in quantum field theory.
It increases entropy when applied to a deterministic representative of a fiber;
it does not satisfy the strict one-total-bit requirement of sections 2–5.

**Exact closure under coarsening.** Merge n elementary shares into k nonempty
contiguous blocks by XOR. Every coarse vector of parity B has exactly `2^(n-k)`
fine preimages in C_B, so uniform(C_B) pushes to uniform on the k-share parity
fiber. Normalization and the weight of each logical class are preserved,
while `n-k` bits of internal-mask entropy are discarded. These block maps compose
associatively and commute with gauge averaging at their respective resolutions.

Refine a share x using a fresh fair mask R:
`x -> (R, R XOR x)`. Merging recovers x exactly. Given x, this refinement adds
one bit of entropy. Repeated independent refinement yields the same conditional
fiber law as (8). It never creates a free independent degree of freedom.

## 7. Iterative binding and the exact limitation

For a fixed public sequence of input bits `u_t`, define

```
B_(t+1) = B_t XOR u_t,
U_(t+1)(a,b) = U_t(a,b) XOR u_t c(a,b).                  (11)
```

Both updates preserve the strict code and its uniform law when B_0 is fair.
The statement also holds conditional on an input sequence independent of B_0.
Each update is a permutation of the two codewords and commutes with folding.
An input selected from knowledge of B_t need not preserve fairness; choosing
`u_t=B_t` resets the state to zero.

Equation (11) retains `B_0 XOR XOR_t u_t`, not the complete input history.
Here "binding" means an explicitly declared state update. It is not a
cryptographic commitment's binding property: an adversary can change a valid
codeword into the other valid codeword, or flip an odd number of masked shares,
and thereby change the logical bit. Authentication would require additional
structure and an adversary/access model.

Independent share errors `E_i ~ Bernoulli(p_i)` give decoded error probability

```
p_error = (1 - product_i(1-2p_i))/2.                     (12)
```

Proof: `(-1)^(XOR_i E_i)=product_i(-1)^E_i`; independence factors its
expectation into `product_i(1-2p_i)`. The output can remain perfectly fair while
its correlation with the original bit degrades. More XOR shares alone do not
provide error correction; the repeated crossing-cell readout of section 5 is
a distinct resource.

## 8. Executable use and verification

From the repository root:

```sh
python3 -B 2031/check_bit_fold.py
```

The reusable package is under `math/py`; make that directory available on
`PYTHONPATH` for standalone use. A complete strict-code example is:

```python
from fractions import Fraction as F
from obelisk_fold import BoundaryInterval, encode_cut, coarse_grain, refine_cut

vertices = (F(0), F(1,4), F(1,2), F(3,4))
tau = F(3,8)
shares = encode_cut(1, vertices, tau)       # (0, 1, 0)
assert coarse_grain(shares, (1, 2)) == (0, 1)
assert coarse_grain(shares, (3,)) == (1,)
root = BoundaryInterval(vertices[0], vertices[-1])
children = refine_cut(root, 1, F(1,2), tau)
assert tuple(value for _, value in children) == (1, 0)
```

The checks enumerate all contiguous block partitions through eight elementary
intervals for the strict construction; masked-law closure through seven;
all proper-subset observations through six shares; exact symmetry orbits,
normalization, refinement, reflection against canonical code, contraction,
entropy costs, invalid inputs, counterexamples, and the noise formula. All
probability arithmetic is rational; logarithmic entropy checks use floats.
These finite checks supplement the general proofs above, not replace them.

Validation on 2026-11-16: all 16 new checks passed, as did the documented
executable example and a focused stdlib-import audit of the new files.
`python3 -B check.py --no-lean` passed the Python stage (177 canon tests,
79 research tests, 18 run tests, and 10 research-lane scripts), link checks,
source hashes, and run-record checks. Its import stage failed on the pre-existing
`matplotlib` import in `2031/plot_interval_acquisition.py`; that unrelated file
was not changed. Lean was explicitly skipped; the new theorems have written
proofs and finite checks, not Lean formalizations.

## 9. Provenance and remaining question

The geometry and reflection come from canon. XOR, repetition codes, binary
potential differences, and parity secret sharing are established mathematics;
the construction here is their explicit organization on Obelisk's paired
boundary heights. Shannon's [1948 paper](https://web.mit.edu/6.976/www/handout/shannon.pdf)
supplies the entropy convention and chain-rule accounting used here. Existing
local [information-map work](information-map-transforms.md) already treats
parity and loss under reductions. This note adds a specified interval operation,
the strict one-bit flat-field classification, geometry compatibility, and a
reusable executable model to this repository; it makes no priority claim.

A narrow literature-discovery attempt retrieved arXiv abstracts, including
parity-based quantum secret sharing, but did not establish a novelty survey or
supply a theorem used above. Semantic Scholar returned HTTP 429. An Emergent
Mind query was blocked by automatic approval review because the project-specific
query could expose research content to a third party; it was not sent.

The next substantive issue is the observation interface: which crossing cells
or shares can an observer jointly acquire, at what cost, with which correlated
errors, and which operations preserve the declared interval law? The algebra
now states exactly what such a realization would have to implement.
