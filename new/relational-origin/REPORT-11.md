# 11 · One law from three directions, and still no selected history

[09 · Fixed duration](REPORT-09.md) · [10 · All consistent laws](REPORT-10.md) · [Exact counts](evidence/continuation.txt) · [Try it](histories.html)

Let $N$ be the finite comparison rank, $m=2^N-1$ the number of nonzero target profiles, and $d=2^{N-1}$ the number of actors hitting each one. For a nonempty feasible actor word $w$ let $r(w)$ be its actor span dimension. Three distinct questions give the same weights.

$$\boxed{\nu(w)=\frac{2^{N-r(w)}}{m\,d^{|w|}}.}$$

Use $\nu(\epsilon)=1$ and zero for infeasible words. The numerator is the number of possible initial targets. In particular $a$ has weight $1/m$ and $aa$ has weight $1/(md)$. The formula can be obtained without initially specifying a preferred target, a transition rate or an entropy objective. We give the exact hypotheses each time.

## 1 · Consistency after one repeated call

Assume the three conditions of [10, section 1](REPORT-10.md), including equal prefix weights for equal effects at the same length. Add only the following two requirements.

* **One fully identifying prefix has positive probability.** Its initial domain is a singleton. Equivalently at least one positive-probability finite word has full span.
* **One-step consistency under immediate repetition.** Whenever $p(a)>0$, the distributions of the very next actor after $a$ and after $aa$ coincide. These two histories have identical possible future words, since their current possible targets are both $H_a$. This equality of next probabilities is an extra requirement on the law. F22 for a feasibility bit alone only gives equality of the possibilities.

**Theorem.** These requirements force $p=\nu$. Neither a Markov law on arbitrary pasts nor stationary initial conditions are required.

**Step 1 · A single repeat detects hidden variation in the number of choices.** In the mixture of 10, condition on the first letter $a$. In each remaining component $D$, put $s_D=1/d_D$. The chance of one more $a$ is $s_D$ and of two more is $s_D^2$, since $a$ remains eligible. The equality of the two next-letter distributions applied just to letter $a$ yields

$$\mathbb E(s_D)=\frac{p(aa)}{p(a)}=\frac{p(aaa)}{p(aa)}
=\frac{\mathbb E(s_D^2)}{\mathbb E(s_D)}.$$

Consequently $\operatorname{Var}(s_D)=0$. Every positive component permitting $a$ has the same dimension. This is valid for arbitrary real weights. [Mixture.lean](Mixture.lean) checks the scalar variance argument over rational weights.

**Step 2 · A single fully identified start propagates to all starts.** The singleton hypothesis means some singleton component has positive weight, say $\mu(x)=\pi_{\{x\}}>0$. For every $a$ hitting $x$, step 1 excludes all nonsingleton components after that $a$. Thus the possible initial points after observing $a$ are distributed proportionally to $\mu$ restricted to $H_a$. Observing $aa$ gives the same initial distribution, since all these components have the same $d$. Their current targets are respectively $T_a z$ and $z$.

In a singleton component at current target $u$ the next actor $b$ has probability $B(u,b)/d$. Equality for every $b$ therefore implies

$$\sum_{z\in H_a}\mu(z)B(T_a z,b)=\sum_{z\in H_a}\mu(z)B(z,b).$$

These are ordinary real sums. They determine the entire measure on $H_a$. Indeed subtract twice each sum from its mass to get the signed sums against $(-1)^{B(z,b)}$. These signs are orthogonal over $b$ by separation and cancellation. Hence $\mu(T_a z)=\mu(z)$ for every $z\in H_a$. Every neighbor $y$ of $x$ occurs this way using $a=x+y$. Connectedness now propagates a common positive weight to every nonzero target. Each nonzero actor hits some such target. Step 1 excludes all remaining components. Thus each starting target has weight $1/m$, proving the formula by 10.

**Converse.** Start uniformly on nonzero profiles. At each target choose a hitting actor uniformly and take the resulting step. Given any feasible word, the possible initial targets are equiprobable, and their images are also equiprobable. Hence every next-letter distribution depends only on the current set of possible targets. This implies the stated repetition test, as well as the stronger Markov property for that entire F22 view. Full-span prefixes occur with positive probability.

The assumptions matter. A uniform mixture over forever-repeated single actors passes the repetition test but never identifies a target. A single fixed starting target with uniform choices thereafter obeys 10 and permits full identification but fails the repetition test. With (P) removed, one may at the first call choose uniformly, then at each possible-target set choose uniformly from all actors hitting at least one member. This rule respects the entire feasibility state, gives every feasible word positive weight and passes the repetition test. After $a$ it gives every possible actor probability $1/m$, whereas the displayed law gives the repeat probability $1/d$. Thus the conclusion of step 1 would fail without (P).

## 2 · Counting possible histories without introducing chances

