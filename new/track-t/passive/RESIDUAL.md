# The first residual digit and the role of the missing slow column

**Uniform theorem, odd n≥9.** Use the fast integral coordinates of [TRANSFER](TRANSFER.md), and let A be their high rows of orders 2 through n+1. Denote by η the binary defect. The following map from η+1 to η dimensions over the binary field gives a new bound for the actual passive stack:

    (x,t) ↦ β(x) + t [w,0,…,0],             x∈ker(A mod 2),
    β(x) = [ A x̃ / 2 mod 2 ] ∈ coker(A mod 2).                            (1)

Here x̃ is any integral lift. The square brackets mean class modulo the binary image of A. The vector w is given in [IMPULSE](IMPULSE.md), solely from n modulo eight and the two ends. The rational kernel through n+1 has dimension at most

    1 + η − rank(1).

The map β is the first Bockstein map (the connecting map for lifting a kernel through modulus four). Its image is independent of all slow choices. In particular a nonzero fast defect does not require a nonzero fast Bockstein to be repaired. The last column can supply the missing direction. Conversely at n=15 both parts of (1) vanish although the line is exact. At n=33 a further digit still fails in the normalization below. No proof using universal surjectivity of (1) is possible.

## 1. Eliminate the low data on the original generator

Use the [PRIMES](PRIMES.md) exterior slow basis in output coordinates, the interior slow endpoints and the same scaled Y. These are proof coordinates of the actual state. Write E and I for the two slow spaces. Their outputs at order j on coordinates (a,z) are

    8^j (L^j a + B D^j z).

Here L is the normalized exterior generator, B the interior read and D the interior generator divided by eight. These matrices are integral at two. Let P=BD−LB and Q_j=BD^j−L^j B. Both have zero sum in each column for j≥1. P has n−1 elementary divisors of valuation ≤2 by PRIMES after eliminating the exterior value. Write π for deletion of the final bin **in this note**. Choose U with πP U=4I using Smith division and v a primitive generator of ker P. Use the Smith complement, so UπP/4 is integral.

For an arbitrary input with output history y, the resulting high column after setting its value and slope to zero by adding slow columns is

    H_j(y)=y_j − 8^j L^j y₀ − 2·8^(j−2) Q_j U π(y₁−8L y₀),   j≥2.          (2)

Indeed take z=−Uπ(y₁−8L y₀)/32 and a=−y₀−Bz. The one free direction in this cancellation has high column 64W with W_j=8^(j−2) Q_j v. This accounts for all low repairs. The choice of coordinates does not modify the starting state during transport.

## 2. Why the first digit is protected

In residue D **annihilates ker P**. Here is a direct derivation. Let e_i denote bin vectors and F_k the prefix on bins 0,…,k−1. All equalities in this paragraph are in characteristic two. Bz has entry z₀+Σ_{2≤k≤i, k even}(z_{k−1}+z_k) at i. D is the sum of cut differences sent to both ends of cuts k≡2 or k≡n−2 modulo four, by the k(n−k)/2 formula of [RECOVERY](RECOVERY.md). Thus BDz is supported on the latter odd cuts, with pair value z_{k−1}+z_k. The exterior generator satisfies

    L F_n=0,    L F_k=F_k+[k≡2 mod 4](e_{k−1}+e_k)    (k even, k<n).

The first equality uses the final singleton in RECOVERY. For the second use PRIMES (1). The alternating prefix reduces to F_k. In the divided sum for the slope, the signed odd numbers are constant modulo four, and the endpoint depth correction divided by two is the odd-cut pair sum times j(j+1)/2. The sum of these triangular numbers for j<k is k/2 in residue. Hence the divided endpoint source is zero for k≡0, and otherwise is e_{k−2}+e_{k+1}, replacing the latter index by k at the last singleton. Ordinary exterior columns there read F_{k−1} and F_{k+1} respectively. This proves the formula.

Sum the entries at each odd-cut pair of LBz=BDz. Only the crossing terms e_{k−1}+e_k for k≡2 can contribute. These are successive edges between pairs or the last singleton, so their coefficients all vanish by starting at the left. The remaining LBz is a combination of prefixes of lengths divisible by four. It is constant on each full group of four, and zero on any short tail. Since at most one odd-cut pair in each such group contributes to BDz, both sides vanish. All cut differences entering D are now zero, proving the claim.

