# How much hidden contrast do fresh answers require?

B015 solves the one-question design problem. Its last extension asks about a different contract. A machine must answer up to $N$ questions, one at a time. Every answer must have its prescribed probability **conditional on all earlier commands and replies**. The label persists up to a publicly known permutation following each answer. The choice of the next question may depend on everything reported so far.

Here is a reduction of that extension. It closes the exponential rate for classical and quantum models, narrows the finite interval, and shows why a maximally informative single word still undercounts the cost. The exact finite-$N$ optimum beyond one question remains open here.

## 1. The statement

There are three possible labels. Asking about $a$ gives yes with probability $3/4$ for that label and $1/4$ for each other label. Count all persistent private state in the initial preparation. Optimize the least $r$ such that $\rho_i\preceq r\rho_j$ for every ordered pair. Write $r_Q(N)$ and $r_C(N)$ for the optimal quantum and classical ratios, allowing arbitrary finite dimension. A diagonal implementation with a single Kraus operator per reported outcome will suffice for our upper bound. No fresh private random register is left outside the cost.

For $N\ge1$, set $\delta=(\sqrt{269}-16)/13$. Then
$$
 (3+\delta)3^{N-1}\le r_Q(N)\le r_C(N)\le2\cdot3^N-1,\qquad
 r_C(N)\ge4\cdot3^{N-1}.
$$
Consequently both logarithmic rates are exactly
$$
 \lim_{N\to\infty}\frac{\log_2 r_Q(N)}N
 =\lim_{N\to\infty}\frac{\log_2 r_C(N)}N=\log_2 3 .
$$
This is a rate for **initial likelihood contrast**. An entropy cost, a register size, the ratio between reached states and an upper bound on the probabilities of faults are different resources.

| Questions | Quantum lower bound, rounded down | Classical lower bound | Shared attainable upper bound |
|---:|---:|---:|---:|
| 1 | 3.0308 | 4 | 5 |
| 2 | 9.0925 | 12 | 17 |
| 3 | 27.2777 | 36 | 53 |
| 7 | 2,209.4991 | 2,916 | 4,373 |

At one question the sharper B015 values are approximately 4.064319 and 4.645751. At seven questions B015's tensor construction supplies about 18,320 as an upper bound. These comparisons use the same ratio objective. The five-command, seven-report, four-level problem of B007–B011 has a different specification.

## 2. The common preparation and the inverse experiment

For a fixed word of commands and answers $w$, let $L_i(w)$ be its target probability from initial label $i$. Since the three present labels are related to the three originals by a common permutation, at any step the ratio of conditional probabilities for any two starts is at most three. Thus $\max_i L_i/\min_i L_i\le3^{|w|}$. The bound is attained by always asking for the current image of one label and receiving yes.

Fix $r=2\cdot3^N-1$. Initialize a latent trit $j$ through the same symmetric randomization for all futures:
$$
 M_{ij}=\frac{1+(r-1)[i=j]}{r+2}.
$$
The initial likelihood ratio is exactly $r$. The question is whether the remainder of the simulation can be independent of the original $i$ given only $j$. Inverting $M$ gives the only possible target for that stage:
$$
 Q_j(w)=\frac{(r+2)L_j(w)-\sum_i L_i(w)}{r-1}.
$$
Indeed summing over $j$ gives $\sum_j Q_j=\sum_j L_j$, which substituted into $M Q$ gives $L$.

The smallest entry has numerator at least
$$
 (r+1-2\cdot3^{|w|})\min_i L_i(w)\ge0.
$$
This is strictly positive before the deadline. At the empty word each $Q_j$ equals one. For each command $a$, the two $Q_j(way)$ sum to $Q_j(w)$ by linearity of the inverse. Therefore the ratios $Q_j(way)/Q_j(w)$ define *one* causal device working for every command chosen on every branch. The inverse has negative entries, but all the word masses to which we apply it are nonnegative. At the extremal word consisting of repeated no answers about one candidate the other two likelihoods are both $3^N$ times the low one. This also proves optimality **within this specific symmetric three-value initial channel**.

## 3. A stationary implementation with charged memory

Directly storing a complete transcript would suffice. A much smaller implementation follows by using the fact that $Q_j$ is homogeneous in the three likelihoods. Write $L_i=4^{-t}3^{c_i}$, where $c_i$ counts how many replies had probability $3/4$ under start $i$. It is enough to keep the two differences $c_1-c_3,c_2-c_3$, and the trit, all indexed in the current names. The differences lie in $[-N,N]$. Store them modulo $2N+1$ and read the centered representatives.

