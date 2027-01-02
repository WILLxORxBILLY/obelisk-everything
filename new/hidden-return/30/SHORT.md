# 30.5 · Excluding twelve without an extension assumption

Here and through 30.9 every tested word has **at most six turns**. Write $G_i$ for the grade permutation applied to column vectors of masses on the 135 positions. The actor set is the powers of two through 128. Choose one density per initial position. Extend the encoder by complex linearity to a map $P$ from columns of masses to matrices. Let $H_j$ stack the physical linear tests for zero, one or two releases with at most $j$ turns. Let $F_j$ be their prescribed values on all initial positions. Linear combinations of scores count as tests in this proof. In particular, disagreement scores and products can be rescaled by 15 and 225. Conversely all event rows are linear combinations of ideal products by [29.33](../29/TRANSFER.md).

For any polynomial $p$ of degree at most $6-j$ in the letters, with the same order convention on both sides,
$$
                   H_j p(A)P=F_j p(G),\qquad A_i=\operatorname{Ad}U_i.
$$
Indeed one may prepend each physical word before either release. This uses no legal inverse, controller clock, consequence beyond the horizon, or relation among physical unitaries. It still works with separate release stages. The table holds also for a single common instrument.

The three relevant ranks of $F_4,F_5,F_6$ are $113,131,135$. These follow from the fixed-anchor product recurrence of [29.24](../29/CELLS.md) and are independently certified here. Thus $P$ has rank 135. In dimension 12 its image has codimension nine. For any physical linear operator $M$ on the 144 matrix coordinates,
$$
 \operatorname{rank}M\le 9+(144-\operatorname{rank}F_j)
                      +\operatorname{rank}(H_jMP).
$$
Restriction to input columns and projection onto test rows lose at most the two displayed allowances.

<!-- page -->

## 30.6 · Four reflections are forced

Take exactly the four mutually silent actors
$$
                     (2,4,16,128)
$$
in this order. For each, the two ranks of $F_5(G_i-I)$ and $F_5(G_i+I)$ are 34 and 97. By 30.5,
$$
 \operatorname{rank}(A_i-I)\le56,\qquad
 \operatorname{rank}(A_i+I)\le119 .
$$
Hence the fixed space of conjugation has dimension at least 88, and its minus space has dimension at least 25.

Diagonalize $U_i$. With phase multiplicities $m_\lambda$, the two dimensions are
$$
       \sum m_\lambda^2,\qquad\sum m_\lambda m_{-\lambda}.
$$
The first bound requires a phase with multiplicity at least nine, since $8^2+4^2<88$. Multiplicity nine requires the remaining three to be equal, since $9^2+2^2+1^2<88$. Multiplicity eleven or twelve gives too few minus directions. With ten, if the remaining two differ, at most one can oppose the largest phase and there are at most twenty minus directions. Thus only $10+2$ and $9+3$ survive. In either case the smaller phase is the opposite one.

After scalar rephasing these four gates are Hermitian involutions, each with a negative space of dimension two or three. This was deduced inside the physical realization. A two-step relation between the visible grades alone would not be sufficient to assert an involution on a private carrier. The distinction matters for the commutation argument next.

<!-- page -->

## 30.7 · Why hidden noncommutation cannot rescue twelve

For a pair of the four take $V=U_iU_j$, $B=\operatorname{Ad}V$ and $M=B-B^{-1}$. The inverse is implemented here by the opposite order. The ideal turns commute, so $H_4MP=0$. This gives rank at most $9+31=40$ for $M$. Its rank equals that of conjugation by $V^2$ minus identity.

The two positive spaces intersect in dimension at least six. Thus $V^2$ fixes that many vectors. Its spectrum is invariant under inversion since $V$ is conjugate to $V^{-1}$. Its determinant is one. A nonidentity $V^2$ must have at least two exceptional eigenvalues counting multiplicity. The only way to have rank at most 40 is ten unit eigenvalues and two equal exceptional eigenvalues, both $-1$. Indeed $144-10^2-2^2=40$ and splitting either block costs more.

