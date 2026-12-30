# 02 · The exact fibre and the actual distinguishing test

Use a separated binary alternating space $V$ of positive even rank $N$, all nonzero actors and the effective part of a turn. Thus $P_a$ sends $x$ to $x+a$ on $B(x,a)=1$ and otherwise fails. The mathematical partial action is a partial involution. Only feasible histories are counted. The empty history is the identity on nonzero starts. Prefixes compose on the left in chronological order of execution. A demanded failure report or a reset after failure is a different control graph.

For a nonempty spelling $h$ let $W$ be its actor span of dimension $r$, $x$ any successful input and $y$ the endpoint. The input inequalities are linear hit equations in the initial point with known offsets. Their homogeneous intersection is $W^\perp$. Thus the whole surviving map is
$$
 g_h:z\in x+W^\perp\longmapsto z+x+y .
$$
In particular $W$ is recovered from the domain. Define $X_{g,t}=\{h:g_h=g,\ |h|=t\}$. The row label includes the domain and all failed inputs even when the actual path succeeded.

### Exact enumeration

In [fibres.py](fibres.py) fix $x=1$ in coordinates with paired bits $01,23,45$ as available. Begin at $(0,x)$. At $(W,y)$ append any of the $2^{N-1}$ hitting actors, move to $(W+\langle a\rangle,y+a)$, and **sum** predecessor multiplicities. The state determined by the indicated start counts exactly the full effect, by the formula above. Every effect of rank $r$ occurs for $2^{N-r}$ starts. Transitivity on nonzero starts therefore converts the fixed-start histogram at each rank to the full histogram by multiplication by $(2^N-1)/2^{N-r}$. This multiplication concerns numbers of effects, not their individual spelling counts.