After each public relabeling, permute the three counts and the latent trit by the same permutation. Only the two count differences need to be stored, since a common offset cancels. The inverse law is equivariant under this simultaneous permutation. Given a public command, its candidate can therefore be addressed in the current names. For each possible reply increment the relevant counts by zero or one and form the new differences. The ratio of child to parent is computed by evaluating the linear form in the numerator of $Q_j$ on the same scale for parent and child, including the factor $1/4$. Since all three entries scale together, no hidden clock is needed. The register is initialized at zero differences and the randomized trit. Including the relabeling update, $3(2N+1)^2$ slots suffice. This is 675 slots at seven questions.

For each fixed command and public reply the register update is a permutation: undo that reply's permutation on the names and subtract the associated increments. The permitted public relabeling is a prescribed function of command and reply, or supplied as part of the command. If a separate controller chooses relabelings with additional secret memory it must be counted separately. Define probabilities arbitrarily as a normalized pair on unused or post-deadline slots where the inverse prescription is undefined. Use a diagonal square root of each branch probability followed by the corresponding permutation. These are fixed Kraus matrices $K_{a,y}$ satisfying $\sum_y K_{a,y}^*K_{a,y}=I$. Diagonal states stay diagonal. This constructs the closed-branch implementation without assuming the same fresh physical preparation at every later visit. The entire conditional *law* is regenerated through the stated deadline.

## 4. Why the single-word lower bound is too small

Take the first $N-1$ replies to be no to the current image of label zero. From that start the branch has probability $4^{1-N}$. From the other two it has probability $3^{N-1}4^{1-N}$. Let the three normalized states reached be $\sigma_0,\sigma_1,\sigma_2$, and put $s=r/3^{N-1}$. Applying the common positive branch to the initial inequalities and dividing by these masses gives
$$
 \sigma_1\preceq s\sigma_0,\qquad \sigma_2\preceq s\sigma_0 .
$$
The last question is still free. Let $E$ be the effect for a final no about zero. Its three expectations are $1/4,3/4,3/4$. Asking instead about one separates starts 1 and 2 by $1/2$, hence $\|\sigma_1-\sigma_2\|_1\ge1$.

**Classical case.** Let $p_i$ be the corresponding distributions. Their pointwise overlap $\sum\min(p_1,p_2)$ is at most $1/2$. Weighting the larger of the two densities by $E$ yields
$$
 s/4\ge\sum E\max(p_1,p_2)
 =3/2-\sum E\min(p_1,p_2)\ge1.
$$
Thus $s\ge4$. This uses both alternatives on the very same branch.

**Quantum case.** Dilate the yes/no effect to a projection $P$ by the common isometry $x\mapsto(\sqrt E x,\sqrt{I-E}x)$. This preserves the ratios, trace norms and probabilities. Put $Q=I-P$, $C_i=s\sigma_0-\sigma_i$ for $i=1,2$. They are positive with trace $t=s-1$ and $P$-weight $d=(s-3)/4$. In particular $s\ge3$. We use
$$
 \|C_i-QC_iQ\|_1\le\sqrt{d(4t-3d)} .
$$
For a rank-one summand of trace $t_j$ and $P$-weight $d_j$, the two-by-two difference has diagonal $d_j,0$ with off-diagonal magnitude $\sqrt{d_j(t_j-d_j)}$. Its trace norm is $\sqrt{d_j(4t_j-3d_j)}$. Sum by the triangle inequality and Cauchy–Schwarz to get the claim.

Now $C_2-C_1=\sigma_1-\sigma_2$. The part compressed by $Q$ has trace norm at most $1/4+1/4$ by positivity of the two compressed states. Adding back the other parts gives
$$
 1\le\tfrac12+2\sqrt{d(4t-3d)} .
$$
With $x=s-3\ge0$ this is $13x^2+32x-1\ge0$, or $s\ge3+\delta$. No dimension bound was used. This is a necessary condition, not a matching quantum construction.

## 5. Audit and boundaries

[Exact arithmetic](repeat.py) · [Saved results](repeat.log). The checker propagates all 9,331 question/reply prefixes through five questions and sums the latent path probabilities as rational numbers. It separately checks every reachable normalized count triple for ten deadlines through 20, and all 36 command/reply/permutation updates on the 675-slot encoding of trit and differences at seven questions. These finite checks support the explicit upper bound. The lower bounds and limiting equality are written proofs.

A stationary device with finite initial ratio cannot answer indefinitely with this level of conditional accuracy and unchanged labels. The all-yes event alone would need unbounded ratio. Conversely the horizon-dependent family spends only a constant factor beyond that exponential lower bound. The exponent is already fixed by the pair. Preserving the other candidate in the last round forces the strictly larger prefactor.
