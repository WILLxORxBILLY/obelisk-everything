# Four simultaneous optima and one causal control

## Geometry on the actual rollback partition

Use the [archived 512-phase order](../gate/centre.json) at one active name. Write $g(m)=h_2((1+m)/2)$ and $f(x)=g(\sqrt x)$. All sign counts in this appendix credit one successful attached gate per phase, including its actual E refusal. This is a specified experiment. The control menu of [Report 40](../service/Phase.md) permits at issue either the original outward path $i$ or $3-i$, retaining the return leg $j$ and historical sign at that same phase. Both path margins remain 128 per path per lap, or $128K$ after pooling $K$ laps. Executing a changed outward leg is a separate request. The four taps, choice and its execution must all be available. No alteration of the archived inputs is made.

Pack the route as $i+4j$. Put $p$ equal to the parity bit of $i$, $a$ to the high bit of $i$, $b$ to the high bit of $j$, and $\beta=(-1)^{p+b}$. Only $a$ can change. Let $a'$ denote the new bit and $e=a\oplus a'$ denote the choice receipt. The signed cut-six monitor is $(p,b)$, the full label-free inverse needs $(p,b,a')$, and disclosing the edit as well also gives $a$. Here and below the bit $e$ records a change of command. The source attachment needed to trust it is a different requirement.

For each $p$, in the order $\beta=+,-$ and within each $a=0,1$, the **old** cut-six cells have half sizes
$$
 m=36,34,28,30.
$$
When plus means aligned to the old row, that is $\sigma(-1)^a=+1$, the two counts are $m+2,m-2$. Thus at fixed $p,\beta$ each actual sign has $n=70$ or 58 occurrences. The two route codes of one sign may be rerouted into either outward branch. Each $p$ has an independent copy of exactly this problem. Each $\beta$ sector must be combined across $b$ correctly. None of these numbers requires independence.

The four observers are the new first path, the first path with edit, the new cut-six prefix and that prefix with edit. They test a **projection** of the running machine. The controller's own counters or the phase address would be further evidence. For each reading $R$ score $S+C=f(U)+E f(m_R^2)$ at balance, using $m_R=E(\sigma\mid R)$ and $U=1-E m_R^2$. In the rest of this appendix $m$ without a subscript denotes an integer half size.

## Exact solution on a lap

For the new prefix alone write the two subcell sizes at each $p,\beta$ as $n+d,n-d$ with signed sums $a_0,-a_0$. Feasibility is exactly $|a_0|\le n-|d|$, the parity of $a_0$ equals that of $n+d$, and $d_++d_-=0$ at each $p$. Invert the size and sum into sign counts to prove sufficiency. The minimum switches per sector are
$$
 \max(|d-d_{\rm old}|,|a_0-4|),\qquad d_{\rm old}=2,-2
$$
in the two sectors. This is the sum of absolute changes of the two sign counts in branch zero. Moving the excess for each sign attains it.

The exact optimum requires $|d|=1$ in both sectors with $|a_0|=49,41$ respectively. There are 64 maximizing ordered profiles including both values of $p$. Minimum cost is **164**. Here
$$
 U=3701323/7322372,\qquad 1.201664290936819<S+C<1.201664290936820 .
$$

For the prefix with edit, split each old cell into switched and retained groups. Their aligned sizes and signed sums have form $(m+d,a_0),(m-d,4-a_0)$. They are freely feasible when sign counts are nonnegative integers and the total switched from $a=0$ equals that from $a=1$ at each $p$. At minimum switch cost among all maximizers the switched groups are uniquely
$$
 (33,-23),\quad(32,-22),\quad(26,-18),\quad(27,-19).
$$
There are 16 maximizing profiles before minimizing switches. Here
$$
 U=19981303/39536640,\qquad 1.201610460771378<S+C<1.201610460771379 .
$$
These **236** changes also give $(d,a_0)=(1,49),(-1,41)$ above. Group again by the new first path. Its aligned sign counts are $109,19$. With the edit retained the switched and retained cells have sizes $59,69$ and aligned totals $41,49$ in the new orientation. These are exactly the [two earlier optima](../service/Phase.md), $U=2071/4096$ and $16465/32568$ respectively. Thus a single service plan attains **all four maxima**. The coincidence of the costs alone would not establish this result.

**Finite certificate.** Use the nonnegative tangent loss
$$
 L(x)=f(1/2)+f'(1/2)(x-1/2)-f(x)\ge (x-1/2)^2/(12\ln 2).
$$
This follows from the positive coefficients of $1-f$ in the [original series](../gate/Geometry.md). The gap to the absolute bound is exactly $L(U)+E L(m_R^2)$. For either problem enumerate the two sign counts in the first bin, retaining the complement. Each contribution to the last expectation has weight equal to bin size over 512. Discard local profiles whose quadratic bound, then full lower bound, exceeds the candidate's total gap. Also discard profiles whose contribution plus the separate minima for all remaining groups exceeds that gap. Apply the margin equation in each $p$ and combine the two independent lists.

[Exact arithmetic](frontier.py) uses 72 terms with the geometric tail bounds of [Report 40](../service/receipt.py), including both sides of the derivative term and $f(1)=0$ exactly. The local ranges have sizes $5041,3481$ for the first problem and $1365,1221,837,957$ for the second. After local exclusions 16 and four profiles per $p$ survive the respective margin and loss tests. Of the remaining distinct weighted squared-mean lists only the candidate can win each comparison. The [full output](frontier.json) includes every equality profile. Bounds are outward integers in units of $10^{-15}$. No floating comparison decides the winners.

## The exact half-radius slice

For each $p$ factor out the signs and put $d=|d_+|=|d_-|$, $A=|a_{0,+}|, B=|a_{0,-}|$. The two $p$ contributions
$$
 \frac{70 A^2}{70^2-d^2}+\frac{58 B^2}{58^2-d^2}
$$
must sum to 128, by $U=1/2$. Use zero for an empty-side zero term. Every term is rational. Enumerate $0\le d\le58$ and the previously derived parity and magnitude intervals. Pair every sum with its complement. Exactly **39** unordered absolute profiles survive. Only two have no pure or absent bins. They tie for the highest $C$ on this slice. Take $d=0$ for both, $A=42,56$ and $B=40,42$ in either matching. The best $C$ lies between 0.597841940487504 and 0.597841940487505. The exact comparison uses the product of $(u+v)^{u+v}/(u^u v^v)$ over sign bins, with $0^0=1$. Its logarithm is $512C$.

One of the half-radius plans and one unconstrained optimum each cost 164 changes. The half-radius plan scores only 1.19871797718036. Even the correct radius plus the correct number of edits fails to identify the peak. On the earlier first-path-only slice exact half required $C=1/2$. Which question is being reused matters.

## One rule with matching precision bounds

Let $t=1/\sqrt2$ and $K$ count completed copies of the specified lap. In each old cell require aligned means $-t$ on switched and $+t$ on retained occurrences. Both decisions then give the same mean in the new orientation. The real-valued switched targets for the two old signs are uniquely
$$
 E_+(m,K)=\big((m+2)K-(m+4)Kt\big)/2,\qquad
 E_-(m,K)=\big((m-2)K+(m-4)Kt\big)/2 .
$$
Indeed the required switched size is $mK-4Kt$ and its signed total is $2K-mKt$. Both follow by adding the old total $4K$ across the two bins and using $1/t=2t$. This realizes equal absolute means even with the edit visible. The four target rows respect the margin equations because $36+28=34+30$.

Round both targets to the nearest integer at $m=36,34,30$, using integer square comparisons. Define the values at 28 **by the margin equation** $E(34)+E(30)-E(36)$ separately for each sign, now on the rounded values. The excess per increment over the real slope is at most one in the three rounded rows and three in the dependent row. All slopes lie farther than those distances from zero and their respective per-lap supplies $m\pm2$. Consequently every increment is a feasible integer. This is a causal rule for repeated laps of the specified type. For instance on visit $j$ out of $N$ in that row and sign within the lap, switch at increases of $\lfloor j\,\Delta E/N\rfloor$. Use separate counters, even when the within-lap order varies. The first lap gives precisely the 236 switches above. The cumulative targets respect both margins at every completed lap. This control assumes the type counts and pre-issue access to the full code. There is no prediction of an unknown future choice. Counters and clocks remain charged.

**Sharp common precision law.** Write $\epsilon_K=\operatorname{dist}(Kt,\mathbb Z)$. Minimize the largest shortfall from $2g(t)$ over the four readings at horizon $K$. The answer has order
$$
 \Theta(\epsilon_K^2/K^2).
$$
The single rule just given attains the upper order at every horizon. Each rounding error is bounded by a constant times $\epsilon_K$, since the coefficients of $Kt$ are integers. All limiting cells have positive shares. Hence the mean errors on all four views are $O(\epsilon_K/K)$. Taylor expansion of the two tangent losses in a compact interior interval proves the claim for large $K$, and constants absorb smaller horizons.

For the converse use just the cut-six prefix and let its gap be $G$. The quadratic tangent bound and Cauchy–Schwarz give
$\sum w\,||m_R|-t|=O(\sqrt G)$ for normalized weights. In a fixed sector of a fixed $p$ the two raw sizes are $nK\pm d$ with opposite signed sums $\pm z$. Thus both $||z|-(nK\pm d)t|$ are $O(K\sqrt G)$, also when one size vanishes. If $K\sqrt G$ exceeds a fixed small constant we already have the bound. Otherwise the integer $d$ vanishes in each sector and $z$ is even. Therefore $35Kt$ and $29Kt$ are within $O(K\sqrt G)$ of integers. Since $6\cdot29-5\cdot35=-1$, so is $Kt$. This proves the lower bound without presupposing any orientation. Irrationality rules out finite equality. Factoring $|K^2-2j^2|\ge1$ at the nearest integer gives a uniform order $K^{-4}$ lower bound. The coefficients $K,j$ of $(1+\sqrt2)^s=K+j\sqrt2$ attain that order along a subsequence. Individual mid-lap prefixes need not satisfy the lap estimate.

A clean inverse of this selector can use the emitted edit and new code to recover the old code. Decrement the corresponding visit count and recompute the decision. A closed apparatus must still account for the emitted information and the cumulative counters. In particular exposing the exact phase and source to the entropy observer can remove every bit of sign uncertainty.

## A separate reversible batch cost

Fix the ordered stream of $(p,j)$, so the sign stream too is fixed. Vary the placement of the old orientation at those addresses in all orders of the specified type. Keep the same minimum-cost four-optimum output type and exact joint edit counts. The input and output sequence counts are respectively
$$
 A=\left[\prod_{r=1}^4 {n_r\choose u_r}\right]^2,\qquad
 B=\left[\prod_{r=1}^4 {n_r\choose v_r}\right]^2
$$
for $n=(70,70,58,58)$, $u=(38,34,30,26)$ and $v=(60,11,49,8)$. The exact least extra batch alphabet given the output sequence is $\lceil A/B\rceil$, **197 fixed bits**. Necessity is injectivity. For sufficiency the bipartite graph of input and output strings with the specified joint counts has positive constant degree on each side by permutations within each stream. Counting edges from a left subset bounds its neighbourhood below by $B/A$ times its size. Replicating outputs and applying the finite marriage theorem supplies the inverse code. This sharp statement allows batch selection. It does not assert that the causal rule above reaches that memory size. The [earlier 199-bit game](../service/Feedback.md) fixes different counts. No such history alphabet is forced on a single known ordering supplied as side information.
