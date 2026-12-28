# Multi-output non-amortization on disjoint cubics

## Results and model

For $m\ge 2$, on the full $3m$-bit cube, put
$$
 F_m(x)=\bigoplus_{i=1}^m a_i b_i c_i.
$$
An encoder can compute ANDs of arbitrary affine combinations of inputs and earlier AND results. Constants, XOR and all fan-out are free. It sends at most $w$ affine combinations of the available wires to an unrestricted Boolean truth table. $J_w$ is the minimum number of distinct AND gates in this encoder. All gates are Boolean. No decoder gate is billed to the encoder.

**Multi-Output Non-Amortization Theorem, written proof below.**
$$
 \boxed{J_1(F_m)=J_2(F_m)=2m,\qquad J_3(F_m)=2m-1.}
$$
In fact every optimal scalar circuit in affine-operand form has exactly $m$ AND gates that feed no later AND. Each of these must enter the final XOR. This structural constraint blocks both proposed savings. The case $m=1$ has costs $2,1,0$.

**Lean results.** [Width.lean](Width.lean) proves the sharp quadratic law at arbitrary polar rank $2k$ for $1\le w<2k$, and the translation-type bound on operand kernels for aperiodic targets. These proofs and the written cubic proof have separate verification status. The cubic argument uses only the Boolean model and elementary Fourier inversion over bits. It assumes neither disjoint gate support nor a direct-sum principle for circuits.

## 1. Scalar optimality and the structure of equality

### Exact expansion for a shared DAG

Use $n$ inputs and $s$ ANDs. Introduce a variable $y_i$ for each paid result. Stack the two operands per gate into
$$
 z=Rx+Cy+d\in\mathbb F_2^{2s},\qquad y_i=z_{i,1}z_{i,2}.
$$
Rows of $C$ in block $i$ use only columns $j<i$. Write the output $f=p\cdot x+b\cdot y+e$. Absorb all XORs into these affine forms. This preserves every sharing pattern. A **sink** is an AND with a zero column of $C$ after affine simplification. The output XOR does not count as an AND.

Let $W_f(t)=\sum_x(-1)^{f(x)+t\cdot x}$. For $\lambda\in\mathbb F_2^{2s}$ put $q(\lambda)=\sum_i \lambda_{i,1}\lambda_{i,2}$. For a subset $S\subseteq[s]$ write $1_S$ for its indicator. Then
$$
 \frac{W_f(t)}{2^{n-s}}=
 (-1)^e\sum_{S\subseteq[s]} 2^{s-|S|}
 \sum_{\substack{
    R^T\lambda=t+p,\ C^T\lambda=b+1_S\\
    \lambda_i=0\text{ for }i\notin S}}
 (-1)^{q(\lambda)+d\cdot\lambda}. \tag{1}
$$

To see this, sum over independent $x,y$, enforcing gate $i$ by the factor
$(1+(-1)^{y_i+z_{i,1}z_{i,2}})/2$. Exactly one $y$ survives for each $x$, by the gate order. Choose the nonconstant summand on $S$. For every chosen block use
$$
 (-1)^{uv}=\tfrac12\sum_{r,h\in\mathbb F_2}(-1)^{rh+ru+hv}.
$$
The two character sums over $x,y$ enforce the two transpose equations and supply $2^{n+s}$. Together with $2^{-s-|S|}$ this gives (1). The internal character equation is essential for reused wires.

### First consequence of equality, modulo two

For one cubic the coefficient is 6 at zero frequency and $-2(-1)^{|t|}$ elsewhere, by flipping only the value at 111. Tensoring the disjoint **input truth tables** gives, for every frequency,
$$
 D(t)=W_{F_m}(t)/2^m\in 2\mathbb Z+1,\qquad
 D(t)\equiv(-1)^{m+|t|}\pmod 4. \tag{2}
$$
Thus (1) forces $s\ge n-m=2m$. Two ANDs per block and a free XOR attain equality. A one-bit nonconstant decoder is identity or negation, so $J_1=2m$.

Fix any circuit attaining $s=2m$. Modulo two only $S=[s]$ survives in (1). For every $t$ its solution fibre has odd cardinality. This is an affine binary system, so the fibre is a singleton. In particular the linear map
$$
 M\lambda=(R^T\lambda,C^T\lambda)
$$
is injective. Its image contains every $(t+p,b+\mathbf1)$. Taking differences shows that it contains the entire first factor with second coordinate zero. Projection onto the second factor now gives
$$
 \operatorname{rank}C=2s-n=m,\qquad
 \ker C^T\text{ has dimension }n.
