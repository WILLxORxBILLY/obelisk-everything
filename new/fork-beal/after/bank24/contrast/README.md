# 24 · A single joint product detects the legal contrast

[Lean](Contrast.lean) · [Dependency log](Contrast.log) · [Replay](replay.sh) · [Shared-product price](../BODY.md)

## Exact criterion and sharp order

Select a finite set I of k columns of a binary comparison matrix with row set J. For each selected site i take two legal local alternatives, with signs $f_i(0)$ and $f_i(1)$. The alternatives may come from different future words at every site. Each of the $2^k$ combinations must be legal, with the same column matrix throughout the comparison and the same contribution z from outside I. For a fixed context the folded row vector is

$$Y(x)=z+\sum_{i\in I}h_i f_i(x_i).$$

All sums and products here are binary. Define the contrast of a Boolean function g of the joint row as the XOR of $g(Y(x))$ over the whole choice cube. Holding unrelated sites fixed is legitimate because the original full fold separates into two sums by `read_split`.

**Single-product theorem.** The selected columns are independent exactly when one can choose k distinct original output rows, once, so that for every outside vector z and every local pair of signs the product on those rows has contrast

$$
\sum_{x\in\mathbf F_2^I}\prod_{i\in I}Y(x)_{t(i)}
=\prod_{i\in I}\big(f_i(0)+f_i(1)\big).
$$

This is `single_monomial_iff`. In particular the exact degree required for an odd contrast is k when the columns are independent and each local sign actually changes. Every XOR of arbitrary functions of fewer than k linear readings has zero contrast, even if a different reading map is used in every summand. These are `narrow_map` and `low_degree_zero`. Apply the latter to monomials with coordinate projections, padding shorter lists with zeros. If a pair repeats its sign or the columns are dependent, no Boolean function of the row has odd contrast. See `detect_iff`. A zero contrast for one proposed product alone need not imply dependence.

## Why a single original product suffices

1. Linear independence gives a left inverse L of the selected map. Thus the i-th dual reading is $f_i(x_i)+(Lz)_i$. Summing the product over the cube factors into a product of sums over individual choices. Each unknown offset occurs twice in its own sum and vanishes. The proof works for any binary vector space as output. See `dual_exists` and `extract`.
2. For finite rows each dual is a fixed XOR mask. Expand the product distributively, then test the identity choice $f_i(x)=x$ at z zero. The result is one. If every k-tuple of original rows gave a dependent restriction, every expanded term would sum to zero by the invisible flip below. Hence some square minor has independent columns. This is `row_minor`.
3. That square projection is injective, hence onto the k-bit space. Its rows must be distinct. When all local signs change, the selected projected answers run through every word exactly once for any offset, so their product is one exactly once. When any sign repeats, pair corners differing at that site. This proves the same fixed raw product works for every context satisfying the assumptions.
4. Fewer than k linear readings cannot admit an independent k-column restriction, since otherwise the same minor argument would inject k row positions into a smaller set. Every decoder of those readings consequently has zero contrast.

## Why dependence kills every superset

A nonzero relation v among the selected columns preserves every folded answer under the sign flip $x\mapsto x+v$ for every fixed outside row. To see cancellation in the kernel proof, choose $v_i=1$ and translate the XOR of $x_i g(Y(x))$ by v. The value is unchanged, but the translated sum adds the XOR of $g(Y(x))$, which must therefore vanish. See `hidden`, `flip_cancels`, and `cancel`.

On the full sign cube the Boolean Möbius coefficient of a subset is the XOR over all settings on that subset with its complement zero. For a superset of I, first sum over I for each setting of the extra coordinates. Every inner sum is zero by the same flip. The theorem `cancel_superset` even allows their outside contribution to be an arbitrary function of the extra coordinates. In combination with `coefficient_iff`, the possible supports across all functions of the answer are precisely the independent column sets. This concerns the union of supports. It does not assert that independently prescribing those coefficients always gives a function of the answer. For example, two identical nonzero columns allow each singleton to occur but the two singleton coefficients must agree.

## Execution and limits

If the matrix is given, binary elimination on its rows discovers k pivot rows or finds a dependence, with at most $O(|J|k^2)$ elementary bit operations and $O(k^2)$ working bits plus the chosen row indices in a streaming row scan. For k positive, a single raw product at a supplied row value costs k−1 binary products with free XOR, constants and fan-out. Degree on the full independent projected cube proves this minimum for the detector via the usual degree bound. If already included in the requested bank, the product can be reused. This cost does not include forming the rows, obtaining the two alternatives, discovering a legal Cartesian subfamily or executing all $2^k$ histories. The Lean file proves the algebraic criteria. These operational estimates are written arguments.

The outside offset can differ between separate experiments but must be fixed across the corners of each. The kernel checks three controls. For equal columns, every function of $z+x+y$ has zero contrast for constant z. Replacing z by xy gives odd contrast already for the identity. A single independent column x can be hidden by an offset following x exactly. Missing corners likewise change the sum. On the one-column identity example, suppressing the corner 1 leaves zero. Admissibility, identically addressed comparisons, and execution are independent premises.

Run `bash replay.sh` with Lean 4.36.0 in PATH and M pointing to a built mathlib checkout at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. The verifier checks all 28 declaration dependency reports and compares the log without writing it. The proof uses no archived theorem as an unproved axiom. Its linear left inverse is existential. A particular matrix must be obtained and checked separately.
