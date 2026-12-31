# What if the only evidence is the captured bits?

## Theorem B. A deterministic equivalence and a calibrated algorithm

For fixed allowed excess t, unrestricted exact frame-or-refusal from raw W **including validating calibration** is equivalent under deterministic quadratic overhead to binary matrix multiplication verification (MMV). The forward compiler uses one MMV on matrices of side at most r+t (pad with zeros) and $O_t(r^2)$ other work and retention. The reverse reduction already has square W, distinct nonzero columns, odd row and column weights, and an inverse. **If the transfer $WW^t=I$ is independently established**, the forward compiler instead needs no MMV call and is deterministically quadratic. Unit, associativity and frame recovery still need to be checked. This result must not be used to establish its own transfer premise.

For the forward reduction here use a logarithmic-cost binary RAM with $O(\log r)$-bit addresses and words, charging the full word and address length for a table access, XOR or copy. Sequential bit operations are charged per bit. Fixed placement of the $O(r^2)$ input bits in row and column order uses one paid fan-out and fixed wiring per bit at capture. The same layout convention applies to matrix transposition in the reductions. This model allows indexed local memory. An arbitrary multiplexer circuit built by scanning all memory on each access is a different bill. [Theorem A](Proof.md) with an actual comparison bank needs no thin-product RAM assumption. The **square** MMV equivalence works with fixed wiring alone.

### Reconstruct a candidate Gram matrix without trusting it

Put $E=I+W^tW$, $m=r+s$. On any yes instance, the [localization lemma](Proof.md) says E is supported on the union of at most b rows and the corresponding b columns, positions unknown. The bound covers even profiles, zeros and duplicate slots. When b=0 take the zero candidate. When $m\le2b$ explicit small multiplication suffices.

Choose distinct labels $z_i$ in the field of size $2^q$, $q=\lceil\log_2 m\rceil$, at least one bit. Let the i-th row of H be the $2b$ field powers $1,z_i,\ldots,z_i^{2b-1}$ in binary coordinates. Compute
$$Z=EH=H+W^t(WH).$$
A binary row of weight at most b is uniquely determined by its syndrome using the Vandermonde determinant on the symmetric difference. Decode every row of Z to such a row when possible, otherwise choose zero. Call this tentative matrix R. All rows of $E+R$ outside the unknown b positions vanish. Compute
$$H^t(E+R)=Z^t+H^tR.$$
Every column now has at most b errors. Decode the columns and add back R. This recovers E **exactly on every yes instance**, regardless of what happened to the heavy rows. If no sparse solution exists at a step the implementation may substitute zero. On arbitrary input this is only a candidate D.

For completeness, for a support of size j the leading j by j Hankel matrix of syndromes has factorization $VV^t$ for the square Vandermonde on its distinct labels. Try each $j\le b$ and solve the monic linear recurrence of order j using the first $2j$ moments. The true order is nonsingular and yields the polynomial with those roots, including a possible label zero. Split the polynomial by repeated gcd with $\mathrm{Tr}(aX)$ for a polynomial basis of a's. These binary traces separate all distinct roots since trace pairing is nondegenerate. Indeed $X+X^2+\cdots+X^{2^{q-1}}$ has degree below field size and is nonzero, and multiplication by a nonzero difference is bijective. Compute successive squares modulo the current factor. Require distinct linear roots, in-range labels and an exact syndrome match. This is polynomial in b and q per row. A field can be built by testing all monic degree-q polynomials against divisors of degree at most q/2, costing $O(m^{3/2}\operatorname{polylog}m)$ bit operations. [Code](sketch.py) handles the zero syndrome separately.

**Why the logarithm does not multiply the total.** Both products are a dense bit matrix times a block of $O_b(\log m)$ columns. Divide the inner dimension into blocks of $\lfloor(\log_2 m)/2\rfloor$ bits, with minimum one. Build the XOR table of the thin rows of each block by doubling from the empty subset. This costs $O_b(\sqrt m\log m)$ per block. Each dense row requires one lookup of $O_b(\log m)$ bits and one XOR per block. Total $O_b(m^2)$ charged work. Tables can be retired blockwise. The Hankel decoding, sparse transposed accumulation and explicit sparse lists cost $m\operatorname{poly}(b,\log m)$ plus at most quadratic bit initialization. Use packed rows and columns, modifying at most b positions per sparse list. This is a Four Russians tabulation argument, not unit-cost arithmetic on r-bit words.

### Two safe completion routes

* **Raw inputs.** Use a single exact MMV for $W^tW=I+D$. On mismatch refuse. Otherwise run Theorem A with the validated matrix. A bad trial candidate cannot reject a true frame by the previous argument. For replay [checks.py](checks.py) instantiates MMV by explicit multiplication. The experiment therefore pays cubic worst-case bit work on that path.
* **Established transfer.** Now E is the orthogonal projector onto $\ker W$ of known rank s. Check D symmetric, find a basis of its range by streaming elimination, aborting as soon as rank exceeds s. Require rank s and check every basis vector v satisfies $Wv=0$ and $Dv=v$. This takes $O((1+s)m^2)$ bit work. Its range is the kernel, it is the identity there and symmetry kills the orthogonal complement. Hence $D=E$. Run Theorem A. The checks use the declared transfer, not a promise of the desired geometry.

