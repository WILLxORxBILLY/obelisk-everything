# 161 · A sharp action price for limiting what a decoder sees

[Exact Beal mixture](../../../beal/Proof.md) · [Native table](../selector/native.log) · [Lean count certificate](../../../beal/Count.lean) · [Decoder hypotheses 151](../../frontier24/beal/README.md) · [Selection resources 158](../selector/README.md) · [Unrestricted lower theorem 159](../birth/README.md)

## 1. Specify the observation

At m=2, use the first-member span and independent uniform F18 actors including zero. Choose the number of requests independently with masses $(3,24,64)/91$ on $(0,2,3)$. The observed intersection dimension has masses $(3,3,1)/7$ by the exact certificates. For each matrix read h fresh independent such observations. A deterministic table may assign **any admissible Hermitian matrix**, including arbitrary traces, to each record. Fix this table across the population, with fresh inputs for each draw. Use C1, including the mean trace. Minimize S at $T\le B_0+\delta$ over these tables, calling the infimum $J_h$. Use $+\infty$ if infeasible.

This experiment stipulates the readout and fresh draws. It supplies neither a mechanism for generating uniform actors nor a physical decoder. Each sample uses at most $3h$ requests and the expectation is $240h/91$. Counts, actors, actual visible changes, the memory of a stationary quarter turn and the deterministic table are separate resources. All exact two-pair selectors inducing the same observation law give the same theorem.

## 2. Result

Set
$$
 N=7^h,\qquad \mathcal R_h=\{j/N:0\le j\le N,\ j\equiv0,1\pmod3\},\qquad
 p_0=10\delta/9,\quad D_h=\operatorname{dist}(p_0,\mathcal R_h).
$$
As $\delta\downarrow0$, the sharp criterion is
$$
 \boxed{\quad J_h-J=o(\delta^2)\quad\Longleftrightarrow\quad
 N\delta\to\infty\quad\text{and}\quad D_h=o(\delta^{3/2}).\quad}
$$
More precisely, if $N\delta\to\infty$ and $D_h=O(\delta^{3/2})$, then
$$
 \boxed{\quad J_h= S_0-\delta/36+\gamma\delta^2+
          \frac9{1280}\frac{D_h^2}{\delta}+o(\delta^2),\qquad
 \gamma=128725/781488 .\quad} \tag{1}
$$
If $D_h/\delta^{3/2}\to\infty$, the rescaled excess $(J_h-J)/\delta^2$ diverges. Thus $7^h\delta^{3/2}\to\infty$ suffices without any arithmetic alignment. On aligned sequences the leading depth coefficient in units of $\log_7(1/\delta)$ can drop from $3/2$ to 1, with an unbounded additive surplus still necessary over the latter. For example use $p_0=(3h+1)/7^h$. For the sharp uniform obstruction take $h=3s$ and $p_0=(7^s+1)/7^{3s}$, placing it at a missing residue. The normalized penalty tends to $25/2592$ [see exact arithmetic below]. The neighboring choice $7^s/7^{3s}$ has zero limiting penalty.

## 3. Lower bound, including unrestricted traces

A record with k of the two more probable symbols has weight $3^k/N$, with multiplicity $\binom hk2^k$. Only one record has numerator 1. Every event probability is in $\mathcal R_h$. Conversely after extracting that unit, divide remaining weights by 3. The integer denominations begin at 1, with each subsequent power of 3 no greater than one plus the total smaller supply (there are at least two of the previous power). Induction on denomination gives every integer through $(N-1)/3$.

Consider any feasible sequence of tables with $S\le S_0-\delta/36+O(\delta^2)$. Use the core and exterior of 159 before trimming, with $M=E t_+^2$ and p the exterior mass after trace-square weighting. The estimates in (1) of 159 give
$$
 p=p_0+O(\delta^2).
$$
Here the strengthened error follows directly in the cross T calculation. The absolute T displacement near a word-cube pair is $O(\|R\|+\|U\|)$ for the two matrix displacements. Indeed $16T$ is the squared mean modulus, equal to the smooth determinant baseline plus $O(\|R\|+\|U\|)$ by the modulus variance expansion of 156a. Outside small cube neighborhoods use quadratic growth and (1) of 159. Thus the integrated cross error is $O(p^2)$. The core, exterior self, scaling, unused budget and nonpositive-trace errors are already $O(\delta^2)$.

Let q be the original probability of this same positive-trace exterior event. Cauchy–Schwarz gives
$$
 M-1\ge E(t_+-1)^2\ge(\sqrt{Mp}-\sqrt q)^2.
