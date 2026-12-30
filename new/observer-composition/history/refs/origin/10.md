# 10 · What does consistency force if occurrences have probabilities?

[09 · Possible histories](REPORT-09.md) · [Exact experiments](evidence/continuation.txt) · [Lean variance identity](Mixture.lean)

A history need not reveal its initial target to an observer. There is a remarkably tight relationship between the possible initial targets and the laws of continuing histories.

**Every law of continued effective calls giving equal weight to equally long spellings of the same complete effect is a unique mixture of simple uniform walks. Each component corresponds to one proper, nonempty affine state of the feasibility test.** No independence, stationary preparation, choice of a time origin at equilibrium or maximization of entropy is used in this classification.

## 1 · What is being required?

Keep the finite rank $N$, the alphabet of all nonzero profiles and the restricted actions of [08](REPORT-08.md). Write $g_w$ for the whole partial effect of a word, $D_w$ for its nonzero input domain, and $p(w)$ for the weight of all histories starting with that word. Impose

1. $p(\epsilon)=1$, $p(w)\ge0$, and $p(w)=\sum_a p(wa)$. This is the question about indefinitely continuing activity. Termination would require a different normalization.
2. $p(w)=0$ when $g_w$ is empty.
3. **(P)** If $g_w=g_v$ and $|w|=|v|$ then $p(w)=p(v)$.

These assumptions go beyond F20. In particular (P) is an explicit probability requirement. The primitives provide the equivalence relation. They do not require any assignment of probability to it. Our question is how much follows once indistinguishable spellings at the same duration are treated equally. [Observer 18](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b2a199058e1174e702a1c660d04c0c4ee47426f0/new/observer-composition/REPORT-18.md) makes the comparison of effects operational with two-sided feasibility tests.

## 2 · The exact formula

Let $\mathcal D$ consist of all nonempty affine subsets $D$ of $V$ avoiding zero. Each has the form $x+W^\perp$ for a unique nonzero actor span $W$. Put $r_D=\dim W$ and $d_D=2^{r_D-1}$. The formula for nonempty words is

$$\boxed{p(w)=\sum_{D\in\mathcal D,\ D\subseteq D_w}\pi_D\,d_D^{-|w|}},\qquad
\pi_D\ge0,\qquad\sum_D\pi_D=1.$$

Conversely every such vector gives a law satisfying the three conditions. In particular **equal domains alone now suffice** at fixed length. The initial premise compared domains and outputs together.

To understand a component $D$, pick any $x\in D$. At each call allow the actors in $W$ that hit the current target. There are exactly $d_D$ of them. Give them equal weights, then perform the chosen turn. The eligible choices do not depend on which representative of $D$ was used. A word is permitted precisely when $D\subseteq D_w$, by [09, section 2](REPORT-09.md). This proves the converse and constructs every displayed component. The next section proves uniformity within a component is forced.

## 3 · The counting lemma that forces the formula

Fix any feasible nonempty full effect $g$ with input domain $D=x+W^\perp$ and $g(x)=y$. Among all its length-$l$ spellings, count the fraction beginning with a fixed $k$-letter opening $v$. As $l$ grows through lengths where $g$ occurs this fraction tends to

$$\begin{cases}
d_D^{-k}&D\subseteq D_v,\\
0&\text{otherwise}.
\end{cases}$$

This assertion concerns counts alone. There is no probability law on physical histories in the lemma.

**Proof.** Use the graph $C=(x+W)\setminus W^\perp$ of [09](REPORT-09.md), of constant degree $d=d_D$. The spellings in question are exactly the length-$l$ walks from $x$ to $y$ whose edge actors span $W$. First drop the span condition. Each walk determines a unique spelling from $x$ and conversely. Write $K$ for the adjacency matrix divided by $d$. Thus $d^l K^l(x,y)$ counts the unconstrained walks from $x$ to $y$.

If $W$ is totally silent, the graph is complete bipartite with equal sides of size $d$. For each positive length the entry of $K^l$ at a compatible endpoint is exactly $1/d$. Otherwise every vertex has a triangle, every pair is at distance at most two, and there is a walk of exactly four steps between every pair. For a pair at distance one use a triangle and the edge, for distance zero or two add backtracks. Hence every entry of $K^4$ is at least $d^{-4}$. Subtract the constant matrix with that entry. The remaining nonnegative matrix has row and column sums $1-|C|d^{-4}<1$. Iteration contracts every difference from the uniform distribution in the sum of absolute values. Thus $K^l(x,y)\to1/|C|$.

