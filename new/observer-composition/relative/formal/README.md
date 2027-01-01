# 47 · A signed root forced by a single order-six test

[Report](../../REPORT-47.md) · [Trit group](Group.lean) · [Additive lift and projectors](Project.lean) · [Lean driver](verify.sh) · [46 conventions](../../quantum/Bridge.md) · [46 calibration theorem](../../quantum/Calibration.md)

Run **bash verify.sh** with Lean 4.36.0 and Std. The driver checks 66 declarations with warnings as errors and reports the dependencies of each. All dependency lists are empty or use only ordinary Lean principles among propext, Classical.choice and Quot.sound. Finite decisions use kernel reduction. The following mathematics is adjacent language. No native amplitude rule, external phase calibration, complex numbers or division is used by the Lean statements.

## What is added to the clean cut?

Work with the two returned trit operations H and Z from 45, with $R=HZ$ and rightmost-first composition. Put $U=-(I+H)$ over the ternary field. [Group.lean](Group.lean) checks the matrices, $U^2=-H$, $(UR)^3=-I$, nonmembership of U in the original 16 words, and exact coverage without repetition of the 48 nonsingular matrices by

$$R^i Z^b T,\quad 0\le i<8,\quad b=0,1,\quad T\in\{I,U,UR\}.$$

The sums here describe the matrix entries on trits. They **do not** transfer to a rational additive relation between returned words. The next step derives the relation which does transfer.

## The test and its converse

Use any abelian additive carrier with additive operators satisfying

$$
R^4=-I,\quad Z^2=I,\quad ZRZ=R^3,\qquad H=RZ,
\qquad U^2=-H,\quad (UR)^3=-I.
$$

These are the only relations supplied to [Project.lean](Project.lean). In particular the central flip acts as additive negation. Write $C=R+R^3$ and $a=UR$. Then $C^2=-2I$ and $C$ commutes with R and Z. Without 2- or 3-torsion, **the following conditions are equivalent**.

1. The only solution of $av=-v$ is zero.
2. $CU=I+H$ on the entire carrier.

The first implies the second without requiring freedom from 3-torsion. Indeed $(a+I)(a^2-a+I)=0$ implies $a^2-a+I=0$. Consequently $URU=U+R^3$. Conjugation by H, which commutes with U and exchanges R and $R^3$, gives $UR^3U=U+R$. Hence $UCU=C+2U$. Multiply on both sides by U and use $U^2=-H$ to get $-C=C+2U+2U^3$. Cancellation gives $-C=U(I-H)$, hence $2U=-C(I+H)$ and $CU=I+H$.

Conversely if $av=-v$ then $Uv=HRv$ and $Uv=-Cv-Rv$ by the supplied square and the indicated equality. Applying R to $-Cv=Rv+R^3Hv$ gives $Hv=2R^2v-v$. Applying C to $Uv=-Cv-Rv$ gives $v+Hv=3v-R^2v$. Thus $3(v-R^2v)=0$ and $R^2v=v$ implies $v=-v$. The no-torsion assumptions close the argument. See **Extension.cleanIff**. The intermediate polynomial $a^2-a+I=0$ is an equivalent test in this class. Its rows can be tested on any generating set, given an actual additive decoding. A failure of the decoding to be available is a different obstruction.

The original opposite-pair permutation module fails the test. In the action on eight nonzero ternary columns, $UR$ exchanges $(1,2)$ and $(2,1)$, checked in **perm_obstruction**. Their nonzero formal difference is a minus eigenvector in the odd permutation module. Thus even the full 48-element law with the correct additive central character does not alone select the lift. Requiring a label permutation to have no fixed points also would not exclude invariant sums along its cycles.

## Two calibrated rays

Let $J=XZ=R^{-2}$ with $X=RZR^{-1}$. The missing self-adjoint direction in the inverse-word adjoint convention has the orientation-free description

$$Y=CJ=R-R^3=R+R^{-1},\quad Y^2=2I,\quad ZY=-YZ.$$

For $A_\pm=3I-Z\pm 2Y$, the checked relations are $A_+^2=6A_+$, $ZA_+Z=A_-$ and $A_+A_-A_+=4A_+$. On the two-channel model with $Z=\operatorname{diag}(1,-1)$, X the swap and C the scalar c, $A_+/6$ projects on $(1,c)$ and the sandwich of normalized projectors has coefficient $1/9$. This uses division and the adjoint convention only for interpretation. At a plus-Z input x the three signed alternatives $(I+R-R^3)x$ give this ray. No operation for such a sum is granted by a trit program.

A different ray avoids the denominator three. Put $E_\pm=I\pm H$. They satisfy $E_-E_+=E_+E_-=2I$, $E_+^2=2H$ and $HE_-=E_+$. Thus an **additional** balanced real two-arm fork, conditional H and a second balanced combiner give $E_+x/2,E_-x/2$. Applying H on the second arm makes the outputs exactly equal. One last balanced combiner restores a single occupied arm with $E_+x/\sqrt2$. This calculation requires the *same* H on both calls. Alternatively the preceding lift criterion gives $U=E_+/C$ after scalar extension. Since $C^*C=2I$, this gives the same conjugation on the calibrated algebra.

Write $B_+=E_+(I+Z)E_-$, $B_-=E_-(I+Z)E_+$. Lean proves $B_+^2=4B_+$ and $B_+B_-B_+=8B_+$. The normalized sandwich now has coefficient $1/2$. In the two-dimensional model the ratio of the second to first coordinate of $E_+(1,0)$ is $(1+c)/3$ and conjugation exchanges its two versions. The signed differences are operative only when the indicated preparations, transformations and tests are supplied consistently.

The kernel proofs verify identities of operators. They do not determine a physical reference assignment, require a shared source, install an experiment, compel an interaction or establish quantum measurement from a classical trit return.

## Adjacent frames

[Seam.lean](Seam.lean) adds nine independent declarations to the 57 group and additive results. It proves the two-element fibre, reconstruction and endpoint parity for arbitrary adjacent differences. [Continuity](../Continuity.md) identifies the physical comparisons needed by that abstract theorem.
