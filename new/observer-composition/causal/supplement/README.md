# Paying once for a measurement

[Exact checker](recycle.py) · [Histograms and concrete receipts](results.json) · [Lean lower bound](Recycling.lean) · [Replay](verify.sh) · [Prior mixed tree](../../internal/mixed/README.md) · [The five-label fibre](../peer/Leakage.md)

## What is being minimized

Freeze the [rank-six policy](../../internal/mixed/verify.py) immediately after its local tree and **before** its seven extra probes. The recipient already has five authenticated positives, the pivot and four residual receipts. The issuer has the same complete transcript as in that policy, including the other eight opening polar replies, the role replies and every failed local test. It can transmit selected old measurements, or pay for actual further probes. The goal is a polar certificate containing those five original receipts, independently sufficient over all nondegenerate alternating laws in the disclosed six coordinates. The verifier uses equations alone. Role responses separately certify the chart, so none can replace a required polar receipt here.

The prices below count new scalar requests at unit cost, and separately the number of additional old scalar records transmitted. Complete named access, a stable specimen and authenticated measured pairs are assumptions. It costs one to test a known positive. No transformed label or inferred equation is silently treated as an original measurement. The optional new probes can always be chosen positive. The receipt count excludes physical transport, the buyer's local computation, the authentication mechanism and the cost of obtaining the initial transcript.

**Main result.** With both signs available in the archive, exactly eight old polar receipts suffice with zero new probes. Restricting the recipient to positives can cost anywhere from zero to seven further probes. Making the final proof as short as possible can itself cost up to two extra physical contacts. The algorithm below finds both exact optima, on every path. No hidden law or chart is an input to its choices.

## The local calculation

Write $a,c$ for the pivot pair and $W$ for the residual four-space. The issuer computes a frame $w_i=u_i+B(a,u_i)c+B(c,u_i)a$ from the other four original axes $u_i$. The recipient learns the subspace from the five receipts. Work in this frame only to analyze the actual equations, keeping every cross term available to a rival. Denote arbitrary candidate cross rows $B(a,-)|_W,B(c,-)|_W$ by $x,y$. At the truth they both vanish. Since the pivot hit is supplied, any of the other eight original opening measurements fixes exactly one coordinate of $x$ or $y$ to zero, once its **actual address and bit** have been supplied. For example $B(a,u_i)$ constrains $x(w_i)$ through the displayed shear. No orthogonality is granted.

The four residual hits have independent rows, since their true nondegenerate four-law requires four scalar equations. They leave four affine candidates $G(d)$ indexed by $d\in\mathbf F_2^2$, with exactly $G(0)$ nondegenerate. The other three have rank two. The pivot and residual equations therefore permit a candidate precisely when

\[
 \operatorname{Pf}\begin{pmatrix}0&1&x\\1&0&y\\x^T&y^T&G(d)\end{pmatrix}
 = [d=0]+\lambda_d(x,y)=1.
\]

In the Pfaffian expansion, either the pivot mates internally or its two ends attach to distinct residual axes. Thus $\lambda_d(x,y)$ is the sum over $i<j$ of $(x_i y_j+x_j y_i)G(d)_{kl}$ where $k,l$ are complementary to $i,j$. In particular it is bilinear in the cross rows and affine in $d$. Its zero-index matrix is nonsingular since the complementary-entry matrix of a nonsingular alternating four-law is its inverse over the binary field. For independent $x,y$, $\lambda_d(x,y)$ is also the value of $G(d)$ on any ordered basis of $\ker x\cap\ker y$. This follows by taking a basis dual to $x,y$ on the first two coordinates. Every binary basis change has determinant one.

Suppose a chosen set of opening tests has been supplied. Let $X,Y$ be the remaining coordinate subspaces for $x,y$ and $r=\dim X+\dim Y$. Call the following two conditions simultaneous when they both hold on $X\times Y$.

1. $\lambda_0$ is nonzero somewhere.
2. Some $\lambda_d+\lambda_0$ is nonzero somewhere.

**Exact price given those opening tests.** It is $r-1$ if the conditions hold simultaneously, and $r$ otherwise. The lower bound allows arbitrary signed additional polar equations and adaptive verification of a specified claim. The upper bound uses only actual additional positives.

*Lower bound.* There are $r+2$ affine variables. Multiply the validity indicator above by the agreement factors for the new equations along the accepting path. An independently identifying proof gives the singleton indicator at the origin, which has degree $r+2$. Each agreement factor adds at most one and the prior degree is at most three. This forces at least $r-1$ calls. Failure of condition 2 reduces the prior degree to at most two. Failure of condition 1 permits all $2^r$ cross assignments on $d=0$, forcing $r$ affine constraints there. [Lean](Recycling.lean) proves the singleton-degree argument by coordinate differences and its application to a list of affine agreement factors.

*Construction without a saving.* A zero at any desired residual coordinate of the first cross row is forced by a positive on $(a,c+w_i)$, and similarly for the second row. These are new physical addresses computed in the original frame. Pay one call per free coordinate.

*Construction saving one.* Pick a nonzero difference in condition 2. Choose $x,y$ so that both $\lambda_0$ and that difference take value one. This is possible by avoiding the union of two proper left kernels, then the union of two proper right kernels. Over any field the union of two proper linear subspaces is proper. The chosen $x,y$ are independent. There is exactly one nonzero $d_*$ with $\lambda_{d_*}(x,y)=1$, since $\lambda_d(x,y)$ is nonconstant affine in the two bits.

