# What the Lean proofs require

[Theorems](Return.lean) · [Build](replay.sh) · [Axiom checks](lean.log)

## 1. A two-sign overlap certificate

All spaces are real inner product spaces. For one direction $n$, the object `Split` certifies the old and new signed means $P,Q$ by squared lengths. Old components $X,Y$ have squared lengths $(1\pm P)/2$. The new columns $U_i,V_i$ have summed squared lengths $(1\pm Q)/2$. These are two slots, so no cross term enters normalization. The joint return is
$$
 f=\sum_i(\langle X,U_i\rangle+\langle Y,V_i\rangle)^2.
$$
In a complex model one can use realification and rotate each new column by a common phase on both its slots to make the corresponding total overlap real and nonnegative. The column norms and every quadratic reading remain unchanged. The theorem `signed_overlap` applies Cauchy–Schwarz within each slot and then across columns. Thus `Split.bound` gives
$$
 f\le (1+PQ+\sqrt{(1-P^2)(1-Q^2)})/2 .
$$

## 2. From one exposed direction to the free ceiling

For old and new mean vectors $b,a$, let $u=\sqrt{1-\|b\|^2}$, $w=\sqrt{1-\|a\|^2}$. The theorem `exposed` takes $n$ along $w b-u a$ whenever this is nonzero. For $P=\langle n,b\rangle$, $Q=\langle n,a\rangle$, set $T=\langle b,a\rangle-PQ+uw$. Then
$$
 w(1-P^2)=uT,\qquad u(1-Q^2)=wT.
$$
The lemma `align` proves $T=\sqrt{(1-P^2)(1-Q^2)}$ when at least one of $u,w$ is positive. With both zero take $n=b$. This treats the sphere boundary directly. If $w b-u a$ vanishes and some slack remains, any unit direction works.

The theorem `gram` therefore gives $2f\le 1+\langle b,a\rangle+uw$. Its hypothesis supplies a split for every unit direction with the same score. Its proof uses only the direction just found. Different children may use different directions. The theorem `free` assumes nonnegative normalized weights, barycenter $b$ and calibration on each positive-weight child. Using `variance` and weighted Cauchy–Schwarz it proves
$$
 2 E f\le 1+\|b\|^2+
 \sqrt{1-\|b\|^2}\sqrt{1-\|b\|^2-v},\qquad v=E\|a-b\|^2.
$$

## 3. Four blocks for the transverse ceiling

In `four_blocks` the columns $a,b,c,d$ now denote the four blocks in the two-sign system and reference decomposition. Their summed intensities are $p-x,x,x,q-x$, with $p+q=1$. Matching old blocks $X,Y$ have intensities $p,q$. Sign swaps depending on the child can be absorbed into the off-diagonal columns $b,c$ by isometries. The required reading is
$$
 0\le\sqrt v\le2\sum_i(\langle a_i,b_i\rangle+\langle c_i,d_i\rangle).
$$
Weights are already absorbed into the columns. Cauchy–Schwarz gives $v\le4x(\sqrt{p-x}+\sqrt{q-x})^2$. Setting $z=\sqrt{p-x}\sqrt{q-x}-x$ rewrites the right side as $4x(1+2z)=4pq-4z^2$. Hence $2z\le\sqrt{4pq-v}$. The lemma `transverse` derives
$$
 x\ge x_* = \frac{v}{4(1+\sqrt{4pq-v})}.
$$
The matching-block overlap therefore obeys
$$
 \sum_i(\langle X,a_i\rangle+\langle Y,d_i\rangle)^2
 \le (\sqrt{p(p-x_*)}+\sqrt{q(q-x_*)})^2 .
$$

The proofs take the indicated Gram certificates as inputs. Whether an execution realizes them, which joint score is physically measured and how its controls are acquired are separate questions. Run `bash replay.sh` with `MATHLIB` pointing to the prepared Mathlib checkout at the revision in the log. The build runs in scratch with warnings treated as errors.