$$
Consequently $q=p_0+O(\delta^{3/2})$ is necessary. By 159 the shape law alone has the lower coefficient $\gamma$ after conversion from C units. More explicitly its limit inferior for $(C(\eta)-9/10)/p^2$ is at least $36/5+65/134$, independently of the additional trace cost. The latter costs at least
$$
 \frac5{288}\frac95(M-1)\ \ge\
 \frac{1}{128}\frac{(p_0-q)^2}{p_0}+o(\delta^2)
$$
in S units, since $M=1+O(\delta^2)$ and the budget is an upper bound. This proves the lower bound of (1), and the divergence assertion by contradiction.

If second-order attainment holds, $N\delta$ must diverge as well. Otherwise take a bounded subsequence with $Np\to L$. The nonzero rare event requires $L\ge1$. The original probabilities of each occupied label differ from the trace-square ones by $o(p)$ because $M-1=o(p^2)$ by sharpness. A heavy cube label forces $121L/1072$ integral. The total exterior forces L integral, hence $1072\mid L$. For a core label on an unused coordinate, $w_i=0$, so its probability has numerator $(N-L)/10+o(1)$. But N is odd and L even. This is impossible. This second obstruction uses the actual population equality classification.

## 4. Exact construction

Choose $q=j/N$ nearest to $p_0$. Assign the unit record to the exterior if $j\equiv1$, otherwise to the core. Round the remaining target bin totals in each group to multiples of three with $O(1)$ error per bin preserving both group sums. Target the weights $\pi$ of 159 on the 16 active cube labels and $1/10+p_0 w_i$ on the ten core labels within their respective groups. All target bin counts diverge. The assignment is realizable for large h. Place the coins $3^k$ for $k\ge2$ in descending order in bins with enough remaining capacity. Until each placement the smaller unassigned coins include at least $2h$ coins of $3^{k-1}$, sufficient to prevent 26 bins all having capacity less than $3^k$ for $h\ge39$. The residual totals are multiples of three and filled exactly by the threes. The core probability errors are $O(1/N)=o(p_0)$ and the conditional cube errors are $o(1)$.

Use exactly the vectors of 159 §5 at $p_0$. Use constant traces within each group with trace-one mean, assigning first-moment mass $u$ to the exterior. The two traces are $u/q,(1-u)/(1-q)$. Then
$$
 M=1+\frac{(u-q)^2}{q(1-q)},\quad
 p=\frac{u^2}{qM}.
$$
At $u=q$ the resulting T equals $B_0+9q/10+O(\delta^2)$ by the pair formulas (the conditional core has no first-order T change). The derivative in u tends to $9/5$ uniformly for $|u-q|\le K\delta^{3/2}$ for any fixed K. Indeed T is the quadratic mixture of the three conditional prices with weights $u^2/q,(1-u)^2/(1-q)$, and the conditional prices tend to $B_0,9/16$ and a bounded exterior self price. Hence for $D_h=O(\delta^{3/2})$ we can realize the exact budget with
$$
 u=q+(p_0-q)/2+o(\delta^{3/2}).
$$
The tilted shape law still realizes the second coefficient of 159. Its core velocities and limiting cube masses are unchanged, all cross rows start at the same C, and $p/p_0\to1$. The extra cost from M gives precisely the displayed penalty. This proves sufficiency and (1).

For the two sequences with $h=3s$ the squared distance divided by $\delta^3$ tends to 0 and $(10/9)^3$ respectively. Multiplication by $9/1280$ gives $25/2592$. [Rational constructions](coins.py) check actual group payments, both traces, all product prices and the source multiplicities, compressing the assignments by coin denominations. Bisection returns the feasible endpoint with a certified very small unused budget. [Data](examples.csv) · [Replay](replay.log).

## 5. Boundaries of the implication

The original convergence $-\log_2 d(m)=m^2/2+O(m\log m)$ controls a different experiment varying m. It gives no motor for enacting the decoder. The minimum predictive quarter turn concerns stationary observations with prescribed flows and hold times. Under the matched conditional map and conditional independence of [151 §2](../../frontier24/beal/README.md) its stability bounds apply. Neither entropy nor those one-step marginals imply the fresh product law required here. For a concrete control, retain the entire decoded record across a pair of samples. The geometric marginal remains identical. On a limiting uniform W marginal, identical draws give $S=1/8,T=9/16$ rather than the iid $1/80,9/80$, by the actual diagonal formula. Thus (1) quantifies a supplied information restriction. No claim is made that native comparison rank is a real matrix dimension, or that geometry furnishes the random source.
