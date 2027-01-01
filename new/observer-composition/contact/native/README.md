# Original eight · signed relative words and a real refusal ambiguity

[Emitter and exact arithmetic](emit.py) · [Counts and outputs](bills.json) · [Denied operations](reject.json) · [E](E255Real.obl) · [U](U255Real.obl) · [Relative drift](U255Drift.obl) · [Receiver test](verify.sh)

## Experimental boundary

Each program starts with exactly eight named ports and the Gram table of its installation E or U, in the ordering of [Origin 73](https://github.com/WILLxORxBILLY/obelisk-everything/blob/903b2aaf61d9b33f5c8a7ea1db4a243c593c6c6c/new/relational-origin/REPORT-73.md) and [Blueprint 23](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8683c63e0ae265443306abbe5ea9a2784b8cd677/new/blueprint-eight/REPORT-23.md). The columns of the ambient binary comparison are $22,41,73,134,97,146,148,104$, least significant bit first. U replaces the first four powers of two in E with $14,13,11,7$. The compiler knows the order, bank, desired signed section and service script. It constructs coordinate probes by sums of actual ports. Each original root and four recovered axis operands cost eight binary probes and eight indexed generator multiplications per word. No extra grade position has appeared in the header.

Write $h$ for a supplied eight-bit diagonal. Column $i$ of $C$ keeps rows below bit index $i$ in the packed comparison column (row indices $j<i$), with diagonal bit $h_i$ added. Thus $C+C^\top=J$. Use the ordered section
$$
g_v=X^v Z^{Cv},\qquad g_u g_v=(-1)^{(Cu)\cdot v}g_{u+v}.
$$
The literal uses I, X, Z and J where J means XZ. All coefficients are integral signs. The native eight-cell arithmetic represents $q_h(v)=(Cv)\cdot v$. This is a faithful symbolic choice because all X-masks distinguish their grades. It uses eight generator literals, an identity and its negative. The sign is *supplied* at those inputs. Comparing $h=0$, $255$ and $101$ on the **same unsigned installation** changes no grade trace. Positive hit updates multiply an ordered signed recipient on the right by its actor, using the actual comparison bit. The inverse uses the inverse word. The square of a resulting representative can be tested without fixing its residual sign.

## Six comparison cells

Start by producing 3 on ports 0 and 1. Assemble 7 from that result and 4. Use 32 to produce 35 and 39. On the retained two versions $x,y$ form $a=\operatorname{produce}(x,y)$ and $g=35+\delta_x(\delta_a 35)$ with $\delta_v t=t+T_vt$. The sum of $\delta_{\delta_{\delta_v x}y}g$ over the actual eight turns selects the sole nonzero proposal. This is the [previous grade selector](../../continuity/native/README.md). One paid comparison against 2 chooses the corresponding signed root from 32 and 64. The actual sequence $7,39,103,71,7,39$ supplies the signed receipts, including any sign changes as targets return. For the separate five-axis control, keep the first product, add 64 at the silence by `other`, then use Blueprint's five positive updates. The outputs contain 36,96,67,99,100. No cast to an additional physical port is made.

Take the first pair as rows and second as columns, in the order below. The convention matters for the two mixed cases. Denote the actual signed representatives by $p,a,r,s$, with grades as printed. When $p^2=a^2=\epsilon_1$ and $r^2=s^2=\epsilon_2$, set $U=p+a,V=r+s$. In the algebra with $2$ inverted, $U^{-1}=\epsilon_1 U/2$ and similarly for $V$. Study the ratio $K=(UV)(VU)^{-1}$, for which the normalization of both sums cancels.

| Cell | First grades | Second grades | Cross bits | Reduced word K |
|---|---|---|---|---|
| North | 39,103 | 3,35 | 0101 | $\epsilon_2 rs$ |
| South | 71,7 | 3,35 | 1010 | $-\epsilon_2 rs$ |
| Star | 3,35 | 4,68 | 1111 | $-1$ |
| Opposite | 67,99 | 36,100 | 1111 | $-1$ |
| Silent | 3,35 | 36,100 | 0000 | $+1$ |
| Fold | 1,2 | 4,8 | 1001 | $\epsilon_1\epsilon_2 rspa$ |

**Proof.** Each matrix is obtained twice, by native comparisons and by comparing the opposite signed monomial products $L,R$ via $LR^{-1}$. In the North cell $UVU^{-1}=r-s$. Multiply by $V^{-1}$ to get the first formula. South gives its negative. For Fold, $UrU^{-1}=-\epsilon_1 rpa$ and $UsU^{-1}=\epsilon_1 spa$. Moving $pa$ through $r+s$ costs a minus sign. Expand the two remaining factors to obtain the displayed word. The constant matrices follow by commuting each summand past both partners. Each raw actor pair has comparison zero. With unequal squares on any internal pair, its sum has square zero and the ratio request is refused.

The words K above are evaluated with `enact` and selected in the native program, conditional on the measured cross bits, matching commutator signs and square checks. Each acts on a copy of the input at 128 and is undone. The emitter independently expands all products in the signed group ring, checking $UV(VU)^*=4K$ on admitted cases, where the star reverses a monomial by inversion. Even when the individual orders differ noncentrally, $K_\mathrm{North} K_\mathrm{South}^{-1}=-1$ with the same signed R. The `relative` reading therefore demands both availability flags. It is zero as a placeholder in the unavailable branch.

| Run | Squares at 7,39,103,71,3,35 | Admitted cells | Relative | Gate pulse | Repeating the silent write in lieu of its inverse |
|---|---|---|---:|---:|---:|
| [0](E0Real.obl) | 010110 | Fold | unavailable | 0 | 0 |
| [255](E255Real.obl) | 111111 | all | 1 | 1 | 1 |
| [101](E101Real.obl) | 000000 | all except Fold | 1 | 1 | 1 |

The six-version vector uses bit 1 for negative square. In particular the North and South lifts at 255 have negative square after formal normalization. Star has the same behavior. Opposite at 255 has four square-positive parents. The literal calculation proves no physical realization of a normalized superposition. It implements a reduced order calculation using the **ordered section and multiplication permissions**. A sign correlated to only one branch is a real ambiguity at that boundary. [Drift](E255Drift.obl) negates both R parents on the left order of South only. The individual oriented product and all adjoints are unchanged. The two actual residual ratios against the right R are read, checked to agree and used to act on K. The relative bit becomes zero. A common simultaneous negation on both branches would cancel.

## One gate, with an additional order calibration

Use installed roles $A,B,C,D,E=(36,96,67,99,100)$ and $X=128$. Store $W=XA$ on their positive contact. Run `ABCDEDABC` with refusal at E against 228, giving hit list 111101111. The terminal pulse is the sign of $W^{-1}X'A$. Under this ordered rule its exact exponent is the inversion count of ABCDDABC plus $q(A)+q(B)+q(C)+q(D)$. Indeed sorting the eight effective letters gives the inversion sign by anticommutation. Pairing each equal letter gives its square. The sum of the five actors is zero, and the ten cross incidences are all one, so the correction is precisely $q(E)$. Thus the same formal hit word distinguishes these supplied square laws in the pulse even though it does not determine an arbitrary quadratic law. The original eight signed roots are restored by reversing the effective operations with their actual inverses, then undoing installation and the silent write and checking the surviving child against its parent product. The compiled inverse schedule is explicit. No inference about recovery of an unknown previous request is made.

* [E real](E255Real.obl), [clone](E255Clone.obl) and [C instead of E](E255Swap.obl) have identical **entire native value maps**. The equal-grade, equal-sign copy is computed in every program. Which route supplies the refusal is varied in source. The input digest differs.
* [Skip](E255Skip.obl) omits that forward and reverse operation, entering a constant zero as the expected silent flag. It matches all 155 listed service bits. Its evaluator trace has fewer expressions.
* [Stale](E255Stale.obl) changes the retained W sign independently. The reported pulse changes, with no change to the hit word. The preserved input is restored in all variants.
* [NoLift](NoLift.obl) cannot add signed words with `other`. [NoSlot](NoSlot.obl) cannot promote a positive child to a declared line endpoint. The checks require their specific failures. These are boundaries on those expressions. An encoded algorithm can still manipulate a larger supplied representation.

## Bill and verification

Every real program charges 143 profile turns, 22 positive-production calls, 200 scalar compare expressions, 102 `change` operations, 148 indexed reads, ten word literals and 554 `enact` expressions including signs and inverses. E uses 373 `other` calls, U uses 389. The service lists expose 155 bits. The eight diagnostic vectors add 2,640 comparison bits on E and 2,768 on U, including each generated profile under a spanning panel. The argument does not charge these diagnostic reads as free runtime feedback. The static evaluator retains 614 signed values on the real programs, including literals and selections. [Bills](bills.json) list the variants separately. Logical installation, trial selection, retention of signed words, the reversal order, physical attachment and actual delivery remain interface conditions. No liveness rule is used.

Run `B=/absolute/path/to/obelisk-lang bash verify.sh`. The checker generates and compares the bytes of 16 models and two refusal controls, compares every signed value and bit against integer arithmetic, checks diagnostic vectors, reverses each of 48 judgments independently, and requires the specified sole failed index. The paired controls agree on the stated observations. Native assertions certify a model of the supplied relations. They cannot establish that an actual resident supplied an operand.
