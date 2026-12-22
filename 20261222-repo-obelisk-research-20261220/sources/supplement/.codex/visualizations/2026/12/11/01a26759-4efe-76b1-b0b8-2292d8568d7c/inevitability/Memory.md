# What the four-state cutoff can see

**An exact separation theorem for the 60° family**

Can we throw away the numbers and recover the cost of classical memory from the way operations compose? In the experiment in this note, the answer is no. Even keeping the ranking of **every individual probability**, including all ties and all forward sequences, leaves the decision open. One comparison with a fair mixture restores it.

There is a sharp minimum. When the preparation scale is unknown, **two exact, individual probability entries suffice, and one never suffices**. These claims are checked in Lean 4.36.0. The statement is about deciding whether the specified family admits a four-state model for the full table. Testing an arbitrary device for agreement with that table is a different task.

## 1. Fix the experiment

On the response plane use the two gates

$$
 A_a=a\begin{pmatrix}1&0\\0&-1\end{pmatrix},\qquad
 B_a=a\begin{pmatrix}1/2&\sqrt3/2\\ \sqrt3/2&-1/2\end{pmatrix}.
$$

The normalized coordinate is fixed, giving the three-by-three matrices used in the repository. Gates act on column vectors. Thus $B_a A_a$ applies A first. The preparations are the four points $(\pm\ell,0),(0,\pm\ell)$. Read either coordinate $x$ as a positive-outcome probability $(1+x)/2$. The 56 entries use the empty word, both single gates and the four ordered two-gate products. The model may have singular preparation matrices.

