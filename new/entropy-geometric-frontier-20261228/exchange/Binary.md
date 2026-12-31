# One public bit determines the quadratic rule

[Independent polynomial route](factor.py) · [Integer controls](exchange.py) · [Formal generator theorem](lean/Lean.md)

## 1. The precise equivalence

Split a free integer table into two nonzero blocks $A\oplus B$. Use arbitrary signed amounts. One reader passes every nonempty pure $A$ row and fails every nonempty pure $B$ row. Changing the sign of the $B$ part leaves the **single-row reply fraction** unchanged. No symmetry of the total size or of the two blocks is assumed.

Assume the following pooling consistency. Separate tags could be read. Nonempty rows have positive odds, blanks vanish, names are anonymous, restricting the joint tag-and-reply law to retained tags and renormalizing gives their separate law (including each standalone conditional reply), and forgetting the tag pools replies. Equivalently there is an unknown nonnegative two-component charge $V(f)$, nonzero for $f\ne0$, such that any pooled reply is the ray of $\sum V(f)$ (pass and fail). Indeed the odds of two tags depend only on their rows. On triples the ratios multiply. Compare to one anchor to get the unique total size up to scale, then split it by the row's conditional reply. Conversely these charges implement those odds. This argument concerns a specified normalized experiment. The theorem only uses the ray formula for one and two tags.

**Theorem.** In this class the following are equivalent.

* The public binary answer is unchanged by the private balanced change, on every two-row input. Thus $V(f)+V(g)$ and $V(f+g)+V(f-g)$ are positively proportional whenever the input is nonempty.
* $V(x+y)=(w(x),b(y))$ for $x\in A,y\in B$, with $w,b$ quadratic forms strictly positive on nonzero lattice vectors of their blocks.

The second condition gives multiplier exactly two. The first mentions neither that multiplier nor any absolute intensities. No comparison with a third tag or second public question is needed. In particular this works for two single coordinates. Here is a proof on integer tables.

## 2. Restoring the scale from rays

Write $P$ for the pass fraction. Applying the change to $(0,f)$ gives $P(-f)=P(f)$. Applying it twice gives $V(2f)=rV(f)$ with a single $r>0$. Indeed each vector scales on its own ray, and comparing two distinct rays forces their multipliers to agree. The pure blocks supply both anchors. Compare the ordered pairs $(h+u,h-u)$ and $(h-u,h+u)$ with $P(h)\ne P(u)$. The equal initial sums give parallel $V(2h)+V(2u)$ and $V(2h)+V(-2u)$. Thus $V(-u)=V(u)$.

Use the change on the pure pair $x,y$. By the reflection hypothesis the two outputs have the same fraction. Therefore
$$
 V(x+y)=C(x,y)(w(x),b(y)),\quad
 V(x)=(w(x),0),\quad V(y)=(0,b(y)).
$$
$C$ is positive and equals one on nonzero pure inputs. Fix any nonzero $x,y$. Denote $ix+jy$ by $ij$ or $(i,j)$. Divide pass and fail separately by $w(x),b(y)$ for the calculation, which preserves ray equalities. Let $C_{ij}=C(ix,jy)$ and $A_{ij}=1+1/C_{ij}$ for mixed rows. Comparing $(11,10)$ to its output $(21,0\,1)$ gives $A_{11} A_{21}=r$. The corresponding pure dark input gives $A_{11} A_{12}=r$. These identities hold at all $x,y$, so
$$
  r>1,\quad C_{21}=C_{12}=d,\qquad C_{41}=C_{22}=C_{11}=c.
$$
Let $c'=C_{1,-1}$. At this point equality of $c,c'$ has **not** been assumed.

## 3. The short rigidity argument

Write $t=w(3x)/w(x)$. The private change on $((2,1),(1,-1))$ gives
$$
       \frac{rd+c'}{d+c'}=\frac{t+d}{rd}.
$$
Using $((1,2),(-1,1))$ gives the same identity with $b(3y)/b(y)$ in place of $t$, by global sign reversal. Thus those two ratios agree. On $((2,1),(2,-2))$ the answer gives
$$
       \frac{rd+rc'}{d+rc'}=\frac{r^2c'}{c'+t}.
$$
Solving the two identities for $t$ gives
$$
 t=(r-1)d\left(1+\frac{rd}{d+c'}\right)
   =(r-1)c'\left(1+\frac{rc'}{d+c'}\right).
$$
Subtract to get $(r^2-1)(d-c')=0$. Therefore $d=c'$. Replacing $y$ by $-y$ keeps $t$ fixed and gives $t=(r-1)(1+r/2)c$ as well. Thus $d=c'=c$. Now $r=(1+1/c)^2$. Since $r$ is universal, the same $c$ occurs at **every** mixed row. Change the input to $((2,1),(1,1))$. It had the same fraction as the first experiment. The two output ratios are
$$
                  (tc+1)/(rc)=(t+c)/(rc).
$$
Hence $(c-1)(t-1)=0$. As $r=(1+1/c)^2$, the value $t=(r-1)(1+r/2)c$ is greater than 2. We conclude $c=1$.

Finally change the pair $(x+y,x')$ for $x'\in A$. The dark component doubles, forcing $w(x+x')+w(x-x')=2w(x)+2w(x')$. Exchange the roles for $b$. Real-valued parallelogram charges are quadratic by [the pair proof](Pools.md). This proves necessity. The [polynomial check](factor.py) verifies an independent elimination once reflection of the sizes is known.

## 4. What remains free

For a two-axis table even $w(i)=i^2,b(j)=7j^2$ passes the entire private test. Equal calibration on the two unit inputs removes this anisotropy. In many coordinates use a complete family of coordinate questions with common tag odds. Each coordinate versus its complement splits the same total. Splitting one coordinate at a time gives $N(f)=\sum_i k_i f_i^2$, $k_i>0$. Unit relabelling symmetry or equal tag odds for the elementary inputs fixes a common unit. This concerns equal **experimental letters**, independently of occurrence among raw addresses.

With this total, every additional blind binary question has a nonnegative quadratic pass charge $q\le N$. Indeed the scale is now known, hence the pass component obeys the parallelogram equation. It suffices to test shifts by the letters, by [the Lean proof](lean/Lean.md). Unrestricted reuse of the lattice matters. On a bounded box a small multiple of $x_1x_2x_3x_4$ added to $N/2$ preserves every available letter second difference, global sign and both inequalities, while violating general exchange.

Without consistent pooling, even a perfectly hidden mixer permits replacing the final pass fraction $p$ on every panel by $p^2/(p^2+(1-p)^2)$. It preserves the anchors and all mixer equalities. On repeated pure tags ratios would then square their multiplicities, contradicting anonymity and restriction. Without hidden mixing, powers $|i|^k,|j|^k$ pass the other controls. The input $((1,1),(1,0))$ reports $2/3$, but the changed input reports $8/9$ for $k=4$. This failure needs only two rows and two axes.
