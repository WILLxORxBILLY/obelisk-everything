# 38.1 · Two readings and the price of forgetting the chart

## What is forced

Write $d_k(r)$ for the repaired minimum defined below. Then

* $Q\le32$ if and only if $d_k(28)\le0$ for every $k\ge2$.
* At two copies $d_2(r)=-255\cdot1089/256^2$ for $r\ge2$.
* **If we also impose full input unitary invariance**, the first rejecting order is exactly 1,163, for every $8\le r\le28$. At 1,162 the full two-copy input density can even be fixed to $I/256^2$ while scoring strictly below zero.
* The unrestricted test still accepts through 6,149 at $r=28$ by [§38.3](03-obstruction.md). Thus using full input unitary invariance for the converse would produce a false exclusion of feasible proof states.

## What is supplied

Start from [Integration 37](../report-37/README.md) at e74c17c086. Use the closed 256-dimensional writer, the two actual writes, all optional signed turns, the alternative latest-line and perfect coherent path requests, and only the path owner's specified control. There is no intermediate release, external flag, auxiliary history, shared entanglement or separate decoder per case. We use the common line, finite group and real product reduction of [§34.1](../report-34/01-reduction.md) and actual-support exterior test of [§35.1](../report-35/01-bound.md). Product vectors here are the forced linear test family. They add no legal command.

Take $A,B$ of dimension 16, $D=256$, message $Q$ of dimension $q=32$ and remainder $E$ of dimension $r$. For a sender $V$ write $x=\operatorname{vec} V/16$, $\rho=xx^*$. The exact target is a single unit vector with
$$
 \rho_{AB}=I/D,\qquad
 \mathcal S_A\mathcal S_B\rho_{ABE}=I/D\otimes\rho_E,\quad
 \mathcal S_i=(1+\Gamma_i)/2 .
$$
The first condition is isometry, the second is the retained product test. Compress the actual remainder before using topology. Volume requires $r\ge8$ and the exterior test excludes 29 through 32. Padding to 28 is then legal in a necessary test. Conversely any exact vector in the padded space gives an actual solution upon support compression.

## Minimum repair and proof

Let $F_i$ swap leg $i$ and $K_i$ contract it against the unnormalized Bell vector and reinsert that vector. Put $F=F_AF_B$ and
$$
 P=(F_A+K_A)(F_B+K_B)/4-I/D,\qquad
 L=PF,\qquad H=P F_E=L F_Q
$$
where the last equality holds on symmetric whole pairs. $P$ is the sum of $S\otimes S$ over a trace-orthonormal basis of traceless symmetric-by-symmetric words on $AB$. On two copies of $x$ the expectations
$$
 j=\langle F\rangle-1/D,\qquad p=\langle P\rangle,\qquad c=\langle H\rangle
$$
are respectively the squared input defect, the squared symmetric part of that defect, and the squared retained product defect. This follows by the swap identity applied to the output matrix units for $c$ and the identity for $p$. These numbers are Hilbert-Schmidt comparisons. No error tolerance or law on paths has been introduced.

On any density supported on $\operatorname{Sym}^k(ABQE)$ use its two-copy reduction. Minimize $c$ subject to $j=p=0$. This defines $d_k(r)$. A trace of a higher-order trial remains feasible. An isometry supplies a feasible coherent power. The [quantitative limit in §37.3](../report-37/03-spectrum.md) applies to $c+38j$ and shows that nonpositive scores at all orders force a common zero. In the other direction one solution has $c=j=p=0$ at all orders. In the following countermodels the trial may be entangled across copies. The two readings alone do not enforce identical pure preparation.

### Exact two-copy optimum

The local simultaneous eigenpairs $(F_i,K_i)$ are $(1,16),(1,0),(-1,0)$ for each input. Hence $L$ is strictly positive. The probability weight forced on sign $F=-1$ is $255/512$. In that sign the maximum $L$ is $17/4+1/D$. Since $P=FL$, both signs must contribute equally to the mean of $L$. This proves the lower bound by $H\ge-L$. Use the maximum in the negative sign and choose the positive conditional mean $(255/257)(17/4+1/D)$ by interpolation between $1/4-1/D$ and $17/4-1/D$. Keep $F_Q=-1$ and $F_E=-F$ throughout. Every required eigenspace exists. This proves attainment.

### What an extra symmetry costs

Conjugate the input copies by a common arbitrary unitary on the **whole** $D$-space, averaging over that group. In this restricted calculation let $a,b,g$ be the means of $F,F_Q,F_E$. The input two-site algebra is spanned by identity and swap. The trace and swap trace of $L$ are 18,495 and zero, and for $P$ these numbers are interchanged. Hence
$$
 p=v(a-1/D),\qquad c=v(b-g/D),\qquad v=18495/65535.
$$
Here $F F_Q=F_E$ on symmetric pairs. When $a=1/D$ the entire input pair is maximally mixed. Always $g\le1$.

The least average swap on $n$ sites of dimension $s$, for $n=ms+t$, $0\le t<s$, is
$$
 h_s(n)=\frac{sm(m-s)+t(2m+1-t)}{n(n-1)}. \tag{1}
$$
Indeed the transposition class sum in permutation type $\lambda$ has eigenvalue equal to the sum of column minus row over its cells, by the standard content formula. Moving a box from a longer to a shorter row strictly decreases this sum whenever the length difference is at least two, choosing the extreme equal rows to keep a partition. With at most $s$ rows the minimum has $t$ rows of length $m+1$ and $s-t$ rows of length $m$. This gives (1). Partial trace on permutation-averaged states proves monotonicity. At 1,163, $b\ge2645/675703>1/D$, hence $c>0$ for every invariant trial.

At 1,162, choose that balanced type on $Q$ and the matching type on an auxiliary 32-space identified with a subspace of $ABE$. A jointly symmetric unit vector exists by Schur-Weyl pairing. Twirl the auxiliary space. In swap sign $s=\pm1$ its conditional pair is uniform on the corresponding symmetric or alternating subspace. Its mean swap is $b=97/24983$. Two placements suffice.

1. Place all 32 coordinates in $AB$, leaving $E$ fixed. Then $a=b,g=1$.
2. Place a 16-space in $AB$ and a two-space in $E$. Then
$$
 a=\sum_{s=\pm1}\frac{1+sb}2\frac{2+16s}{32+s},
 \qquad g=\sum_{s=\pm1}\frac{1+sb}2\frac{16+2s}{32+s}.
$$

Use the second placement with weight $4681/8916736$ and twirl $AB$ in both placements. This gives $a=1/D$ and $c=-1587862646415/249156663517970432<0$. Tracing down finishes the sharp threshold proof. These mixtures serve as variational controls only.

## Next irreducible reduction

The actual invariances include real orthogonal changes in each input slot. They do not include arbitrary entangling input rotations. Losing the local charge geometry is exactly what made the apparent rejection at 1,163 possible. The next construction retains that geometry.