$$
The unique top solution $\lambda(t)$ is an affine bijection onto a translate of this kernel. These conclusions follow even if the gate operands reuse earlier products arbitrarily.

### Second consequence of equality, modulo four

Let $P(t)=e+q(\lambda(t))+d\cdot\lambda(t)$. The polar pairing of $q$ is the direct sum of $s$ nonsingular alternating planes. Its restriction to the $n$-space $H=\ker C^T$ has radical $H\cap H^\perp$ of dimension at most $2s-n$. The affine parametrization therefore gives
$$
 \operatorname{rank}\operatorname{pol}(P)\ge n-(2s-n)=2m. \tag{3}
$$
Translation changes only affine terms of a quadratic.

For terms with exactly gate $i$ omitted, feasibility requires the unit vector $e_i\in\operatorname{im} C^T$, by subtracting the full equations. Write $I$ for the set of such indices. For each $i\in I$ choose a fixed shift $v_i$ satisfying $Mv_i=(0,e_i)$. This exists because the image contains the first factor. The only possible solution is $\lambda(t)+v_i$. It contributes exactly when both coordinates of its $i$-th block vanish. The indicator $A_i(t)$ is the product of two affine bits, each one plus the corresponding coordinate. Its polar rank is at most two.

All deeper omissions are zero modulo four. A single omission contributes $2A_i(t)$ irrespective of sign. Since toggling a sign changes its residue by two, comparing (1) with (2) gives the following Boolean identity
$$
 P(t)+\sum_{i\in I} A_i(t)=m+|t|\pmod 2
 \quad\text{for every }t.
$$
Taking polar forms and using subadditivity of matrix rank yields
$$
 2m\le\operatorname{rank}\operatorname{pol}(P)
 \le 2|I|\le 2\operatorname{rank}C=2m.
$$
Hence $|I|=m$. Those $m$ different coordinate vectors form a basis of the row space of $C$. Exactly those columns are nonzero. The other $m$ ANDs are sinks, and $b+\mathbf1\in\operatorname{im}C^T$ forces $b_j=1$ at every sink. This proves the structural statement.

## 2. Free decoding at widths two and three

Pad missing outputs by zeros. All arguments concern the actual encoder followed by a chosen realization of its decoder. They do not require the encoder's output map to be surjective.

* **Two bits.** An affine decoder can be absorbed into the output. Every nonlinear two-bit function is a product of the two optionally complemented bits, up to an output complement. Indeed its ANF has a nonzero mixed term. With at most $2m-1$ encoder gates, appending that product would have to attain the scalar minimum. All prior gates entering either transmitted bit feed this product. Any earlier sink would consequently be absent from the final output, contradicting Section 1. The product is the only possible sink. This contradicts $m\ge2$. Sending the scalar answer suffices.
* **Three bits.** A decoder of degree at most two costs at most one AND. Its alternating polar rank is zero or two, and one product of linear forms realizes the rank-two part up to affine terms. For a cubic decoder choose shifts $d_i$ so that the three quadratic coefficients of $\prod_{i=1}^3(z_i+d_i)$ agree with those of the decoder. The residual is affine in $z$. Two ANDs implement this shifted product. If the encoder had at most $2m-2$ gates, only this cubic case could attain $2m$. Each transmitted bit now occurs directly in an appended operand. Any original gate still a sink has zero coefficient in all three bits, hence also in the affine residual. This is impossible by Section 1. The first appended gate feeds the second, leaving just one possible sink. Again $m\ge2$ excludes this. For attainment send $(F_{m-1},a_mb_m,c_m)$ and decode by XOR with the product of the last two bits.

The proof uses the individual operand occurrences, before any rewriting of the final decoder's Boolean function. The two appended ANDs have separate operands, so cancellation in an affine output cannot erase the internal occurrence of a gate in a transmitted bit.

## 3. Single-file Lean formalization

