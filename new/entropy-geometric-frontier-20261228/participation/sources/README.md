# What the turns determine before probabilities enter

[Branch snapshot](../heads.txt) · [Participation](../README.md) · [Foundation sources][spec]

**Which difference must survive?** [F15][f15] tests a specified question on every pair of cases with the same retained record. [F21][f21] makes that question a full row of future answers. Include refusal as an answer when legality is observable. A different future answer then forces different records. A difference only in the description of the past can disappear. [F12][f12] and [the algorithm, steps 1–7][algo] matter here. If a device need only produce *some* permitted next action, its merged histories need a common feasible action with viable successors. Equality of all future rows would generally ask too much.

Two recent tests illustrate the difference.

* The [fresh contact experiment][fresh] requires each new send to use an edge just created. Under that restriction [disjoint infinite futures][first] can force a first choice to survive in a device operating from its record. Positive comparisons alone permit more histories.
* In the [two-seed experiment][reuse], both seed actors carry each active product to the product of its turned inputs on the right. Under that hypothesis, on the product fibre a fixed list of silent actors preserves the original answer. Any list with an active use leaves exactly the distinctions of the four-turn projection. An exceptional first answer can therefore be visible now and lost after one use. This test compares final readings under the same list.

## Sign, dimension and angles

For a positive pair, put $c=a+b$. [F18][f18] fixes $a$ and interchanges $b,c$ under $T_a$. Its action on meanings squares to the identity. Together the three turns generate all permutations of this triangle. [The framework][order] recovers a relative order sign from ordered derivations with the same start items under decision 2. A view or turn must still read it for it to affect participation. [Steps 116–118][lasting] bound what a lasting reading that carries firing from both sides can distinguish. Dependent starts require care with start multiplicities modulo two. An upper bound on available distinctions does not obligate a reader to keep each one.

**Unsigned control.** Represent the three meanings by three unit vectors, with turns permuting them. Every Gram matrix with diagonal 1 and constant off-diagonal $t$ respects the turns. Its eigenvalues are $1+2t,1-t,1-t$. Even requiring independence allows $-1/2<t<1$. At $t=-1/2$ the three vectors span a plane. This representation of the permutation action does not interpret binary addition as real addition.

**Signed result.** Consider a finite set of labels closed under admitted turns. Suppose their comparison profiles against those actors are pairwise distinct. In any real linear realization let the nonzero vectors $v_b$ span the space and assume

$$
U_a v_b=\pm v_{T_a b},\qquad U_a^2 v_b=(-1)^{B(a,b)}v_b.
$$

Then the vectors are a basis. Moreover an invariant positive inner product exists, and every such inner product is diagonal in this basis with one positive scale per orbit.

*Proof.* Fix $b$. For each $c\ne b$ choose an admitted $a_c$ distinguishing their profiles. Apply the following product to a linear relation among the vectors.

$$
\prod_{c\ne b}\frac{I+(-1)^{B(a_c,b)}U_{a_c}^2}{2}.
$$

Every factor preserves $v_b$, and the factor for $c$ kills $v_c$. Each acts diagonally on the spanning family, so order is immaterial. The coefficient of $v_b$ must vanish. Repeat for every $b$. For an invariant inner product, applying $U_{a_c}^2$ to both arguments negates the mixed entry for $b,c$, so it vanishes too. The first turn law equates lengths on each orbit. Conversely any such diagonal form is preserved. ∎

On the active triangle this forces three independent axes and a unique invariant quadratic metric up to scale **within that realization**. Taking coordinate unit vectors, a turn fixing one axis and exchanging the other two with one minus sign realizes the laws. The hypotheses make a substantive difference. All coordinate $\ell_p$ norms for $1\le p\le\infty$ are invariant too. The framework's [square argument][square] uses an associative cancellative multiplication, central sign, signed exchange and preservation of squares. The signed turn on vectors, the involution on meanings and the involutory reply operators of [step 8][replies] act on different objects.

## Which measure follows?

[Step 64][trace] gives a genuine constraint. An odd integer reading invariant under a turn with $U^2w=-w$ satisfies $f(w)=f(-w)=-f(w)$, hence vanishes. When $f$ counts pluses minus minuses this forces balance. [Step 46][actors] likewise forces equality of invariant masses *on a transitive set of actors*. [Step 58][counts] counts things made from the specified start with each ordered positive pair fired once. [The framework distinguishes][inputs] these counts from event frequencies. The [Fisher identity][fisher] computes a coefficient at a given binary law.

For the signed triangle, take the lift that fixes the silent vector on each axis. The turns are quarter turns. Their squares can reverse each named vector and their permutations connect all three axes. Thus the six named oriented vectors form one orbit. A probability on precisely those six points, invariant under the turns, must give each mass $1/6$.