The reference Python routines implement the algebra using arbitrary-width masks. To reflect the stated early rank bound use at most s retained pivots and stop on the next. Materializing a dense transpose uses the fixed layout above. We make no claim about the timing of Python integers.

## Theorem C. The verification bottleneck already occurs at zero surplus

Let A,B,C be n by n binary matrices. Define
$$L=\begin{pmatrix}I&A&C\\0&I&B\\0&0&I\end{pmatrix},\qquad
R=\begin{pmatrix}I&A&0\\0&I&B\\0&0&I\end{pmatrix}.$$
Then $RL=I$ precisely if $AB=C$. This is the familiar inverse verification reduction with the proposed product in the corner. Both factors are always invertible.

In dimension 9n arrange 3n disjoint triples, each with basis $u=110$, $v=011$, $f=111$. The first two are a hyperbolic pair and the third is an orthogonal norm-one line. Act by L on the u coordinates, $R^t$ on the v coordinates and identity on the f coordinates. In ordinary coordinates call this matrix W. The cross pairing becomes $L^t R^t=(RL)^t$. Hence $W^tW=I$ iff $AB=C$. The two basis conversions cost constant work per block entry. W fixes the all-ones vector and preserves its covector, so every row and column is odd. Pad one fixed coordinate if even dimension is required. On a false instance W still has full rank. With square W, equality of the cubic to **any** frame forces $WW^t=I$ by repeated arguments. Thus an exact receiver would solve MMV. Conversely, square orthogonality verification is itself one MMV, after which W already is the answer.

### Two consequences for the variants in Bennett et al. §5.2

Their [paper](https://arxiv.org/abs/2309.16176v2) gives the reductions to MMV and raises the converse issue. The following reverse transformations settle the stated **binary** variants in quadratic overhead, without relying on diagonalizability.

1. In the produced W, self-pairing is one on every column. Testing only the distinct pairs for zero is therefore equivalent to MMV. This gives the monochromatic all-pairs problem even on an invertible population.
2. Put $S=\left(\begin{smallmatrix}0&W\\ W^t&0\end{smallmatrix}\right)$. Then $S^2=I$ iff W is orthogonal. Thus even the special case of strong symmetric verification with equal multiplicands and target identity suffices. More generally over any commutative ring the original triangular inverse trick with signs gives two matrices L,R satisfying $RL=LR=I$ exactly on success. Multiply the symmetric off-diagonal block embeddings of R and $L^t$ to test both equalities against identity.

A symmetric matrix over the binary field need not be diagonalizable. The nonzero all-ones two-by-two matrix squares to zero. The real symmetric spectral theorem cannot justify a finite-field reduction. [Exhaustive controls](tests.txt) verify every triple of one- and two-dimensional binary matrices including both true and false products.

## Theorem D. A sharp superquadratic model

Suppose the Gram decision is delegated to a sealed evaluator. Its **only** evidence is $Gx$ for chosen x, $G=W^tW$, and a known odd row and column parity promise on square W. Each response is implemented by the two dense scans $Wx,W^t(Wx)$ at $\Theta(r^2)$ charged bit work per response, with no amortized precomputation. No direct access to W for the decision. This can model an independent check on a sealed captured record. It does not lower-bound algorithms allowed to process its entries freely.

For $r\ge4$ the exact accepting-path number of probes is **r−2**, or **r−3 when invertibility is guaranteed**. In either case the worst work is $\Theta(r^3)$, attained by the fixed probes below. Let c be all ones. Then $G+I$ is alternating and kills c. Along the identity path let U be the orthogonal complement of c and the queries. A surviving discrepancy has image contained in U.

* If $\dim U\le1$ there is no nonzero alternating discrepancy. This gives r−2 probes by completing c to a hyperplane. Conversely choose independent a,b in U if available, and set $D=ab^t+ba^t$. If $a^tb=0$, take $W=I+ab^t$. This invertible shear has Gram $I+D$. If $a^tb=1$, D is the projector onto their plane, so $W=I+D$ has the same Gram $I+D$ and is singular. All examples preserve both parities and give identical answers on the query span.
* With invertibility promised, leave exactly the plane spanned by $e_1+e_2,e_2+e_3$ as U. Use r−3 queries completing c in its orthogonal complement. The only nonzero alternating discrepancy supported there is D above, and $I+D$ is singular. For the lower bound any U of dimension at least three contains independent mutually orthogonal a,b, by taking the kernel in U of pairing with any nonzero a. The invertible shear defeats the whole adaptive history.

The arguments hold pathwise for zero error up to null tapes. By contrast h independent uniform vector probes miss a fixed nonzero alternating discrepancy with probability at most $4^{-h}$, sharp for a rank-two discrepancy. This is the rank-sensitive Freivalds calculation. It is probabilistic assurance only.

**Unrestricted status.** A deterministic quadratic-bit raw receiver would yield a deterministic quadratic binary MMV algorithm. We provide the equivalence, not that algorithm or a general superquadratic circuit lower bound. Classical dense multiplication is a polynomial fallback. Strassen recursion also applies in characteristic two, giving $O(r^{\log_2 7})$ binary operations and quadratic peak scratch via depth-first buffer reuse. Neither statement concerns fresh mandatory contacts per scalar, whose separate site lower bound is in 07.
