## 25.4 · One fixed experiment

Use column vectors, $e=(1,0)^t$ and chronological products $M_{vw}=M_w M_v$. Write
$$
 U=\begin{pmatrix}1&1\\0&1\end{pmatrix},\quad V=\begin{pmatrix}1&0\\1&1\end{pmatrix},
 \quad M_A=uU,\quad M_B=bV,\quad u=1/R,\quad b=\alpha/R.
$$
Use exactly the computable $\alpha,R$ of [24.9–14](../24/SWITCHING.md). The signal and read probability after a word are
$$
        a_w=e^t M_w e,\qquad p(w)=1/2+a_w/8.
$$
The empty word has signal one. All nonempty products have spectral radius below one, but their joint spectral radius is one. At fixed counts, the signal orders words by the unscaled upper-left entry.

Let $\gamma=(3-\sqrt5)/2$. Let $L,H$ be the floor and ceiling difference strings at slope $\gamma$, with zero denoting A. Write $\sigma$ for the nested maps $A(x)=x/(1+x)$ and $B(x)=1+x$, first symbol outermost. The limiting slopes and constants are
$$
 r=\sigma(L),\quad l=\sigma(\bar H),\quad
 C=(1+rl)^{-1},\quad E=C/16,\quad m=1/2+E .
$$
The bar interchanges letters. Convergence and interval computation are in [24.24](../24/MINIMAX.md). In particular $0.531<b<0.532$, $0.709<u<0.710$, $0.811<C<0.812$.

For any forecast $q$ introduce the signed coordinate $z(w)=8(q(w)-m)$. The **entire** optimal error budget is the strip
$$
           |q(w)-p(w)|\le E\quad\Longleftrightarrow\quad
           a_w-C\le z(w)\le a_w .
$$

<!-- page -->

## 25.5 · What the earlier lower bound gives

Here are the precise inputs taken from [24.19–27](../24/UNIFORM.md) and [its concluding proof](../24/MINIMAX.md).

* The long-word upper envelope is $\limsup_{n\to\infty}\max_{|w|=n}a_w=C$.
* For each fixed finite quantum device, however large, there are words $w_j$ of increasing length and integers $k_j$ giving
$$
 M_{w_j}\longrightarrow P=C\begin{pmatrix}1&l\\r&rl\end{pmatrix},
 \quad M_{w_j}^{k_j}\longrightarrow0,\quad
 q(w_j)-q(w_j^{k_j})\longrightarrow0.
$$
  The returning words may be chosen with reversed suffixes converging to $L$ and prefixes converging to $H$.

To see the sequence quantifier, first fix a context length $h$. In 24.27 choose the open cylinder prescribed by that context. The minimal algebraic patch of 24.22 lies inside it. The two sequences of channels in 24.23 converge together there. Select one pair with both errors below $1/h$, allowing arbitrarily long return length. The limiting plane projection for that patch has trace one and slopes in the two context intervals. These intervals shrink to $r,l$. This diagonal choice gives the display. A trivial one-state device already supplies a target sequence for the envelope proof.

The pair has limiting required answers $1/2+C/8$ and $1/2$. Thus every finite device has supremum error at least $E$. At error $E$ the forecasts on both sequences must converge to $m$. This is device-dependent recurrence. No one finite list of samples can establish the universal lower bound.

<!-- page -->

## 25.6 · A boundary identity and an integer certificate

**Complementary slopes.** Irrationality gives $L=A z$ and $H=B z$ for a common infinite tail $z$. Complementing a string takes its slope to the reciprocal. Hence
$$
             r=\frac{\sigma(z)}{1+\sigma(z)},\qquad
             l=\frac{1}{1+\sigma(z)},\qquad r+l=1 .
$$
Both slopes are irrational. Applying the inverse branch at a positive finite rational slope reduces the sum of its numerator and denominator until an endpoint is reached. Our strings have both letters arbitrarily far out and every tail slope is strictly positive and finite.

**Endpoint lemma.** For a nonempty word suppose every prefix has at most one more B than the suffix of equal length. Write its unscaled product as
$$
                  W=\begin{pmatrix}a&d\\ f&g\end{pmatrix}.
