# The least evidence for a target and the first unavoidable loss

[Report 30](../README.md) · [Lean](Capture.lean) · [Lean transcript](lean.log) · [Cycle witness](cycle.py) · [Reconstruction](cycle.log)

## Sharp price of an authenticated site

Take a finite attained experiment with positive weights. For binary sign $X$ and old record $R$ let $U(R)$ be the integrated residual variance. Require that $S$ retain $R$ and determine a specified site or action $A$. Then $J=(R,A)$ is the least resulting partition and
$$
 U(R)-U(S)=[U(R)-U(J)]+E[(m_S-m_J)^2].
$$
The first bracket is the exact price in lost concealment when the joint comparison itself is available. Equality means only that the new posterior descends through $J$. The receipt may include further sign-neutral information. The same equality condition holds for conditional sign entropy. The minimum says nothing by itself about installation of $A$ or authorization to read it. With unnormalized weights, divide the sums by total weight.

Suppose $m_R^2=v$ for a specified squared-magnitude profile $v$ on worlds. Under refinement, $m_S^2=v$ iff $m_S=m_R$. Integrate the squares and use orthogonality. Thus the profile is attainable after authentication iff $U(R)=U(J)$. In particular if a full actor record costs more than a site record, the excess is precisely the squared change of prediction conditional on that site. Zero excess does not force actor recovery. The signed defect itself agrees on the constant unit vector iff the profile is unchanged. Because it acts by multiplication on visible coefficients, this also settles its action on every old coefficient.

These are the formal results from `priced` through `squeezed`. The last proves that every intermediate record retaining the old one preserves the profile whenever the full tape does. A decoder that forgets the old record changes the hypotheses.

## A sharp gap on the counted packet

The [finite maximum](../../receipt/Equilibrium.md) forces active magnitude $55/64$. A positive leaf therefore has ratio $119:9$ or its reverse and size a multiple of 128. At most four distinct labels are possible in one 512-phase address, including any site they authenticate. The two orientations each have 256 rows by balance. Inside a 256-row orientation, a proper new binary site preserving optimality must have precisely 119 agreeing and 9 disagreeing rows. These divisibility and size bounds are in `ratio` through `split_bars_peak`.

Orient the answer so that a given 256-row parent has 238 positive and 18 negative occurrences. Let a captured event pick $p$ positives and $q$ negatives, $0<n=p+q<256$. The exact conditional variance decrease for retaining the event is
$$
 G=\frac{(9p-119q)^2}{4096\,n(256-n)}.
$$
Every further record that authenticates the event costs at least this much. If the determinant has magnitude one then $n$ must be 57, 71, 185 or 199, giving $n(256-n)\le13135$. Larger determinants cost strictly more, since $n(256-n)\le16384$. Hence every nonzero loss is at least
$$
 \frac{1}{4096\cdot13135}.
$$
The event $(66,5)$ attains the bound. The theorem `gap_all_transcripts` extends this to any deterministic transcript on that parent. Just choose a cell where its posterior differs and test membership. No arbitrary splitting or external randomness is allowed here.

This gives a sharp whole-packet corollary. Collapse an optimal record within each address to the orientation of its bias. This costs zero for the current sign. Any refinement that changes the prediction must then incur the bound inside at least one of the sixteen orientation parents, each of probability $1/588$. Thus the minimum positive whole-packet loss is $1/(588\cdot4096\cdot13135)$ when individual phase flags and an address gate are available. Start with two cells per address and split just one by the attaining event. When both the initial orientation and the later split are identical functions of phase at all eight addresses, the sharp price is eight times larger. These rescalings use the counted law.

## Exactly two consecutive fixed captures can preserve the peak

Hold the original sign target fixed. At each consecutive phase retain the output of the same binary reader $Z$ on the advancing packet, beginning at zero. Its previous outputs and the name stay visible. Assume the first capture is optimal. Within each address the reader is balanced. The two-bit record $(Z_i,Z_{i+1})$ has either two or four cells because both margins are balanced. Two cells would mean deterministic alternation or constancy along the orbit. This cannot give the required bias. In fact the actual minus counts on the four phase residues modulo four are $64,64,74,54$ out of 128 each. Any record of period dividing four has magnitude at most $20/128$.

If two captures preserve the optimum there must therefore be four attained cells. A third optimal capture cannot split any of them, by the four-label bound. The next bit would be a function of the current pair. That pair would evolve deterministically around a single orbit of length four, contradicting the residue counts again. Thus no three consecutive captures preserve the maximum.

The upper bound also holds for any finite deterministic reader on a fixed address. Its optimal first partition has two to four cells. Two cells reduce to the balanced binary case already proved. If at least three occur, then the second capture must either increase the cell count to at least four or fail to split the initial partition. In the latter case the labels already evolve deterministically, forming a single orbit of length at most four dividing 512 and therefore of period dividing four. In the former case optimality forces exactly four cells, so the third capture again forces deterministic evolution of pairs. Both alternatives violate the residue bound.

The [witness](cycle.py) takes the four-slide bit and flips it on phase residues modulo 256 in the following set.
$$
 \{16,52,80,97,113,137,140,141,144,149,176,177,216,220,233,237,248,252\}.
$$
Both the original bit and this new reader have binary cyclic rank 259. The replay provides an explicit XOR of 123 translates of the original sign bit, verified on the 512 starts. This is a construction given private restored readings, with no minimal physical cost claim. If all those intermediate answers are themselves public the experiment changes. Each of the four two-capture cells has exactly 119 agreeing and 9 disagreeing rows relative to the first code. In contrast the original seven-axis receipt already fails at capture two. The example uses a supplied choice of reader. A transported reader that always returns the original question can repeat indefinitely.

## Replay and scope

Run `MATHLIB=/path/to/mathlib4 bash replay.sh | diff -u lean.log -` with pipe failure detection. This compiles [the parent budget](../../receipt/lean/Budget.lean) and all 35 new theorems with warnings fatal, prints axiom dependencies, then runs the independent finite control. The two-capture argument and the rescaling to the full packet are mathematical consequences outside Lean. The entropy maximization baseline comes from Report 29. The formal proofs check preservation, the price, count obstruction and sharp conditional gap under the specified finite contract.