Write $F(a,\ell)$ for the existence of a four-state model with bounded readouts, stochastic transitions and stochastic preparations that agrees on those entries. We use the repository theorem [four_state_sixty_cutoff_iff](sources/ObeliskV6/Analysis/Memory/FourStateSixtyCutoff.lean#L475) with $0\le a$, $0<\ell$, $2\ell^2\le1$.

$$ F(a,\ell)\quad\Longleftrightarrow\quad 3a^2\le2. $$

The geometric and operational proof is an input to these results. The threshold below is obtained from this theorem under its stated assumptions. For the two interior examples take $a_-=4/5$ and $a_+=33/40$. Then $3a_-^2=48/25<2$ and $3a_+^2=3267/1600>2$.

## 2. The actual gates break the proposed uniform law

Let $P=B_aA_a$ and $Q=A_aB_a$. They commute, because on the response plane they are $a^2$ times rotations by $60°$ and $-60°$. If there were a single matrix $Z$ with $P=ZQ$ and $Q=ZP$ then

$$ P^2=ZQP=ZPQ=Q^2. $$

Yet the two squares are scaled rotations by $120°$ and $-120°$ and differ for every $a\ne0$. This obstruction uses neither centrality nor invertibility of the proposed correction matrix. When $a>0$ the two order corrections are inverse rotations of order three. They cannot be identical. The example precludes a direct identification of these two gates with a uniform exchange pair. It does not exclude a representation using extra preparations, controls or observations.

Check [Sixty.lean](Sixty.lean), theorem ExchangeSixty.noCommonDefect.

## 3. No rule on the full algebra of gate words will decide the cost

Suppose we allow all forward and inverse products and retain every equality between them. Write $k(w)$ for the number of forward operations minus the number of inverses. Each word is the identity on the normalization coordinate and acts by $a^{k(w)}U_w$ on the plane, with $U_w$ an orthogonal product independent of $a$.

Multiplying by the transpose gives the scale squared. For $0<a<1$ this scalar determines $k(w)$. Hence two words agree exactly when they have the same net exponent and the same undamped matrix. This condition is independent of $a$. It identifies the generated groups, even with their two distinguished generators and inverses. The isomorphism sends the value of a word to the value of the same word at the other retention. Equality in both directions makes the map well-defined and bijective. Concatenation proves multiplicativity.

At $\ell=1/2$ the two examples have identical equality tables and opposite answers for $F$. No function of that entire table decides the cutoff. In fact, [SameWords.lean](SameWords.lean) allows an enlarged alphabet with a factor $a^k$ multiplying an individual reflection for any integer $k$. The cases $k=1,-1$ are the physical gate and its mathematical inverse. Inverses are used only for the algebraic claim.

## 4. Even all rankings together leave the same ambiguity

For any test $t$ consisting of one of the four preparations, an arbitrary forward word of length $m$ and either probe, its probability has the form

$$ p_a(t)=\frac{1+\ell x_t a^m}{2},\qquad x_t^2\in\{0,1/4,3/4,1\}. $$

Indeed the twelve directions in $30°$ increments are closed under both undamped reflections. [Orbit.lean](Orbit.lean) checks closure by evaluating the actual matrices and proves the assertion for all finite words by induction.

To compare two individual probabilities at the same positive scale, first compare signs. For two coefficients of the same nonzero sign, compare the squared magnitudes, reversing the order for two negatives. The quantities are $ca^{2m}$ and $da^{2n}$ with $c,d\in\{1/4,3/4,1\}$. Swap sides as needed so that $m\ge n$ and cancel $a^{2n}$. With $k=m-n$, only three ratios strictly between zero and one can matter, namely $1/4,1/3,3/4$.

| Length gap | Position of both values of $a^{2k}$ |
|---|---|
| 0 | Both equal 1 |
| 1 or 2 | Strictly between $1/3$ and $3/4$ |
| 3 | Strictly between $1/4$ and $1/3$ |
| At least 4 | Strictly below $1/4$, since $(33/40)^8<1/4$ |

All strict comparisons and ties agree. Both outcomes are covered as the opposite preparation complements the probability. [Ordinal.lean](Ordinal.lean) checks the arithmetic. [Rankings.lean](Rankings.lean) proves that **no predicate of both the complete word equality table and the complete individual probability order can characterize $F$**. This impossibility allows unlimited computation.

## 5. Recover the decision using one fair choice

Start on the right. Let $p$ be the direct positive horizontal probability. Let $q$ be the corresponding probability after applying A then B. Since the net rotation is $60°$,

$$p=\frac{1+\ell}{2},\qquad q=\frac{1+\ell a^2/2}{2}.$$

Consider a fair mixture. On heads count direct positive outcomes. On tails count negative outcomes after BA. Its success probability is $C=(p+1-q)/2$. Then

$$ q-C=\frac{\ell}{8}(3a^2-2). $$

Since $\ell>0$, **four states suffice exactly when $q\le C$**. Equivalently, $3q\le1+p$. A numerical estimate of the angle, retention or preparation scale is unnecessary once this family is given. The fair mixture adds a meaningful operation on probabilities. The order of the unmixed outcomes alone cannot reconstruct it.

| Retention | Direct $p$ | Turn $q$ | Fair mixture $C$ | $q-C$ | Four states |
|---|---:|---:|---:|---:|---|
| $4/5$ | 0.75 | 0.58 | 0.585 | −0.005 | Yes |
| $33/40$ | 0.75 | 0.585078125 | 0.5824609375 | +0.0026171875 | No |

The table uses $\ell=1/2$. Replacing BA by AA gives the same rule for the **bounded three-state intertwining model** at $0<\ell\le1/2$. Its threshold is $3a^2\le1$. That theorem concerns a global realization. The four-state conclusion directly concerns agreement on the 56 entries.

[TwoEntries.lean](TwoEntries.lean) checks both rules. [Compare.lean](Compare.lean) gives an alternative using the average of the two return experiments AA and BA compared with the average of the direct horizontal responses from the right and top preparations. The signed margin is identical.

## 6. Prove optimality with an unknown preparation scale

Choose any single fixed test $t$ of any finite length $m$. Use the two retentions above but allow different preparation scales

$$\ell_-=\tfrac12 a_+^m,\qquad \ell_+=\tfrac12 a_-^m.$$

Both belong to $(0,1/2]$. The products $\ell_- a_-^m$ and $\ell_+ a_+^m$ coincide, so the chosen test has exactly the same probability on both systems, including the case $m=0$. Four-state feasibility still differs. Thus no individual entry, even with its full real value, suffices uniformly. Combined with §5 this proves the exact minimum of two.

The lower bound allows unknown scale. With known positive scale, $q$ alone suffices. It counts exact unmixed entries, allowing arbitrary forward lengths and either coordinate, with a fixed choice of test. It gives no finite sampling guarantee and no bound for a new measurement that mixes interventions before readout.

Check FourRank.indistinguishableAt and FourRank.oneNeverSuffices in [TwoEntries.lean](TwoEntries.lean).
