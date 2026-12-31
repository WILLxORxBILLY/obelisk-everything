# Positive receipts and the cost of naming their endpoints

[Formal upper bound](Normalize.lean) · [Block construction](Upper.lean) · [Perturbation](Repair.lean) · [Exact fixtures](fixtures.json) · [Replay](verify.sh)

The [source proof at 8b5b4bdb](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8b5b4bdb234542f75713589fe2141f1613ded792/new/positive-receipt-certificate/README.md) gives the optimal number of scalar receipts for a specified nondegenerate alternating law. All endpoints are labelled vectors in disclosed coordinates. No information about the truth of the law can come from who selected the questions. Here we verify the proof and add a separate optimum for **named endpoints**.

## 1 · Reading and formalizing the proof

Write $d=2t$, $N=\binom d2$, and $m=N-t$. For any transcript of fewer than $m$ comparisons, its affine fibre in coefficient space has dimension $k>t$. Nondegeneracy on the fibre is the Boolean Pfaffian of degree at most $t$. Each term misses some free variable. Thus the number of nondegenerate solutions is even. This includes arbitrary signs, and a transcript of an adaptive strategy under the same no-side-information condition. See [the parity formalization](../parity).

The source's positive block argument checks out. The last four-dimensional equation is $b+c+d'+e+f=1$ in coefficient order $12,13,14,23,24,34$, with $d'$ denoting the fourth coefficient. The preceding three imply $a=1$ and $b=e=0$. The Pfaffian condition gives $c+d'+cd'=0$. For an independent check, if $d'=0$ and $f=0$, the third axis is in the radical. If $d'=1$, the first plus third axes are in the radical since $c=f$. Thus only $d'=0,f=1,c=0$ is possible. This reasoning requires the cross-block terms to have been forced away first. The four positive companion probes use left endpoints $2,3,6,9$ which span the four-plane. Reversing the first certified pair supplies the positive companion for $3$ by symmetry. No additional occurrence of that reversed pair is inferred. Bilinearity then forces every off-block coefficient to vanish.

The Lean theorem `Receipt.upper` quantifies over all alternating nondegenerate binary comparison laws on $t$ coordinate planes. It gives an actual list-existence proposition with exactly $2t(t-1)$ positive questions, unique against all laws satisfying the promise. Its proof has three parts.

1. [Upper.lean](Upper.lean) establishes the two-dimensional base case, four-dimensional radical argument, cross-block argument, recursive assembly, exact length and transport under linear isomorphisms. The carriers are nested products of Booleans grouped into fours with an optional final two-plane.
2. [Normalize.lean](Normalize.lean) proves existence of a normalizing map for every law on those coordinates. Choose a partner for the first axis, modify the second axis by a tail vector, then orthogonalize the tail with a second shear. Both shears are proved involutive. Recurse in the remaining planes. No known basis map is a hypothesis of the final theorem. This is mathematical existence, with no method of interrogating an installed unknown device implied.
3. [Repair.lean](Repair.lean) separately proves that an invisible rank-two perturbation, under the hypotheses below, preserves alternation and nondegeneracy, is distinct and agrees on every supplied probe. The dimension arguments and finite roster optimizations below are written proofs with independent computations.

The [original checker](../peer/positive/verify.mjs) tests every displayed row on the standard matrix, reduces the homogeneous difference system, adds each nullspace element to that known solution, then tests full matrix rank. The affine offset is essential. The enumeration uses JavaScript bitwise shifts on the small subset counter, safe for the replayed free dimension at most ten. The code does not establish unrestricted dimension by enumeration. Its [preserved output](../peer/positive/counts.tsv) is compared byte for byte through dimension 20. The [independent audit](audit.py) instead enumerates every alternating law in dimensions four and six, obtains nonsingularity by distinct row sums, constructs an orthogonal basis separately for each of the 28 and 13,888 surviving laws, and tests the transported positive questions. Enumeration including the true coefficient array takes place only in these offline checks.

## 2 · If the roster can be chosen for the target

For $d\ge4$ at least **$d$ different endpoint vectors** are necessary, even for signed receipts. Suppose the endpoints lie in a proper subspace $U$. Choose nonzero $x\in U^\perp$ and $y\in x^\perp$ independent of $x$. The alternative law

$$B'(u,v)=B(u,v)+B(x,u)B(y,v)+B(y,u)B(x,v)$$