An independent calculation does not build this transition graph. For a desired $W$ and start $x$, form the adjacency matrix $A_U$ on the coset $x+U$, entries $B(z,z')$ interpreted as integers, for every $U\le W$. Set a missing endpoint entry to zero. A walk determines its edge actors by consecutive sums. Subspace inversion therefore gives the exact formula
$$
 |X_{g,t}|=\sum_{U\le W}(-1)^j\,2^{j(j-1)/2}(A_U^t)_{xy},\qquad j=r-\dim U.
$$
Indeed a walk of actual span $S$ contributes the sum over $S\le U\le W$, equal to zero unless $S=W$ by expansion of $\prod_{i=0}^{\dim(W/S)-1}(1-2^i)$ using Gaussian binomial coefficients. [Independent replay](independent.py) uses reduced row bases, including all 2,825 subspaces in rank six. It verifies every full-rank endpoint through both benchmark dates and checks literal maps for smaller ranks. As another check the full-rank sum at fixed start is $\prod_{j=1}^{N-1}(2^t-2^j)$ for $t\ge1$, by the span argument of [Origin 11](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af824/new/relational-origin/REPORT-11.md).

| $N,t$ | Final relation at singleton start | Number of effects | Histories per effect | Fixed extra bits |
|---|---|---:|---:|---:|
| 4, 8 | Return to $x$ | 15 | 991,872 | 20 |
| 4, 8 | $B(x,y)=1$ | 120 | 1,053,864 | 21 |
| 4, 8 | Other silent $y$ | 90 | 1,075,200 | 21 |
| 6, 10 | Return to $x$ | 63 | 15,759,699,148,800 | 44 |
| 6, 10 | $B(x,y)=1$ | 2,016 | 16,793,929,405,440 | 44 |
| 6, 10 | Other silent $y$ | 1,890 | 16,862,860,541,952 | 44 |

All numbers count distinct actor lists. The first rank-four maximum also maximizes over all ranks at that duration. A label can be assigned by ordering the feasible spellings inside its fibre. Use counts of completions of each next actor, accumulating the sizes of earlier choices. Inversion subtracts the same block sizes. This gives an effective rank and unrank procedure using finite transition tables. It assumes access to the spelling at encoding.

### A small counterexample inside this language

Let 1 and 4 denote two independent silent actors in rank four. The three words $114,141,411$ have the same complete effect on exactly the same domain. They give the **entire** fibre. The domain forces span $\langle1,4\rangle$ and both readings equal one. The only actors in the span hitting such a start are 1 and 4, and the displacement must be 4. Each position of the unique 4 is therefore a possible private case. With three actions “exclude position $i$” paying one iff the exclusion is correct, this realizes the minimal failed triple of 01. The individual separators are legal comparisons of a retained actor against 8. No additional chronology is learned by appending a turn to the bare partial effect. This is a smallest possible three-case obstruction. At rank two the first size at least three occurs at length four. At length two any feasible two-actor word has at most two spellings, by the hit and displacement conditions.

An even smaller entropy obstruction uses the two rank-two spellings $213,312$, both mapping only $1$ back to $1$. Test the first actor against 2. Interchanging masses $1/3,2/3$ preserves entropy, every even signed residual and the optimal error, but reverses the unique best constant guess. With uniform weights the first actor test has one bit of uncertainty, while the displacement is certain on exactly the same path law. With a single case there is no such sharp decision conflict.

### Exactly when erasure is invisible

At the bare information boundary permit only surrounding factors and feasibility. By [Observer 18](https://github.com/WILLxORxBILLY/obelisk-everything/blob/61d0c3ef/new/observer-composition/REPORT-18.md) the family $L(ahb)$ with one actor on each side separates exactly the complete effects. These are existential tests over starts, not demonstrations from one unknown input. Equality also survives arbitrary surrounding words, failure tests, taking the partial inverse and composition. It survives an adaptive selection of tests: couple the same private data and coins, and induct on the common transcript. This requires the same conditional law of every external variable used, or an explicit pointwise comparison. A correlated witness that remembers a spelling expands the interface. A payoff betting directly on the spelling also expands it. Inside $X_{g,t}$ all such **effect-only** tests have a single joint row. Their deficiency and extra static width in bits are zero.

Change the interface in a controlled way. Authorize one exterior reading of the actor at a specified date $i$, by storing its comparison with a specified $b$ when that call occurs. This uses a comparison and an actual retained bit, for example an XOR update on a blank bit. Let the sign be $s=(-1)^{B(a_i,b)}$. On the three-word experiment a single yes cell has size one. With a uniform fibre, forgetting that observer gives Bayes error $1/3$, worst randomized error $1/2$, squared loss $8/9$ and log-loss $h_2(1/3)$. The same question known in advance needs only one bit. All positions and a separating panel of $N$ probe actors, selected **after** the history, jointly separate all histories. Thus this much smaller menu already forces the whole zero-error spelling price. It only uses actor comparisons when the exterior is authorized. The F20 trace definition does not make the old inputs readable at a later terminal.

For contrast XOR these comparisons over every date, with the same $b$. The result is $B(x+y,b)$ by bilinearity. This whole menu adds no distinctions to $g$. The native controls use actual guarded products, total turns, comparison and XOR to test precisely these boundaries.

### When a probability statement is justified

Under the equal-prefix hypothesis (P) of [Origin 10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af824/new/relational-origin/REPORT-10.md), every occupied $X_{g,t}$ has a uniform conditional law. Then $H(H_t\mid g,t)=\log_2|X_{g,t}|$ for that cell. In general it is at most this, with equality exactly at uniformity. Maximum entropy rate in the stationary question of 11 and exchangeability plus the four-call equality of [12](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af824/new/relational-origin/REPORT-12.md) are distinct routes with extra hypotheses. Neither was used to price storage. Under (P) the block entropy equals $t\,E(r_\infty-1)+I(D_\infty;H_t)$. Removing any fixed finite profile from the conditioning changes entropy by at most the log of the number of such profiles, so the mean spelling entropy rate is still $E(r_\infty-1)$. A particular path alone has no such stochastic conclusion.
