# Which comparison explains a loss of quarter turn?

[Lean source](Bridge.lean) · [Arithmetic control](panel.py) · [Replay](replay.sh) · [Dependencies and result](lean.log) · [Original real operators](../../Realization.md) · [Binary transport §5](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f9c9f4c9660e6f4a0f8070bf0912248d160d4856/new/joint-acquisition-frontier/Marked-Geometry.md)

## One occupied old record

Work on its finite conditional law $w_i$ with profiles $z_i$. Let $Y_i$ denote a bit and $X_i=(-1)^{Y_i}$ its historical signed reading. Write $m=E X$. All expectations below use this same law and matching rows. With $P$ the weighted projection to constants, $T$ multiplication by $X$, and $L=(I-P)TP$, **compressed** and **energy** prove

$$
 PTL=(1-m^2)P,\qquad \langle Lf,Lg\rangle_w=\langle f,PTLg\rangle_w.
$$

**pair_loss** identifies $1-m^2$ with twice the mass of disagreeing ordered pairs in the product law. This calculation does not posit a redraw. **zero_iff** uses positive support. **fair_iff**, **first_turn** and **quarter** prove the other endpoint. On functions $a+bX$, the operator $(2P-I)T$ acts by $(a,b)\mapsto(2ma+b,-a)$. Its square equals minus identity there precisely at $m=0$, or equal sign mass. This statement uses the generated comparison carrier. Summing the scalar loss over old records with their own masses gives $U$ in the original folded reading $r^2=d^2+U$.

## Price of one missing comparison

In the binary space let $\Delta(x,z)=B(x,z)+B(Dx,Dz)$. An isometric graph satisfies $\Delta(x,z)=C(Fx,Fz)$ by **factor**. Thus $\chi_x(z)=(-1)^{\Delta(x,z)}$ equals the product of before and projected-after signs. Fix $x$ and take $Y_i=B(x,z_i)$. Write $n=E(-1)^{B(Dx,Dz)}$ and $a=E\chi_x$. If the record acquires that one comparison, **transport_price** proves the reduction of $1-m^2$ to mean posterior loss is

$$
 \frac{(n-ma)^2}{1-a^2}.
$$

For constant $\chi_x$ the drop is zero, as implemented by Lean's totalized division. In particular a fair old comparison stays fair on every occupied subrecord after this read exactly when the projected-after sign is fair. **binary_price** applies to any two bits with the mixed moment replacing $n$. Actual acquisition, a retained auxiliary and a public release are separate conditions.

## Price of the whole tag

Assume $F$ onto and $C$ right nondegenerate. These are the minimal graph hypotheses used in **tag**. All comparison losses for $\chi_x$ vanish exactly when $z_i-z_j$ stays in the right radical of $\Delta$ for every occupied pair, equivalently $Fz_i=Fz_j$. By translation in $x$, two distinct tags have orthogonal character columns. Hence **all_probes** gives
$$
 |V|^{-1}\sum_{x\in V}\big(1-(E\chi_x)^2\big)=1-\sum_e t_e^2,\qquad t_e=\Pr(Fz=e).
$$
The uniform sum over mathematical test vectors is an inversion formula. It supplies neither the probabilities $w_i$ nor a physical test schedule.

Return to any $X$, with $b_e=E[X\mid Fz=e]$. Set
$$
 c_x=E[(X-m)\chi_x],\qquad d_x=E[(X-m)\chi_x/t_{Fz}].
$$
Zero-mass tags contribute nothing. **recover**, **pairing**, **compression_drop** and **preserves_iff** prove
$$
 t_e(b_e-m)=|V|^{-1}\sum_x c_x(-1)^{C(Fx,e)}.
$$

$$
 (1-m^2)-\sum_e t_e(1-b_e^2)=\sum_e t_e(b_e-m)^2=|V|^{-1}\sum_x c_xd_x .
$$
Thus retaining the whole tag as an observation leaves the scalar defect unchanged precisely when every $c_x$ vanishes. For a binary target this is independence, hence exactly preservation of its conditional entropy on that old record. At $m=0$, **quarter_after_tag** is the all-mixed-moments criterion. An unweighted sum of $c_x^2$ would charge $t_e^2$ in place of $t_e$. A menu with restricted probes need not determine these coefficients. A product of two answers requires the same row or other validated access to their joint law.

## A sharp separation on the installed rank-six columns

This independent control uses a supplied family of test laws. It makes no claim that the original packet already chooses these profiles. Take $x=1$, $z=2+4a+32b+16c$ for bits $a,b,c$, each triple with mass $(1+(-1)^c t)/8$ for $0\le t\le1$. Evaluation in the published binary coordinates gives
$$
 B(1,z)=a+b,\quad B(D1,Dz)=b,\quad
 Fz=1+2a+8(b\mathbin{\oplus}c),\quad \Delta(9,z)=a+b+c.
$$
The bit values use binary addition. The displayed tag is an integer mask. The joint law of the before and projected-after bits is uniform for every $t$. Even the **whole joint law of all transport discrepancy probes** is fixed, since $Fz$ is uniform on $1,3,9,11$. Acquiring just $\Delta(1,z)=a$ leaves the first sign fair. But its conditional means given $Fz$ are $\pm t$ in equal proportions. The residual loss is $1-t^2$, and residual sign entropy is $h_2((1+t)/2)$. Exactly one additional mixed moment $E[X\chi_9]=t$ recovers the missing parameter. For $t<1$ all eight profiles remain occupied. At $t=1$ only four do. The arithmetic check verifies 65 rational choices and all 64 characters for each, including the sign reversal of a coefficient under a constant character shift.

## Scope and replay

Run `bash replay.sh` with `MATHLIB` pointing to the prepared pinned checkout. The script enforces the Mathlib revision and Lean 4.36.0, compiles 32 theorems with warnings treated as errors, prints their axiom dependencies and checks the independent rank-six control with Python 3. Entropy consequences above use the ordinary binary entropy formula and strict concavity. Hardware execution, admission of a reader and occurrence frequencies are outside these algebraic and finite arithmetic checks.
