# What the doubled charge alone forces

This is an optimization over **all finite deterministic machines**, including irreversible ones, all internal encodings and all allowed answers outside the promises. It does not assume a grade register, prescribed group, two-state lift, canonical tag, price for multiplication or a priori unitary action.

## 1. What is forced

Keep the right-only test on every doubled word $uu$ of [Echo](ECHO.md). Give the decoder **no** marker, with output $q(x(u))$. Optionally include either or both of the following requirements.

* For a set $D$ of nonzero grades require zero output on every word whose total belongs to $D$. This only suppresses false positives. No other ordinary charge output is required.
* Some fixed F8 comparison rows of the current total may also be owed. Let $P$ be their linear span and $P^\perp$ the common zero set under $B$.

Define
$$
 r=\max\{\dim U: U\le V,\ q|_U=0,\ U\subseteq P^\perp,\ U\cap D=\varnothing\}.
$$
Here $q|_U=0$ means every element of the subspace is singular. This includes its sums, forcing $B(U,U)=0$.

**Minimum and rigidity.** Exactly $2^{n+1-r}$ reachable states are necessary and sufficient. Every minimum is reversible given its letter. Its group of word transformations is **the entire group of [Echo](ECHO.md)**, of size $2^{n+1}$, even when the state set is smaller. The state set is the coset space $H\backslash G$ for a subgroup projecting bijectively to a maximizing $U$. Every exchange of two distinct consecutive factors acts by the same fixed-point-free central flip, visible by a suitable right continuation. No order question has been specified.

**Left reuse.** Prepending a given grade word is well-defined on the retained state exactly when its grade belongs to $U^\perp$. Thus all left contexts work precisely when $r=0$. This happens iff each nonzero singular vector is either seen by a supplied comparison or lies in $D$. Failure of just one such test gives a countermodel with at most half the full state count. With $P=0$ every single nonzero singular grade must be excluded to force full reuse by zero-output requirements. An exclusion on a nonsingular grade is dispensable.

### Proof without assuming a group

Let $M$ be the monoid of transformations of reachable states caused by positive words, including empty, acting on the right. Equal transformations imply equal grades. Indeed follow each by the same word of arbitrary grade $a$ and repeat the resulting block. The answers imply $q(x+a)=q(y+a)$ for all $a$, forcing $x=y$ by nondegeneracy. Thus there is a surjective homomorphism $\pi:M\to V$.

Choose an element of smallest image size and take an idempotent power $e$. Such a power exists by eventual periodicity, and cannot have smaller rank. Its grade is zero. Every $e m e$ restricts to a permutation on the image of $e$ by minimal rank and is determined by that restriction. This finite monoid of permutations is a group $K=eMe$ with identity $e$, still projecting onto $V$.

Let $s$ be blank, $o=se$, $H$ the stabilizer of $o$ in $K$, $N=\ker(\pi|_K)$, and $U=\pi(H)$. For $g\in K$ the output at $og^2=sg^2$ is $q(\pi g)$ by the original promise. In particular $o$ reads zero, every $h\in H$ has $q(\pi h)=0$, and the additional comparisons imply $U\subseteq P^\perp$. No $h$ has grade in $D$, since $shg^2=og^2$ for a $g$ of charge one would then have to read zero and one. The orbit $oN$ contains both outputs since all squares project to zero. Consequently
$$
 \#\text{states}\ \ge |\operatorname{im}e|\ \ge |oK|
 = [V:U]\,[N:N\cap H]\ \ge 2^{n+1-r}.
$$
The orbit identity is the ordinary subgroup index formula applied to $H\le HN\le K$.

### Attainment

In the explicit group of Echo let $z=(0,1)$. Take a basis of a maximizing $U$ and lift its vectors arbitrarily. These lifts are commuting involutions by the polar law. Their products form a subgroup $H$ mapping bijectively to $U$, so $z\notin H$. Start at $H$ and multiply right by letters. Output one at $Hz$ and zero elsewhere. Squares give the required answer. The only states representing words of grades in $D$ are outside $H$ and $Hz$. Each owed comparison is constant on a coset. This proves attainment.

### Equality forces the signed action

Every inequality above is tight. In particular $e$ is the identity on all reachable states, so even the original monoid is a transitive permutation group. Every $N$-orbit has exactly two points by normality. At blank $s$, $g^2$ either fixes $s$ or sends it to the other point according to $q(\pi g)$. At $st$ use $(tgt^{-1})^2$ at blank and then apply $t$. Conjugation does not change the grade. Thus **on every orbit** the square is the same choice of identity or flip. The common flip is central since every permutation of the group carries the two-point blocks to one another. By polarization this gives the commutation identity in Echo. Sorting the generators then bounds the group size by $2^{n+1}$, and all grades with both flip choices occur. The action is exactly the asserted coset action.

Two words giving states $Hg$ and $Hh g=Hg$ for $h\in H$ must agree after a computed prepend by $a$. This is possible iff $aHa^{-1}=H$. Conjugating a lift of $u$ changes it by $z^{B(\pi a,u)}$, and $H$ contains no $z$. This proves the left criterion. The flip really is observable. Append a word carrying either state to blank. Its partner goes to $Hz$, distinguished by the square promise.

## 2. Exact J8 implications

The 256 masks contain 120 charge-one values and **135 nonzero charge-zero values**. Masks 15, 51, 85, 255 span a totally singular four-space. No larger one exists since $U\subseteq U^\perp$ and $B$ is perfect. Thus:

| Requirements in addition to doubled charge | Minimum states | Consequence |
|---|---:|---|
| None | 32 | Five stored bits. All 512 word transformations are still distinct. |
| Zero output on all nonzero singular grades except one | 256 | A hidden line obstructs some left contexts. |
| Zero output on all 135 nonzero singular grades | 512 | Full grade and both ends. No ordinary nonsingular outputs needed. |
| Six fixed comparisons reading coordinates 3 through 8 | 512 | The unseen plane on 1 and 2 has no nonzero singular grade. |

Six is the least number of fixed binary **linear** comparisons sufficient without false-positive tests. With five or fewer the unseen space has dimension at least three. If every nonzero vector in a three-space had charge one, any independent triple $a,b,c$ would have $B(a,b)=B(a,c)=B(a,b+c)=1$, contradicting bilinearity. More generally for even $n\ge4$ the comparison minimum is $n-2$. It owes raw binary observations. It is different from counting the number of masks whose outputs are constrained.

## 3. What was supplied and what breaks

This does not assert that every machine preserving grade has order sensitivity. Ordinary XOR with all frame comparisons handles every undoubled request and collapses all permutations. Conversely the 32-state optimum is order sensitive, yet fails general left reuse. The two demands are separable. The historical charge and unlimited unmarked repetitions are the operational input. No statistical weighting of cases was used.

A left implementation on a small machine could be enabled by an external witness about the current representative. At fixed coset, representatives can differ by every $u\in U$. For a future arbitrary prepend the extra record must distinguish these $2^r$ possibilities by nondegeneracy of $B$. Remembering the representative within the coset attains the bound. Thus the exact repair to full reuse is **$r$ bits**, four at bare J8, returning the 32-state machine to 512 states.

## 4. Next irreducible reduction

The proof derives the group even from initially noninvertible candidates. It concerns only a known-letter inverse. Interpreting a controller as a physical memory or insisting on a comparison between two independently executed histories needs further input. [History](HISTORY.md) supplies a sharp test of the latter kind.
