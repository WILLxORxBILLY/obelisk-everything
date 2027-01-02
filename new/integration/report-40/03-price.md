# 40.3 · The missing joint signs cannot be erased or made sharp

## What is forced

**Theorem 2.** Every five-qubit solution must have at least 72 units of squared retained response on the 240 local skew words, and at least 864 units on the 14,400 double-skew words. The corresponding two linear maps on trace-orthonormal operators have respective ranks at least 3 and 27. In **every** aligned product frame, some double-skew question has guessing advantage in bias units at least $\sqrt{3/6400}$. Every such question has bias at most $15/16$. At least 31 double-skew words have nonzero response.

These bounds require arbitrary output dimensions only through $Q\le32$. They do not require a readable logical label, a flat spectrum or a bound on implementation complexity.

## What is supplied

Use §40.1. The following diagnostic asks for the sign of a given double-skew Hermitian Pauli on the retained system alone. Supply the two normalized sign projectors as equal-prior inputs. Its optimal bias, twice success probability minus one, is $\|N(P_v)\|_1/D$ by binary discrimination. The complex projectors are mathematical probes of the full linear map. No prior, additional request or preparation is inferred from the legal words. The estimates also constrain a worst-case guarantee by averaging.

## Minimum repair and proof

Put $h=p_0$, $k=m_0$, $t=\langle C,C^{\Gamma_E}\rangle$. Average the two slot orders and the three local label classes individually, with class sizes $1,135,120$ for zero, nonzero singular and skew respectively. These averages count response coefficients. They never swap physical inputs during execution. The retained means form
$$
 A=\begin{pmatrix}h&0&c\\0&0&b\\c&b&a\end{pmatrix}.
$$
Total mass $256k$ and signed mass $256t$ force
$$
 14400a=128(k+t)-h,\qquad32400b=128(k-t)-240c.
$$
In particular $14400a\ge864$. The three-class Fourier transform gives the message means $F A F^t/256$ where
$$
 F=\begin{pmatrix}1&135&120\\1&7&-8\\1&-9&8\end{pmatrix}.
$$
This follows directly from the hyperbolic Walsh sums and orthogonality of characters. Its zero by singular and singular by singular entries are nonnegative. Consequently
$$
 \frac{k}{12}+\frac{t}{15}-\frac{3h}{320}
 \le c\le
 \frac{k}{120}+\frac{t}{15}+\frac{21h}{320}.
$$
Thus $k\le h$ and $c\ge3/10$ at $Q\le32$. This proves the 72. Partial trace over $Q$ levels has squared Hilbert-Schmidt operator norm $Q$, and isometric conjugation preserves Hilbert-Schmidt norm. The sums are squared Frobenius norms of the restricted linear maps. Divide by 32 and round up for their minimum ranks. For the largest double-skew response use $p_v\ge864/14400=3/50$. Since $N(P_v)$ is traceless Hermitian, its squared trace norm is at least twice its squared Frobenius norm. This gives the stated bias floor.

**Upper bound without assuming perfect readability.** Extend [34.3](../report-34/03-price.md) by charging the two wrong answers. Choose any two purely imaginary local Hermitian involutions, with conjugate bases for their opposite eigenspaces of dimension eight. The four product eigenspaces have dimension 64. A real unit product has coordinates $(z,\bar z)\otimes(w,\bar w)/2$ in these bases. Average the retained equality under independent replacements $z\mapsto iz$ and $w\mapsto iw$ to isolate the four diagonal restrictions. Complex product projectors span, giving the Choi identity
$$
 J_{++}+J_{--}^{\Gamma_{AB}}+J_{+-}^{\Gamma_B}+J_{-+}^{\Gamma_A}
      =4I_{64}\otimes T .
$$
These are unnormalized input-first Choi matrices on the identified eight-by-eight sectors. Changing the reference signs makes any one sector first.

Compress the retained output to the guessed sign of that first sector under a common optimal binary projective measurement. Write $e_i$ for the trace lost from the correct sector $i$ by guessing wrongly. Test the compressed identity on the support projection of the compressed first matrix, of rank at most $Q$. Its trace contribution is $64-e_i$. The right side contributes at most $4Q^2/256$ by the **joint** Gram bound on $T$. The full input transpose term costs at most $Q$ in the adverse direction. Indeed before compression that term is a swap evaluated by the unital adjoint of a trace-preserving restricted channel, up to full transpose. Its operator norm is at most one. This follows on matrix units, or by applying the adjoint on one leg of the output swap.

The other two terms have pre-transpose compressed traces $e_j,e_l$ for the two one-sign neighbors. For a positive matrix of trace $e$ a transpose on dimension eight has negative mass at most $7e/2$. For a pure vector this follows from the pairwise products of Schmidt coefficients and Cauchy-Schwarz, then by convexity. Thus
$$
 64-e_i\le Q+Q^2/64+\tfrac72(e_j+e_l).
$$
This is a single measurement throughout all four tests. Each error appears twice on the right. At 32, $\sum e_i\ge8$, so the mean error is at least $1/32$. No conditioning on the correct answer entered the decoder.

Finally $-N(I)\le N(P_v)\le N(I)\le32I$. The sums of positive and negative eigenvalue magnitudes separately are at most 120. Filling each sign up to that cap maximizes the squared norm at three entries 32 and one 24. Hence $p_v\le2(3\cdot32^2+24^2)/256=57/2$. Covering 864 requires at least 31 entries.

## Next irreducible reduction

**Exact limit of this scalar argument.** Relax to nonnegative responses with the Fourier relation, the product zeros, $0<h\le Q$, $k\ge256/Q$, $|t|\le1$ and the two mass identities. This relaxation has threshold exactly **16**, since $k\le h$, and at 16 or 32 the choices
$$
 h=Q,\quad k=256/Q,\quad t=-1,\quad c=k/12-1/15-3h/320
$$
give nonnegative tables by the displayed formulas. In particular the 32 table simultaneously attains the two energy floors. It even passes the per-word squared cap. This proves optimality for the specified scalar readings only. The 16 table directly contradicts any attempted reconstruction theorem from these data by the independent [26-level lower bound](../report-36/README.md). The moment tests of that report retain additional entries. An actual sender still needs a simultaneous matrix factorization.
