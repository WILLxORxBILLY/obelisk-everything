# 24 · Two tests of the shared-product bound

[Main theorem](../BODY.md) · [Pinned originals](pins.json) · [Arithmetic](verify.py) · [Exact data](data.json) · [Cold Lean replay](kernel.log) · [Output transducer](emit.py)

These are two additional **specified questions** on the two-word lane of [Report 23](../../dynamic23/SOURCES.md). The words provide input bits. The predicates below are explicit demands imported from the archived benchmark problems. The eight root comparisons alone do not prescribe either demand.

## 1. Attainment before charging gates

Independently give each lane one complete nine-letter accepted word, CBAAEBDDC or AACBEBDDC. Their first post-hit A comparison is respectively zero or one. [Prior native receipts](../../dynamic23/contacts.json) record the actual bits. Combining the lane choices attains the entire activation cube with no arbitrary table of incidence on a port. Even supplying **every** local observable of each single lane at no product cost leaves the same lower bound. Restricted to this pair, each such bit is an affine function of the one choice. Conversely that bit of choice is itself available. Nonlinear operations on multiple varying lanes are charged as in the main theorem. An extra free cross-lane operation, or a grammar correlating choices, needs a new analysis.

For a fixed type string take $a$ independent S₄ blocks and $b$ independent HC₄ blocks with $m=a+b>0$. The assignment of variables to ordered lanes is public. Ask for every nonempty subset product of the m resulting predicate bits. The sign row matrix here is the identity, so r = m and the total parity row belongs to its span. Every Boolean answer word occurs because both predicate values occur separately on disjoint inputs. Singletons recover it. The nonempty product coordinates have dimension D = 2^m−1 modulo constants by ordinary Boolean Möbius inversion. An equivalent complete question basis via an invertible free affine transformation has the same price.

By the [bank theorem](../BODY.md) and the denominators below, the unrestricted number s of shared binary products obeys

$$
D+30a+7b \ \le\ s\ \le\ D+62a+13b.
$$

Each copy contributes a signed mean with odd numerator over denominator 2³¹ or 2⁸, respectively. Products of those means are exact counting identities on Cartesian domains. They assign no prior to real occurrences. The lower bound is for the joint computation. It never adds independent scalar lower bounds. With one HC₄, the archived scalar exclusion strengthens the lower endpoint from eight to nine. No direct-sum assertion for the extra unit is made. The upper bound pays 63 and 14 locally, then one product per nonsingleton subset.

## 2. S₄ and the 31-product boundary

[Activation order and top layers](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce21ee528958022e965d54ea2a2ae08ef388832c/3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5/s4-top-four/REPORT.md) · [Restricted frame exclusion](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce21ee528958022e965d54ea2a2ae08ef388832c/3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5/s4-cubic-reduction/REPORT.md) · [Later correction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce21ee528958022e965d54ea2a2ae08ef388832c/3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/CORRECTION.md)

There are four Boolean variables. For each of the four ordered-by-lexicographic triples there are eight possible prohibitions, ordered by the assignment restricted to the triple with the first coordinate least significant. For assignment x, Cₓ is its four violated coordinates. S₄ is one iff some assignment avoids all active prohibitions. It is a fixed 32-bit activation problem and has no exclusive-witness promise. A circuit tests each of sixteen fourfold products of complemented activation bits and ORs those results, costing 16·3+15 = 63 products.

The union over assignments gives the following count on the full activation cube by inclusion-exclusion.

$$
M=\sum_{\varnothing\ne X\subseteq\{0,1\}^4}
 (-1)^{|X|+1}2^{32-|\bigcup_{x\in X} C_x|}=2,573,599,545.
$$

The empty frequency of the signed transform is 2³²−2M = −852,231,794. Its valuation is one. In particular the top ANF degree is 32 and the elementary degree bound is 31 products. To compute the ANF coefficient omitting D, activate only coordinates outside D and sum the answers there modulo two. An assignment-subset X contributes odd mass iff its joint prohibition set contains every coordinate outside D. The [arithmetic replay](verify.log) enumerates all 65,535 nonempty X and tests all 5,489 coefficients for omissions of size zero through three. Their layer weights are 1, 0, 432 and 1,504. It does not scan 2³² rows.

**A deterministic adversarial control.** Let H be the binary pair-omission matrix with zero diagonal. Its rows weigh 27, H² = I and rank(H+I) = 16. To produce a fresh ordered orthonormal frame, scan the coordinate basis, project off all earlier pairs, and accept the first odd u for which u+Hu does not exhaust the remaining all-ones vector before the final pair. Append u,Hu. Success and orthogonality are directly checked at all 16 pairs for this H. The [saved frame](data.json) yields

$$
1+\prod_{(u,v)}(1+(u\cdot A)(v\cdot A))
$$

in 31 products. For each omission D, the complementary event allows pair values 00, 01 and 10. Those values toggle the D-syndrome by zero, u restricted to D and v restricted to D, because the orthonormal change has transpose inverse. The parity of syndrome zero equals the desired nonconstant coefficient. The dynamic program gives agreement on all first 529 coefficients, then **2,512** disagreements among 4,960 triples. Omission (0,1,3) reads one on S₄ and zero on the rival. At input mask 1 the actual answers also differ. Thus on this pair, the first three layers force neither the next layer nor the answer at that input. One extra binary reading separates the pair. These numbers are for the new deterministic frame, distinct from the archived best-of-19 sample.

