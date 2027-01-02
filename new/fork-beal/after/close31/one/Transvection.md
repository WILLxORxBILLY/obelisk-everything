# A missing direction can move the coupled word

[Deletion](../Delete.md) · [Three-site tests](README.md) · [Rank-one obstruction](../../rigid30/one/README.md) · [All 210 maps](trans.py)

**Proposition.** Take p≥1 singletons and one coupled block, k=p+2. Suppose the extra pair h has both rows independent on the coupled block. Each singleton is inactive or contributes along the same line, and at least one contributes. If a (k+1)-product decoder through these 2k+2 readings with affine correction has raw rank 2k+1, its kernel in reading coordinates is exactly the singleton residual line.

Work over the binary field. As in [Report 30](../../rigid30/Profiles.md), the independent paired inputs are x,y in Γ={0,1,2,4,8,15}, and the singleton pairs S range over their whole cube. Put Z=x+y, h₁=a(x)+r, h₂=ℓ(x), with a and ℓ independent linear forms. The residual r is the sum of local singleton contributions. Each contribution can always be zero. At an active singleton's triple value zero it can also be one. The answer after free corrections is

    Q(S) + F(Z),     Q the sum of pair products,    F=[Z in Γ except 0].

Every displacement of these readings is an actual difference of two words. Thus any raw-kernel vector has constant answer difference across all such presentations, even allowing an affine correction. If the correction was originally on labels, first absorb the free change of odd representatives. The remaining difference factors through the readings because every vector in the original twenty bits (or 4k bits in general) occurs as a difference.

## 1. All derivative candidates

Write the nonzero kernel direction as (s,t,j,e) in coordinates (S,Z,h₁,h₂). Choose a paired displacement u in x with a(u)=j and ℓ(u)=e, possible by independence. Choose the displacement u+t in y. Each is a genuine local difference. Keep r zero. Now the two singleton words can be S and S+s for *every* S, so nonsingularity of Q forces s=0.

Fix an active singleton at its triple. Now r can compensate the h₁ displacement for **every** u with ℓ(u)=e. Let D be the sum of all six distinct coordinate products in four bits, B its nonsingular alternating polar. The difference of the odd label sign [x=0] at paired local displacement u is

    δ(u) = D(u) + [u≠0].

Indeed D vanishes precisely on Γ and every nonzero difference comes from one unordered pair. The sum of the two label signs is F. Consequently on the eight-point hyperplane ℓ(u)=e the following must be constant.

    δ(u)+δ(u+t) = B(t,u)+D(t)+[u=0]+[u=t].

For t=0 this holds. Otherwise B(t,·) must equal ℓ, since any other nonzero form splits the eight points evenly and two point changes cannot make it constant. Now ℓ(t)=0, so necessarily e=1 to avoid both exceptions. These conditions also suffice for constant difference since s=0 and h₂ fixes ℓ(u). This leaves exactly five directions, the three pure residual changes and two involving this t. Testing only pure residual changes would miss two lawful kernels.

## 2. Executing with the quotient

For t=0 any direction except (0,0,1,0) retains a scalar h-coordinate involving h₁, hence an active singleton. The remaining raw coordinates are an invertible change of the ten optimal ones (2k generally) and that scalar. This is excluded by the [one-coupled theorem](../../rigid30/one/README.md) at rank 2k+1.

For t≠0 the quotient has coordinates

    S,     Z′=Z+t h₂,     h′=h₁+j h₂.

The map T(x)=x+tℓ(x) is an involution preserving B, by ℓ(t)=0 and cancellation of the two cross terms. Hence TΓ is a translate of Γ. One can see this without invoking a group classification. The difference D(Tx)+D(x) is linear, say B(v,x), so D(Tx)=D(x+v)+D(v). The two level sets of D have unequal sizes six and ten, forcing D(v)=0. Thus TΓ=Γ+Tv. Translate the first label to x′=Tx+Tv in Γ. The new coupled word x′+y is Z′ up to the same constant. The new odd representative on x′ differs from the old one by a free even function. Both corrected optimal answers are therefore allowed up to affine correction on the original labels. Moreover h′ is an affine function of x′ plus r, so the singleton still varies. The same rank-2k+1 theorem excludes this case too. The quotient is used only for the raw operands of the purported circuit. No lookup operation or free decoding has been inserted.

## 3. Application

Apply [deletion](../Delete.md), always leaving at least one active singleton. The retained rank after deleting a singleton is either full or one below full. In the second case the proposition on the retained block forces the **same** missing line for every such specialization. To spell out the contradiction, take the first factor using the removed singleton, and specialize it to b for both b=0 and b=1. If no choice retained full rank, the two lost directions, lifted with zero removed coordinates, would be R⁻¹e and R⁻¹(e+Mᵢ) in [the deletion notation](../Delete.md). Both are the same singleton residual vector. Thus Mᵢ=0 and the gate is terminal. It cannot be absent from the answer. Otherwise k products would suffice, forcing singleton-only optimal readings by [equality](../../price25/derivative/EQUALITY.md). Yet the given reading kernel projects in at least three dimensions on each paired site. Indeed the common displacement (u,u) with ℓ(u)=0 can be compensated on h₁ by varying the retained singleton at its triple. This contradicts the two-dimensional maximum for a singleton kernel.

Now fix that retained triple and change h₁ while fixing the base. Among all raw rows only the other factor of the terminal gate changes. Thus the answer difference before affine correction equals the factor originally specialized. On the original input, vary the removed singleton through its three unambiguous values with all else fixed. The factor changes, since it depends nontrivially on those two bits and all earlier products are independent of them. The prescribed difference including affine correction remains constant, impossible.

Repeat until only one singleton and the coupled pair remain. The resulting four-product rank-eight circuit is excluded by [tests 38 and 39](README.md). This treats zero-based profiles 38,39,45,46,62,63 and any multiplicities under these hypotheses. The proposition alone makes no assertion for a rank-one paired map or a full singleton.

Run `python3 -IB trans.py | diff -u trans.log -` here. The finite test enumerates all hyperplanes and coupled displacements, verifies the symplectic images, then independently reconstructs every projected three-site support and its constant-difference directions for all 210 rank-two ordered maps. Neither the test nor the argument assumes anything about the seventh gate.
