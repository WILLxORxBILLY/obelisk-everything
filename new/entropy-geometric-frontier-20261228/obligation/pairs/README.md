# Eight tests suffice to refute automatic cyclic reuse

[Main argument](../README.md) · [Passing case with four labels](../closure.log)

Use just **one singleton and seven pairs**. Fix one of the 293 questions and vary its excluded rank by a binary subgroup $H$ of order eight. Take the singleton with exclusion $0$ and its XOR with each of the seven other questions. In the blind reversible experiment these eight tests cannot all update their own cyclic answers after manual interventions. Each test can forget its phase separately.

There are eight tests here because simultaneous translation of excluded ranks commutes with the dynamics, including the manual turns. Thus every singleton is covered by the first test. Every unordered pair $i,j$ is a translate of $0,i+j$. This is a sufficiency bound for a contradiction. We make no claim of a minimum number of tests.

## The finite string theorem

On a finite cyclic clock take a binary mask $B$ and eight nonempty, mutually disjoint binary indicators $D_i\le B$ indexed by $i\in H$. Put $X_i=B-D_i$. The following two demands are incompatible.

1. Every $X_i$ is a rotation of $X_0$.
2. For each nonzero $h\in H$, the words $D_i+D_{i+h}$ are rotations of one another as $i$ varies.

The second demand concerns ordinary sums because the events are disjoint. These sums are exactly the XORs of pairs of singleton answers. The proof only needs equality of Fourier magnitudes in the second demand.

