# The last tap determines which parity records can exist

[Compiler and codec](pins.py) · [Exact count](volume.py) · [Exhaustive controls](pins.log) · [Sizes](volume.log) · [48 transfers](../lean/Pins.lean) · [Native](../native/Pins.obl)

Consider unit-weight fresh prefix draws of width two and prescribed single-site taps on a line of $n\ge 2$ binary sites, starting at zero. For each terminal word retain the parity of its number of surviving histories. Every terminal word can be queried. All algebra below is over the two-element field except counts of records and program sizes.

**Theorem.** The zero parity function is attainable. Nonzero attainable functions correspond bijectively to the maximal isotropic subspaces of a binary symplectic space on $n$ pairs which contain at least one of the following $8n-8$ vectors,
$$
 b_i+\epsilon a_i+\sum_{j:\,|i-j|=1}\eta_j a_j,\qquad \epsilon,\eta_j\in\{0,1\}.
$$
Here $a_i,b_i$ name coordinate directions. Any such subspace has a constructive polynomial-length history of draws and taps. There is a polynomial-time exact algorithm for the number $R_n$ of different attainable parity records, and a uniform polynomial-time restartable code using at most $\lceil\log_2 R_n\rceil+1$ bits. In particular, optimal memory in bits is
$$
 n(n-1)/2+\log_2 n+O(1).
$$
This characterizes equality under all future parity inquiries. Distinct terminal tensors already differ at a full-word query. Equal ones stay equal under every subsequent linear update. An even population can remain reachable. This code alone cannot decide reachability.

## 1 · Binary coordinates and the update rule

Represent a word $x$ by $\prod_{i:x_i=1}(1+t_i)$ in the algebra of commuting variables with $t_i^2=0$. This is an invertible change of basis, since each individual pair of vectors $1,1+t_i$ is a basis. Add vectors for alternative histories. Write $a_i$ for multiplication by $t_i$ and $b_i$ for formal differentiation in it. Their squares vanish, $a_i b_i+b_i a_i=I$, and operators at distinct sites commute. For $z=(u,v)$ put $P(z)=u\cdot a+v\cdot b$. Then
$$
 P(z)^2=(u\cdot v)I,\quad P(z)P(z')+P(z')P(z)=(u\cdot v'+v\cdot u')I .
$$
For a nonzero tensor $f$, the $z$ with $P(z)f$ a multiple of $f$ form an isotropic space $L(f)$ by this second identity. The eigenvalue is necessarily $u\cdot v$. Dimension is at most $n$ by nondegeneracy. No probability, complex amplitudes or inner product is involved.

Every maximal isotropic $L$ has dimension $n$ and defines exactly one nonzero tensor. To prove this, use the local invertible matrix $T=\left(\begin{smallmatrix}0&1\\1&1\end{smallmatrix}\right)$ on the two **word** coefficients. In the $1,t_i$ basis its matrix is $\left(\begin{smallmatrix}1&1\\1&0\end{smallmatrix}\right)$. Conjugation takes $(u_i,v_i)$ to $(v_i,u_i+v_i)$ up to an added scalar operator, which does not change the eigenvector property. If projection onto $v$ has deficient rank, take a nonzero row $(u,0)$ and $i$ with $u_i=1$. Orthogonality makes column $v_i$ dependent on the others. This rotation replaces it by a column independent of those others, as witnessed by that row. Repeat at most $n$ times. The resulting subspace has rows $(A_{i,*},e_i)$ with $A$ symmetric.

The tensor for this graph form is
$$
 \prod_{A_{ii}=1}(1+t_i)\;\prod_{i<j:A_{ij}=1}(1+t_i t_j).
$$
Indeed the initial tensor 1 has space spanned by the $b_i$. Conjugating by $X_i=1+a_i$ sends $b_i$ to $b_i+a_i+I$. Conjugating by $W_{ij}=1+a_i a_j$ adds $a_j$ to $b_i$ and $a_i$ to $b_j$. Each factor is self-inverse. The initial equations $b_i f=0$ leave exactly the one nonzero constant. Inverting all conjugations proves existence and uniqueness.

