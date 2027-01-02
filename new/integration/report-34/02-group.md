# 34.2 · The hidden register cannot follow the incidence defect

## What is forced

**Lemma.** For the group in §34.1 there is a finite subgroup projecting onto $S=\Omega^+_8(2)$ whose front contains all Pauli conjugations independently of the hidden action. Its hidden representation on $\mathbb C^{16}$ is trivial or consists of eight trivial dimensions and one self-dual degree-eight representation of a central cover of $S$. In particular its fourth mixed tensor power has no inflated constituent of degree 50. This includes arbitrary continuous choices of the eight hidden gates.

## What is supplied

Use standard compact Lie group facts on maximal tori, Sylow and Schur–Zassenhaus, Clifford theory for normal subgroups, the Schur cover, and the ordinary [ATLAS character data for the simple group](https://www.math.rwth-aachen.de/~Thomas.Breuer/ctbllib/ctbltoc/data/O8%2B%282%29.html). Here GAP calls the **simple** group O8+(2), order 174,182,400, and the universal central cover 2^2.O8+(2). The full binary orthogonal group has twice the simple order. We use simplicity and the standard Schur multiplier $C_2^2$. The [GAP extract](extract.g) and [replay](turns.py) identify the particular low-degree and tensor-product facts being used. These group-theoretic inputs are independent of the Obelisk axioms.

## Minimum repair and proof

### The visible action has no complement to the signs

The F18 turns on the eight source axes generate every charged axis by conjugation, with breadth counts $8,12,24,32,32,12$. Their transvections generate $O^+(8,2)$ as in [Report 31](../report-31/01-source.md). The signed projective lifts $\widehat T_a$ satisfy $\widehat T_a^2=G_a$ projectively and act by the corresponding transvections on Pauli addresses. Two lifts in the full projective normalizer with identical action on addresses differ by a Pauli. Indeed their ratio changes each word at most by a sign. The signs form a character, all characters come from the nondegenerate pairing and the words span all matrices. The translation group is the elementary abelian group $F$ of size 256. As an $S$-module it is irreducible since the two orbits of nonzero addresses are the singular and charged sets, and each spans. This is checked under even products of the original turns.

A subgroup of the front projecting onto $S$ therefore contains $F$ or is a complement. Here is a native-grade obstruction to the second possibility. The first independent pairwise perpendicular charged four-tuple in the source enumeration is
$$
                (a,b,c,d)=(1,7,8,97),\qquad e=a+c+d=104 .
$$
All five directions are charged and pairwise perpendicular. The last three have pairwise independent images modulo the first two. These are 8-bit grade addresses, with addition by other.

In a complement the lift of $T_a T_b$ has form $G_w\widehat T_a\widehat T_b$ and must square to the identity. The two standard lifts commute, so the square label is
$$
        a+b+B(w,a)a+B(w,b)b.
$$
Hence both comparisons are one. For any two distinct $u,v$ among $c,d,e$, the lift of $T_u T_v$ with offset $z$ must commute with this lift. Its commutator condition is
$$
 B(w,u)u+B(w,v)v=B(z,a)a+B(z,b)b .
$$
Independence forces all four coefficients zero. Using all three pairs forces $B(w,c)=B(w,d)=B(w,e)=0$, contradicting $a=c+d+e$. In [Offsets.obl](Offsets.obl), $X$ is the ordered list of 256 offsets. The three readings are the last three comparisons. The target is $B(w,a)$. Any two leave a collision, while the three force zero on their common zero fibre. This is the least repair among these three readings. The required one is impossible. This use of F8, F12, F15 and F18 distinguishes the signed order from its unlifted action.

### A finite supplement without assuming a finite hidden implementation

Let $G$ be the compact subgroup over $S$. It is a compact Lie group by closedness in a finite-dimensional matrix group. For a maximal torus $T$ of its identity component, $N_G(T)$ meets every component by conjugacy of maximal tori, and $N_G(T)/T$ is finite. In an extension of a finite group $D$ by a torus one can lift $D$ by a finite subgroup. Indeed take a section, with additive torus cocycle $c(g,h)$. Summing the cocycle identity in the last argument gives
$$
 |D|c(g,h)=g b(h)-b(gh)+b(g),\qquad b(g)=\sum_k c(g,k).
$$
Subtract a chosen $|D|$-th root of $b$ from the section. The new cocycle takes values in finite $|D|$-torsion. The section times that torsion is a finite subgroup.

Take an inclusion-minimal finite supplement $H_0$ onto $S$ inside it. Every proper normal subgroup maps trivially, and $H_0$ is perfect. Its kernel lies in the Frattini subgroup because no proper subgroup can supplement it. In particular the kernel is nilpotent. Directly, the normalizer in $H_0$ of each Sylow subgroup of the kernel supplements the kernel by the Frattini argument, hence equals $H_0$.

### Why small components are projective representations of the simple group

The common invariant line is trivial on the perfect group. Consider any remaining nontrivial complex irreducible constituent, with faithful image $M$ on dimension $n\le15$. Its kernel in $H_0$ is proper normal, so $M$ still maps minimally onto $S$. Let $K$ be that kernel in $M$. Then $Z(M)\subseteq K$ and $K$ is nilpotent. For each normal subgroup of $M$ the constituent restricts isotypically. Otherwise $M$ acts transitively on between two and fifteen isotypic components, with nontrivial image still surjecting onto $S$. This is impossible since $|S|$ has 2-part $2^{12}$ whereas $15!$ has 2-part $2^{11}$.

Suppose $K/Z(M)$ is nontrivial. Choose inside its center a minimal nonzero $M$-normal subgroup, with preimage $A$. Then $A/Z(M)$ is elementary abelian of some prime order exponent $p$. Its commutator pairing into scalar $p$-th roots is nondegenerate. Indeed the radical lifts to $Z(A)$, an abelian normal subgroup acting by scalars by isotypy. Thus the quotient has dimension $2a$ over $\mathbb F_p$. Its $p^{2a}$ representatives are trace-orthogonal because conjugation multiplies any nonscalar representative by some nontrivial phase. Hence $p^a\le n$. The action of $M$ on this quotient maps to $\operatorname{Sp}(2a,p)$. For $p^a\le15$ every such group is smaller than $S$ (the largest is $\operatorname{Sp}(6,2)$ of order 1,451,520). A nontrivial image would still surject onto $S$, so the action is trivial. The remaining action on $A$ is by central characters of $A/Z(M)$, an abelian group. Perfection kills it. This contradicts nontriviality of $A/Z(M)$.

Thus $K=Z(M)$. The faithful image is perfect, so this is a central quotient of the universal cover. Its only nontrivial irreducibles below dimension sixteen have degree eight. There is room for at most one because of the common line. This proves the representation assertion.

### Two independent comparisons

First the kernel over $S$ acts on the hidden space through an abelian group. Its image in the projective front is the full $F$ by the no-complement proof. Commuting this kernel with $H_0$ kills the hidden action since its image is central there. The front image becomes $[F,S]=F$ by irreducibility. This gives the required independent signs. It does not require that the actual hidden unitaries be Clifford.

Second, the nonzero singular points number 135. In either ruling of 135 maximal singular spaces let $M_0$ be the point versus space incidence matrix. Every row and column sums to 15. The joint finite check gives
$$
 C=9 M_0-\mathbf1\mathbf1^t,\qquad CC^tC=2916 C,\qquad
 \operatorname{Tr}(CC^t)=50\cdot2916 .
$$
Thus the centered columns span an invariant 50-space. It has no fixed vector by transitivity on points and centering. The smallest nontrivial ordinary irreducible degree of $S$ is 28. Therefore this space is irreducible. This explains why only 50, not the other constituents of the point action, matters.

For each of the three degree-eight characters $\chi$ of the universal cover the recorded entries are real and
$$
  \langle\psi_{50},\chi^j\rangle=0\qquad (0\le j\le4).
$$
The calculation uses all 143 conjugacy classes weighted by their actual sizes. The unique degree-50 character is inflated from $S$. [The exact integer check](inputs/characters.json) is reproduced from the stated library by the extraction script. Hence the fourth mixed tensor power of the hidden action misses the incidence constituent, even after allowing every trivial summand. This completes the lemma.

## Next irreducible reduction

The missing constituent is specific to these four moments and this representation budget. There is no assertion that all high moments decorrelate, or that an enlarged register with a second nontrivial block has the same property.
