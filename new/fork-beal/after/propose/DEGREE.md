# 2. Exact tape degree for the full graph span

[Span algorithm](SPAN.md) · [Exact controls](controls.py) · [Log](controls.log)

This bound concerns the **list test**, not all algorithms. Given a sampler graph, a feature list and an anchor, a word passes when its feature vector lies in the span of all observed pairs. Allow arbitrary dependence on the word and the full disclosed syntax. Restrict only the binary degree in the tape for each fixed word. Bound the union of possible words at the anchor by a polynomial in input length. Use polynomial-time prefix tests for the upper bound.

| Cover by $t$ maps, one verified word of inverse-polynomial mass | Sufficient tape degree | Every smaller degree can admit every valid seed at every anchor |
|---|---:|---|
| Affine | $t-1$ | Yes for $t\ge2$ |
| Degree $d\ge2$ | $dt$ | Yes |

The upper bounds are [§1.2](SPAN.md#12-joint-features), even with hidden logarithmic-rank errors. The lower bounds already have zero error space. They hold even if, instead of polynomially many features, all possible tests of that tape degree are allowed. A word-dependent filter keeps the obstruction for each word it retains, though a filter with a small range can of course reduce the set. Sample-dependent nonlinear tests, or taking apart the syntax and treating branches separately, are beyond the bound.

## 2.1 Disclosed source

Let $h\ge1$. Take $h+1$ seed bits, enable on even parity, payload 1. Identify $x$ with the valid seed $e(x)=(x,\bigoplus_jx_j)$, so there are $2^h$ valid seeds. The zero seed works directly. With the [previous binary XOR convention](../replace/native/README.md) a chain and NOT give $a=3h$ AND and $b=4h+1$ NOT gates. In the actual paid model parity and complement are affine. For $\ell=h+1$, $g(v)=2\lfloor\log_2v\rfloor+1$,
$$
 H=g(\ell+1)+g(a+1)+g(b+1)+g(2)+a+b+
 (2a+b+2)\lceil\log_2(\ell+2+a+b)\rceil .
$$
The tagged CNF has $V=\ell+3+a+b$ variables, clause multiplicities $(m_1,m_2,m_3)=(3,2a+2b+2,a)$ and $c=\sum_i m_i$. Its length is
$$
 L=g(V)+g(1)+g(c+1)+\sum_{i=1}^3 m_i(g(i+1)+i(1+\lceil\log_2 V\rceil)).
$$
Every enabled seed gives exactly one model, exclusively at prefix 1. Both $H,L=\Theta(h\log(h+2))$. The source itself is easy. The obstruction comes from the information retained by the feature test on a **specified proposal**.

## 2.2 Hidden choice

Let $D$ be the threshold in the table, $D>0$. Generate $t$ candidate messages on disjoint independent blocks. Select a branch by $\lceil\log_2 t\rceil$ groups of $2D-1$ fresh bits. The majority of each group supplies one index bit. Map unused codes to the last branch. For $t=1$ use no groups. For each branch there is a selector centre with unanimous groups such that the whole translated Hamming ball of radius $D-1$ chooses that branch. A polynomial of degree $<D$ that vanishes on this ball is identically zero in the selector bits. After translation its coefficients follow from its values of weight $\le D-1$ by subset inversion. This is also true with no selector bits.

Fix a word $e(x)$. Suppose a binary polynomial in the tape of degree $<D$ vanishes whenever the sampler returns that word. For each branch, whenever its message equals $x$, varying the selector in its ball shows the polynomial vanishes at **all** selector values there. We will prove that the polynomial is identically zero. Consequently, for *any* features within this tape degree, every linear functional killing the observed rows also kills the pair $(u,e(x))$ for every $u$. By finite-dimensional linear duality this pair passes. In fact the argument only uses observed rows for the same $e(x)$. All its prefixes pass too.

## 2.3 Affine messages

For $d=1,t\ge2$, use $t-1$ independent $h$-bit raw blocks and the constant zero branch. Zero has probability at least $2^{-\lceil\log_2 t\rceil}$. Fix the selector bits after §2.2 and translate each raw block by $x$. The polynomial vanishes whenever any one translated block is zero. Every surviving monomial must touch all $t-1$ blocks, impossible below degree $t-1$. This also proves the obstruction for growing polynomial $t$ with the same formulas.

## 2.4 A single nonlinear message with a heavy atom and high-degree fibres

For $d\ge2$ use $d$ rows, each with $d-1$ control bits $z_{\ell a}$ and an independent $h$-bit vector $X_\ell$. The message is
$$
 P=\bigoplus_{\ell=1}^d g_\ell X_\ell,\qquad
 g_\ell=\prod_{a=1}^{d-1}z_{\ell a}.
$$
The all-inactive event has mass $\lambda=(1-2^{1-d})^d$. Off it the message is uniform conditional on the controls. Thus zero has probability $\lambda+(1-\lambda)2^{-h}$ and every other message has probability $(1-\lambda)2^{-h}$. The threshold argument must apply even to these rare messages.

**Fibre lemma.** For each $x$, the only polynomial of total degree below $d$ vanishing on $P=x$ is zero. Expand in multilinear monomials in the $X$ bits with coefficients in $z$. Suppose a monomial of maximal $X$-degree $k\ge1$ has nonzero coefficient $c(z)$. Let $J$ be the rows touched, $|J|\le k$. Fix the rows in $J$ inactive and at least one row outside $J$ active. Solve for one active outside vector from $P=x$. Its replacement uses only constants and other active outside vectors. No monomial involving that vector can contribute to the chosen monomial of degree $k$ entirely in $J$, since there were at most $k$ vector factors to begin with. Hence $c$ vanishes on these controls.

With the inactive rows in $J$ still fixed, complement all outside control bits. Now $c$ vanishes when any outside row is zero. This needs degree at least $d-|J|$ unless identically zero. But $\deg c\le d-1-k<d-|J|$. Thus it vanishes for all outside choices. The inside inactive choices contain the entire ball of weight at most $d-2$ about zero in their coordinates. As $\deg c\le d-2$, subset inversion gives $c=0$ everywhere, a contradiction. Finally a polynomial solely in $z$ must vanish whenever any row is active, again requiring degree at least $d$ by complementation. This proves the lemma.

## 2.5 Simultaneous cost

Use $t$ independent copies of §2.4 and select as in §2.2. Their common message law is unchanged. Fix selector bits. The vanishing polynomial must vanish whenever **any one** block has $P_i=x$, with all other blocks arbitrary.

Here are details of degree addition. For the function space of each block choose a basis adapted both to the increasing degree filtration and to the subspace $I_i$ of functions vanishing on $P_i=x$. At degree $j$ extend the previous basis of $I_i$ up to degree $j$ before completing the basis for all functions of degree at most $j$. Independence holds since the old full space intersects $I_i$ in its old part. Products of these bases are a basis on the full tape blocks. Products with summed degree at most $a$ span exactly the functions of degree at most $a$, by expanding monomials blockwise in the filtered bases. Vanishing on the $i$th cylinder forces every surviving product to use an $I_i$ factor there, by expanding in the basis of the other blocks and using independence. Each such factor has degree at least $d$ by §2.4. Total degree below $dt$ is impossible for a nonzero polynomial.

The nonlinear sampler has $td(h+d-1)+(2dt-1)\lceil\log_2t\rceil$ tape bits. For the affine case replace the first term by $(t-1)h$ and use $D=t-1$ for the selector. Computing the nonlinear messages before selection costs at most $td(d-2+h)$ binary products in the affine bank. A majority group of width $2D-1$ costs at most $D(2D-1)$ products by updating each threshold via $v_j\gets v_j\oplus b(v_{j-1}\oplus v_j)$ in descending order. A binary mux tree on padded messages uses $h(2^{\lceil\log_2t\rceil}-1)$ more. These are explicit upper bounds, not asserted minima. They charge the selector even though the degree test only asks about an implicit cover. The family is uniform even for slowly growing polynomial-time computable $t$ bounded by a polynomial in $h$. In that case no fixed tape degree controls full-span lists in general. For a fixed $t,d$ the upper threshold merely guarantees a polynomial list, not exact reconstruction of the selected branch.

The finite controls recompute ranks on preimages by Boolean evaluation and elimination. They inspect all source seeds for the small widths. The general proof uses neither these counts nor a large unencoded answer chart.