[Width.lean](Width.lean) works on a finite binary vector space $V$. In [Gates and Panel](Width.lean#L18), the starting pool contains every affine function. One step chooses any two currently available functions $a,b$ and makes available each $u+c ab$ with old $u$ and scalar $c$. This is exactly the updated affine span. Induction identifies these pools with topologically ordered shared-wire DAGs in both directions. A panel chooses an arbitrary finite index set of size at most $w$ for the output wires and a total function from those bits to the target. Optimal asserts an attaining circuit and a lower bound for every competitor.

**Quadratic width.** [quadratic_finrank](Width.lean#L447) uses Mathlib's finrank of the polar row map, where $B_f(x,y)=f(x+y)+f(x)+f(y)+f(0)$. Quad requires additivity in the first variable, giving both by symmetry. The polar rows are linear functions embedded in the full function space. Their image has size $2^{2k}$ at rank $2k$. For $1\le w<2k$, Lean proves
$$
 J_w(f)=k-\left\lfloor(w-1)/2\right\rfloor.
$$
No nondegeneracy assumption on $V$ or vanishing affine tail is needed.

[raw](Width.lean#L48) collects the original-input parts of both operand masks for each of $s$ gates into an additive map $R$ with codomain size $2^{2s}$. All paid results are unchanged along its kernel. The panel shifts by a fixed additive map $L$ there. [strict](Width.lean#L143) proves that when the polar row count exceeds the output alphabet, it is **strictly smaller** than the product of raw and output alphabet sizes. In the equality case $(R,L)$ would be onto and have exactly the polar fibres. Then the kernel of $R$ shifts the record by every output word. Equal restricted polar rows would imply equal records, since an undetectable record shift would have a lift with zero polar row and therefore zero $L$. Translating two equal records preserves equality by bilinearity. Thus records alone would already separate all polar rows, a contradiction. The strict inequality $2k<2s+w$ gives the desired rounding.

[splitPair](Width.lean#L231) constructs a polar pivot, subtracts a product of two linear forms and proves an exact factor-four drop in row count. The base case proves affinity. Repeating the split, send one accumulator and the two operands for each of the last $\lfloor(w-1)/2\rfloor$ pairs. This supplies the attaining panels internally to the proof.

**Restriction types.** [coset_bound](Width.lean#L380) applies to every subspace $U$ with $Q(x+u)=Q(x)+L(u)$. [operand_types](Width.lean#L421) constructs the operand map directly from the gate pool and applies the result simultaneously on all subspaces of its kernel. A type is the orbit under translations of the table $u\mapsto f(x+u)$, retaining named directions. With no nonzero period of $f$,
$$
 \#\mathrm{types}\le 2^{w-\dim U}.
$$
Pick one origin per type. The pairs of a type and an offset in $U$ inject into the output alphabet, since an equality identifies the orbits and two different offsets within one type would give a period. The aperiodicity guard matters. A constant function with $\dim U>w$ would violate the real-valued bound. The disjoint cubic has no nonzero period since any nonzero shift leaves a distinct quadratic monomial in its derivative.

## 4. Exact certificates and replay

Run `sh replay.sh` here. The script checks all three previous manifests before and after computation. It writes only in this directory. [check.sh](check.sh) uses the pinned Lean 4.36.0 binary, one job and warnings as errors, with a local olean and read-only dependency search paths. [lean.log](lean.log) records nine axiom lists, all limited to propext, Classical.choice and Quot.sound. [canon.log](canon.log) preserves the canon and closed queries. No Lake command or native decision tactic is used.

| Check | Evidence |
|---|---|
| Every input and every frequency for $m=2,3,4,5,6$, all three encoder constructions | [cubics.json](cubics.json), [certificates.py](certificates.py) |
| Expansion (1) against the independent integer Walsh transform for $m=2,3,4$ and 160 additional shared DAGs | [python.log](python.log), including the rank checks in [cubics.json](cubics.json) |
| All 4,096 internal mask matrices with four ordered gates, before raw inputs | [matrices.json](matrices.json). Of 1,470 rank-two matrices, 1,158 have two coordinate units in the row space. They all have exactly two sinks. |
| Every decoder on two and three bits | [decoders.json](decoders.json). Two-bit costs split 8 and 8. Three-bit costs split 16, 112 and 128. |
| All 651 HC₃ planes and all 92 earlier attaining panels across 13 full cubes | [baseline.json](baseline.json) and [python.log](python.log) |
| Requested 549,248-byte engine, all three panels for $m=2,3,4$, plus force and group-curvature controls | [native.py](native.py), [native receipts](native.json), [requests and replies](native/). Every request repeats with its expected digest. |

In the panel masks bit zero means one, followed by inputs and then successive ANDs. The three decoders used for the upper bounds are identity, XOR and $z_1\oplus z_2z_3$. The native finite decoder checks operate on pages of at most 512 rows. Python verifies the same fixed decoding on the whole cube. The finite checks exercise the written proof and impose no upper cutoff on its theorem.

[Input hashes](inputs.sha256) · [Replay log](replay.log) · [Package hashes](receipts.sha256)

These are exact linear costs for an explicit family. They establish a failure of one extra output bit to save gates here. They do not give a superlinear Boolean decision lower bound.
