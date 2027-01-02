# 188C · The complete reflected price certificate

[Geometric proof](../README.md) · [Single](cover.cpp) · [Double](double.cpp) · [Independent reader](reader.cpp) · [Replay](verify.sh)

Use the marked D tuple with one or two reflections as classified in §4. By even sign flips and coordinate permutations its reflected labels are $+++++$ and, for two, $+----$. The time row of the Lorentz isometry is future pointing since the unreflected rows have future timelike sum before transformation and all output times are nonnegative. Consequently for $D=1-3\sum x_i^2>0,\ A=\sqrt{1.5/D}$ the times have exactly the form
$$
 s_\sigma=A(1+\sigma\cdot x),\qquad
 s_R=A(3-5\sigma_R\cdot x)/7 .
$$
This follows by taking the unit timelike row proportional to $(\sqrt3 x,1)$. Spatial rotations disappear. Keep all choices with nonnegative times.

## Weight elimination

Use (D) in the parent with its tangent at $q=1.5$, $h=1.88$, retaining both orders of the additional interactions specified in §7. Set $F(t,b)=[b-.42t]_+^2/(16(1+t))$. For each reflected vertex group together its four or five **unreflected** nonneighbors i. These groups are disjoint. A group can deduct at most
$$
 \max_{p\ge0}\left[(h-.42s_R^2)p-4(1+s_R^2)p^2+
 \sum_i F\left(s_i^2,h-p(200/49+40s_Rs_i/7)\right)\right].
$$
Here p is the actual mass of the reflected site in the quadratic relaxation, and each ordinary mass was optimized freely over the positive half-line. It suffices to consider $p\le.24$ since after $h/8$ all summands are nonincreasing. Each ungrouped site deducts $F(s_i^2,h)$. Our two integer proofs bound the total deductions strictly below $.625-.00001$, so $L>.94001$ in both families.

## Enclosure

For the single case sort all coordinates, using their sum in $[-1.4,.6]$ and four successive gaps in $[0,1]$. For the double case use $x_0\in[-.6,.6]$, the sum of the remaining four in $[0,1.2]$, and their three sorted gaps in $[0,1]$. Flipping the last four signs exchanges the two special rows. The ball condition and Cauchy justify all outer limits. In a sorted block of size K the centered coordinates are $\sum_{j=1}^{K-1}(j/K-[i<j])g_j$ for zero-based i and gaps $g_j$. Their sum of squares is also the sum of squared pair differences divided by K, hence minimized at the lower gaps. Add the squared sum divided by K and any singleton square, using the closest values to zero. This gives an upper bound on D.

Reject an exterior box when this upper bound is nonpositive or any affine time numerator has negative upper bound. Otherwise take lower bounds of all numerators by their affine coefficients, clipping below at zero. For example writing $t=\sum x_i$, the five partners have numerators $1-t+2x_i$ in the single case, and the other ten have $1+t-2(x_i+x_j)$. In the double case with $u=\sum_{i>0}x_i$, $b_i=x_i-u/4$, partner numerators are $1-x_0\pm(2b_i-u/2)$, the six others $1+x_0-2(b_i+b_j)$. Compute lower bounds on squared times and cross products with the upper D, rounding **down**, capping lower bounds at 5. Every deduction is nonincreasing in these inputs.

The primary grid has unit $10^{-6}$. Round the constant of the reflected linear term upward (even clipping to zero from below is valid), slopes subtracted in the partner argument downward and positive-part squares divided by their denominators upward. At fixed consecutive $p=j/50,(j+1)/50$ interpolate only the sum of the convex F terms by its chord. Keep the central concave quadratic. In units multiplied by $2500$, if full endpoint upper values are L,U, the bound is
$$
 L+(U-L+K)y-Ky^2,\quad 0\le y\le1,\quad K=4(1+s_R^2)
$$
using the rounded lower square in K. Its maximum uses endpoints and the interior stationary value when present. The single proof works with the opposite sign, checking positivity of the residual. Dropping all cross charges is an optional earlier sufficient test.

## Complete coverage

[Single ledger](cover.bits.gz) and [double ledger](double.bits.gz) are gzip-compressed preorder trees, one bit per node, low bit first within a byte. A zero means split all five intervals at their midpoints and visit the 32 closed boxes in increasing child mask, bit j selecting the upper half of coordinate j. A one means accepted or exterior, decided deterministically by the corresponding checker. Only the last byte is padded with zeros. Replay regenerates and compares the entire decompressed trees and separate depth counts. The single proof visits 24,566,913 nodes through depth eight, the double proof 8,827,329 through seven. Exact dyadic coordinates use denominator $5\cdot2^e$ or $20\cdot2^e$ respectively. Compilation with undefined behavior traps checks overflow, and widened products use signed 128-bit integers. Every downward truncation by integer division concerns nonnegative inputs.

The independent proof does not consume either ledger. It generates the affine coefficients from the sixteen actual sign words, uses the squared-differences norm formula, changes outer endpoints and scale ($10^{-7}$), and bisects one normalized longest direction at a time. All three executables reject unresolved leaves. The [log](verification.log) gives the highest independent upper bound $6249899/10^7$. The geometric and weight reductions in the text are analytic. The verifier addresses only the compact five-variable test after these reductions.