The historical frame argument concerns a restricted factorization. Later recursive work explicitly withdrew part of the rank-six argument and replaced it with a seven-column check. None of these facts excludes an arbitrary shared 31-product DAG for S₄.

## 3. HC₄ and the Walsh carry

[Main source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce21ee528958022e965d54ea2a2ae08ef388832c/3-studies/computation/multi-cut-complexity/hc4-kernel-and-scaling/REPORT.md) · [Lower proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce21ee528958022e965d54ea2a2ae08ef388832c/3-studies/computation/multi-cut-complexity/hc4-kernel-and-scaling/HC4Nine.lean#L1403) · [Improved upper proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce21ee528958022e965d54ea2a2ae08ef388832c/4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-frontier/lanes/hcfour/HC4Fourteen.lean)

HC₄ counts directed Hamiltonian cycles modulo two, with lexicographically ordered nonloop arcs and a fixed start at 0. All arcs present gives six cycles and answer zero. The generated monomial masks 785, 2145, 674, 1290, 1108, 2188 match the archived definition. The replay parses the actual 14 triangular operand pairs and output masks in HC4Fourteen and verifies all 4,096 rows. The later 14-product upper bound improves the earlier 15. The fresh Lean builds check the exact statements ruling out eight scalar products and seven products with a free arbitrary two-bit decoder. Unused gates pad any shorter circuit. Thus **9 ≤ J₁ ≤ 14 and J₂ ≥ 8**. The nine-gate question remains open here.

There are 968 odd answers. For the signed transform W(t) the zero coefficient is 2,160 and every coefficient has valuation four. The scalar denominator exponent is only eight. In the decomposition $W/16=(-1)^\delta+4H\pmod8$, the phase is quadratic with polar rank six and the carry has degree four and pair contraction rank 30. These ranks come from binary Möbius inversion and flattening the leading homogeneous terms on disjoint index sets. The archived argument uses additional structure of the joint raw and internal character equations to exclude eight. In particular the denominator alone misses a gate.

The original report’s [two nine-gate witnesses](data.json) match every W/8 residue modulo eight, including one witness with a reused product. Each fails at 1,636 frequencies modulo sixteen. At frequency 1 the raw target is 432 and both rivals give −16. The associated truth tables disagree with the target on 1,896 and 1,608 inputs respectively. The stronger modulus separates these examples only.

## 4. A cancellation premise that needs care

[GlobalWalshTwoAdic.lean, lines 209–220](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce21ee528958022e965d54ea2a2ae08ef388832c/3-studies/computation/pnp-cycle10/GlobalWalshTwoAdic.lean#L209) states a conditional multibit lower bound. Its explicit hypothesis hBoundOfCancel covers **any** set of gates whose direct coefficients cancel. In a shared DAG that premise needs a proof. With $g_0=ab$, $g_1=g_0c$, output $g_1$, the direct coefficient of $g_0$ is zero. Removing it would require one product for abc, impossible by degree and by W(0) = 6 on three bits. A terminal suffix with all direct coefficients zero can always be removed by triangularity. For m outputs there is a nonzero output mask killing the last m−1 direct columns by linear elimination when enough gates exist. If there are fewer, a nonzero mask kills all of them. The resulting lower bound needs the scalar test on **every** nonzero output mask. These distinctions are separate from the proof in BODY.

## 5. Literal execution and replay

[Emitter](emit.py) · [Trials](emit.log) · [Archive reloader](sources.py) · [Lean verifier](kernel.py)

Input consists of m ones and a zero, the m type bits (1 for S₄, 0 for HC₄), then 32a+12b lane words, each encoded as nine one-hot five-bit ABCDE offers. Thus L = 2m+1+45(32a+12b). A malformed bit string yields 0. Success yields 1 followed by D bits in increasing nonempty mask order, with mask bit zero referring to the first block. For a fixed public type string the compiler uses the appropriate block circuits. Dispatch and validation on arbitrary framing are work of the bit machine, outside this fixed-type AND count. The lower bound holds on successful rows even if malformed input handling is required.

The depth-first traversal visits higher indices first, choosing zero before one. It carries the product of previously selected values. A take branch with earlier selections costs one product. Each nonsingleton set arises at exactly one such edge, upon selecting its lowest included index. Traversal has O(L+2^m) word work including validation and output, O(m) stack words and O((L+2^m) log(m+2)) indexed bit work with O(m log(m+2)) working bits. The explicit output itself requires 2^m bit writes. No unbounded output is charged as one bit-machine step.

From this folder with Report 24 toolchains and the pinned objects, run the following.

```bash
set -eo pipefail
python3 -IB verify.py "$REPO" | diff -u verify.log -
python3 -IB emit.py test | diff -u emit.log -
python3 -IB kernel.py "$REPO" "$M" | diff -u kernel.log -
python3 -IB emit.py encode 10 0 785 | python3 -IB emit.py
```

The last command returns 1111. Five archived Lean files are copied byte for byte into a temporary directory using the module paths required by their imports. Lean 4.36.0 reconstructs them against the specified mathlib checkout and emits 45 declaration dependency reports. The replay checks for standard dependencies. S₄ counts, Walsh table comparisons, the mixed bank application and the output code are separate written or computational checks.
