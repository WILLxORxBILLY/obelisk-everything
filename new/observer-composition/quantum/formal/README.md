# Report 46 · Formal scope

[Semidihedral action and balance](Semi.lean) · [Weak lifts and obstruction](Substrate.lean) · [Positive and amplified tests](Carrier.lean) · [Replay](verify.sh)

Run `bash verify.sh` with Lean 4.36.0 and Std. The driver checks 46 theorem declarations with warnings as errors and prints each theorem's axiom dependencies. Only `propext`, `Quot.sound` and `Classical.choice` appear in those lists. Finite reduction uses the kernel. The checked statements do not rely on a compiled native decision oracle.

## Which part of the ternary action survives?

[First part of Semi.lean](Semi.lean#L6) uses column vectors and ordinary matrix multiplication over the field of three elements. It starts from the two returned actions of [Report 45](../../REPORT-45.md), with the correspondence to the emitted turns established separately there. For
$$
H=\begin{pmatrix}1&1\\1&-1\end{pmatrix},\qquad Z=\operatorname{diag}(1,-1),\qquad R=HZ,
$$
the proof checks $H^2=R^4=-I$, $Z^2=R^8=I$ and $ZRZ=R^3$. It proves the 16 forms $R^i Z^b$ distinct, computes their multiplication and inverse, and proves that closing the two generators and the unit under multiplication gives exactly these forms. In particular the matrix action is the semidihedral group of order 16. Multiplication of operators is ordinary rightmost-first composition.

[Second part of Semi.lean](Semi.lean#L76) asks what follows in any **additive representation** of these relations in which $R^4$ acts as the actual negative. This is a supplied central character. The carrier is an abelian group, expressed through Lean's `IntModule` interface. It need not admit division by two. For $C=R+R^3$, $D=R-R^3$ the proofs give

$$
C^2=-2I,\quad D^2=2I,\quad RC=CR,\quad ZC=CZ,\quad ZD=-DZ.
$$

Write $H=RZ$ on this carrier. Then $H^2=-I$. On a positive input $Zx=x$ the two **doubled** projected outputs $(I+Z)Hx,(I-Z)Hx$ are exactly $Cx,Dx$. The theorem `scales` requires only an $R$-invariant biadditive pairing $b$ with values in another abelian group. It yields
$$
 b(Cx,Cy)=b(Dx,Dy)=2b(x,y).
$$
Indeed the two mixed terms cancel by moving the power of $R$ on the first argument to the second using invariance and $R^4=-I$. Even symmetry is unnecessary. For a separately supplied scalar pairing over an ordered field with halving, each actual projected output carries half the original quadratic value. The zero pairing also satisfies the Lean hypotheses. Existence of a faithful positive reading, the ability to expose each port and the interpretation of a value as an occurrence weight all require further premises.

[Substrate.lean](Substrate.lean#L71) rules out a different demand. If one zero-preserving symbol map on every rail literally intertwines the trit sum/difference calculation with an additive target operation, the first output alone gives additivity. Every image then has triple zero. In a target with no nonzero 3-torsion the map vanishes. This concerns a componentwise encoding of letters. It does not prohibit a representation of the group of transformations.

## One hitting triple and one incompatible triple

The [phase proof](Substrate.lean#L7) assumes only a monoid, a nontrivial central sign $s$ of square one, $x^2=y^2=1$, $yx=sxy$, $xy=kz$ and $zk=kz$. It derives
$$
 k^2=s \iff z^2=1.
$$
When this holds, $1,s,k,sk$ are pairwise distinct. It takes the additional hypothesis that $k$ belongs to a central kernel to conclude that **four central** phases are necessary. The proof neither assumes inverses nor infers signed representatives from involutions of unsigned labels.

The [Gram example](Substrate.lean#L98) tests diagonal 4 and off-diagonal −3. Each principal pair dominates $x^2+y^2$, but the triple on $(1,1,1)$ has value −6. These are exact integer polynomials. The pair identity extends verbatim to any ordered field. The independent sign-cycle test proves that three prescribed binary edge differences admit common vertex signs exactly when the differences sum to zero modulo two.

## An exact amplification test

[Carrier.lean](Carrier.lean) uses Gaussian-integer coordinates for a concrete countermodel. Its matrix cone means Hermitian with nonnegative real quadratic evaluation on every Gaussian-integer test vector. `term` is the real part of $\bar x m y$. Given $a,b\ge0$ integral,
$$
 \Phi(M)=aM+bM^{\mathsf T}
$$
is positive on two by two matrices. Transposing sends a quadratic test to the one with conjugated vector. The theorem `cp_iff` proves that positivity on **all** finite ancillary amplifications of this model holds exactly for $b=0$. Amplifications use arbitrary finite lists of ancillary coordinates, including the usual list of distinct basis labels for every size. The only-if witness already uses two ancillary coordinates. The positive input is the unnormalized projector on $(1,0,0,1)$. Testing the output against $(0,1,-1,0)$ gives exactly $-2b$. If $b=0$ every amplification is just nonnegative scaling.

Passing to rational coordinates by clearing denominators and dividing by $a+b>0$ for a normalized map are written consequences. This calculation supplies the specific composite and its joint cone. It gives no assertion that the native word interface itself prepares that input, realizes a transpose, or admits all those tests.