For the application, use any full return. Let $B$ mark the seven selected flats and the selected profile, and $D_i$ its visits of rank $i$ at that profile. The [interruption lemma](../../persistence/README.md#the-consequence-of-forgetting-the-phase) gives both rotation requirements from the eight tests, since changing the initial hidden rank translates every rank on the run. On a common return length equality of primitive cyclic reports gives rotation of the entire words. The singleton rules out an entirely stationary component. The pair test has positive mean $2/|S|$ on each return by the same lemma's permutation count. Hence the profile occurs. All singleton removals have equal size by rank translation, so every $D_i$ occurs. This supplies every hypothesis of the string theorem.

## The plane at one frequency

At a Fourier frequency of the clock write $b,z_i$ for the coefficients of $B,D_i$. Regard complex numbers as real two-dimensional vectors with inner product $\langle u,v\rangle=\operatorname{Re}(u\bar v)$. Set
$$
t_i=b+z_i,\qquad c=2b,\qquad x_i=c-t_i=b-z_i .
$$
All $x_i$ have equal norm by singleton rotation. The off-diagonal Gram entries of $t_i$ are translation invariant. Indeed for $i\ne j$,
$$
2\langle t_i,t_j\rangle
=4|b|^2+|z_i+z_j|^2-|b-z_i|^2-|b-z_j|^2 .
$$
Translation preserves each term by the two demands. The diagonal entries need not be invariant.

**Plane lemma.** There are at most four distinct $x_i$, and identifying opposite vectors leaves at most two. If four occur, each occurs twice.

### Equal diagonal

If the norms of all $t_i$ agree, the entire Gram matrix is invariant. Translations therefore act by orthogonal maps on their span. The map $t_i\mapsto t_{i+h}$ preserves the squared norm of every linear combination, so it is well defined even on dependent vectors. These commuting orthogonal involutions are symmetric and simultaneously diagonalizable. The points are an orbit under sign changes of at most two coordinates.

For $c\ne0$ the distances from both $0$ and $c$ are fixed, leaving at most two points. If $c=0$, more than two points require two independent sign choices. Then the four vectors come in opposite pairs with equal multiplicities, proving the claim in this case.

### Unequal diagonal

If one $t_i$ vanishes, all off-diagonal entries vanish by translation. At most two vectors are nonzero. If there are two, say $u,v$, they are orthogonal. The equality $|c-u|=|c|=|c-v|$ yields $c=(u+v)/2$. Thus the two exceptional $x$ values are opposite.

Suppose now that no $t_i$ vanishes. Write $G$ for their real Gram matrix. For a translation by $h$, let $G'$ be the Gram matrix after relabeling. The difference is diagonal of rank $s$, the number of indices with changed squared norm. It has rank at most four since both matrices have rank at most two. At least four indices are unchanged.

The unchanged vectors before and after translation have identical Gram matrices. Align them by an orthogonal transformation of the plane, extending an isometry of their spans. Every vector then has the same projection before and after onto the span of these unchanged vectors, by off-diagonal invariance and the fixed diagonals there. This span is nonzero. Removing the common projections leaves two Gram matrices of rank at most one with the same difference $G'-G$. Thus $s\le2$. If $s>0$, the unchanged vectors must span a line, since a plane would leave no difference.

Over all seven nonzero translations there are at most 14 ordered pairs with different squared norms. If the norms vary, the only possibility is multiplicities seven and one. Indeed separating a norm class of size $a$ from its complement accounts for $2a(8-a)$ pairs already, and splitting either class further strictly increases the total. For each nonzero translation the six ordinary vectors outside the exchanged exceptional pair span one line. These lines coincide because they share nonzero vectors. Thus the seven ordinary vectors are $u$ or $-u$ for some nonzero $u$.

If they all agree we are done. Otherwise equal distances to $c$ imply $c\perp u$. The exceptional vector has inner product $\pm |u|^2$ with $u$, since a pair consisting of it and an ordinary vector can be translated to two ordinary vectors. It is $\pm u+w$ for $w\perp u$, $w\ne0$ by the exceptional norm. Equal distances to $c$ now give $|c-w|=|c|$. In the perpendicular line this forces $w=2c$. Hence its $x$ value is opposite to one of $c-u,c+u$, finishing the plane lemma.

## Rotations on the clock

Use the primitive period $N$ of $X_0$. It is also a period of every $D_i$, since
$$
D_i=\max(0,X_j-X_i)\qquad (j\ne i).
$$
So $B$ also descends to this clock, and the rotation hypotheses still hold. Write $X_i(t)=X_0(t+m_i)$ with $m_0=0$. Let $L$ be the cyclic subgroup of $\mathbb Z/N$ generated by the shifts $m_i$. Distinct labels have distinct shifts because their removed indicators are disjoint and nonempty.

At every active frequency $k$ of $X_0$ the ratios $x_i/x_0$ are the values at $m_i$ of the character $t\mapsto\exp(2\pi\mathrm{i}kt/N)$, using the negative exponential for Fourier coefficients. By the plane lemma these values come in at most four classes. Their odd-order parts give at most two classes, since taking the odd-order part of a root of unity identifies opposite values.

Write $L$ as the product of its cyclic prime-power factors by the Chinese remainder theorem. For each factor some active frequency restricts to a faithful character on that factor. Otherwise the unique order-$p$ subgroup of that factor would lie in the kernel of every active frequency, giving a nonzero period of $X_0$ by Fourier inversion.

### How many residues on the power-of-two factor?

If this factor exists, the $m_i$ have at most four distinct residues there by a faithful frequency. If it is absent, count one residue. We can rule out four.

Indeed every active frequency faithful on this factor would already distinguish four classes, so it could split none of them, and each class would have size two by the plane lemma. For each $i$ choose its partner $j$ with the same residue. Every such faithful frequency cancels in $X_j-X_i$. All other frequencies present are trivial on the unique element of order two in $L$. Therefore that half-turn fixes $X_j-X_i$, and by taking the positive part it fixes $D_i$ for every $i$.

This would make every faithful frequency of the power-of-two factor vanish on all $D_i$. At such an active frequency all the $X_i=B-D_i$ would have identical coefficients, contradicting four different residues. There are therefore at most **three** residues on the power-of-two factor.

### Odd prime factors can vary only one group at a time

For each odd prime factor of $L$ the shift residues have at most two values by the faithful frequency and the bound on odd-order parts. There must be two because the shifts include zero and generate the factor. These two values split the labels into two classes. Group the odd factors according to their unordered split.

A character nontrivial on one factor distinguishes its two residues. One residue is zero and the other generates that cyclic factor. No active frequency can be nontrivial on two odd factors with different splits. Two different splits into two classes have a common refinement of at least three classes, and character values of distinct prime-power orders can be read off separately from their product. This would violate the bound of two on odd-order parts.

Fix any coset of $L$ in the clock and any value of its power-of-two coordinate. On this slice $X_0$ is a constant plus a sum of functions of the individual odd groups. This follows term by term by finite Fourier inversion, since each active character uses at most one such group. The groups range independently. A binary-valued sum on a product can depend on **at most one** group. If two summands vary, take two values of each giving nonzero changes. At a common starting point both changes must be $+1$ if the value was zero, or both $-1$ if it was one. Making both changes contradicts binarity.

### Contradiction

Among eight labels some three have the same power-of-two residue. Fix a coset and a power-of-two slice on which one of their $D_i$ occurs. The three singleton words restricted to this slice are translates in the odd coordinates of $X_0$ on one common destination slice. Hence their counts agree there. Subtracting each from the same $B$ gives three nonempty disjoint indicators there, so the three singleton words are distinct.

Yet on the destination slice $X_0$ depends on at most one odd group. The shifts on that entire group have at most two values, since all its factors have the same split. This allows at most two distinct words. The contradiction proves the finite string theorem.

The proof uses no averaging law on starts and no clock-size bound. It allows different rotations for every pair test. With only four labels the [earlier construction](../../persistence/circulation.py) passes even all XORs for the subgroup of multiples of 128, as checked by the [subset program](../closure.py). Thus the binary dimension threshold remains sharp for the singleton and pair requirement alone.
