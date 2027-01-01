# The leading coefficient is two

## Claim and quantifiers

In the [Checkpoint 17 contract](https://github.com/WILLxORxBILLY/obelisk-everything/blob/25f6ffbd1b43a6c199e624767aea0d8e474f48f0/new/paper-frontier/17/Growth.md#L3-L15), let $B(d)$ be the worst price of the last independent sign in even dimension $d$. Then
$$
 \boxed{2d^2-O(d^{9/5})\le B(d)\le 2d^2+O(d)},\qquad
 \lim_{d\longrightarrow\infty,\ 2\mid d}B(d)/d^2=2.
$$
The lower estimate here is new relative to [the earlier interval](https://github.com/WILLxORxBILLY/obelisk-everything/blob/25f6ffbd1b43a6c199e624767aea0d8e474f48f0/new/paper-frontier/18/Transport.md#L3-L13). It needs no pass assumption. The upper estimate is [the two-route and token bound](../18/Ceiling.md). The result settles the leading coefficient. The error exponent is an explicit guarantee, with no claim of sharpness.

A roster consists of independent normalized actors with alternating binary comparison table $\Gamma$ and initial guard $h_0$. On a hit, $(h_0+\Gamma x)_i=1$, call $i$ toggles mask coordinate $i$ and adds $\sum_{j>i}\Gamma_{ij}x_j$ to the sign. Misses count too. A relation fixes all reachable masks. Take the least length at which signs of all relations up to that length span the sign kernel. Maximize over rosters whose nondegenerate ambient bill $2n-\mathrm{rank}(\Gamma)$ fits $d$. This is a price per longest word. It does not give the total cost of a basis or the price of a single chosen negative outcome.

## Reduction to a register problem

For $4\mid L$, append a length $L$ chain to actor 3 of the seven rows $(16,28,98,2,3,68,36)$, numbering from zero. Here $N=L+1$ and $d=N+7$. The radical generator $r$ has old bits 108 and appended bits $0,1,0,1,\ldots,0,1$. Use any nonzero guard in the image. We recall the [trace and all-input reduction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/25f6ffbd1b43a6c199e624767aea0d8e474f48f0/new/paper-frontier/18/Transport.md#L15-L31) to make the lower bound's inputs explicit.

A word on arbitrary initial guards $y$ gives final mask $Xy$. For a relation $X$ is symmetric supported on the radical so it is zero or $rr^t$. Contraction of the quadratic sign against $\Gamma$ is zero or one respectively. This functional descends to the live nonzero image. Both residuals occur by [the explicit controller](../18/Controller.md). Hence every generating family contains a word of the second kind. Its residual is unchanged by rotation since $rr^t$ annihilates $\Gamma$ on both sides in the product $A+C+C\Gamma A$.

Use the six old guards other than 3 and one bit $a$ as the head. The path registers are $b_1,\ldots,b_N$. The guard at 3 is $a+b_1$ and each new guard is the difference of neighbors. Path calls are adjacent swaps. Call 3 swaps $a,b_1$ and toggles guard 1 by their old sum. Remaining calls are head operations. Rotating the word leaves its action
$$
 b'_i=b_i+z,\qquad z=a+\sum_{i=1}^N b_i+y_2+y_5+y_6
$$
on path coordinates. Indeed adjacent hit parities add to $r^ty$ at every path slot. Head coordinates also change by fixed multiples of this same bit. Thus the register transformation is $I+uz^t$ (writing $z$ also for its coefficient column), with $u_i=z_i=1$ on the path and $z^tu=0$ by invertibility. Off-orbit columns here are tests of a linear identity, with no new physical input grant.

## More general transport theorem

Let $M=N+c$ binary coordinates consist of $c$ head coordinates and $N$ ordered slots. Allow invertible linear operations on the head and slot one, and count only adjacent path swaps. Suppose the full action is $I+uz^t$ as above and every cyclic start has all off-diagonal path dependencies. Then for fixed $c$ the path swap count is at least $2N^2-O_c(N^{9/5})$. In fact the leading lower coefficient persists whenever $c=o(N)$. There is no constraint on contact order or running time. We will use only these assumptions. The [four-sweep word](../18/Controller.md) has $4\binom N2-1$ path swaps on our family, attaining the leading term.

Cut after path slot $j\ge1$. Put $h=c+j$, $m=N-j$, and count $k$ exchanges at this boundary and $S$ swaps strictly outside it. Treat the first $h$ registers as one free head. In the suffix, a resident is a particular trajectory between entrance and exit. Its value stays unchanged. Every initial resident leaves and every output resident entered during the period, since there are at least three suffix slots and every output depends on all other inputs. For each suffix position $i$ let $f_i$ be its initial resident's exit time and $l_i$ its final resident's entrance time.

Two constraints drive the proof.

1. For $i\ne j'$ one has $f_i<l_{j'}$. The output at $j'$ needs the input at $i$. Exchanging two bits across the cut cannot mix them.
2. For any index with $f_i<l_i$ and any internal resident $E$ born at $s$ and leaving at $t$ within the period,
$$
 f_i>s\quad\Longrightarrow\quad l_i\ge t .
$$
Indeed for $l_i<t$, rotate to just after $s$. The current position of initial resident $i$ one period later is supplied by the terminal resident for $i$, since the trajectory from the original start to $s$ stayed in the suffix. When $l_i>s$ this terminal value entered before $E$ could leave. The two positions are distinct, contradicting off-diagonal dependence. We only use this argument for retained $i$ and $s$ before the last retained first exit, which guarantees $l_i>s$.



## A flag that changes with the completed outputs

Retain the first $n=2\lfloor(m-1)/2\rfloor$ positions in increasing order of $f_i$, relabeling them $1,\ldots,n$ in that order. In formulas $e_i$ denotes the original register at retained label $i$. Write $F=f_n$. By dropping at least the last exit we ensure **every** final entrance is strictly after $F$. Partition retained labels into successive batches of even size $b$, allowing a shorter even last batch. Denote rounding a label up to its batch end by $R$, with $R(0)=0$.

Assign priority $n$ highest, then $n-1$ down to 1, then the remaining coordinates in a fixed order with distinct nonpositive labels. Use test columns
$$
 v_i=e_i+{\bf1}_{i\le p}u\quad (1\le i\le n)
$$
and unchanged coordinate tests for the rest. Start at $p=0$. Immediately before a retained final entrance $l_i$ set $p\gets\max(p,R(i))$. Let $q\le\lceil n/b\rceil$ count changes. This is a basis since the change is a rank-one shear with square-zero increment, using even $p$. All changes have rank at most one. Once label $i$ is activated its test is the **inverse image** of output unit $e_i$. Consequently after $l_i$ that test gives one only on the particular trajectory delivering output $i$. This uses invertibility and the absence of further head visits. In the reverse circuit a unit there moves solely by swaps.

Apply the current tests to all current rows of the execution matrix. Scan from the far end toward the head, assigning each row the highest priority pivot remaining after elimination of earlier pivots. The suffix count of pivots above any threshold is the rank there on just the columns above that threshold. A swap can therefore exchange only its two pivots or leave them in place. The pivot of a completed trajectory $i$ is at least $i$ by its exclusive unit test.

Let $V$ count pairs in which the higher priority lies farther out, ignoring pairs wholly inside the head. Each strictly exterior swap changes $V$ by $+1,-1$ or zero. Write $U,D$ for the respective increasing and decreasing counts. A boundary exchange changes $V$ by at most $h$. Internal head operations preserve it.

## Why a change costs at most twice the dimension

Here is the flag estimate in detail. With columns ordered highest first and all pairs counted, the statistic is the inversion length of the bottom-up pivot permutation. Upper triangular operations on either side preserve southwest ranks and hence all pivots. Clearing above and to the right reduces the matrix to the pivot permutation. Thus the length is subadditive under multiplication, since a permutation of length $a$ takes $a$ adjacent swaps, each changing the statistic by at most one. Length is invariant under inverse by the same factorization.

An identity plus rank one has at most one pivot crossing each diagonal cut each way by the southwest rank. Its total absolute displacement is at most $2(M-1)$, which bounds the inversion count. For the last inequality, charge an inversion $i<j$, $\pi_i>\pi_j$ to $i$ with index $j$ if $\pi_i\ge j$, otherwise to $j$ with index $\pi_i$. These fit disjointly into right and left displacement. Thus a rank-one difference between invertible matrices changes full length by at most $2M$, by taking their quotient. The truncated statistic is the minimum full length over invertible row changes within the head, since the head pivots can be sorted freely. The same Lipschitz bound holds after minimization.

Each change of tests therefore costs at most $2M$. The initial and final test matrices also differ by at most rank one, because all changes and the full action add multiples of the same column $u$. Telescoping gives
$$
 S\ge U+D\ge2U-hk-2M(q+1). \tag{1}
$$
This is where reversibility converts a one-direction count into a two-direction bill.

## First and final crossings

Write $C=\binom n2$ and let $P$ count pairs $i<j'$ of retained labels for which the position of $i$ is nearer to the head. The other $C-P$ pairs must cross while both are still initial, since the farther one leaves first. At that time their untouched unit pivots follow them exactly. Each such crossing increases $V$.

For each final trajectory $i$, follow the number of lower priorities strictly nearer than it, including the head. This number starts at most $h$. It changes by at most one per flag change by the threshold rank formula applied to its suffix. Otherwise it can increase only by going outward past a lower pivot of label below $i$. Such an exchange increases $V$, since the trajectory itself always has pivot at least $i$. The final sum of these nearer counts is at least $P$ by the exact final unit tests. Thus at least $P-n(h+q)$ increasing exchanges are made by outward retained final residents. They are distinct, and disjoint from initial crossings.

The two ends together give $C-n(h+q)$. We need a second contribution of order $C$. Counting every inward move of an intermediate trajectory would be incorrect, because an outward completed trajectory can participate in the same swap.

## How to remove the shared contribution

For each internal resident $E=(s,t)$ let $a$ count retained first exits through $s$, put $r=R(a)$ and call labels $i>r$ high for this resident. Write $d_E$ for the number of these labels with $s<f_i<t$. A zero high set requires no argument.

Throughout this residence all high tests are still the original inputs. Indeed before $F$ no final row has arrived. After $F$ the second timing constraint forces each already finalized retained label to be at most $a$, hence $p\le r$ until $E$ leaves. Row $E$ is zero on all high tests because none could have reached the head at its birth.

Consider the rank $R_E$ of rows strictly farther out than $E$ on those high columns. At birth it is the entire high dimension $H=n-r$ because all these inputs still lie beyond the cut untouched. Just before exit it is at least $H-h$ since $E$ vanishes there and only the head remains uncounted. Changes are possible only at crossings with $E$. A unit gain requires a high pivot moving outward across $E$ from nearer the head, hence an increase of $V$. A first-exiting high input crossed from beyond $E$ to nearer it at least once before leaving. Its column at that crossing was exclusive, so this gives a rank drop. This supplies $d_E$ distinct drops by $F$.

Until $F$ count all upward rank steps. From just after $F$, if the residence continues, use instead
$$
 \overline R_E=\dim\big((\mathrm{span\ of\ farther\ rows}+\langle{\bf1}_H\rangle)/\langle{\bf1}_H\rangle\big)
$$
on the high columns. This transition loses at most one. A gain in the quotient also requires an ordinary gain, since a single row is added. **Every retained final resident crossing $E$ has all-ones projection there** by the endpoint formula and its label being at most $a$. It therefore supplies no quotient gain. A resident ending before $F$ needs no switch.

The counted gains total at least $d_E-h-1$. Each pays for an increasing exchange. The inward participant identifies $E$ uniquely, while the outward participant cannot be a counted final resident. The inward participant is not an initial resident either. This proves disjointness of all three charges, even if the same two trajectories cross repeatedly.

## The cut inequality

At first exit $f_i$ exactly $i-1$ internal residents straddle the event, since all earlier departures have been replaced and there are no final arrivals yet. Thus before batch rounding the sum of their demands is $C$. Rounding loses at most $b$ per internal resident. There are at most $k$ such residents. Combining the three disjoint counts gives
$$
 U\ge 2C-n(h+q)-(b+h+1)k .
$$
Substitute into (1) to obtain the finite certificate
$$
 \boxed{S+(2b+3h+2)k\ \ge\
 4C-2n(h+q)-2M(q+1).} \tag{2}
$$
The inequality holds for **every** boundary with $m\ge3$ and every even $b\ge2$. It is useful to keep the measured $q$ for an individual word. Use its ceiling bound when optimizing over words. The [executable ledger](flux.py) tests the separate payments, changes of basis and rank projections.


## From finite cuts to the sharp coefficient

Let $A_h$ count swaps at or beyond the boundary of a prefix of size $h$. Then $S=A_{h+1}$ and $k=A_h-A_{h+1}$. For $h\ge8$ take $b=2\lfloor h/8\rfloor$. Then $2b+3h+2\le4h$, $q\le8M/h+1$ and $n\ge M-h-2$. Equation (2) implies, with an absolute constant,
$$
 A_h\ge(1-1/(4h))A_{h+1}
 +\frac{2M^2-O(Mh+M^2/h)}{4h}.
$$
Indeed $4C=2n(n-1)\ge2M^2-4M(h+3)$. An explicit error $10Mh+32M^2/h$ suffices for $h\ge8$. Equivalently the deficit $2M^2-A_h$ is at most $(1-1/(4h))$ times the next deficit plus $O(M+M^2/h^2)$.

Start at $h_0=\max(c+1,8,\lceil M^{1/5}\rceil)$ and iterate up to $\lfloor M/2\rfloor$. Ignore bounded small dimensions. The product from $h_0$ through $h-1$ is at most $(h_0/h)^{1/4}$ by $1-x\le e^{-x}$ and the integral for harmonic sums. Use the trivial terminal deficit bound $2M^2$. Summing the two errors gives
$$
 2M^2-A_{h_0}\le O\left(M^{7/4}h_0^{1/4}+M^2/h_0\right).
$$
Here only an upper estimate for the deficit is intended. The first term includes both the terminal contribution and $M\sum_{h\le M}(h_0/h)^{1/4}$. The second bounds the sum of $M^2/h^2$ even without discounting. This is $O(M^{9/5})$ for fixed head and $o(M^2)$ for $c=o(N)$. The total bill is at least $A_{h_0}$.

Take $L=4\lfloor(d-8)/4\rfloor$ and pad by at most two ambient dimensions. Every sign basis pays this price on at least one word. Conversely [the universal upper theorem](../18/Ceiling.md) gives $2d^2+O(d)$. This proves the limit, including the dimensions between successive controller sizes.

## Consequences and limits

On the obstructing family even a head with free reversible linear computation and sublinear additional space cannot improve the leading cost while retaining the hypotheses. A fixed fractional saving would require linear head size or failure of an assumption. A passive auxiliary extension satisfies the same endpoint condition. A controller required to return only on a restricted subspace may fail it. No lower bound for arbitrary nonlinear protocols, resettable ancillas, measurements or external references is inferred.

The [temporal relaxation](../18/Transport.md) costs $(3/2+o(1))N^2$. The leading ratio for reversible linear execution on this family is therefore exactly $4/3$. The difference is already present when local head computation is free. The proof neither needs nor yields a theorem saying every optimal schedule decomposes into three passes.

For finite sizes the cut inequality has considerable slack. [The dimension-ten maximum](../17/Ten.md) remains 75. The 157-call example at dimension twelve is a witness. We do not identify the exact maximum there or settle the second-order asymptotics.
