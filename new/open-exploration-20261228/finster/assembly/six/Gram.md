# A global Gram test using only local identities

[Rank-six report](README.md) · [Question table](questions.csv) · [Rank verifier](gram.py) · [Output](gram.log) · [Independent reconstruction of settings](Reader.md)

**Theorem.** For the 155 scalar cubic settings in the rank-six experiment, a common nonnegative law on the 32 actual mathematical frame products exists exactly when a partial second-moment matrix has a positive semidefinite completion satisfying the local identities below. The completed matrix and the law are unique. The entries prescribed by product identities need only the XORs that remain in the menu. Every specified linear identity uses at most four nonconstant settings. The PSD constraint is global.

## Test

Use the signs of the cubic *defect* after subtracting the known reference answer in binary. Include the constant setting 0. Write $h_i\in\{1,-1\}^{32}$ for the column vector of values of setting i over all frame codes. Stack their transposes as the rows of H. For the given sign means m put $m_0=1$.

Use the following 564 real linear relations among the $h_i$.

* For the odd masks, group sums $h_i+h_j$ for distinct i,j by equality. Equate each nonfirst sum to the first in its group. This gives 504 four-setting relations.
* For even masks, use B consisting of zero and the 15 balanced even masks. Each of the remaining 60 even rows has twice its value equal to a signed sum of the constant and three balanced rows. Use these 60 relations with the coefficients $\langle h_i,h_j\rangle/16$ for $j\in B$ on the right. The verifier checks the identities entrywise.

Ask for a real symmetric matrix R indexed by the 156 settings with
$$
 R\succeq0,\qquad R_{0i}=m_i,\qquad
 R_{ij}=m_{i\mathbin{\mathrm{xor}}j}\quad\text{whenever this mask is present, including zero},
 \qquad a^\top R a=0
$$
for every listed coefficient vector a. In particular every diagonal is one. Each quadratic-looking zero is a **linear** constraint on R, fixing the mean squared failure of a known pointwise relation to zero. Equivalently one may impose $Ra=0$. No common second moments need be physically observed to ask the extension question. If particular second moments are also demanded, fix those entries too.

## Proof

A retained frame obeys every linear relation pointwise. Two sign readings on it multiply to the XOR sign when that setting exists. Thus a distribution p gives $R=H\operatorname{diag}(p)H^\top$.

Conversely H has rank 32 and the listed relations have rank 124 by the finite certificate below. They span the entire left nullspace of H. Since R is PSD, $a^\top R a=0$ implies $Ra=0$. Consequently $R=H X H^\top$ with a unique real symmetric $32\times32$ matrix X, by applying a left inverse of H on both sides. This also gives $X\succeq0$. Write $p=X\mathbf1$. Then $m=Hp$ and $\mathbf1^\top p=1$. Nonnegativity of p has yet to be shown.

Let $Y=X-\operatorname{diag}(p)$. For every compatible pair, meaning that its XOR belongs to the menu including zero,
$$
 h_i^\top Y h_j=R_{ij}-\sum_s p_s h_i(s)h_j(s)=0.
$$
The corresponding symmetric outer products span the full symmetric space. Indeed the ordering in the table splits $\mathbb R^{32}$ into the two 16-dimensional subspaces of vectors $(u,u)$ and $(u,-u)$. Even and odd rows live in those subspaces respectively. Taking the first halves, the following exact ranks hold.

| Block | Compatible pairs checked | Span dimension |
|---|---:|---:|
| Both from B, including repetitions | 136 | 136 |
| One even and one odd | 1,760 | 256 |
| Both odd, including repetitions | 920 | 136 |

These dimensions sum to $528=32\cdot33/2$. Hence $Y=0$. The matrix $X=\operatorname{diag}(p)$ is PSD, so every mass is nonnegative. The full column rank of H proves uniqueness.

## Scope and verification

A panel of means and a positive completion of second moments have different information requirements. The latter couples **all** settings through a single R. The test does not reduce the sharp panel size for separate local fits. It assumes the mathematical menu of frame products, and compares sign products on a common frame. Independent resampling multiplies the means instead. No identity authenticates a port or induces actual repeated service.

Run python3 -B gram.py with assertions and compare stdout with [gram.log](gram.log). The reader verifies the integer relations and sign products before checking ranks by elimination over the field with three elements. Each modular rank supplies a lower bound on real rank. The matrix dimensions and the verified orthogonality of the 124 relations to the 32 frame columns give the matching upper bounds. The same-block ranks use upper triangular entries of $uv^\top+vu^\top$, retaining the factor two on the diagonal. The mixed block uses all entries of $uv^\top$. The separate [setting reader](Reader.md) checks how the signs were constructed from actual frame codes.