An actual draw on $i,i+1$ is $D_i=I+X_i+X_iX_{i+1}=X_{i+1}W_{i,i+1}$. Thus it is a shear on $L$, all draws commute and square to the identity **for parity**. At a tap with target $c$, let $p=b_i+c a_i$ and $q=b_i+(1-c)a_i$. The two local eigenlines are the requested word and its opposite. If $q\in L$, projection gives zero. Conversely a zero projection means every local coefficient is on that opposite line, implying $q\in L$. Otherwise restrict $L$ to rows orthogonal to $q$, drop their local coordinates, and add $p$ on the cleared pair. The restriction has dimension $n-1$ and deletion is injective there since a local commuting vector would be a multiple of $q$. For these rows the local part is zero or $q$. The bra selecting $c$ is a left eigenvector of $q$ since its kernel is the invariant opposite line. The surviving tensor is consequently an eigenvector for all the indicated rows. This proves the update including contradictions and arbitrary input correlations. A terminal equality query performs the taps and tests for nonzero. For partial queries the sum over remaining bits is a contraction. One can test whether that product of local linear functionals vanishes by rotating each unfixed site so that the sum becomes a single-coordinate projection, then projecting. These are reader calculations.

## 2 · Necessity and a one-site constructive converse

Immediately after the last tap, one site is fixed. Subsequent draws commute. Only its incident edges affect its pin vector. This proves necessity, since an initial zero word also has pins. Conversely undo the incident shears indicated by $\eta$ on the putative vector. Their right-end diagonal toggles merely determine which local bit is fixed. The result is a fixed site and an arbitrary maximal isotropic space on the remaining $n-1$ sites. We now prepare that space using the fixed site as a single moving helper. The helper occupies a real line position.

The constructive library can be checked by XORs on four rows. Let a draw act by replacing $r_j$ by $r_j+r_{j\oplus1}+r_{j\oplus3}$ for each $j=0,1,2,3$ simultaneously. A tap zeros two rows. Input is the two formal coefficients 1 and 2 (two binary masks) at positions with helper bit fixed, zero elsewhere. A pulse may finish with the helper on either side. The program derives all pulses by breadth-first closure of these four rows. For **each** starting helper side and bit, ending side and ordered pair of nonzero distinct output masks, one gets a schedule of at most three draws and three taps. Its ending helper value flips when the initial helper value flips. This finite existence claim has 48 explicit kernel-checked matrix identities in [Pins.lean](../lean/Pins.lean). [The generator](lower.py) regenerates every matrix from the search, and checks the helper-bit relation in [the constructive replay](pins.py). Linearity extends them to any spectators.

Thus the helper can pass one slot preserving its data or effect $T,T^2,X$ on either adjacent datum. Take it just before two logical neighbours. Use their actual draw and correct the right factor $X$ by a helper pulse, obtaining $W$. Conjugate $W$ by $T,T^2$ on opposite sites in either order. Direct two-by-two multiplication gives $T a T^{-1}$ and $T^2 a T^{-2}$ as the two opposite off-diagonal elementary matrices in the word basis. The two conjugates shear 01 and 10 in opposite directions. Applying the first, second, first exchanges these positions, fixing 00 and 11. Thus arbitrary pairs can interact by adjacent swaps there and back.

Construct the graph tensor of §1 in slot order, then apply the inverse rotations and move the helper to its desired position. The initial helper may be set to one on the left by one fresh draw and two taps admitting just length one. Choose this initial bit to obtain the required final one by the verified flip relation. Finish with the prescribed incident draws. A zero tensor uses just a contradictory initial tap. The straightforward compiler takes $O(n^4)$ commands, allowing $O(n)$ helper motion at each of $O(n^3)$ routed gates. The only primitives of this list are fresh two-site draws and scalar taps. Cancellations are legitimate for the parity question. They do not certify exact total multiplicities, uniqueness or reversal of an individual successful history.

## 3 · Counting and packing

