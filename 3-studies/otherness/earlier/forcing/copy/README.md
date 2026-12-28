# Can otherness survive uniform copying?

**It can disappear when copies are fused.** In the existing signed exchange, every fixed multiplicity greater than one erases some distinction between single brackets. This can happen to two charges that the Obelisk v6 otherness table itself declares other.

**Two comparisons suffice to recover everything.** Make a batch of copies, then consider the same batch with one more copy. The original equality holds exactly when both enlarged equalities hold. This is an equivalence within the original exchange system. It requires no assumption that repeated equalities can be divided.

## The question and the convention

The words “charge and otherness” by themselves give no rule for combining copies. To test necessity I used the [existing charge table](../ChargeRefinements.lean) and granted the [signed record construction](../bridges/README.md) and its full exchange

$$
[x+y]+[x-y]\ \longleftrightarrow\ [z+Hx]+[Hy].
$$

Inside a bracket, addition combines records. Outside, it pools separate brackets. $H$ fills a whole slot in both ways or erases each filled slot and reverses the sum. The equality $A\equiv_z B$ means that $A-B$ is an integer combination of exchanges at the fixed label $z$. Cancelling identical terms on both sides is allowed.

Fused copying $L_n$ replaces $[v]$ with $[nv]$ and changes the label to $nz$. Every original proof copies forward because $H$ commutes with copying. The question is whether equality **reflects back**.

## One pair of brackets is enough to decide it

Use the v6 assignment *is* $=Z$, *isn't* $=X$, *both* $=XZ$, *neither* $=0$. The following [reading](NamedCharge.lean) is an example allowed by the rules. Fuse the named charges of the input. When the label's charge is neutral or $XZ$, keep an input charge other than $XZ$ and return neutral otherwise. For all other labels return neutral. The image of $H$ under named fusion consists precisely of neutral and $XZ$.

| Label | First bracket | Second bracket | Readings |
|---|---|---|---|
| *both* | [is] | [both + is] | $Z$ and $X$, other |
| two copies of *both* | [is + is] | [both + both + is + is] | both neutral |

This reading respects **every** exchange at **every** label. On the left, reversing any record preserves its fused charge, so the readings coincide and fuse to neutral. On the right both readings are neutral. Consequently the first pair cannot be equal under the original moves.

The second pair is provably equal under the moves themselves. The identity $[Z'+Hu]\equiv_{Z'}[Hu]$ holds for every label $Z'$ and input $u$. Put $Z'=2z$ and $u=-Hv$. Since $H^2v=-2v$, we obtain

$$
\boxed{[2z+2v]\equiv_{2z}[2v]\quad\text{for every }z,v.}
$$

This settles the reverse implication with the smallest possible nontrivial copy count. [Collapse](ChargeTests.lean#L56) · [Combined counterexample](ResidueCharge.lean#L108)

More generally, every charge-valued reading that pools by v6 fusion and respects the exchange gives the same answer on $v+2x$ and $v$. The [full characterization](ChargeTests.lean#L62) shows that such readings lose all input distinctions on doubled collections at a fixed doubled label.

## Exactly where otherness appears

A second calculation removes any preference among charge names. Group signed collections by whether they differ by an output of $H$. [The resulting four classes](ResidueCharge.lean#L35) are recorded by the parities of the two sector totals, *is* with *isn't*, and *both* with *neither*. Write $\rho$ for this auxiliary charge. It differs from the named v6 assignment above.

For every label with nonneutral $\rho(z)$ the original exchange satisfies

$$
[z+v]\not\equiv_z[v]
\quad\Longleftrightarrow\quad
\rho(z)\text{ and }\rho(v)\text{ are other}.
$$

Thus in this family of comparisons the distinction erased by doubling is exactly otherness. The claim is restricted to nonneutral residual labels. [Proof](ResidueCharge.lean#L90)

The separating rule returns the unused nonneutral charge when its inputs are other, and neutral otherwise. It is the unique nonconstant operation on this table that is symmetric, returns neutral on equal or neutral inputs, and commutes with every permutation preserving otherness. These are explicit conditions on the auxiliary operation. [Classification](ThirdCharge.lean#L90)

## Every fixed factor fails

The obstruction for odd factors uses the full exchange quotient. Set the label to $m$ copies of *is* and compare

$$
[\mathrm{is}+\mathrm{both}]\qquad [\mathrm{is}-\mathrm{both}].
$$

For $m>1$ these are distinct. Their $n$-fold copies agree **exactly when $m$ divides $n$**. Taking $m=n$ defeats every proposed single factor $n>1$. This is a separate witness from the two-charge example. [All factors](EveryFactor.lean#L30)

## What does preserve every distinction?

**Keep the copies separate.** Apply the same exchange to families of records, component by component. Any proof between constant families gives an original proof by looking at any one component throughout. This works even when intermediate families vary by component. No preferred component is needed. Fusing sends every such proof to a valid proof, and some new equalities then become possible. [Projection and fusion](Separate.lean#L63)

**Keep only batches.** For any family of positive batch sizes, fuse within each batch. The combined comparison reflects every original equality if and only if the sizes have no common divisor greater than one. The result covers both a family of separate tests and a joint family of records. [Criterion](Batches.lean#L121)

The proof has a concrete form. Write $D=A-B$. Agreement at size $n$ gives $n^2 D\equiv_z0$ by [descent](../refinement/Whole.lean). At sizes two and three this gives $4D$ and $9D$. Subtract two copies of the first proof from the second and obtain $D$ itself. For general sizes the same argument uses integer combinations of their squares. Any common factor gives a counterexample from the preceding section.

In particular, take any nonempty finite batch and adjoin one fresh copy. [The two-batch theorem](Batches.lean#L136) gives

$$
A\equiv_z B
\quad\Longleftrightarrow\quad
\begin{aligned}
&L_n A\equiv_{nz} L_n B\\[-2pt]
&\quad\text{and}\quad L_{n+1} A\equiv_{(n+1)z} L_{n+1} B .
\end{aligned}
$$

If the original single-copy test is excluded, **two is the minimum number of batch sizes**. Sizes two and three are the first possible pair.

## A forcing test on the lost distinction

Fix one doubled exchange class, that of doubled *is* at the doubled label *both*. Every input in this class has the same retained result. Within the class ask whether the original named reading is other than the reading of *is*. The example gives both possible answers. Consequently no decoder of the doubled class can recover that original charge.

If a fresh trial can be filled independently at each site, the hidden answers give a [Cohen projection](Blind.lean) using the [existing forcing result](../Cohen.lean). Any finite assignment can be extended to meet any given countable families of dense requirements on the trials and answers, with an answer sequence different from every sequence on a supplied countable list. All doubled results stay fixed. Independent trials are an extra hypothesis for this amplification. The finite obstruction requires only one comparison.

## Implication for reconstruction

The [earlier stable equality](../refinement/README.md) accepts a proof at **some** common refinement and exactly removes the distinctions killed by repetition. The two-batch criterion recovers the finer original equality, including those distinctions. It cannot replace the extra identification used to reach the rational quotient. A physical interpretation still has to justify which distinctions an observation should preserve.

## Replay

The [verification script](check.sh) rebuilds in a temporary directory against a built v6 checkout. The [main replay](main-replay.txt) checks 91 modules through the batch theorem. The [supplemental replay](check.txt) rebuilds the eight study modules including the Cohen application and its two local entry modules against the previously built dependencies. The script runs both results in one pass.

    bash forcing/copy/check.sh /path/to/obelisk-v6
    (cd forcing/copy && shasum -a 256 -c SHA256SUMS)
