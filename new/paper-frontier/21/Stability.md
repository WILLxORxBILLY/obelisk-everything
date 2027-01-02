# C · Uniform exponential distortion below the minimum

## Theorem 21.3

Consider a fixed finite connected graph of reversible transitions with specified closed words required to return $+I$ or $-I$. Suppose its least positive real orthogonal dimension is $m>1$. For some $\gamma>1$ and finite $L$ depending only on this signed problem, **every** solution by invertible real matrices in any $d<m$ has a legal closed word $w$ of length $1\le k\le L$ satisfying

$$
\rho(M_w)> \gamma^k |\det M_w|^{1/d}.
$$

Here $\rho$ is the spectral radius. In dimension one no such solution exists. In dimension $d>1$ repeat the same word $r$ times. For the Euclidean condition number,

$$
\kappa_2(M_{w^r})>\gamma^{krd/(d-1)}.
$$

This is unaffected as a lower bound by arbitrary changes of basis at the vertices or by scalar rescaling that preserves the contract. In particular, by [21.2](Eight.md), **eight is also the minimum dimension for subexponential worst-case distortion under reuse**, even if the edge maps need only be invertible. The eight-dimensional table has condition number one at every length. The theorem leaves existence of unstable smaller general linear solutions undecided. The constants are uniform but this proof gives no numerical values.

## 1 · Two finite-dimensional facts

**Growth from spectral tests.** Let a finite set of real matrices have the property that every nonempty product of length $n$ has spectral radius at most $b^n$, where $b>0$. Then the maximum norm of a length-$n$ product is bounded by a fixed polynomial in $n$ times $b^n$.

Divide all matrices by $b$. First suppose the action is irreducible over the reals. Let $\mathcal A$ be the real span of products including identity. Its trace pairing is nondegenerate. Indeed the radical is a two-sided ideal by cyclicity. For any $N$ in the radical all positive powers have trace zero. Newton identities make $N$ nilpotent. If $Nx=y\ne0$, the span $\mathcal A y$ is the entire space by irreducibility, so some $B\in\mathcal A$ sends $y$ to $x$. Then $BN$ lies in the radical but has eigenvalue one, a contradiction. Now choose a basis of products. The traces against these basis elements of any product are bounded by the dimension, by the spectral hypothesis. Inverting the fixed trace pairing bounds the product itself.

In general choose an invariant filtration with irreducible successive quotients. In adapted coordinates the matrices are block triangular. Each diagonal product satisfies the same spectral bound since its eigenvalues occur in the whole product. Off-diagonal blocks of individual generators are bounded. A term in a product crosses strictly between blocks at most the number of blocks minus one times, with bounded diagonal products in between. There are polynomially many choices of crossing times and indices. This proves the assertion, including reducible actions.

This is a finite-dimensional form of the standard joint spectral radius argument. For a graph, place each directed map in a single block from its tail to its head in the direct sum of vertex spaces, zero elsewhere. Products are zero, single open-path blocks squaring to zero, or closed-path blocks with the ordinary loop spectrum and extra zeros. Thus **only closed paths need to be tested** for this argument.

**Unit spectral loops give an orthogonal quotient or subspace.** If every closed word in an invertible problem has spectral radius at most one, choose a minimal nonzero real invariant subspace for the loop group at one base vertex. Inverses are loops too, so the restrictions act invertibly. On this irreducible subspace the trace proof just given bounds all loop products and all their inverses. The closure is a compact group. Average a positive definite form over it. Transport the subspace and form from the base along any path to each vertex. Two choices differ by a base loop, hence agree. The restricted maps are isometries and each signed relator restricts to the prescribed sign. This would give a positive orthogonal dimension at most $d$.

## 2 · Uniformity without a bound on edge norms

Normalize each directed edge by dividing by the positive $d$-th root of its absolute determinant. Reversals remain inverses and the normalizers multiply to one around prescribed words. Call the result $A$. If the uniform conclusion fails, pass to one fixed $d<m$ and a sequence $A_j$ for which all closed paths of lengths $1$ through $j$ have spectral radius at most $(1+1/j)^k$ at length $k$.

Let $R_j$ be the limit of the $n$-th root of the maximum operator norm over length-$n$ paths, for this one assignment. Submultiplicativity gives the limit as an infimum and determinant normalization gives $R_j\ge1$. Put $a_j=R_j+1/j$. On each vertex use the norm
$$
\|v\|_{j,t}=\sup_{p\text{ starting at }t} a_j^{-|p|}\|A_{j,p}v\|_2 .
$$
The empty path is included. Finiteness follows from the strict inequality $a_j>R_j$. Each edge has norm at most $a_j$ in these norms. Choose at each vertex a basis in the unit ball maximizing absolute determinant. Each coordinate of a unit vector has absolute value at most one by replacing a basis column. Consequently in these bases every entry of the maps **divided by** $a_j$ is at most one in absolute value.

Pass to a convergent subsequence of all these scaled maps and of $1/a_j\to c\in[0,1]$. Write $D$ for the limit system. For every fixed length $n$ the maximum Euclidean operator norm among its paths is at least one. Indeed a fixed simultaneous change of vertex bases does not change an assignment's growth rate, since only the two endpoint basis changes remain in a product. The scaled growth rate is $R_j/a_j\to1$, and each finite maximum is bounded below by its $n$-th power. Finite maxima pass to the limit.

If $c<1$, every closed path of $D$ has spectral radius at most $c^k$ by continuity, since that particular path was eventually tested. Take $c<b<1$. The growth fact for graph blocks would force the maximum norms to tend to zero. This argument covers $c=0$ without taking inverses in a singular limit. Hence $c=1$. The inverse identities and signed word identities now hold exactly in the limit, since the scaling tends to one. Every loop has spectral radius at most one. The second fact yields a forbidden orthogonal solution. This proves uniformity.

For the selected normalized return the largest eigenvalue modulus exceeds $\gamma^k$ and the product of moduli is one. Some modulus is less than $\gamma^{-k/(d-1)}$. Taking powers and bounding the operator norm and inverse norm by their spectral radii from below proves the condition number claim.

## 3 · Controls and interpretation

A large norm or condition number at a **single edge** proves no such obstruction. [The exact control](stability.py) changes one grade basis in the existing common table by a diagonal factor of $2^{40}$ on one coordinate. Incident edges have condition number $2^{40}$. The entire signed test still passes. Over every word all internal gauge factors cancel, so the condition numbers stay bounded by $2^{80}$ independently of length. A unipotent shear also shows why spectral radius one need not mean bounded powers in the original coordinates. This is why the proof uses an irreducible subspace.

The result concerns repeated reversible linear action. It supplies neither an observer nor an instrument noise model. For an unrestricted linear solve the worst relative input perturbation amplification equals the condition number. A fixed physical encoding, allowed inputs or a restricted readout can change that interpretation. The proof uses standard trace methods, compact-group averaging and extremal norms. Its application here depends on the exact orthogonal exclusion. No novelty claim for the general joint spectral radius techniques is intended.