$$
Then $a\le d+f$.

Indeed if the first letter is A then $d\ge a$ by right multiplication by $U$. If the last is B then $f\ge a$. Otherwise the word is $B v A$. The interior $v$ now satisfies the same prefix versus suffix condition with allowance **zero**, after removing the unequal outer letters.

For any interior satisfying allowance zero its matrix $D$ has $D_{22}\ge D_{11}$. This holds for zero or one letter. Equal outer letters add the same quantity to both diagonal entries, and stripping them preserves allowance zero. With unequal outer letters only A first and B last is allowed. Multiplying $V D' U$ for the remaining interior proves the inequality. Finally $W=U D V$ gives $d+f-a=D_{22}-D_{11}$. This proves the lemma at every length. [Lean](proof/Attain.lean) checks the induction, including the allowance reduction.

<!-- page -->

## 25.7 · The finite overshoot cannot occur

**Theorem.** Every nonempty word satisfies $0<a_w<C$. The supremum over nonempty words is exactly $C$ and is never reached.

At fixed length and count, take the lexicographically first maximizing word. By [24.25](../24/MINIMAX.md) it is balanced. Recall the argument. Two shortest factors violating balance must be $A v A$ and $B v B$ with $v$ palindromic. Reversing the segment between their inner endpoints improves the entry, or preserves it and moves earlier in lexicographic order. Thus the selected maximizer qualifies for 25.6. Its unscaled matrix obeys
$$
                f/a+d/a\ge1=r+l.
$$
Since the left slopes are rational, either $f/a>r$ or $d/a>l$. In the first case append the long returning blocks of 25.5. In the second prepend them. Respectively the limiting signals are
$$
           (P M_w)_{11}=C a_w(1+l f/a)>a_w,
   \qquad (M_w P)_{11}=C a_w(1+r d/a)>a_w .
$$
The strict inequality in each formula applies in its own case. Both limits are at most $C$ by the long-word envelope. This proves strict inequality for the selected maximizer and hence every word in its class. Positivity follows from positive diagonal entries. Sharpness follows from the same sequence of returning blocks.

The empty input is the only overshoot. The endpoint inequality alone is false for arbitrary words. BBAA gives $a=5,d+f=4$. BABA ties it with $a=5,d+f=6$. Selecting the earlier maximizer is essential to this certificate.

<!-- page -->

## 25.8 · Attainment, dimension and return

**One exact bit.** Initialize a fresh state with read probability $5/8$. Either blank sends both states to a spent state with read probability $m$. Refusal idles. A move closes the gate, and repair reinitializes. All answers have margin at least $3/8$. The first prediction is exact. For every nonempty word the error is strictly less than $E$ by 25.7. Its supremum equals $E$ because both endpoints can be approached. A diagonal two-dimensional quantum implementation gives the same law.

One private state forces a constant $q$ at an open site. The extremes $p(\varnothing)=5/8$ and $p(A^n)\to1/2$ give minimum error $1/16$, attained at $9/16$. Thus two states, or Hilbert dimension two, are necessary and sufficient. This also settles deterministic prediction records for the approximate conditional law. A draw to issue the reported shift is still required.

**Return penalty.** Suppose just one nonempty wait block repeated along a subsequence restores the entrance forecast. Its target signal tends to zero. The same two-extreme bound forces error at least $1/16$. Finite permutations, finite unitaries and channels with actual two-sided channel inverses on the running state space have this recurrence. For the last assertion, powers and inverse powers are bounded on the finite-dimensional span, giving a subsequence approaching identity. A single constant record meets the price. Ordinary matrix invertibility alone does not imply recurrence.

**Ordering across lengths.** Any finite device that weakly preserves the global target order is constant on all nonempty words. For each fixed pair of nonempty words, 25.7 puts both strictly between the limiting endpoints in 25.5. Their forecasts are trapped between two asymptotically equal forecasts by monotonicity. At optimum the common value must be $m$. The dynamic ordering results below explicitly fix the length when comparing words.
