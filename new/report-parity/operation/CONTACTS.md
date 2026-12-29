# Even the entire sequence of meaning contacts can have a hidden realization

Take the [two ten-role inputs](LAST.md) and sample **two independent** individual histories, each with the [external uniform law](UNIFORM.md) on its own ready ordered pairs. Record the two ordered operand meanings at each time in each history. Keep the two resulting sequences separate. Forget the identity of the individual representatives.

With **positive probability** these two complete infinite sequences, starting at the very first act, also have the following realization.

* There is one sequence of ordered pairs of individual indices that works on **both** inputs. Its left and right meaning contacts are exactly the two recorded sequences, respectively, at every act.
* It starts with the 44 specified individual acts, and all jointly compatible individual pairs eventually act. The two starting tables are the only remaining possibilities forever.

In contrast, with probability one the two individual histories actually sampled each determine their own starting table in finite time. The positive probability above concerns existence of a different realization. There is no claim that the two numerical meaning sequences coincide, or that a record containing the initial assignments hides the bit.

This extends [matching frequencies and tails](NORMAL.md). In fact the event of admitting the shared realization can have conditional probability arbitrarily close to one after suitable finite common beginnings. The fraction of individual realizations giving a prescribed companion sequence can nevertheless be exponentially small.

## Counting a specified contact

An act with ordered input values $x,y$ uses one pair out of

$$
A_{xy}=H_x H_y-D_{xy}
$$

where $H_x$ counts all individuals of value $x$ and $D_{xy}$ counts previous acts of that ordered type. Apply the formula only to positive types. Each act removes exactly one pair from future use, orders counted separately. The word so far determines the counts since the output is $x+y$. The same formula works for joint values, using letters positive on both sides. Each finite word has exactly $\prod_i A_{x_i y_i}(i)$ individual realizations, computed just before each act, ending the count at zero if an act is impossible. Every choice at a given prefix gives identical counts for the next step.

For one marginal word from uniform sampling, the next-letter probabilities are therefore $A_{xy}/\sum A_{uv}$ given the meaning word alone. For the joint word they are the **product of the two marginal probabilities**, by independence. This is a probability on two separate histories. Sampling uniformly among common acts would give a different formula.

## Changing a finite beginning preserves null sets in one direction