In particular DU is even because P U is divisible by four. Thus Q_j U is even for every j≥1, by Q_j=Σ_{l=0}^{j−1} L^(j−1−l) P D^l. In **complete fast lattice coordinates**, y₀ and y₁ are integral. Equation (2) agrees with the original high rows **modulo four** on these columns. This extra factor of two is needed to make (1) independent of the slow section.

## 3. Exact residual and its first obstruction

Select unit pivots of A modulo two. The corrected columns agree to precision four, so the same pivots work. On the η unselected directions choose representatives reducing to ker A, eliminate their pivot outputs and divide by two. By (2), their residues in the high quotient give precisely β. Changing a lift adds an element of im A. For the last column divide W by 2^b, b=max(1,v₂(n−1)−1). IMPULSE proves that the result is integral and reduces to (w,0,…). After the same unit elimination the resulting matrix S has η rows and η+1 columns. It has first reduction (1), and exactly

    dim ker O_{n+1} = 1 + η − rank over the 2-adic field of S.             (3)

This is an equality of rational dimensions by extension of scalars and the exhibited invertible coordinate changes. The same argument before dividing the η columns works for longer windows. In particular an impulse outside the high binary image improves the kernel bound from 1+η_r to η_r through n+1+r.

## 4. Computing the actual entries

[residual.py](residual.py) constructs the two slow graphs by PERIOD and computes L via the cut factors in CUTS, with floor(log₂ n) extra bits. The section uses q+2 bits for q desired since the Smith pivots divide four. Equivalently, the computed complement and last vector give πP U=4I and P v=0 at the working precision. These identities can be corrected exactly with a loss of at most two digits by the true Smith section. All modular products use integer operations, with powers of two dividing the machine modulus. Cut and Smith divisions take place after reduction or on representatives known to be divisible. The larger extra precision in the driver covers the two subsequent column divisions independently.

The input representatives are the off-diagonal sites. They are a complement of the slow graph since in residue the slow columns are distinguished by their diagonals. Their slow projections are integral in the chosen coordinates. For the ordinary binary fast kernel of dimension D₀ from STAIRS, use the path section of CARRY to cancel the next digit on all high rows. This succeeds by SHARP, since the D₀ hidden directions have full-history lifts invisible modulo four and all lifts differ by even corrections. The lifts found in this way vanish modulo four at every fast order. Indeed the difference from a full-history lift divided by two lies in the ordinary binary high kernel, already invisible forever. The slow part of an ordinary input contributes to (2) only an integral multiple of 64W, by the integral projection UπP/4. Thus the lifted columns divided by four together with ordinary unit directions give the required complete fast coordinates, up to harmless integral additions of the free column.

The code fixes a complement Z to the enlarged high image in residue, checking invertibility before use. Its entries are merely output coordinates. At each digit it subtracts Z times the quotient discrepancy, then repairs using the enlarged pivots and the path section. This yields the coefficients of the remaining columns on Z to the stated precision. More explicitly, one may take the final corrected input columns themselves as the basis. At the first digit the η fast inputs still project onto a basis of the unselected fast quotient, since the path repairs use ordinary columns and the enlarged corrections use selected pivots. The extra column has free coefficient one. Later corrections have even coefficients in this basis. Thus they complete the unit inputs to a basis and all further errors are multiples of the working modulus. The remaining fast division by two is made last. These arguments permit binary representatives for the corrections and do not require bitwise addition to be linear over the 2-adic integers.

[Receipts](residual.json) specify each S modulo 64 in one choice of bases. Entries are coordinate dependent. For n=25 the first digit is [1,0], for n=27 it is [0,1], and for n=33 the matrix is [36,32] modulo 64. The latter needs the bit of weight four. At 39 and 49 both the fast and last columns are needed for the first-digit certificate. These are actual-grid counterexamples to shortcuts in proving the line. They all have the line.

[check_residual.py](check_residual.py) goes back to the raw v6 edges and shifts the off-diagonal columns by four powers to remove the slow graph modulo sixteen. It computes the valuation-three rank twice, with and without the extra comparison column 8w. On the ordinary fast domain the D₀ hidden columns are four times their complete-lattice versions, so after the unit and valuation-two pivots these are exactly the ranks of β and (1). Both agree with the reduced construction at the selected sizes through 39.

At 243 the [larger check](deep.py) uses six working bits for the quotient and stores [the result](deep.json) modulo 32. Its first reduction is

    0 0 1 1 | 0
    0 1 0 0 | 1
    0 0 1 0 | 0
    1 1 0 1 | 0

so even the four fast columns are independent there. This is a line certificate on 59,292 states. The modular calculation prices exact distinguishability alone.