Let $Z_m$ count all maximal isotropic subspaces on $m$ pairs. Split off the first pair. If its $v$ column vanishes then the pure first $a$ is present, leaving a free smaller space $S$. Otherwise the subspace with first $v$ zero projects injectively to such an $S$. A row with $v_1=1$ is specified modulo this kernel by a tail modulo $S$ ($m-1$ free bits) and one first-$u$ bit after reducing its tail. Each row of $S$ lifts with first $u$ uniquely fixed by pairing against that distinguished row. Conversely these choices are always consistent. Therefore
$$
 Z_0=1,\qquad Z_m=(1+2^m)Z_{m-1}.
$$
This is also the mixed-radix rank/unrank in [pins.py](pins.py). More generally an isotropic $r$-space lies in $Z_{n-r}$ maximal ones. Pass to its orthogonal complement modulo itself, whose form is nondegenerate of dimension $2(n-r)$. Choosing paired basis vectors successively identifies this form with the same standard form.

There are $M=8n-8$ different candidate pins, four at each endpoint and eight at each interior site. Label a nonzero record by the first successful pin and the residual rank on $n-1$ sites after undoing the incident shears. Reserve a zero tag. This takes $\lceil\log_2(1+M Z_{n-1})\rceil$ bits and polynomial-time elimination, with polynomial scratch. Decode to a subspace before each update and repack afterwards. Arbitrary aliases in the packing range decode consistently. Only first labels are canonical.

Distinct pins are linearly independent in pairs. A noncommuting pair has no common extension, and every orthogonal pair has $Z_{n-2}$. The two-term union bounds give
$$
 1+M Z_{n-1}-\binom M2 Z_{n-2}\ \le R_n\le 1+M Z_{n-1}.
$$
For $n\ge7$, $M-1\le 1+2^{n-1}$, so the label range is at most double the true size. For $n=2,\ldots,6$ the exact counts are $13,115,1637,43343,2079229$ and the bit pairs (optimal, packed) are $(4,5),(7,8),(11,12),(16,17),(21,22)$. The log of the product for $Z_{n-1}$ differs from $n(n-1)/2$ by a bounded sum. This proves the bit claims. A line of just one site from zero with no translations can reach only the original and zero tensors.

## 4 · Exact volume in polynomial bit complexity

Use inclusion-exclusion on the $M$ pins. Each chosen subset contributes zero if nonorthogonal, otherwise $(-1)^{|S|}Z_{n-\mathrm{rank}(S)}$ to the count avoiding all pins. Subtract the latter from $Z_n$ and add the zero tensor. [volume.py](volume.py) performs this sum without enumerating global subsets.

Process candidate centres left to right. In the window on the previous, current and next sites keep two distinct spaces of earlier chosen rows, their **projection** $P$ to that window and their **intersection** $K$ with vectors supported inside it. Also keep global rank. For each local subset $Y$ of at most eight candidates check its pairings internally and against $P$. Add $\dim(K+\langle Y\rangle)-\dim K$ to the rank, since all new rows lie in the window. Shift $P+\langle Y\rangle$ by projection. Shift $K+\langle Y\rangle$ by first keeping only vectors with zero dropped coordinates. Earlier tails outside the window cannot be cancelled by the new vectors. Newly entering right coordinates are zero. These facts prove the recurrence by induction. Merging equal states with signs gives exactly inclusion-exclusion. Neither space may silently be substituted for the other.

Each window has six binary coordinates, a constant number of possible subspaces. Rank adds $O(n)$ choices. There are $O(n^2)$ constant-size transitions up to a fixed factor, with signed accumulators of $O(n)$ bits and final products with $O(n^2)$ bits. Even elementary integer arithmetic is polynomial in the charged line length. For example 64 sites require exactly 2,027 bits and 256 sites require 32,653 bits. These are computed volumes, without enumeration of the terminal truth tables.

**Verification boundary.** The structural proof and asymptotic bounds are written mathematics. The independent [determinant algorithm](canonical.py) checks every reachable restart through four sites. [Pins replay](pins.log) recompiles each of those records into raw operations, compares every coefficient, checks every candidate subspace through four sites, and runs all five-site transitions against literal parity vectors. Larger examples test synthesis against direct space updates. Rust counts actual histories for all 384 helper input-to-endpoint tests. The [native control](../native/Pins.obl) evaluates the parity maps and the [Lean source](../lean/Pins.lean) checks their entries. This specifies the finite evidence for the general proof.