A missing span lies inside at least one of $2^{r_D}-1$ hyperplanes of $W$. At each move a specified hyperplane offers either zero or $d/2$ choices, since the current hit is a nonzero linear functional on $W$. Thus the number of deficient walks is bounded above by $(2^{r_D}-1)(d/2)^l$. In rank one none is deficient at positive length. This bound divided by $d^l$ tends to zero. It also bounds the discarded walks with any prescribed opening.

If $v$ is possible from the domain, it ends at some $z$. The unrestricted count with that opening is $d^{l-k}K^{l-k}(z,y)$. In the bipartite case the parity of the remaining segment is automatically compatible. Divide by the endpoint count and let $l$ tend to infinity. Removing the deficient walks leaves the same limit. An incompatible opening has zero count identically. This proves the lemma.

## 4 · From long words to all possible laws

At each length $l$ group prefixes according to their full effect. By (P) the conditional distribution within any group of positive mass is uniform. Therefore the probability of opening $v$ is the weighted average of the counting fractions just proved. The set of possible effects is finite. Consequently the error in replacing all those fractions by their limits tends to zero simultaneously, including effects that occur at just one parity of length.

The initial domains along any infinite feasible history shrink by inclusion. They stabilize since $V$ is finite. Define $\pi_D$ as the probability of stabilizing at $D$. Equivalently take the limits of the corresponding finite-prefix masses. Existence can also be seen without introducing infinite sample points. The probabilities of containing each specified subset decrease, hence converge. Inversion by finite inclusion recovers the masses of the exact domains. No mass lies on an empty domain or the full initial space at positive length. Taking the limit in the weighted average proves the formula.

Under a single component $D$, the chance of the first $l$ actors failing to span $W$ is at most $(2^{r_D}-1)2^{-l}$ by the same hyperplane count. Therefore stabilization occurs at $D$ with probability one. Different components have disjoint eventual-domain events. This proves uniqueness of the mixture and characterizes its extreme points.

A consequence for actual identification follows without selecting a representative of $D$. An indefinite possible history leaves a definite set of compatible starts. An extreme law corresponds to that very set. A general law is uncertainty over those possibilities and nothing further at this level of description.

## 5 · Exactly how many frequencies determine the law?

A word of length $r_D$ with initial domain $D$ exists by [06](REPORT-06.md). Repeat its last letter until length $N$. This preserves the initial domain since the last actor still hits. Pick one such word $v_D$ per domain. Then

$$p(v_D)=\sum_{E\subseteq D}\pi_E d_E^{-N}.$$

These equations are triangular under inclusion, with nonzero diagonal. Start with the singleton domains and subtract the already determined smaller terms. Thus the complete length-$N$ prefix distribution determines the whole law.

This bound is sharp for $N\ge2$. At length $N-1$ no singleton domain can occur. The distribution is specified by fewer numbers than the number of components since words with the same domain have equal weights. The linear map from component weights to that list has a nonzero kernel. Summing over all words shows each kernel vector has coefficient sum zero. Its normalized positive and negative parts give two laws agreeing at length $N-1$ and hence at all shorter lengths. The triangular equations distinguish them at $N$. One can mix both with a common positive background to keep every feasible word of positive weight.

This is the depth of **the entire frequency table**. A single sample of that length need not identify either the law or the target. The [exact replay](continuation.py) in dimension four recovers 240 rational coefficients and constructs the opposing measures through depth three. It also checks all 327,840 pairs of nonzero prefix effects and components, including identity prefixes, for the exact extension count.

## 6 · What happens if duration itself must leave no mark?

If equal effects receive equal prefix probabilities even for different lengths, $p(aaa)=p(a)$ by [08](REPORT-08.md). Since prefix probabilities can only decrease, after the first $a$ another $a$ is certain. The same argument applied repeatedly forces constant histories. Conversely any mixture of constant histories satisfies this condition by purity of a whole hit set.

This is stronger than removing a clock from the observer's display. It asks that a prefix and a strictly more specific extension carry the same probability whenever their whole effects coincide. For continued activity the cost of that demand is exact.

[11 · When a unique law follows and when it does not](REPORT-11.md)
