# Positive comparison certificates for a nondegenerate alternating law

**Dec 31, 2026.** Written proof and independent exact finite verification. No claim of external novelty, Lean formalization, physical acquisition, or autonomous enactment.

## Exact theorem

Let $V=\mathbb F_2^{2t}$ with disclosed coordinates, $t\geq 1$. Let the unknown law $B$ be any nondegenerate alternating bilinear form on $V$. A scalar receipt consists of a labelled pair $(u,v)$ and its sound outcome $B(u,v)$. A certificate determines the law if there is exactly one nondegenerate alternating form compatible with its equations. Only these equations and the stated prior promise count as evidence; no extra information about the choice, scheduling, history or metadata of the queries is granted.

For every target law, the minimum number of such receipts is
$$
\boxed{\binom{2t}{2}-t=2t(t-1).}
$$
Moreover a minimum certificate can contain only **positive** receipts (all outcomes 1). This is a verification certificate for the appropriate actual labelled receipts, not an adaptive acquisition algorithm for an unknown form.

## Lower bound

An alternating binary form has $N=\binom{2t}{2}$ independent coefficients. Each scalar comparison imposes a linear equation, including a negative comparison. With fewer than $N-t$ receipts, the nonempty affine space of compatible coefficient arrays has dimension $k>t$. Its nondegenerate forms are precisely those for which the Pfaffian of the alternating matrix is 1. Over the binary field the Pfaffian is a degree-$t$ polynomial, with square equal to the determinant.

After substituting affine coordinates for the compatible coefficient arrays, the resulting polynomial has degree at most $t<k$. The sum of its values over $\mathbb F_2^k$ is zero in $\mathbb F_2$: each monomial omits at least one variable and hence occurs an even number of times. The number of compatible nondegenerate laws is even. Since it includes the target, it is at least two. This proves the bound even if negative outcomes are allowed. It applies to a fixed transcript of an adaptive procedure provided its other decisions convey no additional information about the unknown law.

## Attainment using only positive receipts

Every nondegenerate alternating form in even dimension over $\mathbb F_2$ admits a symplectic basis: choose a nonzero vector and a partner pairing to 1, take their orthogonal complement, and iterate. Work first in the resulting standard coordinates with adjacent paired axes. Transport the certificate to the original disclosed coordinates by the inverse basis change. This is a mathematical existence argument for a certificate of a target law, not an assumption that the observer or compiler can find the unknown basis or create physical ports.

Divide the coordinates into disjoint four-dimensional blocks, and a final two-dimensional block if $t$ is odd. For each four-dimensional block, interpret the integers $1,2,4,8$ as the coordinate bit weights. Include four positive pairs:
$$
(2,3),\quad(6,7),\quad(9,11),\quad(11,12).
$$
In coefficient order $(12,13,14,23,24,34)$, denote the six entries by $a,b,c,d,e,f$. The four receipts give
$$
a=1,\quad a+b=1,\quad a+e=1,\quad b+c+d+e+f=1.
$$
Hence $b=e=0$, $f=1+c+d$. If this block is nondegenerate then $af+be+cd=1$, equivalently $c+d+cd=0$, whose only binary solution is $c=d=0$. This fixes the standard four-dimensional form.

It remains to force all comparisons between blocks to zero without recording any negative encounter. For each ordered pair of different blocks $I<J$, the first is four-dimensional. Its independent endpoint vectors $u=2,3,6,9$ are already certified to pair positively with the corresponding companions $v=3,2,7,11$. For every such $u$ and every coordinate basis vector $w$ in block $J$, include the sound positive comparison $(u,v+w)$. In the target law the cross-block part vanishes, so this is positive. In any compatible law,
$$
1=B(u,v+w)=B(u,v)+B(u,w)=1+B(u,w),
$$
forcing $B(u,w)=0$. These conditions force the entire cross-block bilinear map to vanish. The compatible form is now block diagonal; its global nondegeneracy implies each block is nondegenerate. The four-receipt argument fixes every four-block. A two-dimensional alternating nondegenerate block has its one coefficient equal to 1, requiring no additional receipt.

If the block dimensions are $d_i\in\{4,2\}$, the number of receipts is
$$
\sum_i\left[\binom{d_i}{2}-d_i/2\right]+\sum_{I<J}d_I d_J
=\binom{2t}{2}-t.
$$
Every receipt is positive, and every compatible nondegenerate form equals the target. This proves attainment for all ranks, including $t=1$ where the prior promise already determines the law.

## Independent check

The construction was independently checked by exact binary elimination and enumeration of every affine-compatible form for each even dimension from 2 through 20. Matrix rank, rather than the Pfaffian formula, tested nondegeneracy. The code in [verify.mjs](verify.mjs) reproduces the calculation; it uses BigInt bit vectors and no external packages. Run `node verify.mjs`. [Exact table](counts.tsv).

| Dimension | Coefficients | Positive receipts | Compatible coefficient arrays | Nondegenerate |
|---:|---:|---:|---:|---:|
| 2 | 1 | 0 | 2 | 1 |
| 4 | 6 | 4 | 4 | 1 |
| 6 | 15 | 12 | 8 | 1 |
| 8 | 28 | 24 | 16 | 1 |
| 10 | 45 | 40 | 32 | 1 |
| 12 | 66 | 60 | 64 | 1 |
| 14 | 91 | 84 | 128 | 1 |
| 16 | 120 | 112 | 256 | 1 |
| 18 | 153 | 144 | 512 | 1 |
| 20 | 190 | 180 | 1024 | 1 |

## Why this matters to Obelisk

- Dec 21 Force: a comparison is determined when every admissible law compatible with the record agrees. Without the nondegeneracy promise the linear row-span condition alone applies, and a full law needs $N$ independent scalar equations. The Pfaffian constraint makes $N-t$ sufficient and necessary here.
- [Claude Silence.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/455a8bb6f24ed5fdbf2d72b9a00a79de0d7efbb6/framework-20261223/checks/Silence.lean) supplies a contrasting all-and-only-others creation contract. Here selected observed positive creations, when authenticated as positive comparisons, suffice to infer negative comparisons under a geometric promise without a global completion flag.
- [Origin Report 27](https://github.com/WILLxORxBILLY/obelisk-everything/blob/881a2b3a42c589f7e8ca36112de04ee4f8dc26b1/new/relational-origin/REPORT-27.md) proves the separate obstruction to finite pointwise certification of global completion in an active world. Our certificate determines a law, **not the occurrence history**. A missing positive encounter may be unissued or erased. Knowing the law does not decide which.
- [Observer Reports 27–29](https://github.com/WILLxORxBILLY/obelisk-everything/tree/bc16d7c3bbb08ddf9fd15c9e73d968c6aeea20f1/new/observer-composition) distinguish representability, acquisition and physical execution. [Weighted acquisition theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/59e05119b45d61db4cd4e2669aab6ebc904e1f6e/new/paper-frontier/PRICE.md) solves a different known-law, affine-population interrogation problem. Connecting it to acquisition of unknown-law certificates is an open target.

No extra assumption about actual named port availability, receipt authentication, closure under composition, clocks, or compulsory firing is derived. Coordinates and nondegeneracy are supplied; suitable labelled positive receipts must actually be available. Receipt count is not a persistent-bit count. The content of labels and physical controls must be charged under the particular operating model.