Spend $r-2$ positive equations to restrict the remaining cross rows to $b x,h y$ for two bits $b,h$. To force proportionality, choose a set coordinate of $x$ and impose equality to that coordinate wherever $x$ is one and zero elsewhere. Use the preceding positive recipe with a sum of axes for each equality. Do the same for $y$.

Let $K=\ker x\cap\ker y$. Both $G(0)$ and $G(d_*)$ induce the same nondegenerate pairing on $K$. Choose $e,f$ dual to $x,y$ in $K^{\perp G(0)}$. Put $D=G(d_*)+G(0)$. Some ordered basis $z,w$ of $K$ has $D(f+z,e+w)=1$. Otherwise, fixing a nonzero $z$ and varying $w$ between its two alternatives shows $D(f,z)=0$ because those alternatives sum to $z$ and $D|_K=0$. Reversing the argument annihilates $D(e,-)|_K$, then $D(f,e)=0$ and hence $D=0$, a contradiction.

Now issue the single comparison $(a+f+z,c+e+w)$. It is positive at truth because $G(0)(f+z,e+w)=1+1=0$. At $d=0$ validity permits $bh=0$ and the new hit forces $b=h$, leaving only the origin. At $d_*$ validity requires $b=h=1$ and the changed residual bit rejects that case. No other $d$ is valid on this slice. [The Lean terminal check](Recycling.lean) chooses bit coordinates $s,t$ on $d$ so the change in this last answer is $s$ and $\lambda_d(x,y)=1+t$.

## Old versus new

Let $k$ count additional actual positive hits in the eight archived opening tests. Let $s$ be the largest size of a subset of those $k$ for which the two conditions above hold. The empty subset qualifies. Both conditions persist under dropping rows, so all smaller sizes through $s$ qualify. If at most $b$ **positive** old receipts may be added to the five, the minimum new price is
\[
 \min\{8-\min(k,b),\ 7-\min(s,b)\}.
\]
If the entire delivery must contain exactly twelve positives, the price is $7-\min(s,b)$. Indeed a twelve-row delivery with $j$ recycled rows requires the saving at that $j$, and the construction attains it. Every other previously measured positive is already in the five.

With **signed** old receipts, including the failed local tests, the unrestricted price is as follows.

| Maximum old records added | Minimum fresh calls |
|---|---:|
| $0\le b\le5$ | $7-b$ |
| $6$ | 1 if the support test below holds, otherwise 2 |
| $7$ | 1 |
| $8$ or more | 0 |

For $b\le5$ the global degree bound forces at least seven supplemental equations altogether. Choose $i,j$ with a nonzero difference coefficient, then choose $l$ such that $\lambda_0$ has a nonzero coefficient at $i,l$. Keeping $x_i,y_j,y_l$ free and fixing the other opening coordinates leaves both conditions in force. This attains the lower bound even if $j=l$, by leaving another coordinate free when necessary.

At six old records, one fresh test suffices precisely when a nonzero coefficient of $\lambda_0$ occurs at the same position as a nonzero difference coefficient. Such a position supplies the two remaining free coordinates. If fewer than six of the old records constrain the cross rows, at least one side retains dimension two or more. With $d=0$ and the other side zero, those two variables are entirely free. One new affine equation cannot suffice. This also covers transmitting failed local tests since they concern $G$ alone. At seven old rows, a single free coordinate on one side always survives with the other side zero and $d=0$, until one more test is provided. This proves that no subset of the old signed polar transcript with fewer than eight supplements suffices. The original eight non-pivot entries attain the bound.

## Replay and counterexamples

Run `bash verify.sh`. The replay reads just the two local policy trees and reconstructs the 496 possible frames and 1,008 residual and pivot role assignments per frame. The 71 distinct unordered residual certificates yield 35,216 frame and certificate cases. Physical equations are intersected on the original-coordinate 13,888-law population computed independently by excluding every possible nonzero radical vector. The script checks all 16,384 pivot-fixed coefficient arrays against the Pfaffian identity. It tests 281,728 single omissions from the eight-row signed solution and 152,563 single omissions of fresh positive equations. Every omission tested admits a competing law. The global minimality claim uses the proofs above in addition to these controls.

| New contacts | Smallest new price, positive archive | Price when exactly twelve positives must be delivered |
|---|---:|---:|
| 0 | 1,008 | 0 |
| 1 | 12,327 | 9,534 |
| 2 | 66,681 | 68,220 |
| 3 | 151,812 | 154,074 |
| 4 | 152,220 | 152,220 |
| 5 | 80,640 | 80,640 |
| 6 | 30,240 | 30,240 |
| 7 | 5,040 | 5,040 |

These are marginals on the 499,968 pairs. On 6,972 individual paths the twelve-receipt requirement increases the fresh price, with a maximum increase of two. For example, on law mask 7167 with chart mask 60 all eight extra opening comparisons already hit. Handing them over costs zero new calls and yields thirteen positive receipts in total. A twelve-element proof retaining the five requires two new contacts. With six signed old records one new call suffices on 450,864 pairs and two are needed on 49,104 pairs.

Recycling changes the full mixed procedure from 24–28 to 17–28 calls and reduces the number of paths costing 28 from 338,272 to 3,410. The worst-case price for this opening remains 28. This argument does not constrain arbitrary openings. [Results](results.json) include all histograms and a complete labelled example for each of fifteen combinations of $k$, minimum fresh price and exact-twelve fresh price. Each `prefix` entry is `[u,v,answer]` with `v=0` for a role. Combine `base`, `old` and `new` for fewest fresh calls or `base`, `use12` and `new12` for exactly twelve delivered hits. The two budget arrays are indexed by the maximum number of additional old records from zero to eight. Each positive-budget pair gives both fresh prices in that order.
