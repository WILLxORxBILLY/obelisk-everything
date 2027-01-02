# The price of the fourth copy

## Sharp observation theorem

Take an unknown pure real unit ray on the original 16-level carrier. The alternative families are [Master V's two entropy extrema](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fbf4dd3faf0d0507075880881157e4c09632e17f/new/joint-acquisition-frontier/core-concordance-v1/TRIPLE-COPY-ENTROPY-AND-NATIVE-COMPLEX-SECTOR.md#L5-L24), stabilizer and flat. Supply identical independent copies, a fixed grade chart, no description of the ray and one final decision. Pay worst-case error over rays. This reverses the role of the reference in the return experiment.

* Through three copies, optimal guaranteed success is $1/2$ with a fair random decision. Even collective measurements have no uniform advantage.
* Four copies attain **$17/24$** success, both in minimax and in the equal-class-prior game with unknown orientation. There is a single charge test attaining the latter. The minimax test also reads the trace part of a symmetric tensor.
* More generally, let $d=2^n$ with $n\ge4$. For any two pure real rays under unknown full real Clifford orientation, the trace distance of their fourth orbit moments is exactly $|f_1-f_2|/2$. Here $f=d^{-1}\sum_a\langle J_a\rangle^4$. All real pure rays have identical first, second and third orbit moments. The four-copy charge decision attains equal-prior success $1/2+|f_1-f_2|/4$ independently of the orientation. For a general pair the balanced minimax value need not equal this average.

These are finite-sample statements conditional on the supplied tensor copies. The orbit average supplies a hard prior for the lower bound. It implies no occurrence distribution. The full real Clifford promise holds on the original bank because every orthogonal grade isometry and all its signs lift, as verified in [23](../23/Collision.md). On a smaller installed subgroup a better distinction can occur.

## Observable charge and return

For $P=|\psi\rangle\langle\psi|$ put $x_a=\mathrm{tr}(PJ_a)$. Use the split cocycle model $J_{u,v}|i\rangle=(-1)^{v\cdot i}|i+u\rangle$. The operators $J_a^{\otimes4}$ commute, square to identity and multiply exactly as the additive grades. Their joint label $z$ has response $(-1)^{B(a,z)}$ and distribution
$$
 p_z=d^{-2}\sum_a (-1)^{B(a,z)}x_a^4 .
$$
The split quadratic character has Walsh transform $d(-1)^{q(a)}$, by summing over one hyperbolic half first. Skew words have zero expectation on real rays. Consequently
$$
 p_0=f/d,\qquad 1-2\Pr(q(z)=1)=f.
$$
[Core X](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fbf4dd3faf0d0507075880881157e4c09632e17f/new/joint-acquisition-frontier/core-concordance-v1/TRIPLE-COPY-ENTROPY-AND-NATIVE-COMPLEX-SECTOR.md#L7-L24) gives $\mathrm{Var}(t)=(8/27)(f-1/6)$ on the original pure bank. Thus a calibrated **one-bit** fourth-order measurement estimates that geometric variance linearly. Flat gives charge probability $5/12$, stabilizer zero. The [direct control](four.py) uses the flat six-point support $5,7,10,11,13,14$ in split coordinates, a basis stabilizer, an interior ray and a maximally mixed negative control. The maximally mixed state has $p_0=1/256$, below the pure radial contribution $1/96$. Treating mixed as pure would give a negative sector mass.

## Why arbitrary collective measurements cannot improve the average

Here is a small commutant certificate, independent of large character tables. On symmetric fourth tensors split off the radial line and the image of the traceless symmetric second tensors under multiplication by the squared radius. Their orthogonal complement is the harmonic fourth space. Joint labels split into zero, nonzero singular and charged. The trace components lie respectively at zero and nonzero singular, because conjugation on real symmetric matrices has eigenbasis the symmetric monomials. The three remaining projections are the corresponding harmonic parts. All five commute with the real Clifford group.

Write $s=\binom{d+3}4$. The trace on symmetric fourth tensors of a nonidentity fourth-power monomial operator is $\binom{d/2+1}2$. Indeed its eigenvalues on one copy are balanced opposite signs or balanced opposite imaginary units. Extract the coefficient of degree four from $(1\mp t^2)^{-d/2}$. Thus the zero block has rank $(d+1)(d+2)/6$ and each nonzero label has rank $(s-\binom{d/2+1}2)/d^2$. At $d=16$ these are 51 and 15. All five projections are nonzero for the stated range.

To prove exhaustion take an arbitrary commuting matrix on symmetric fourth tensors in ordered tensor coordinates. Invariance under binary quadratic diagonal signs forces the set of indices of odd multiplicity among its eight indices to pair evenly with every degree-at-most-two monomial. Such a set, if nonempty, is exactly an affine three-flat. Indeed translate one point to zero and restrict to its affine span. The evaluation rows of the constant and linear functions form a totally self-orthogonal binary space of dimension one plus the span dimension. Hence the span dimension is at most three. On a space of dimension at most two the tests include every function. On three bits the seven independent monomials have just the full-set annihilator.

For empty odd set the matrix entry therefore depends at most on the multiset of pairs of multiplicities in its two quadruples, and whether four distinct indices make a plane. Those data classify affine orbits by affine independence. For the flat case the split into complementary four-sets is classified by whether the first makes a plane. This leaves **21** coordinates with no imposed transpose symmetry.

## A 16-row upper certificate

A one-bit Hadamard, conjugated by a linear basis change, sends a basis index $x$ to $x$ and $x+u$ with coefficients $(-1)^{\ell(x)\ell(y)}/\sqrt2$ at output $y$, for $\ell(u)=1$. A commuting matrix is unchanged by acting on all eight slots. For each of [16 test entries](hadamard.json), sum the 256 resulting signed orbit coordinates and subtract 16 times the initial entry. The first sixteen columns have determinant $-273593677362757632$. [Integer construction](moment.py) specifies the indexing, entries and determinants from scratch. Only four binary coordinates are used, so the same minor works at every larger dimension. This gives upper dimension five, matching the projections. An attempted four-component description misses the distinction between charged and nonzero singular labels.

Through three copies one can avoid any matrix rank computation. The symmetric sixth moment has just the even multiplicity patterns 6, 42 and 222 under diagonal signs and affine relabelling. Their entry values $a,b,c$ obey $8a=2a+30b$, $8b=4b+12c$ by applying a Hadamard to the constant tuple and then to four zeros and two indices in a disjoint pair. Normalization fixes the sole free parameter. Partial trace gives all lower moments.

The radial projection has weight $3/[d(d+2)]$ on every unit fourth tensor. For the normalized symmetrization $A(T)=\mathrm{sym}(I\otimes T)$, contraction gives $A^*A(T)=((d+4)T+\mathrm{tr}(T)I)/6$. Also $A^*\psi^{\otimes4}=P$. Projection onto the traceless image therefore has weight $6(1-1/d)/(d+4)$. Removing those constants leaves weights with slopes $1/d$, $1/2-1/d$, $-1/2$ as functions of $f$ in the harmonic zero, singular and charged sectors. Orbit averages are scalar on each of the five pieces by the commutant result. Half the sum of absolute mass differences proves the trace distance formula.

## The exact decision and its cost

| Subspace | Rank | Flat mass in 96ths | Stabilizer mass in 96ths |
|---|---:|---:|---:|
| Radial |1|1|1|
| Traceless second image |135|27|27|
| Harmonic zero |50|0|5|
| Harmonic nonzero singular |1890|28|63|
| Charged |1800|40|0|

For the balanced test declare stabilizer exactly on the two noncharged **harmonic** blocks. Each class succeeds with $68/96$. The twirled upper bound is identical, and the projector weights hold on every promised input. In contrast charge alone guesses flat on a hit, stabilizer on a miss. It achieves the optimal equal-prior average but its poorer class succeeds only $5/12$. Another sufficient implementation of the balanced rule can randomize on the common trace part only if it keeps the required balance. Four copies occupy 16 data qubits here. General collective projection and the supply of the copies are separate resources. If fair decision randomness is disallowed, the lower bound against any strategy still holds.

For the charge-only average-optimal rule price each binary read $B(a,z)$ with $q(a)=1$. Exactly **six adaptive reads** suffice and are necessary, even with the whole charged stock. The zero transcript of depth at most five would leave a totally singular perpendicular $W$ of dimension at least three. If dimension four, its perpendicular contains no charged vectors. If three, $W^\perp/W$ is a split plane, whose charged vectors cannot span it. Both contradict the query span. Larger singular dimension is impossible. This generalizes to $n+2$ for split $2n$ at $n\ge2$. Query a basis of a maximal polar-isotropic space on which charge is a nonzero linear functional, taking every basis vector charged. Each remaining affine fibre has affine charge. Its linear part can be read with at most two charged labels since any singular nonzero vector is a sum of two charged vectors (choose a charged orthogonal neighbour in another hyperbolic plane). Moreover an average-optimal detector using only joint-label bits must compute charge exactly because the two twirled masses have strict opposite differences at charged versus every other label.

## The preparation frontier

A nonadaptive linear panel needs all $2n$ independent reads because $q$ has no nonzero period. In the adaptive original bank the [exact enumerator](panel.py) gives a sharper preparation law.

| Newly retained positive products prepared before reading | Minimum worst-case reads |
|---|---:|
|0 or 1|8|
|2 or 3|7|
|4 or more|6|

Each distinct stock is extended by every legal charged sum. Duplicates and already retained labels are redundant. For each stock the depth recursion accepts a monochromatic fibre and otherwise tries every nonconstant partition with one fewer available read on both children. It exhausts 1, 12, 114 and 964 stocks through three additions. [Actual seven-read tree](optimal7.json) and [six-read tree](optimal6.json) are evaluated on all 256 labels. A simpler six-read design uses initial axes $1,8,32,64$. Prepare $3,7,48,176$ by positive sums. [Table](panels.json) gives the last zero, one or two reads and XOR offset on each of the sixteen initial fibres. This calculation uses the original polar chart. It agrees with the split computation by isometry. A commuting multi-copy measurement and classical feed-forward remain necessary permissions.

Related invariant theory includes [Nebe, Rains and Sloane](https://arxiv.org/abs/math/0001038) on Clifford invariants and [Gross, Nezami and Walter](https://arxiv.org/abs/1712.08628) on Clifford commutants and stabilizer testing. The calculation above prices the specific two-extrema game and its original binary panel. No priority claim.
