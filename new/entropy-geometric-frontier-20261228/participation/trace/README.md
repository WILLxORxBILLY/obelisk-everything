# Which readings survive another actor?

[Participation](../README.md) · [Lean](Center.lean) · [Exact finite controls](check.py)

A distinction can remain available to an interaction even when every unchanged reading gives it zero. A stronger result holds if a reading must stay unchanged when the repertoire grows. **Every new independent comparison against the old silent space forces one bit of balance among its sectors.** These are sectors of a signed algebra. An event may occur many times, once or never without affecting that calculation.

## Premises and scope

The [framework's step 64][unchanged] proves the zero rule from an odd reading and a signed turn whose square reverses a word. Its [Lean source][oldlean] takes invariance as a hypothesis. The [order decision][order] distinguishes the sign in a derivation from reading that sign. [Step 90][schedule] separates things made from their schedule. Here is the converse and an extension test under explicit algebraic conditions.

Take a finite binary comparison space with symmetric alternating additive $B$. Let $W$ be the subspace of labels in the algebra under study, and $A\subseteq W$ the actual actors required to preserve the reading. Working with a subspace of words, a linear reading, and an associative signed product is conditional. A firing-only menu might omit some products. Unless a probe is available, its equation cannot be imposed. No assumption here makes all elements of $W$ legal actors.

Use linearly independent basis words $U_x$, identity $U_0$, and multiplication

$$
U_xU_y=c(x,y)U_{x+y},\qquad
c(x,y)=(-1)^{B(x,y)}c(y,x),\qquad c(x,y)\ne0 .
$$

The first theorem needs only these multiplication coefficients in characteristic zero. For positivity below take a complex unitary realization, meaning an associative normalized unit-modulus cocycle and $U_x^*=U_x^{-1}$. No matrix size is chosen. A representation imposing extra identifications among central words can discard sectors. Real signed words are treated separately below. None of these scalar extensions is a new Obelisk rule.

## 1. All unchanged coefficients

Write $t_w=\tau(U_w)$ and normalize $t_0=1$. The following two tests are equivalent.

1. $\tau(U_aU_x)=\tau(U_xU_a)$ for every $a\in A,\ x\in W$.
2. $t$ is supported on $K=W\cap\langle A\rangle^\perp$.

Indeed, set $x=a+w$. The two products have label $w$, and their ratio is $(-1)^{B(a,w)}$. A minus forces zero and a plus imposes no equation. This is also an exact converse for signed turns that fix each silent basis word and square to minus on every other word. Invariance implies the zeros, and any moved word goes to a signed multiple of another word still seen by the same actor, so both read zero. The test only needs the signed turns in that case.

There are $|K|-1$ free scalar coefficients. If $A$ spans $W$, the surviving space is the radical $R=W\cap W^\perp$. The only normalized cyclic reading when $R=0$ is $\tau_0(\sum x_w U_w)=x_0$. Even then,

$$
\tau_0(X^*X)=\sum_w |x_w|^2,\qquad \tau_0(U_v^*X)=x_v .
$$

Thus every coefficient is recoverable with its matching probe if admitted. A vanishing first reading need entail no loss of the distinction. Equal norms here follow from $U_w^*U_w=1$.

For arbitrary $A$, positive readings satisfying test 1 correspond exactly to states on the subalgebra of $K$. Restrict in one direction. Conversely drop all coefficients outside $K$ before reading. To see positivity, write $X=\sum_g U_g X_g$ using one representative per coset of $K$ in $W$ and $X_g$ in its subalgebra. Discarding outside terms from $X^*X$ leaves $\sum_g X_g^*X_g$. This argument also extends a state by zero from **any** subgroup. The algebra of $K$ need not be commutative.

## 2. All tracial states and their effective geometry

Assume $A$ spans $W$. A word commutes with everything exactly on $R$. Comparing coefficients under conjugation proves that the center is precisely the span of its words. Rephase a basis of these commuting unitaries to square to one, then form their products $Z_r$. They satisfy $Z_r^*=Z_r$ and $Z_rZ_s=Z_{r+s}$. The phase choice merely permutes the sector labels. For each sign character $\chi$ of $R$ put

$$
P_\chi=|R|^{-1}\sum_{r\in R}\chi(r)Z_r .
$$

A nontrivial character sums to zero by translation across a negative value. This gives orthogonal central projections summing to one, with $Z_rP_\chi=\chi(r)P_\chi$ and $\tau_0(P_\chi)=1/|R|$. Every positive normalized trace therefore has, and is uniquely specified by,

$$
p_\chi=\tau(P_\chi)\ge0,\qquad \sum_\chi p_\chi=1,\qquad
\tau(Z_r)=\sum_\chi p_\chi\chi(r).
$$

Conversely $\tau_\chi(X)=|R|\tau_0(P_\chi X)$ is positive by applying $\tau_0$ to $(XP_\chi)^*XP_\chi$ and is cyclic by centrality. It has unit mass on that sector. The mixtures $\sum p_\chi\tau_\chi$ realize the entire simplex by section 1. This proves sufficiency without a probabilistic assumption on a sequence of acts.

Choose $g$ once per coset of $R$. The words $U_gP_\chi$ span by character inversion and are orthogonal under $\tau(X^*Y)$ with squared norms $p_\chi$. Distinct cosets give zero by section 1 and distinct sectors by orthogonality of projections. The dimension after quotienting out zero norm is

$$
|W/R|\cdot|\{\chi:p_\chi>0\}|.
$$

Hence faithfulness requires every sector to survive but permits arbitrary strictly positive masses. In a single surviving sector a change $g\mapsto g+r$ amounts to a known scalar. Across several sectors the relative sign can still matter.

## 3. Keeping the same reading under new participation

Let $W\subseteq W'$ with a consistent product on both, and require full cyclicity on both. Put $R'=\operatorname{rad}W'$, $S=R\cap R'$. An old tracial state extends to the larger algebra **if and only if** its coefficients vanish on $R\setminus S$. Necessity follows from section 1 on $W'$. For sufficiency extend by zero outside $W$. The coset proof gives positivity, and the remaining support lies in $R'$, which gives cyclicity. No extension is promised by mere availability of a larger repertoire.

Let $D$ be the subgroup of characters of $R$ generated by $r\mapsto(-1)^{B(a,r)}$ for the new actors spanning $W'$ together with $W$. Then $S$ is their common kernel. The extension condition is equivalent to

$$
p_{\chi\delta}=p_\chi\quad(\chi\in\widehat R,\ \delta\in D).
$$

Indeed translating a mass vector by $\delta$ multiplies its character moments by $\delta(r)$. Inversion equates the vectors exactly when every moment seeing a minus vanishes. For $k=\dim D=\dim R-\dim S$ the masses are constant on blocks of size $2^k$. If $q$ is the vector of block totals, direct substitution in base-two Shannon entropy gives

$$
H(p)=k+H(q).
$$

The zero blocks contribute zero. Each bit refers to **independent** visibility of an old radical direction. A repeated actor forces no further balance. Every $q$ is possible by the extension proof. Hence these tests force the old complex trace to $\tau_0$ exactly at full rank, requiring at least $\dim R$ new single actors and attaining that count if their available restrictions span the dual. This is an entropy of central readings.

For one new $a\notin W$ there are two cases.

* If $B(a,r)=1$ for some $r\in R$, every $a+w$ remains visible to $r$, so $R'=R\cap a^\perp$ and its dimension drops by one. The trace extension is unique if possible, since every surviving word is old.
* Otherwise $B(a,-)|_W$ annihilates $R$. The map $w\mapsto B(w,-)|_W$ has kernel $R$ and image the whole annihilator by dimension. Choose $w$ with the same functional. Then $a+w$ is silent to $W$ and to $a$ because $B(a,w)=B(w,w)=0$. Thus $R'=R\oplus\langle a+w\rangle$. Every old trace extends, with arbitrary splitting of each old mass between the two new sectors after compatible rephasing.

**Real qualification.** For $c=\pm1$ and a real normalized positive reading with $\tau(X^*)=\tau(X)$, skew words read zero already. On $R$ the square sign $\epsilon(r)=U_r^2\in\{\pm1\}$ is a character because the words commute. A rephasing has $\overline{Z_r}=\epsilon(r)Z_r$ under conjugation of scalars fixing the real words. Thus conjugation interchanges $\chi$ and $\chi\epsilon$. Complexification of a real symmetric positive reading is positive since the cross terms on $(X+iY)^*(X+iY)$ cancel. Conversely a conjugation-invariant complex state restricts to a real one. The real simplex is exactly the masses constant on those pairs. Uniqueness already holds if $\ker\epsilon=\{0\}$, including one skew radical generator. Under enlargement count only independent tests modulo $\langle\epsilon\rangle$ for **additional** balance. This qualification relies on symmetry under star.

## 4. Small controls and the measure question

Start with one central involution $Z$ and masses $(3/4,1/4)$. The trace reads $Z$ as $1/2$, is faithful, and cannot extend unchanged when a new word anticommutes with $Z$. Equal masses extend uniquely. A commuting independent word instead allows arbitrary splitting. If $Z$ is the rephasing of a real skew generator, the unequal example is complex only.

On a single nondegenerate binary pair the trace is unique. Even if two reusable actor choices $a,b$ are always enabled, the repeating lists $ab$ and $aab$ visit them in different proportions while every signed conjugation preserves that same trace. This control concerns the menu admitting both lists. A rule restricting lists or counting an actual occurrence pool would need its own proof. Neither the algebraic norm nor the forced sector balances select a frequency ratio for flat versus curved events.

## 5. A stronger obstruction for the archived packet

In the complex model, $k=9$ forces 512 equal sector masses within each nonzero block. Two sectors in a block have ratio one. Two sectors in different blocks have a free ratio. A ratio of 512 to one between disjoint **sets** needs a separate identification of those sets. For subsets $F,C$ of sectors and a proposed ratio $m$, $p(F)=m p(C)$ for every extendible reading if and only if $|F\cap Q|=m|C\cap Q|$ for **each** block $Q$. Test one block at a time and use linearity for the converse.

**Even arbitrary exhaustive projective readings cannot force the archived raw law.** Take an orthogonal family of projections in the old word algebra summing to the identity, one per raw answer. The trace $\tau_0$ is always extendible. For any projection $P$, left multiplication by $P$ on the full algebra is idempotent. Each of its $|W|$ diagonal entries in the word basis equals $\tau_0(P)$, because only the identity label keeps the column label. Thus

$$
\tau_0(P)=\operatorname{rank}(L_P)/|W|.
$$

Every such probability is dyadic. The [archived packet](../../necessity/README.md) has 286 flats and 4096 signed curved answers. Equal mass within each class and 512 times more per flat would give each signed answer

$$
1/(286\cdot512+4096)=1/150528=1/(2^{10}\cdot147).
$$

This fails the dyadic test. Even the two exhaustive class totals would have to be $143/147$ and $4/147$, so merging outcomes cannot rescue that claim. This proof also works for the real signed algebra and requires no representation theory. It obstructs a universal deduction from these trace and projective hypotheses. It does not rule out specially chosen sector masses, a different algebra of event addresses, conditioning on a proper subset, or an independently forced schedule. General positive effects could simply insert any desired numbers as multiples of the identity. The missing step is a derivation of the event readout and its measure.

## Verification

[Center.lean](Center.lean) proves the coefficient equivalence, uniqueness criterion, existence of the unit-coefficient reading, the radical cut for one detecting actor, the scalar extension criterion on nested live spaces, and the character cancellation, inversion and balance lemmas for distinct binary characters. The algebraic positivity, sector, entropy, real, and positivity-preserving extension arguments are written proofs. [check.py](check.py) independently checks both split and quaternion sign conventions on two binary pairs, all 67 live subspaces, each actor subspace, all one-actor enlargements and the indicated small integer mass vectors. It checks the products of the central projection numerators and their conjugates explicitly. Gaussian integer arithmetic stays inside the exact range of binary doubles. These are finite algebra controls, with no claim of a firing menu.

Run `bash replay.sh` with the prepared pinned `MATHLIB` and `python3 -I check.py` in this directory. [Lean log](lean.log) and [finite log](check.log) each matched a second run.

[unchanged]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/CHAIN.md#L159-L164
[oldlean]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/checks/UnchangedReading.lean#L1-L18
[order]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/CHAIN.md#L476-L478
[schedule]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/CHAIN.md#L333-L340
