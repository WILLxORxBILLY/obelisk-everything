# The Nineteen-Row Finite Gap Theorem

The shared-pair assumption is removed. The new search starts with ordinary real reflections on four coordinates, uses binary rows of varying sizes, and checks all possible central exchange forms by elimination. The global minimum is **unresolved**. These are upper bounds, with exact dimension and row-deletion results for each instance.

| Instance | Variables | Rows | Unrestricted | Pauli and central |
|---|---:|---:|---:|---:|
| [Finite gap](finite.lcs) | 27 | 19 | 4 | 8 |
| [Mixed bases](hybrid.lcs) | 24 | 18 | 4 | No finite solution |

Each line gives one-based variables, then the bit of the scalar sign. Row indices start at zero. Every row requires mutual commutation. There is no injectivity, Gram or state assumption. Repeated matrices and identity variables are allowed. In the finite example the smallest operator dimension and the smallest central dimension are both attained. In the second example the convention for an empty feasible set is infinity.

With the [earlier small-circuit exclusions](../BOUNDS.md), the independent global intervals for a finite gap are $10\le V_{\min}\le27$ and $7\le E_{\min}\le19$. If the restricted minimum may be infinite, the upper endpoints are 24 and 18. Minimizing the coordinates independently need not give a common optimizer. The small-circuit proof is a written argument with a finite enumeration. No global enumeration is claimed.

## The Mixed Basis Obstruction Theorem

