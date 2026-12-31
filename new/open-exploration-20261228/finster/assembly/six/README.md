# 98 · Fifteen local settings, five on the geometric quotient

[FOCUS](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/FOCUS.md#explain-current-state-and-priorities) · [Reuse criterion](../audit/original/Reuse-rigidity.md) · [Aperture](../audit/original/Aperture.md) · [Rank five](../audit/README.md) · [Physical split theorem, 88](../../survivors/fourier/README.md) · [Sparse certificate](Reader.md) · [Positive Gram equivalent](Gram.md)

## 1. What is being assembled

Assume the calibrated unit-preserving symmetric cubic model on **six free binary coordinates** with separated metric in a public orthonormal reference. Promise one of the 32 reusable products, with no further restriction on which frame is lawful. A scalar setting is a triple of comparison directions. Subtract the reference bit by XOR and convert the result to a sign. A table gives the exact real mean of each sign. The question is whether a single probability on the products explains all these means. A k-local fit allows a fresh probability for **each subset of up to k settings**, each fitted simultaneously within the subset. No joint answer frequencies are given.

**Theorem.** For the full menu, a 15-local fit is necessary and sufficient. Fourteen fails. For just the complement-invariant settings, five is exact. These statements concern mean data. A different test with one *common* positive semidefinite matrix uses only identities involving at most four settings, including compatible product identities. [Its proof](Gram.md) establishes unique completion and positivity. A separate Gram matrix per local test would invalidate that conclusion.

The three pair-sum operator tests in the packet certify reuse of a **known candidate tensor** after the basis tests. Here the hidden frame can vary between trials, each trial has a reusable product, and the mean generally has no interpretation as a binary product. These two thresholds answer different questions.

## 2. Geometric quotient of the 32 frames

The reference-subtracted defect descends to the five-dimensional quotient by the all-ones vector. Use the first five standard vectors there. Write an alternating tensor as a ten-bit word c, in lexicographic triple order with bit zero first. A nonconstant reading is
$$ h_m(c)=(-1)^{\operatorname{popcount}(m\mathbin{\&}c)}, $$
where m is the Plücker word of the query triple. Changing the triple basis does not change m. The $31\cdot30\cdot28/(7\cdot6\cdot4)=155$ nonzero decomposable words are exactly the [settings](questions.csv). Repeated or dependent directions contribute the known constant.

The [enumeration](check.py) gives the following first half of the codes, and the other half by XOR with 1023:
$$
 0,\quad 2^j\ (0\le j<10),\quad 75,149,294,568,960.
$$
Indeed the central orthogonal change $I+J_6$ complements every odd column. Its own defect is 1023 by counting the three remaining columns on a distinct triple. Applying it to a frame adds that same defect, since the norms and pairwise products of the reference rows are fixed. Equivalently expand the triple product after adding one to each entry of each row. At distinct indices each pair contribution vanishes, there are three odd row sums and six constant terms.

Let $a_1,\ldots,a_5$ be the last five displayed masks. They are elementary queries on even launch directions. Put
$$ x(c)=(h_{a_1}(c),\ldots,h_{a_5}(c)). $$
Their XOR is zero, any four are independent, and the sixteen complement classes map bijectively onto the even five-sign group. This has an intrinsic description. The even directions in the five-dimensional quotient form a four-space V. The fifteen nonzero elements of $\Lambda^3 V$ are decomposable, since each is the volume of a hyperplane. Their masks are exactly the five $a_j$ and the ten $a_j+a_k$ (binary sums). Thus the geometric quotient is the dual of this four-space of readings, as a set of defect evaluations. The five displayed coordinates select a chart. Specifically $a_j$ is the hyperplane volume on the four of the first five bits omitting bit $4-(j-1)$, with even parity imposed. The displayed order is reversed relative to bit order.

This map is equivariant for permutations of the first five coordinates, fixing the sixth. A reference permutation preserves the reference cubic and permutes these five masks. Even coordinate permutations lift to common unitary conjugations on the five Clifford generators by products of plane rotations. With the same ordered generators odd permutations reverse the central product of all five and cannot be implemented by such conjugation. The coincidence of counts alone would not give this map. The choice of a sixth coordinate and of an actual Clifford readout is declared, not a preferred physical frame.

## 3. Exact price and acquisition

Send the tag x to $X_x=I+\sum x_i\Gamma_i/\sqrt2$ in trace-four notation, physical state $X_x/4$. These are exactly the demicube states. Let $p_x$ be the two frame masses added at x, $d_x$ the first mass minus the second, $m_j$ the means of the fifteen nonconstant even characters in §2. The normalized action of independent draws from this encoding is
$$
 L=.315+10\sum_x p_x^2=.94+\frac{10}{16}\sum_{j=1}^{15}m_j^2 .
$$
The first identity uses the actual [star formula](../../support/codes/README.md), the second Walsh orthogonality. In particular a uniform tag law is equivalent to equality **in this encoding**. All sixteen odd imbalances can vary freely in $[-p_x,p_x]$. With the blockwise splits of 88 one still has $16(L-.94)\ge3\sum m_j^2+2Q_*$. Its ten two-coordinate modes are precisely the ten pair characters. Arbitrary spectra need the additional price constraints of [97](../dual/README.md) and the subsequent reduction.

A retained frame needs four noiseless bits for its tag, five for its full identity. Use four of the five axes and then any odd mask. Cardinality proves both lower bounds. With exact individual means, **15** scalar settings are necessary and sufficient to determine price, **31** to determine the whole law. For price, on complement-symmetric laws fewer settings leave a nonzero signed zero-total direction in the 15-dimensional tag simplex. A small perturbation along it from uniform leaves all answers unchanged but increases price. For the whole law use dimension 31 and rank 32 including the constant as proved below. This argument also works for adaptive choices by following the uniform transcript. There is no assertion of exact mean acquisition from a fixed finite random sample.

In the [declared three-turn circuit](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action/Action.md), each scalar setting on six lanes costs 18 turns, six cancellations, five combining XORs and one reader, plus the known aggregate correction. Four or five direct calls therefore use 72 or 90 turns before loading, renewal, calibration or reversal. These are costs of one construction given legitimate same-resident calls and preparations. The lower bounds are in bits or settings. A resampled product on each of four calls generally loses the tag. For example a uniform tag and a law uniform on three of the four bit coordinates with the fourth fixed by their parity have identical one-bit marginals on those four coordinates. Independent resampling yields the same four-answer law, whereas the respective prices are $.94$ and $1.565$. A copied but consistent frame can reproduce all five answers. No frame-identification cost authenticates an actual port.

## 4. Five local settings for the quotient

There are 75 even masks. Besides the fifteen characters, each of the other sixty is, up to a known sign, $1-2\mathbf1_P$ on an affine two-plane P of the tag space. The [finite certificate](check.py) checks the Walsh support. It consists of the constant and a line of three nonzero characters $u,v,u+v$ with coefficients of absolute value $1/2$. Such a Boolean sign depends only on the two independent characters, with one exceptional out of four values after choosing its overall sign. Fifteen lines occur, with all four cells on each. The lines admit six partitions of the fifteen characters into five disjoint lines. For the identity tag one such choice reads masks $507,759,990,943,893$.

For each tag x select its five cells on one such partition. As functions on a tag z,
$$ \sum_{P\ni x}^{\text{five}}\mathbf1_P(z)=1+4\mathbf1_{\{x\}}(z). $$
Indeed each cell indicator contributes a constant and three characters divided by four, translated to x. Local fits on four settings ensure each plane mean agrees with the unique signed Fourier reconstruction from the character means. Local fits on the five cells force each reconstructed mass to be nonnegative. Conversely no four settings together with the constant span a point indicator, whose Fourier support requires fifteen nonconstant coefficients. Four settings cover at most twelve. This implies the lower example in §6.

## 5. Ten more for the signed difference

The 80 odd readings flip on complement. Restrict them to the first half in §2. They have rank 16. Group their pair sums by equality. The 504 resulting comparisons with the first sum in each group span rank 64, checked by integer elimination and [independently modulo a prime](Reader.md). Thus four-local consistency gives unique real d matching the odd means. At the identity class the following numerator, divided by eight, gives its d from sign means:
$$
 -h_4+h_{21}+h_{31}+h_{55}+h_{454}+h_{73}+h_{618}+h_{896}+h_{932}+h_{1016}.
$$
Here and in linear reconstructions read expectations of these functions. [All 32 formulas](isolation.csv) are checked directly. Orthogonal changes of frame permute scalar queries up to signs by transport of the three arguments and subtraction of the known reference. They preserve complement pairing since every binary orthogonal map fixes the all-ones vector. They act transitively by mapping the reference to each frame.

**Nine cannot isolate one difference.** This is an exact finite computation. A shortest representation of the identity delta uses independent sign columns. Deleting the identity row forces a rational dependence. Clear denominators and divide by the common divisor to obtain an integral relation, with a nonempty set of odd coefficients. Its size is even, since all entries are odd. Express the 80 truncated columns in an integral basis of their column lattice via Hermite normal form. The odd subset XORs to zero in these coordinates. The generator meets the two ordered halves of each possible size and reduces by all 720 permutations of the six letters on the fifteen duads. The reader verifies the symmetry directly, enumerates the dual binary code and proves completeness by its weight enumerator.

| Odd subset size | Candidate subsets | Orbits | Orbits independent before deletion |
|---:|---:|---:|---:|
| 2 | 0 | 0 | 0 |
| 4 | 900 | 7 | 0 |
| 6 | 42,720 | 85 | 6 |
| 8 | 2,353,870 | 3,687 | 591 |

For each surviving representative, extend the column list to nine by all choices. No independent extension loses rank upon deletion. The generator uses integer elimination, pruning dependent prefixes. Every smaller independent list extends to nine by rank 16, and a spanned delta remains spanned. The second reader instead tests for a vertical vector after quotienting by the chosen columns. See [proof of the finite check](Reader.md), [orbit ledger](candidates.csv), [generator](check.py) and [independent replay](replay.py).

## 6. Sharp local-to-global threshold and error

On the 32 frames the even and odd projections of a point indicator are a half tag indicator and a half signed difference. The constant helps only in the even projection. At least $5+10=15$ settings are therefore needed to span one point indicator together with the constant. Conversely each of the two frame weights is $(p_x\pm d_x)/2$, determined by fifteen settings. If all fifteen-local fits exist, §§4–5 give one signed reconstruction, and applying the separate fifteen-setting formulas to their local fits proves every weight nonnegative. Thus one probability explains everything.

An explicit counterexample for fourteen is signed mass $-\eta$ on the reference, $(1+\eta)/31$ elsewhere, with $\eta=10^{-13}$. On any fourteen settings and the constant, the reference column lies in the span of the remaining columns, else a functional would isolate that point. Express the column using an independent subfamily. The coefficients sum to one and are bounded by $15^8$ by Cramer's rule on at most fifteen rows and Hadamard's determinant bound. Replace the reference term by this linear combination. All resulting masses are nonnegative since $31\eta 15^8<1$. The whole table has no positive law by uniqueness. The identical construction on sixteen tags, using $15$ in place of $31$ in the mass denominator, proves sharpness for the five-setting result. These are explicit inconsistent dossiers of means, never actual populations with negative weights.

The exact worst-case amplification of maximum **sign-mean** error into a single reconstructed frame weight on consistent tables is $15/16$. Indeed §4 uses five coefficients of magnitude $1/8$ for p, §5 uses ten of that size for d. To see sharpness perturb p by $5/8$ at the reference tag and $-1/24$ elsewhere. Perturb d by $5/4$ there and $-1/4$ elsewhere. For the even readings the largest absolute change is one on planes through the reference. For the odd readings each restricted sign vector starts with one and sums to 10 or 2, so the change is $5/4-(9\text{ or }1)/4=\pm1$. The first weight changes by $15/16$. Scale both perturbations by any sufficiently small positive factor about the uniform 32-frame law to stay inside genuine probabilities. This is a deterministic conditioning law, distinct from the [protected apparatus leakage](../audit/original/Receipt.md).

## 7. Meaning of the comparison

The [global Gram equivalent](Gram.md) forces the law by spanning all 528 symmetric coordinates after linear reduction. In [Papers Theorem J](https://github.com/WILLxORxBILLY/obelisk-everything/blob/05672c925adaa06309785e6712c9a0bbe0f6f384/new/correspondences/02/Joint.md) the second compatibility condition is extension of binary functional values. For deterministic defect readings take W there to be the span of the 155 masks, $w_i$ the masks, one identity sector map and trivial associator. Then exactly that condition asks whether all bits come from one alternating defect. It allows **all 1,024** words since the masks contain ten coordinate words. It does not force reuse. The twenty basis-only false forms satisfy this extension as well. Here the extra nonlinear restriction selects the 32 products. For mixtures the positive common law is a further problem over the reals. Neither a vanishing associator in the peer construction nor a positive solution here establishes ancestry or execution.

[Checks](check.log) · [reader log](replay.log) · [Gram log](gram.log). Claims on the binary menu assume the unrestricted frame family. On a prescribed physical bank the lawful subset can shrink and the sharp counts need not persist.

[Lean scalar controls](Controls.lean) · [axiom log](lean.log). These check the interpolation arithmetic, stability, signed spike and two dual identities. The finite searches and structural proofs have separate evidence.