Take **all distinct feasible words** of length $l$, each counted once. Compare this with counting all $md^l$ paths, where the starting target is retained. The latter count gives relative frequency $\nu(v)$ to each fixed prefix $v$, at every $l\ge|v|$. Indeed each of its $2^{N-r(v)}$ possible starts admits exactly $d^{l-|v|}$ completions. A full-span word has one starting point, so the two ways of counting agree on each such word before normalization.

For a proper hyperplane of actors, at most half of the $d$ next choices lie inside at each step. There are $m$ hyperplanes. Thus the fraction of paths failing to attain full span by length $l$ is at most $m2^{-l}$. More precisely, conditional on the initial segment having rank $r\ge1$, exactly $2^{r-1}$ of the $d$ hitting choices are already in its span. The current target still hits the previous actor, so the functional on that span is nonzero. The rank stays put with fraction $2^{r-N}$ and increases otherwise. Starting at rank one after the first letter gives

$$\Pr_\nu(r_l=N)=\prod_{j=1}^{N-1}(1-2^{j-l})\quad(l\ge1).$$

For verification, $r_l-1$ follows exactly the rank recurrence of $l-1$ independent uniform columns of $N-1$ bits. Count full rank by selecting the $N-1$ rows successively outside the span of earlier rows. When $l<N$ one factor is zero.

Project the path count onto words. Its full-rank fraction is no greater than the corresponding fraction among distinct words because ambiguous words had more than one starting point. Both distributions agree conditionally on the full-rank subset. Hence their total variation distance is at most the failure fraction above, including the trivial early-length case. This proves convergence of every fixed opening frequency to $\nu$ **by finite counting alone**. It does not say that a single real history is sampled from those counts.

This is an independent reason to regard these weights as intrinsic to the language. No premise (P) is needed in the counting argument. Counting all distinct words at each horizon is the question being answered. Uniformity at each finite horizon is generally inconsistent under truncation.

## 3 · Maximum Shannon entropy rate with no preferred starting date

Consider any stationary law on doubly infinite actor sequences whose finite blocks are all feasible. Here stationarity means invariance under shifting the index. Among these laws the largest entropy rate is $N-1$ bits per effective call, attained uniquely by $\nu$. No equal-effect postulate or immediate-repeat condition is needed for this result.

Every such sequence has at least one and at most $m$ consistent target sequences. For existence, the possible targets at index zero for larger and larger finite windows are nested nonempty subsets of a finite set. One target fixes every other target forward and backward by the involutions. Choose uniformly among these finitely many lifts conditional on the full sequence. This gives a stationary lift since shift bijects the possible lifts. The construction is measurable by the same decreasing finite-window test.

For every block of $l$ actors the corresponding $l+1$ targets determine them by adjacent sums, and the actors with the first target determine all those targets. The two block entropies differ by at most $\log_2 m$, hence the entropy rates agree. A target has $d$ possible neighbors. All finite-past conditional entropies for the next target are at most $\log_2 d$ and decrease to the rate. Equality in the rate forces equality for every finite past, hence the next target is uniform among its $d$ neighbors. This identifies the stationary walk uniquely. Its stationary marginal is uniform because the graph is finite, connected and regular. For example, a point of maximum stationary mass has all neighbors at that maximum by the averaging equation. Projecting this walk gives $\nu$. Conversely it attains the bound.

No arrow of time is introduced. The law of a word equals that of its reversal by the partial inverse and equality of ranks.

## 4 · The consequence for a newly observed expression

After a feasible history of rank $r$ the law of the initial and current targets, separately, is uniform on the corresponding affine sets. Each conditional Shannon entropy is therefore $N-r$ bits. Each new independent confirmed actor removes exactly one bit. A repeated dependent one can move the target while removing none.

This permits **simultaneous determinacy of the current profile and maximal uncertainty in the next move**. After full identification the current profile has zero conditional entropy while the next actor has exactly $N-1$ bits. The previous actor remains one of the possibilities. In fact
$$\Pr_\nu(\text{repeat the last actor}\mid\text{any feasible nonempty prefix})=2^{1-N}.$$

The expected number of calls until the initial profile is identified is
$$1+\sum_{r=1}^{N-1}\frac{1}{1-2^{r-N}}=N+\sum_{i=1}^{N-1}\frac{1}{2^i-1}.$$
At rank four this is $115/21$ calls. At every rank the excess over $N$ is less than two by summing the geometric upper bounds. There is no finite worst-case guarantee. The repeated-actor prefix remains feasible at every length.

This identifies exactly where a probability law enters the Shannon claim. If one takes the maximum-rate question seriously, a new independent hit reveals one bit of the starting target while the open future retains the full branching rate. An individual actual trajectory is still unselected. Under $\nu$ **every particular infinite history has probability zero**, since its length-$l$ weights are bounded by $d^{-l}$. Possibility of endless activity, its law, and an enacted trace are separate questions.

[12 · How to read the remaining ambiguity from repeats](REPORT-12.md)