agrees on $U$. Its difference is nonzero by independence of the two functionals. A vector in its radical pairs to zero against $x,y$ under $B$, hence against everything under $B$. This proves the claim. In dimension two the promise settles the law without any calls.

A basis with **all distinct pairs positive** always exists. Take a hyperbolic pair $e,f$, recurse on its orthogonal complement, and add $e+f$ to every vector of the resulting basis of the complement. Each new tail vector hits both $e,f$. Tail pairings are unchanged. The transformation is invertible. In standard adjacent-pair coordinates one gets $(1,2,7,11)$ and $(1,2,7,11,31,47)$.

The following criterion agrees with [Origin Report 30 §3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/77ba6cf0e4c5f5941a10e0f21f313f5fbbbab92b/new/relational-origin/REPORT-30.md) on the complete starts. We give an elementary row proof and apply it to arbitrary named bases. On exactly $d$ independent names, an all-positive receipt list determines the law **iff the untested unordered pairs form a matching**. Such a list always permits the matrix $K$ with zero diagonal and every off-diagonal entry one. For even $d$, $K^2=I$. If the untested pairs are a matching, assigning zero to one such pair makes its two rows equal. Conversely, if two untested pairs $ab,ac$ meet, delete those two edges from $K$. In any null vector write $s$ for the sum of all coordinates. The rows at $b,c$ force $z_b=z_c=s+z_a$, then the row at $a$ gives $z_a=s$, so $z_b=z_c=0$. Every other coordinate equals $s$. The sum is $(d-2)s=0$ so the vector vanishes. This second matrix is also nondegenerate. A perfect matching attains $m$ tests. For ranks four and six exactly 3 and 15 such minimum subsets exist per basis. Aggregating the labels in one descendant is a further restriction analyzed by Origin.

## 3 · Exact repair with a pre-existing axis roster

Here the target is the standard adjacent-pair form $J$ in the disclosed coordinates. The promise set still contains **all** nondegenerate alternating laws. The original $d$ coordinate names are installed. Each additional endpoint must be explicitly installed as a named vector. Only direct positive comparisons among the roster enter the certificate. A generated profile gains no name. No absent or silent observation is used.

**Theorem.** The fewest extra names permitting any positive certificate, and the fewest permitting one at the scalar minimum, coincide in the following dimensions.

| Dimension $d$ | Extra names | Total installed names | Minimum scalar receipts |
|---:|---:|---:|---:|
| 2 | 0 | 2 | 0 |
| 4 | 2 | 6 | 4 |
| 6 | 3 | 9 | 12 |
| 8 | 5 | 13 | 24 |
| 10 | 6 | 16 | 40 |
| 12 | 8 | 20 | 60 |
| 14 | 10 | 24 | 84 |

**First obstruction.** Let $r$ be the number of extra vectors, $t\ge2$. In each hyperbolic plane choose one line so the direct sum $L$ of those lines contains the first extra vector, if present. The form vanishes on $L$. The remaining $r-1$ vectors impose at most $r-1$ orthogonality conditions there. If $r<t$ at least two independent vectors $x,y$ remain, also when $r=0$. The perturbation of §2 is invisible on every probe touching an extra vector. It also vanishes on each positive axis pair because the two projections of $x,y$ to that plane are collinear. These exhaust the permitted positive probes. Thus $r\ge t$.

**Second obstruction.** Let $k$ be the codimension of the span of the extra vectors. Even if every signed incidence with an extra vector were supplied, the compatible differences include all alternating forms on the quotient by their span. In addition, the $t$ positive axis pairs impose at most $t$ constraints. After choosing coordinates adapted to that span *in the proof*, only a $k$ by $k$ principal block varies. The resulting Pfaffian has degree at most $\lfloor k/2\rfloor$ in the variables, by the perfect-matching expansion. Parity forces

$$\binom{k}{2}-t\le\lfloor k/2\rfloor,\qquad k\ge d-r.$$

This excludes $k\ge5$ in dimensions 10, 12 and 14.