Exclude this equality case. Let $K$ be the 40-dimensional range of $M$. As $B$ is unitary, $K$ is the minus space of $B^2$ and $M=2B$ there. Let $X=\operatorname{im}P$, $Y=\operatorname{im}H_4^*$. Equality forces $\dim Y=113$, $Y^\perp=MX\subset K$ and $\ker M=K^\perp\subset X$ by rank-nullity. Consequently $X^\perp\subset K$ and
$$
                 Y\cap K=B X^\perp .
$$
In particular $B^*$ sends a nonzero subspace of $Y$ into $X^\perp$. But $H_4BP=F_4G_iG_j$ has rank 113, so $P^*B^*$ must be injective on $Y$. Contradiction. Hence the four gates commute.

<!-- page -->

## 30.8 · Seven quadratic filters exhaust the possibilities

Write the common eigenbasis as 12 four-bit labels. Each bit occurs negatively two or three times. Denote by $m_x$ the number of rows labelled $x$ where a set bit means negative. The corresponding simultaneous conjugation character $k$ occurs with multiplicity
$$
                           d_k=\sum_x m_x m_{x+k}.
$$
Use decimal masks for squarefree monomials of the four letters, with the first letter the low bit. The symbol 0 denotes the identity. In the table a minus sign negates a term and all listed terms are added. Every monomial uses at most two letters. For each polynomial $p$, sum $d_k$ over the characters where $p$ is nonzero. That sum is the rank of $p(A)$, hence at least the displayed rank of $F_4p(G)$.

| Signed monomial list | Required | Surviving row multisets |
|---|---:|---:|
| Initial | | 5,505 |
| 1, 2, 3, −4, −8, −12 | 60 | 1,723 |
| 0, 2, 3, 6, 8, 9, 10, 12 | 69 | 608 |
| 0, 1, 4, 6, 9, −10 | 75 | 160 |
| 4, 5, 8, 9 | 58 | 85 |
| 0, 4, −8, −12 | 24 | 25 |
| 0, −5, −9, 12 | 25 | 7 |
| 0, −2, 8, −10 | 24 | 0 |

Thus **13 is a lower bound** for the original six-turn experiment even with unrestricted stage addressing. The filters combine statistics of different admissible runs. Negative coefficients are arithmetic after observation. A signed measurement device has not been assumed.

<!-- page -->

## 30.9 · How to verify the finite obstruction

Start with one bin of size 12. For each new actor distribute two or three negative signs among current bins, respecting their capacities. Split each bin into positive and negative counts. Induction gives every simultaneous sign multiset exactly once. The order of the four named actors is retained. For each filter evaluate a sign monomial $j$ by $(-1)^{\operatorname{popcount}(j\mathbin{\&}k)}$. The seven tests are a short certificate, with no claim that seven is the least number. They were found by searching low-degree Walsh combinations with sparse supports.

[short.py](short.py) uses integer matrices, nonzero modular minors for rank lower bounds, and lifted integer null vectors for upper bounds. [audit.rs](checks/audit.rs) reconstructs the signs and tests independently. In particular a prime rank by itself would be insufficient to prove the two upper bounds used in 30.6. The remaining candidates after each mask and a concrete rejected histogram are in [the certificate](data/short.json).

The argument requires a single fixed unitary for each letter **before the first answer**, and charges the entire persistent memory at that cut. It places no unitary restriction on the release channels. The lower bound can fail as an argument if one allows different free clock-indexed turn tables. Likewise, restricting the tests to just the six-letter witness of Report 29 would lose the full rank. The complete finite experiment includes all shared action paths through depth six.

At 13 the rank inequalities are much looser. In particular the two codimension allowances for the depth-four argument would sum to 90, not 40. The commutation conclusion does not follow by the same proof. This is a specific obstruction to extending the method, not evidence that a 13-level reader exists.