Let $P$ be the joint word law. Almost every word has uniform letter frequencies by [the preceding result](NORMAL.md#why-the-frequencies-agree-with-uniform-sampling). Replace its first $N$ letters by balanced blocks as in [the construction](NORMAL.md#a-stronger-statement-about-entire-sequences), taking the least eligible $N$. Eligibility checks countably many prefix counts, so this is measurable. Write $R$ for the law of the changed word.

**Claim.** $R\ll P$. Thus every probability-one property of the pair of meaning words under $P$ still holds under $R$. The latter is concentrated on words with a common realization, which proves positive probability under $P$.

Fix a possible length $N$ and an original prefix $w$ of that length with positive probability. Its balanced replacement $v$ also has positive probability since each of its finitely many acts is legal. Write $P_w,P_v$ for the two laws of subsequent letters. For the moment ignore the choice of the least $N$. Stop comparing the laws at the first $n\ge N$ where the original prefix followed by the tail so far fails
$3n\le900 C_z(n)\le5n$ for some joint output $z$.

Before this stop the original marginal populations are each at least $15n/300=n/20$. For the replaced word they are at least $15n/450=n/30$ by [the reserve estimate](NORMAL.md). Thus in both marginal histories each positive type has at least $n^2/900-n$ choices out of at most $(n+10)^2$. This bounds every joint-letter probability below by a fixed positive constant since $n>202{,}500$. In particular every next letter is possible on both prefixes up to the stop.

Changing the beginning alters each population and each previous-visit count by at most $N$ along a common tail. Each marginal numerator and denominator consequently changes by $O(Nn)$, and the denominators are bounded below by a positive constant times $n^2$. Thus the two joint-letter probability vectors $p,q$ differ by $O(N/n)$ coordinatewise, with $q$ denoting the probabilities after replacement.

Use the $P_w$ probabilities until the stop and $P_v$ probabilities thereafter. Against $P_v$ the finite likelihood ratios of this auxiliary law are a nonnegative martingale. Before the stop the conditional second-moment multiplier is

$$
\sum_a p_a^2/q_a=1+\sum_a (p_a-q_a)^2/q_a\le1+cN^2/n^2
$$

for a constant $c$. After stopping the multiplier is one. The product of the bounds is finite for fixed $N$. The martingale therefore converges in $L^2$, and its limit is a density for the auxiliary law since it gives the right integrals on all finite cylinders. On the event of never stopping the auxiliary law agrees with $P_w$. For each cylinder intersect it first with survival to time $m$, then let $m$ tend to infinity. Equality on these cylinders gives equality of the restricted measures. Hence $P_w$ restricted to never stopping is absolutely continuous with respect to $P_v$.

The event that this $N$ was selected is contained in never stopping. Restricting further preserves the implication for null sets. Summing over the countably many $N,w$ proves the claim. This proof compares the original transition probabilities before the stop. It never treats conditioning on an infinite future event as leaving those probabilities unchanged.

For precision one can use a Borel event $E$ of words starting with the special block, having uniform letter frequencies and passing every rank availability test of [Stream](Stream.lean). These are countably many conditions on finite counts and their limits. Then $R(E)=1$, so $P(E)>0$. Each word in $E$ has the claimed common realization.

## A high chance of compatibility and very few matching realizations

There are arbitrarily long common individual prefixes after which independent uniform continuations have probability as close to one as desired of producing words that admit a common realization extending that prefix. Indeed $P(E\mid\text{first }m\text{ letters})$ tends to one almost surely on $E$ by the bounded martingale convergence theorem for increasing information. Choose prefixes on such a word and realize them by the rank enumeration. Conditioning instead on these particular individual prefixes gives exactly the same distribution of future letters by the counting formula. Every completion in $E$ uses the same ranks up through the prefix. This is an existence statement about starting prefixes. It gives no such bound at act 44 itself.

Now fix a pair of words in $E$. Among the left individual histories realizing the first $m$ left letters, what fraction also realize the first $m$ prescribed right letters when the same individual indices are used on the right? The fraction is

$$
\frac{\prod_{i<m} A_{\mathrm{joint}}(i)}
     {\prod_{i<m} A_{\mathrm{left}}(i)}
=225^{-m+o(m)} .
$$

Indeed each common transcript projects injectively to its left index sequence. The joint populations are asymptotic to $i/225$ per value and marginal populations to $i/15$. All spent corrections are at most $i$. Thus the ratio of the next numbers of choices tends to $(15/225)^2=1/225$, and averaging logarithms proves the formula. It also holds with right and left exchanged. Under uniform sampling all individual histories giving a specified marginal prefix have the same probability, by the menu denominators. This count concerns **one prescribed companion word**. It does not bound the union over other possible companion words.

## Evidence and scope

[Contacts.lean](Contacts.lean) proves the exact count by partitioning the ordered product list into used and fresh constructions, with no duplicates. It verifies the link to `Allowed` for a positive type under the [four original permission premises](FAIR.md). For joint types apply the count with colours given by both meanings and use [the two projections](Together.lean). Distinct individuals and the presence of all parents hold by induction from the tagged leaves and freshness. [Rounds.obl](native/Rounds.obl) checks the finite contact and output arithmetic used in the [joint construction](BALANCE.md).

The probabilistic conclusions and asymptotic counting are paper proofs. In addition to [the probability references](UNIFORM.md#probability-tools-and-limits), the argument uses the standard upward theorem for conditional expectations on increasing sigma fields, here generated by the finite prefixes of a finite-alphabet sequence. The existence proof changes words in a mathematical construction. It adds no method of choosing an act to the framework.

[Verification index](INDEX.md#balance-and-sampling)
