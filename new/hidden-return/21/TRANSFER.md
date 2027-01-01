# 21.2 · What the minus means

Write $P_z,R_z$ for signed parents of grades $36+z,100+z$ with $z\in M$. Both are positive-stock grades. Their internal comparison is one. All products $P_zR_z$ have grade 64, so write them as $\epsilon_z C$, with $\epsilon_z=\pm1$ and one chosen representative $C$. The numerical pair at 63 is $(27,91)$, at 94 it is $(122,58)$.

**Exchange theorem.** The formal contacts $S_z=(P_z+R_z)/\sqrt2$ exchange with sign
$$
                  (-1)^{B(z,w)}\epsilon_z\epsilon_w .
$$
This is a formal coefficient identity. No coherent sum or normalizing process is charged as available.

**Proof.** Set $b=B(z,w)$. The parent cross array is
$$
 \begin{pmatrix} b&1+b\\1+b&b\end{pmatrix}
$$
over the bits. Comparing only the produced grades always gives zero. But $P_z=\epsilon_z R_z C$, since $C$ anticommutes with each right parent. Factor the two formal contacts to obtain
$$
 S_zS_w= R_z R_w(1-\epsilon_z C)(1+\epsilon_w C)/2.
$$
Here $C^2=-1$. Equal orientations leave just $R_z R_w$. Opposite orientations leave the extra factor $\epsilon_w C$, changing sign under interchange. This proves the formula. The involution convention multiplies odd letters by a common imaginary unit up to calibration. The equal-length order comparison is unchanged for matched orientations.

Thus 30 distinct unordered pairs give a minus and 15 a plus when the product lines are aligned. In particular 63 and 94 give a minus. Reversing one line removes it. A simultaneous sign reversal of both parents of one bank leaves the order comparison invariant. This specializes the [same-line product argument](LEDGER.md) to the commissioned positive stock.

<!-- page -->

## 21.3 · A two-offer transfer theorem

The reduction works in any signed chart of the preceding form. Assume a subspace $Z$, grades $c,d\in Z^\perp$ with $B(c,d)=1$, $Q(c)=1$, $Q(d)=0$, a signed base $C$ of grade $c$ and a bookkeeping product $D$ of grade $d$. For each allowed odd $z\in Z$ take a continuing right parent $R_z$ of grade $z+d$ and define $T_z=R_zD$. Thus $D^2=1$, $T_z^2=-1$ and $D$ commutes with each $T_z$. It need not commute with $C$.

**Theorem.** Start the moving role at $Y=C$. Offer $R_z$ and then $T_z$ on every letter. Exactly one hits. For a word with ordered product $W=\prod T_z$ of grade $v$, the accumulated role is exactly
$$
                    Y=CW D^{Q(v)} .
$$

**Proof.** At this value the hits are $1+B(v,z)$ and $B(v,z)$. The first action preserves the second test because the two actors commute. Hence the update is multiplication by $T_zD^{1+B(v,z)}$. Move the extra $D$ factors to the right. The new exponent equals $Q(v+z)$. The empty word supplies the base case. This is the [Lean transfer lemma](proof/Stock.lean) with the stated pairing calculation.

The grade map $v\mapsto c+v+dQ(v)$ is injective since $d$ pairs with $c$ and hence lies outside $Z$. A sign remains a sign at a fixed grade. Two consecutive copies of a letter negate $Y$. Interchanging adjacent letters gives exactly their exchange sign, even inside a longer word. The pair generates eight states, the quaternion group, and the full menu generates 32. Indeed the grades span two and four dimensions respectively, and a repeated letter supplies both signs over each grade.

<!-- page -->

## 21.4 · What a transfer actually costs

The previous sizes are minimal for exact signed state retention. They are also minimal for the following weaker interface. At any cut one may demand whether the current product is the positive identity. Given two different products, append a word spelling the inverse of the first. This is available as a positive list since a cube gives the inverse of an odd generator. Only the first then passes. If only the grade is required, the counts are four and sixteen. A free external indication of the word would change the memory question.

For fixed $z$ that pairs with some available $w$, start either at the base or after $w$. The two required grade increments are $z+d$ and $z$. They are distinct and nonzero. One fixed direct offer cannot implement both, even allowing a miss. Two suffice, with one successful write. The lower bound concerns direct, fixed offers to this encoding. State-dependent selection is a different resource.

**Implementing the missing grade.** In the actual chart $c=64,d=100$. No grade 100 is installed. Use signed helpers $R,T$ of grades 134 and 226, and set $D=RT$. They commute and are odd. For either selected $z$, both helpers hit $R_z$. Offer $R_z$ directly, turn that same occupied operand by $R$ then $T$, offer the result $T_z$, and undo the two changes. All four helper operations hit. The scan thus has six issued operations, five hits and one miss. Grade 100 occurs only in the proof.

For the larger menu, restrict to helper pairs of grades $r,r+100$ with $r\in M$. Coverage needs $B(r,z)=1$. In the five-index picture the chosen helper edges must assign distinct incidence signatures to all five vertices, since an edge $z$ needs some test separating its endpoints. Two tests give only four signatures. Three suffice, for example the three consecutive edges of a four-vertex path. [Enumeration](data/experiment.json) gives 80 triples. This is a grade coverage result. Interchangeable signed helpers must share $D$, or carry their known sign corrections. No simultaneous installation of all ten is inferred.
