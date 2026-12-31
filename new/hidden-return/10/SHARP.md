# Appendix B · Three different clocks

## B1 · The minimum common bound is twelve

**Theorem 10.3.** Some strictly noisy instance with just the three directed steps $AB',BA',BC'$ needs wait order at least twelve. The same lower bound holds with all seven steps requested. In this example twelve is attained in both menus.

Use uniform phase on each displayed triple, an independent fair global sign and weights $111/128,1/8,1/128$ for the three rows. All choices are made before the script.

| Row | A | C | B |
|---|---|---|---|
| Q | ++-- | +--+ or its negative equally | -++- |
| R | +-- | --- | -+- |
| N | Fair constant | Independent fair constant | + |

Each row has constant endpoint product mean at all signed lags. Its full [target](data/order.json), in the order of A1, is
$$
(1/24,-1/24,1/24,-13/384,-13/384,17/128,
127/128,1/24,-349/384,1/24).
$$
Thus all requested cells are positive. In particular we cannot identify a pair of deterministic translates.

Suppose the wait order is $p<12$. Call a date defective if $A_i\ne B_{i+1}$ or $B_i\ne -A_{i+1}$. The two violation probabilities sum to $19/384$. Over $p$ dates their sum is less than one. At least one positive seed avoids both violations for a full period. On this word $A_{i+2}=-A_i$, so its period is divisible by four. Indeed it has period four and none of one, two or three. Thus $p=4$ or 8. No conclusion about the other seeds is required. Both surviving cases would allow all words to be written at length eight.

<!-- page -->

## B2 · The eight-date separator

For every mixture of length-eight words satisfying the tail,
$$
 S=2k-2AB+CB+2AB'-2BA'+BC'\le4.
$$
To prove it, replace one copy of $k$ by $E[A_i C_{i-1}]$ using saturation. Sum over the eight dates. For fixed $a,c$, maximize over each middle letter separately. The resulting upper bound on $8S$ is the maximum of
$$
 \sum_{i=0}^7 a_i(c_i+c_{i-1})+
 \sum_{i=0}^7|-2a_i+c_i+2a_{i-1}-2a_{i+1}+c_{i+1}|.
$$
The [integer loop](sharp.py) checks the $2^{16}$ assignments and obtains 32. An independent [Rust check](checks/verify.rs) evaluates closed walks by dynamic programming on two consecutive endpoint pairs. Both indices in the formula wrap cyclically. This is a finite verification of a universal bound, with no optimization tolerances. The mixture of B1 gives $389/96>4$. This completes the proof.

**Order, period, points.** The order of a finite wait permutation is a common period of every supported answer sequence. Conversely any per-word periods may be combined by taking their least common multiple. The displayed mixture uses periods four, three and one. It requires no individual orbit of length twelve. The lower bound concerns the least feasible common period and therefore the wait order. There is no claim of twelve necessary physical points, seeds or bits. The upper theorem uses at most six phases on each individual word in its certificate.

<!-- page -->

## B3 · No fixed lag test, even with a fixed period bound

**Theorem 10.4.** In the balanced stationary test, four is the smallest number of step positions for which no fixed endpoint lag radius suffices. At four the only such patterns, keeping both local comparisons available, are 3468 and 3579. The failure extends to every supermenu of these patterns, including the full seven-step menu. This statement concerns a lag window with no identifying join or further global inequality.

Specifically, take any $h\ge1$. Supply complete local and step rows at every date and require $AC$ correlation $k$ at all signed offsets from $-h$ through $h$. Require one stationary law on periodic words for this relaxed problem. Equivalently require a balanced law on full blocks of $h+1$ columns. Equating prefix and suffix laws makes the latter a circulation, decomposable into cycles. Equal averaging over phases also yields the block law from words.

For at most three step positions, and for the other 33 patterns at four, the templates of A2 excluding 34568 suffice. Their edge proofs use radius at most two. Thus radius two suffices, including for any submenus of these patterns. The script [verifies](verify.py) the statement over all masks. Saturation is a deduction from exact finite realization. Signed lags here are a stronger diagnostic than only the forward lags visible in a short script.

For the failure, write $d=1/(2h+1)$ and use
$$
 (k,AB,CB,BB',AA',CC',AB',CB',BA',BC')
 =(d,0,0,1-2d,2d-1,1-2d,2d,2d,-2d,-2d).
$$
Every step is strictly noisy. The orbit inequality has right side zero and left side $d$. This uses only 3468 and the tail. Exchange endpoints for 3579. The next page constructs a stationary witness through radius $h$ and proves that the possible value of $d$ on this line is sharp. There is a **different rational input at each radius**.

<!-- page -->

## B4 · Exact tradeoff

**Theorem 10.5.** On the line of B3 with parameter $0\le d\le1/2$, radius $h\ge1$ passes exactly for $d\le1/(2h+1)$. The same holds retaining just 3468 and the tail.

At equality use $4h+2$ dates with uniform phase and a global fair sign. Write $-^j$ for $j$ consecutive minus signs. Before the common sign,
$$
 B=-^{2h}+^{2h+2},\quad A_i=(-1)^i B_i,\quad C=-^h+^{2h+1}-^{h+1}.
$$
The two $B$ flips occur on odd edges. $AB$ alternates and $A$ stays precisely there, equal to the new $B$. The two $C$ flips bisect the constant runs of $B$, so $CB=0$ and $C$ is the new $B$ at both ends of each $B$ flip. Counting these edges yields all seven step entries. In the same-date sum of $AC$, split at positions $h,2h,3h+1$. The four alternating sums total two. At a $B$ flip $i$, $C_{i+j}=A_i$ for $1-h\le j\le h$. Thus successive endpoint correlations $r_j,r_{j-1}$ sum to $2d$ there by averaging $(A_i+A_{i+1})C_{i+j}$. Since $r_0=d$, the full window passes. Mix with the $d=0$ witness of alternating $A$ and independent constant $B,C$.

Conversely the mean square in A4 vanishes. Therefore $A_i+A_{i+1}=B_{i+1}-B_i$ everywhere on the support. The density of $B$ flips is $d$ by the specified self step. The same sum of two correlations forces $C$ equal to the new $B$ on the entire $2h$-site interval about every flip. These intervals are disjoint since successive flips impose opposite values. Within each, the sum of $AC$ is two for odd $h$, zero for even $h$, by alternation out from the central equal pair. The remaining fraction $1-2hd$ must supply an absolute contribution $d$ to the same-date mean. Hence $(2h+1)d\le1$.