**Dimension eight.** To exclude $r\le4$, choose a surjection $P:V\to\mathbb F_2^4$ vanishing on all extras. Perturb the law by $P^T A P$ for a nonzero alternating four-matrix $A$. Each positive axis pair gives the constraint $A(Pe_i,Pf_i)=0$. Its six coefficients are the wedge $w_i=Pe_i\wedge Pf_i$, with 36 possible values including zero. The projected law $S=PJP^T$ has upper triangle $\sum_i w_i$. The perturbation retains nondegeneracy iff $I+SA$ is invertible. Indeed $J^{-1}=J$ and $I+UV$ and $I+VU$ are singular together by applying the second factor to a nonzero kernel vector. The [exact finite proof](quotient.py) checks all 82,251 four-element multisets of these wedges, even the ones with no such surjection. In every case at least one nonzero $A$ satisfies all four constraints and leaves $I+SA$ invertible. Surjectivity makes the perturbed law different. This excludes four extra names.

**Attainment.** Four dimensions use extra names $5,6$ with probes $(1,6),(2,5),(8,5),(8,6)$. Six dimensions use $5,19,63$ with the [twelve probes](Repair6.obl). Ten dimensions use $943,1011,891,990,1005,766$ with [forty explicitly listed probes](extend.py). The checker eliminates each binary system and tests every affine completion including all 32 in dimension ten. Exactly the target survives. The eight-dimensional witness extends dimension six. Dimensions twelve and fourteen extend dimension ten.

For the extension, append a new plane $e,f$ to an old $d$-dimensional target. Install two new names $s+e,s+f$ where $s$ is the sum of the old coordinate axes. Keep all old probes and test each new name against every old axis. All $2d$ new answers are positive. Any compatible law has identical old-to-new columns since the two readings agree on each old axis. If the new pair is silent then $e+f$ lies in the radical. Thus the new plane has the standard form. Each old axis can be orthogonalized by adding either zero or $e+f$, leaving every old pairing unchanged. Nondegeneracy therefore passes to the old restriction. The old certificate fixes it. All old axes now hit $s$, so the shared cross column must vanish. This gives an extension in every dimension with just two extra names and $m(d+2)-m(d)=2d$ new receipts. In particular $d-4$ extra names suffice for every even $d\ge10$. Exact optimality beyond dimension 14 is left open.

## 4 · Evidence and charges

The strongest negative test here gives the observer every positive edge of each candidate roster. In dimensions four and six [the audit](fixtures.json) exhausts every set of $r$ additional distinct nonzero names through the first successful size. The smallest numbers of laws still compatible, counting the target, are $10,2,1$ for $r=0,1,2$ and $1936,64,4,1$ for $r=0,1,2,3$. A positive certificate on an available roster exists precisely when the intersection of candidate laws accepting every target-positive edge is a singleton. The audit uses a separate bit set for each such edge. Optimizing the subset of receipts on that roster is an additional covering problem.

| Family | Named ports in 4 / 6 | Native success | Native last-query refusal |
|---|---:|---|---|
| Source block | 7 / 15 | [4](Block4.obl), [6](Block6.obl) | [4](Block4Miss.obl), [6](Block6Miss.obl) |
| Complete basis | 4 / 6 | [4](Clique4.obl), [6](Clique6.obl) | [4](Clique4Miss.obl), [6](Clique6Miss.obl) |
| Installed axes plus repair | 6 / 9 | [4](Repair4.obl), [6](Repair6.obl) | [4](Repair4Miss.obl), [6](Repair6Miss.obl) |

A positive run issues 4 or 12 scalar queries. Each refusal run issues the same number including the final silent call. Each alternative is a genuine nondegenerate law agreeing on every preceding query. There is a distinct deletion countermodel for every single omitted probe. Probe outcomes are read bits and the fixtures use no turns. They assume an authenticated comparison channel, a named roster and an external ordered issuer. They do not install those bits into a reusable physical carrier.

With $p$ installed names, an uncompressed coordinate roster occupies $dp$ bits and an ordered two-endpoint script can use $2m\lceil\log_2 p\rceil$ bits plus a reader. A full transcript in that shared order uses $m$ answer bits. Identifying the positive probes to a receiver without the script needs labels, for example $2dm$ bits in direct coordinate form. Those are upper bounds for specific formats. The native evaluator's supplied model matrix and assertion machinery belong to the test harness. No supplied matrix values beyond the stated answers enter the mathematical identification.

Run `bash verify.sh` with `B` the absolute evaluator path and Lean 4.36, Python 3 and Node.js available. It checks ten Lean dependency reports, reproduces the source checker table, compares all generated fixtures byte for byte, runs all twelve native files and reverses each of the 102 judgments separately. The mathematical certificate, the acquisition of its labels, the delivery of a bit and evidence that a particular event occurred are separate obligations.