The underlying geometry is established prior art. Waegell and Aravind describe the six original bases and 18 complementary mixed bases of the Peres rays in [Parity proofs of the Kochen-Specker theorem based on the 24 rays of Peres](https://arxiv.org/pdf/1103.6058#page=2). The dimension and exchange tests here are explicit computations on the binary incidence systems. No priority claim is made.

[Rotate the rays in four dimensions](rays.html). [verify.py](verify.py) constructs the six simultaneous eigenbases of the rows and columns of

    XI   IX   XX
    IZ   ZI   ZZ
    XZ   ZX   YY

where a pair of letters denotes a tensor product. In a basis take the first two signs as free and the third determined by the product, negative only for the last column. For each common square entry, join the two rays with one sign from its row basis to the two rays with the opposite sign from its column basis, in both orientations. Assign each ray the reflection $I-2P$ for its rank-one projector. Each mixed basis has four mutually orthogonal rays, giving product $-I$. [tables.json](tables.json) stores **twice** the real matrices so the check is integral. [verify.txt](verify.txt) records their involutions and products. The 4,096 selection check is a separate combinatorial diagnostic, insufficient on its own to exclude arbitrary Pauli assignments.

The [exchange certificate](hybrid-system.json) has a binary contradiction. [audit.txt](audit.txt) lists the 24 zero-based constraint indices whose XOR gives $0=1$. Every single mixed-row omission admits a two-qubit Pauli assignment, including the other six pure bases. There are exactly 24 commuting tetrads among the fixed 24 reflections and no commuting five-subset. Distinct commuting rank-one reflections correspond to orthogonal rays. A nonempty proper subset of a basis has nonscalar product. Thus all possible nontrivial rows on these fixed reflections are covered. Every subset missing a mixed tetrad has a four-dimensional Pauli witness. Including all mixed tetrads rules out central solutions altogether. This proves the 18-row minimum and the necessity of all 24 rays **within this fixed set of reflections**.

## The finite modification

Start with the 18 mixed rows. Replace IDs 1 and 2 in row zero by 25 and 26. Append ID 27 to rows 2–5 and 8–11. Add the even triple (1,25,27). These are the only changes. In dimension four copy reflections 1 and 2 to 25 and 26 and set 27 to identity. The [finite construction](finite.py) also gives a three-qubit assignment. It uses an additional anticommuting pair to change the exchange of a translated variable with the conflicting basis. All products and co-row conditions are checked directly in [finite.txt](finite.txt) and [finite.json](finite.json).

Pauli entries throughout are pairs $(p,m)$ for $i^pX^aZ^b$, with successive low-to-high bits of $m$ interleaving the X and Z flags. An extra translation triple for label 26 was tested and removed. It is absent from the final system. [decode.py](decode.py) constructs a Pauli witness in dimension at most four for each deletion. [deletions.json](deletions.json) contains the tables in row order. [decode.txt](decode.txt) records the checks. Removing row 1 alone admits a scalar assignment. Every other single deletion has minimum four in both models. All proper row subsets therefore lose the gap. Indeed if any such subset has unrestricted dimension below four it has a classical solution, as shown below.

## The exchange calculation

Consider an arbitrary central solution on one nonzero irreducible block. Its multiplicative commutators are scalars, necessarily signs by involutivity. The exchange bits are bilinear on products modulo phases. Each row forces its incidence vector to vanish in this quotient. Compute the free binary label space by quotienting the original variables by the incidence rows over the binary field. Denote each variable's image by $v_i$. Further identifications are permitted. Pull the alternating form back to this free space. Degeneracy is allowed.

[signs.py](signs.py) imposes two kinds of necessary linear equations on the upper triangular entries of this form.

1. For every pair within a row, the exchange of its labels is zero.
2. For every binary incidence dependency, concatenate its rows in increasing order. Sort by variable ID and cancel equal letters. Count the exchange bit for each inverted pair. Their sum must equal the XOR of the row signs. The algorithm tracks precisely the letters with odd multiplicity above the arriving letter.

Each constraint is a packed integer with its right side in the low bit. The remaining bits are coefficients indexed by lexicographic label-coordinate pairs. An XOR of constraint words equal to 1 rules out any central block. For the finite case, [signs.txt](signs.txt) records 55 independent constraints on 66 bits for a 12-dimensional free label space. The 2,048 compatible forms have the following ranks.

| Rank | Count |
|---:|---:|
| 6 | 80 |
| 8 | 880 |
| 10 | 1,088 |

Prior to each table, a line tagged finite or hybrid identifies the intact system. The deletion lines marked large skip full enumeration of free signs above the cutoff. Actual assignments for **every** deletion are verified separately. No cutoff applies to either intact system.

For a form of rank $2r$, choose $r$ symplectic pairs, realizing each as a product of generators, rephased to a reflection. One member per pair commutes with the other chosen members. The partners flip their respective eigenvalues independently, producing $2^r$ distinct joint eigenspaces. Thus rank at least six forces dimension at least eight on every block. The explicit Pauli assignment attains that bound. A scalar solution would give the zero form. Odd-dimensional solutions would yield a scalar solution by taking determinants. In dimension two each nonscalar reflection has two eigenlines, and commuting nonscalar reflections have the same pair. Choose one line per such pair and read eigenvalues, assigning scalar reflections directly. Every row is satisfied classically. Consequently the four-dimensional witnesses for both intact systems are minimal.

## Verification boundary

[slices.py](slices.py) independently evaluates 2,048 sign assignments in parallel using packed bit columns. [slices.txt](slices.txt) specifies eleven principal six-minors whose Pfaffians cover all assignments. Each set bit in a Pfaffian certifies a nonsingular six-minor over the binary field. [audit.py](audit.py) checks the label quotient dimensions, independence count, free-bit enumeration, contradiction, mixed-basis classification and receipts.

[Probe.lean](Probe.lean) checks the finite Pauli witness, all 37 deletion assignments, the packed XOR contradiction, simultaneous feasibility of the packed columns and full Pfaffian coverage, plus the two-case recovery lemma. [Probe.log](Probe.log) records Lean 4.36.0 and the axiom lists. These are kernel checks on finite tables. Python derives the tables from the inputs. The reduction from arbitrary operator strategies to the sign constraints and the dimension argument are written mathematics. The theorem name allSolutions refers to checking satisfaction of the listed columns. Exhaustiveness uses the independent rank and free-bit checks in audit.py.

[native.py](native.py) uses comparison and operator on the intact finite assignment and all 37 deletion assignments. Both product and co-row tests matter, since the omitted row can have correct parity and fail commutation. The native finite tool checks the two-case repair. [native.txt](native.txt) and [native](native/) contain 39 expected-digest replays and the local recovery, finite_model, charges, quantum and analyze controls. The quantum control is a two-state readout diagnostic. The engine does not search through all possible operator solutions.

Run from this directory with Python assertions enabled.

```sh
python3 -B verify.py
python3 -B finite.py
python3 -B signs.py
python3 -B decode.py
python3 -B slices.py
python3 -B generate.py
bash runlean.sh Probe
python3 -B native.py
python3 -B audit.py
python3 -B view.py
shasum -a 256 -c SHA256SUMS
```

## 1. What the record forced

Signed supports and co-row commutation alone force the finite 4 versus 8 gap. A different system of 18 rows excludes all central blocks. These examples require no supplied anchor pair. Both are inclusion-minimal for the corresponding strict inequality.

## 2. What it did NOT force

Arbitrary binary presentations need not use these 24 rays. Neither row minimality nor the fixed-ray exhaustion proves the global minimum. The finite example permits unconstrained identifications between variables. The distinction between infinite and finite restricted cost is essential.

## 3. Exact minimum repair

Compare the full finite instance with the version omitting its last triple. Both have unrestricted price four. The Pauli prices are eight and four. The [last omission witness](deletions.json) fails only the excluded triple. With the allowed observation “is the last triple present?” one bit decodes the price, and a constant record cannot do so. Future queries here only repeat the price query. One row restoration is necessary and sufficient for this deletion. More generally all missing rows must be restored within either fixed presentation to regain its gap.

## 4. Next foundational reduction

The open step is an exclusion certificate for every smaller incidence system, including those with no common magic-square or ray realization. Searching only subsets of this geometry is exhausted. The remaining lower bounds do not distinguish those other systems.
