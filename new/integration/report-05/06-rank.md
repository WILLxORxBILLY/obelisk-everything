# 06 · Two finite tests bracketing the exact exponent

The example in 05 suggests a general lower test on the **same profile index set** as the transport upper test. This one uses the actual output supports. It is safe for all finite deterministic partial presentations with terminal states or distributions and no intermediate releases. Use independent command generators for the comparison with the upper test. Write $\Lambda_{\rm slot}$ for Theorem 4's threshold at zero tolerance.

## Theorem 7 · A rank relaxation at zero error

For each nonempty $S\subset Q$ use a nonnegative variable $y_S$. Require $y_{\{q\}}\ge1$ for reachable vertices. For a common proposed multiplier $l\ge1$ impose the following finite linear conditions.

1. $y_S\ge y_T$ for $S\subseteq T$. If $S\cap T\ne\varnothing$, require $y_S+y_T\le y_{S\cap T}+y_{S\cup T}$.
2. A test consists of a single suffix and a named terminal request. At $S$, intersect the output supports required by the members on which that test is legal. Write $L(S)$ for this intersection for the chosen test, using the whole output space if there are no obligations. Require $y_S=0$ if any $L(S)=0$.
3. For each letter $a$ and any $U\ne\varnothing$ with $U\subseteq aS$, require $l y_U\ge y_S$. When $U\subseteq aS\cap aT$ require also
$$
 l y_U\ge y_S+y_T-y_{S\cup T}.
$$
4. For any distinct profiles $S_1,\ldots,S_k$ with $U\subseteq\bigcap_j aS_j$ and an output-space independence certificate, require
$$
 l y_U\ge \sum_j y_{S_j}.
$$
A sufficient certificate is an ordering such that for each $j>1$ some one test (allowed to depend on $j$) has $L(S_j)$ intersecting $\sum_{i<j}L(S_i)$ trivially. Use the same test for all terms in this comparison. Stronger valid subspace inequalities can be added without changing the argument.

There are finitely many distinct suffix partial maps on a finite set. Enumerate their closure under composition from the empty word, retaining undefined entries. This suffices for every test above. There is no missing-word output. Let $\Lambda_{\rm span}$ be the infimum of feasible $l$. For $X=C,Q$,
$$
 \Lambda_{\rm span}\ \le\ \liminf_T D_X(T,0)^{1/T}
 \ \le\ \limsup_T D_X(T,0)^{1/T}\ \le\ \Lambda_{\rm slot}.
$$
Thus a common threshold determines the exact base even when the physical supports are neither identical nor mutually orthogonal. The tests are linear for fixed $l$ after the finite support and compatibility calculations. We make no small-complexity claim.

**Proof.** Use $V_t(S)=\bigcap_{q\in S} H_t(q)$ with the reached support spans of 05. Dimensions satisfy 1 by the dimension identity for two subspaces. Reserve at the end the largest shortest representative length for the suffix maps. A dilation of the particular suffix followed by its terminal channel embeds $V_t(S)$ in $L(S)\otimes E$. The environment is common in that comparison. All these inclusions follow by pulling back zero-probability effects on the orthogonal complement of the required output support. This proves 2 and directness in 4. For every legal obligation occurring in $aS$, a fixed input unitary sends $V_t(S)$ into the corresponding next support span. Thus it sends the whole subspace into $V_{t+1}(U)$. The dimension of a transported sum proves both rules in 3 and the direct-sum rule in 4.

Drop a fixed initial number of steps so every singleton has been reached. At $l>1$ sum the dimension vectors with weights $l^{-t}$ restarting the index at zero. The constraints at one depth add exactly and the transport inequalities have additive error at most $l^{1-n}D_T$ over $n=T-O(1)$ layers, as in 03. Infeasibility has a positive residual by finite linear separation. This proves the lower bound. For an upper bound the deterministic permutation construction also acts on diagonal quantum states.

### Exact matches and failures

* The $k$-bank example attains both thresholds. To see the lower test directly, at $l<2$ the two top inequalities imply $y_{\{u,v\}}>0$ by adding the two reset inequalities and using root positivity. The exit and positional resets give positive synchronized dimensions. Use rule 3 on the two positional profiles in each bank and rule 4 on the $k$ all-position profiles for each gate. The bank request for the last summand separates it from every earlier summand. With $s,w$ as in 05, $ls\ge2s-w$, $ls\ge kw$, so $l\ge 2k/(k+1)$. The deterministic construction supplies the converse. The time-dilated versions also have matching exact dimension bases by the macro restriction.
* If the output supports admit a common direction everywhere, 2 and 4 may say nothing, even when the entropy test in 02 forces exponential growth. For example all $y_S=1$ work at $l=1$ for faithful distinct binary resets with the same output support. Their true mixed rate lies strictly between the two tests. This is why overlap of supports alone is insufficient for a complete general exponent law.
* For classical mixed devices there is an additional equality case. If for each name any two **different** prescribed states have zero support intersection, one preparation atom per root suffices at the mixed optimum. Follow a positive-weight atom from each root. Its terminal prepared state must be supported in every demanded support at its register position, by positivity of the mixture. It therefore encounters at most one distinct target per name there. Reassign its terminal channel to that target at each used position. The same permutations now give a deterministic device. This proves the discounted slot exponent for the entire class, without requiring perfectly distinguishable outputs. The argument uses no measurement of quantum memory.

### What the comparison keeps separate

The span test concerns exact zeros. At nonzero error a small eigenvalue outside a target support need not vanish, so it cannot substitute for the robust entropy test. Conversely the fold obstruction alone misses simultaneous intersections that cost a positive exponent at the critical tolerance. The group certificate sees whether **some bounded** dimension suffices even when neither exponent test is strict. A single log-slope statistic cannot distinguish bounded memory from growing clocks. These are distinct comparisons on the same legal transitions.
