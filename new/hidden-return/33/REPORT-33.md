# 33 · How much history can hide?

## 33.0 · What is now sharp

At contrast $1/15$ twice through six commands, **50 levels are necessary and sufficient for pure writes with at most three exceptional destinations**. A destination is exceptional if even one actual one-step arrival differs from the fresh write there. No equations on the physical turns beyond unitarity are needed. The result includes a first displacement span of dimension at most one. In that case equality forces the reference rays and gates.

For **mixed writes** the minimum is also 50 when the blind part has first displacement rank at most one and the selected local equations of 33.9 hold. Without those equations, a cheaper rank-one design needs a nontrivial spectral cut with at least 47 blind directions block diagonal across it.

![The two private histories have identical answer laws.](atlas/02.png)

**The unrestricted interval remains 13–50.** I have neither excluded all exceptional designs nor constructed a smaller reader. I give two exact 50-level devices with actual private histories. They show why counting such histories alone cannot settle the price.

<!-- page -->

## 33.1 · The same ordered experiment

Hidden return, continuing [Report 32](../32/README.md) at `01edc34cd`. Use comparison rows $22,41,73,134,97,146,148,104$ on the eight ports $1,2,4,8,16,32,64,128$ in order. Thus $B(i,x)$ on a port is parity of the bit intersection of its row with $x$. Extend bilinearly. The charge $q$ has polar form $B$ and is one on each port.

Supply two occupied charged endpoints whose XOR difference $x$ is one of the 135 nonzero singular grades. All have such lifts. A common F18 turn on port $i$ induces $T_i x=x+B(i,x)i$ in binary coordinates. At any cut the fixed actor is 1. With $r=(-1)^{B(1,x)}$ the conditional answer law in return, other agreement, disagreement order is
$$
                 a(x)=(2,223+15r,225-15r)/450.
$$
Up to two requests can be made at arbitrary cuts, even the same cut, in at most six commands total. The law holds on each input and every positive transcript. The second cut and intervening commands may be chosen adaptively.

As in [30.28](../30/AUDIT.md), pay peak persistent complex dimension $d$. Preparations are supplied, possibly mixed. The eight fixed commands are unitary per stage. Arbitrary open instruments for the two stages are separately addressed. No extra preparation label, clock, past answer, later-accessible side register or new source read is available to the machine. The two new examples use the same gates both stages. No physical inverse, retained reference or hypothesis of a sampling law on the inputs is supplied.

<!-- page -->

## 33.2 · From occupied cases to row equations

Use [Algorithm §4.1](../23/source/Protocol.md) with the D1–D7 and F1–F22 interpretation of [30.2](../30/REPORT-30.md). Cases are admitted occupied endpoints and continuations. The paid quantum state serves as the retained record. Equality means agreement on every admitted future joint law. Test otherness of actual endpoint comparisons before reducing by bilinearity. The inherited words are

`model port line case word bit read compare other change branch turn braid produce witness compose compile enact covers force switch perp cancel derive reuse reversible build encode decide perp_inf prove refute`.

[Braid.obl](native/Braid.obl) constructs 16 actual pairs spanning the four-bit lists at actors 1, 2, 4 and 16. Commands $1,2,1$ and $2,1,2$ both pull the detector back to 2. Commands $2,1$ pull it back to 3. Both values of the first bit force their counterparts under the braid. Dropping the last command from the second word destroys even covers. The commuting pair $2,4$ and the square of 2 supply separate controls. These statements concern ideal cases. Identical public responses need not imply identical private operations.

Score the first two outcomes $+1$ and disagreement $-1$. Single means and product means recover the signs and products after multiplication by 15 and 225. Conversely every joint probability is affine in the signs and their product. Equality for fixed schedules gives equality of adaptive leaf probabilities. This reduction uses the conditional law, never an ideal bit retrieved from one noisy release.

<!-- page -->

## 33.3 · Which state difference matters?

Extend the writes $\rho_x$ linearly on real columns of masses by $P$. Write $G_i$ for ideal permutation and $A_i$ for physical conjugation before the first request. Let $F_j,H_j$ be corresponding ideal and physical stacks of rescaled score tests for at most $j$ commands. The prefix identity and its immediate consequence are
$$
 H_j A_wP=F_jG_w\quad (j+|w|\le6),\qquad
 H_{6-k}\mathcal D_k=0,\quad
 \mathcal D_k=\sum_{|w|\le k}\operatorname{ran}(A_wP-PG_w).
$$
The ranks at budgets 4, 5, 6 are 113, 131, 135. Hence $P$ is injective. [32.7](../32/BALANCE.md) proves every cheaper device must grow these spans strictly through five steps.

Define $C_{xy}=B(x,y)$ on the position bank and $R=(36I-9C+4J)/108$, with $J$ all ones. This projects onto the blind 50-space invisible to single charged signs. It is an irreducible real turn module. The representation exclusion in [30.14–22](../30/WEYL.md) applies when that module occurs exactly inside Hermitian conjugation dynamics. In particular it does not follow merely from the observed ranks.

1. [33.4–8](RAYS.md) use transport of triples to recover the Gram matrix even with missing arrivals.
2. [33.9–12](LOCAL.md) use a one-dimensional common error on the blind module to reduce mixed writes to sign equations.
3. [33.13–15](READER.md) exhibit positive readers with 506 private directions by turn six.
4. [33.16–18](AUDIT.md) give the remaining obstruction, resource costs and evidence boundaries.