On the entire sphere, angular probability remains undetermined by the signed turns. On its unit sphere in dimension three take normalized area $\sigma$ and set

$$
H=x^4+y^4+z^4,\qquad d\mu_\lambda=(1+\lambda(H-3/5))\,d\sigma,\qquad |\lambda|\le 1.
$$

Each coordinate under area is uniform on $[-1,1]$ by the spherical zone formula, so $\int H\,d\sigma=3/5$. Since $1/3\le H\le1$, these are strictly positive probability densities. Signed permutations preserve them. All have mean zero and second moment matrix $I/3$ by reflection and permutation symmetry. Yet $\int H\,d\mu_\lambda=3/5+\lambda\operatorname{Var}_\sigma(H)$ varies strictly because $H$ is continuous and nonconstant. Thus even complete agreement on quadratic readings leaves different directional laws.
## Exactly what extra motion would force area?

**One additional rotation suffices if and only if it moves some named axis line outside the three.** Here the same Borel probability on the sphere must be invariant under the three quarter turns and the extra proper rotation. There is no assumption on the angle. If it permutes the three lines, it is a signed permutation and all the densities above survive.

For the converse let $G$ be the generated rotation group. The quarter turns generate all 24 proper signed permutations. They generate every permutation of the axes, and their squares give the four diagonal choices of signs with determinant one. Thus the extra rotation gives $|G|>24$.

*The group must be infinite.* Suppose its order is $N$. Consider the two poles of every nonidentity rotation, and partition this finite set into orbits. Let $n_i$ denote the stabilizer order at an orbit representative. Counting pairs of a pole and a nonidentity element fixing it gives

$$
\sum_i(1-1/n_i)=2-2/N.
$$

Every term is at least $1/2$ and less than one. Two orbits would require both stabilizers to have order $N$, impossible for perpendicular quarter turns. So there are three orbits. In increasing order, $\sum 1/n_i>1$ leaves $(2,2,n)$ or $(2,3,n)$ with $3\le n\le5$. In the first case $N=2n$, so at most two poles have stabilizer order at least four. There are already six such poles. In the second case some stabilizer contains a quarter turn, so its order is divisible by four. This leaves $(2,3,4)$, giving $N=24$, again impossible.

*Its closure is all rotations.* Compactness gives nonidentity elements approaching the identity by taking $g_j^{-1}g_{j+1}$ along a convergent sequence of distinct group elements. Pass to a subsequence whose unit axes approach $u$. Powers of these rotations approximate any angle about $u$ by rounding the desired angle divided by the shrinking angle. Conjugation gives all angles about every image of $u$ under proper signed permutations. These axes span three dimensions. Adding $u$ to its half-turn about a coordinate axis isolates a nonzero coordinate for a suitable axis, and permutations move it to every axis. Choose three independent images. The product of rotations about them has invertible derivative at zero angles, since infinitesimal rotations identify linearly with their axis vectors. The inverse function theorem puts a neighborhood of the identity in the closure. Subdividing any rotation into sufficiently small steps completes the proof.

Invariance passes to the closure by testing against continuous functions. Averaging such a function over rotations with normalized Haar measure gives a constant on the sphere. Both the invariant probability and area integrate it to that same constant, proving uniqueness. This criterion requires the extra motion to act on the same directions and preserve the same law. No probability on directions assigns a frequency to a raw packet occurrence without a rule connecting the two.

[spec]: ../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/
[f12]: ../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md
[f15]: ../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md
[f18]: ../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md
[f21]: ../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md
[algo]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/9ea0203c592980a6cfab96628d921b46f5e56571/algorithm-20261223/ALGORITHM.md#L1186-L1224
[fresh]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/6bbd32ebc81cd56094c8c0254668a35af5eada3d/new/open-exploration-20261228/existence/Fresh.md#L5-L9
[first]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/6bbd32ebc81cd56094c8c0254668a35af5eada3d/new/open-exploration-20261228/existence/First.md#L5-L14
[reuse]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8b7c4890c1de73a62151aab075171b43f7ec2f68/new/report-parity/direct/REUSE.md#L66-L75
[order]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/CHAIN.md#L476-L478
[lasting]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/CHAIN.md#L575-L595
[square]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/checks/UnchangedReading.lean#L69-L86
[replies]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/CHAIN.md#L24
[trace]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/checks/UnchangedReading.lean#L7-L16
[actors]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/CHAIN.md#L99
[counts]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/CHAIN.md#L131
[inputs]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/CHAIN.md#L659-L668
[fisher]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/checks/AllSizes.lean#L65-L71
