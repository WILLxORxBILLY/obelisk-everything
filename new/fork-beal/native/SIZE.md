# With the exact fibre size, one fewer degree suffices

This is a new statement about the information supplied to a decoder. Hold the target map $Y$ fixed on the Boolean $n$-cube, $n\ge4$, with at least three globally attained words. The input to the decoder is the **integer cardinality** of the selected record fibre, together with the parities of the individual word counts weighted by every squarefree input monomial through degree $d$. The latter table is equivalent by expansion to the corresponding weighted joint-product sums, including the empty product.

**The worst-case sharp degree for determining the entire vector of integer word counts is $n-2$.** This is a uniqueness statement. It concerns the data that determine a mathematical answer and makes no claim about the cost of computing those data. The cardinality is extra information. Even whether a word occurs can remain undecided one degree lower, for two target bits and records jointly realized at the least possible paid cost for either record alone.

## Sufficiency

Suppose $g,h$ are the two record indicators. At each word $v$ put
$D_v=(g\oplus h)[Y=v]$. If the tables agree through $n-2$, then for any set $S$ of at least two input indices, sum $D_v$ over the face where every index outside $S$ is zero. Its weight $\prod_{i\notin S}(1+x_i)$ has degree at most $n-2$. Hence the sum modulo two vanishes. This is precisely the coefficient of $x_S$ in the Boolean polynomial of $D_v$, since all other monomials vanish on that face or occur evenly there. Thus each $D_v$ is affine.

Each nonzero affine function occupies at least half the cube. The supports for distinct words are disjoint. If there were two nonempty ones they would exhaust the cube, impossible because there is a third attained word. So only one word can have any modified cases. Equality of the total sizes now forces equality of its count too. This argument only uses the common fixed target partition. With two globally attained words, take a balanced affine bit as the target and use it or its complement as the indicator. The two differences are complementary affine halves and both total sizes agree, while the counts are swapped.

## Sharpness with unrestricted sharing

Take $Y=(a,b)$ on $n$ input bits $a,b,c,d$ and $n-4$ additional bits. Use binary arithmetic. Set

$$
u=ab,\qquad v=(1+c)(1+d),\qquad r=a+b+u,\qquad
J=r+(r+e)v,\qquad K=J+1+u,
$$

where $e=0$ for $n=4$, and otherwise $e$ is $u$ times the product of all additional bits. Write $N=2^{n-2}$ and $M=3N/4+[n>4]$. The cardinalities on the selected level 1 are

| Record | 00 | 01 | 10 | 11 |
|---|---:|---:|---:|---:|
| $J$ | 0 | $3N/4$ | $3N/4$ | $M$ |
| $K$ | $N$ | $N/4$ | $N/4$ | $M$ |

Both have the same odd total. On each of the first three words all cases change, while on the last nothing changes. A changed word occupies a whole $(n-2)$-face. Every multiplier of degree below $n-2$ gives an even sum there and the product of the $n-2$ free coordinates gives an odd one. The comparison holds at both record levels. The two outputs together require only $2+(n-4)+1=n-1$ changes by the displayed expressions. Each output alone already requires that many, since its odd total gives degree $n$ and the [shared degree bound](README.md#an-unbounded-family-by-hand) applies.

[Finite check](Size.py) · [Output](Size.log). Run `python3 -IB Size.py | diff -u Size.log -`. This independent check covers $4\le n\le12$, using upper subset sums of the word-by-word differences. The proof for all dimensions is by hand. The [native full-degree example](README.md#full-degree-including-every-multiplier-through-degree-two) addresses the separate question without the integer size.
