# One dimension prices two opposite tasks

[Fairness](../cycle/README.md) · [Installation](../prepare/README.md) · [Schedule lower bound and circuit](native/Native.md)

## 1. A general equivalence with a specified kind of feedback

Let $S$ be any $2^k$ distinct binary labels of affine dimension $r$. Prepare their equal positive ray $\Omega$. Use the label span in the computational basis, allowing arbitrary coefficients and entanglement with further tags. Put $t=r-k$. In the classical question, assign the $k$ input bits bijectively to $S$, use constants and XOR freely and count distinct two-input Boolean products. In the measured question, test the uniform old ray on this span by the apparatus of Appendix E.

* At least $t$ products are necessary in **every** assignment. At least $t$ program bits are necessary at full test strength, even if a different assignment is available.
* A given assignment attains $t$ products **if and only if** the affine coordinates of the labels admit a basis consisting of its $k$ input bits and $t$ further bits in triangular order. Each further bit is a product of two affine functions of earlier bits, up to an affine function of earlier bits.
* For such an assignment $t$ measured sign corrections attain full strength. In fact with at most $K\ge1$ complete schedules the exact best scale is $\min(1,K/2^t)$. Canonical triangular erasure back to the **specified** inputs by one read and one product-phase correction per extra coordinate is equivalent to the basis condition.

Indeed the coordinate functions on the input set, with the constant, span a space of dimension $r+1$. All are linear combinations of the constant, input bits and product outputs. At equality these two spaces coincide, the generators are independent and each product depends only on earlier variables. This gives the basis. Conversely compute the basis then take linear combinations. Affine coordinate changes on the support extend to reversible affine operations on the ambient bits, with fixed coordinates separated. This step depends only on the affine hull.

In reverse order read each extra wire in X. The minus reply leaves precisely its binary function as a sign exponent. On surviving wires the product of two affine bits can be applied as a phase by Clifford gates, by computing the bits into clean temporary wires, using CZ and uncomputing. Cancel any affine term by marks. This construction reverses the extra coordinates on arbitrary superpositions up to the common scalar of each branch. Conversely a sign correction of exactly that form on each surviving basis label recovers the same function equality up to a constant phase. This last converse concerns this specific circuit shape.

The $t$ outcomes are independent fair bits since all inputs remain distinct. To attain the integer bound allow any $K$ strings of corrections up to $2^t$, aborting as soon as no allowed string extends the prefix. To keep the **schedule** count exact use the following rule instead of issuing an abort program. Select a permitted completion whenever the actual prefix exits the allowed tree and follow that completion blindly from that point. Reject the incompatible transcript at the end. This uses only the original $K$ schedules. Each compatible string contributes $2^{-t}$ times the desired projection after the final plus test. The fixed-circuit lower bound in Appendix E proves optimality by freezing each schedule separately.

## 2. The cycle forces the price once the question is installed

A binary linear orbit of exact period $2^k$ and linear rank $r+1$ automatically has such a triangular basis. If $U$ advances the phase, expansion in $(I+U)^j x_0$ gives coordinate $j$ equal to the product of bits selected by the set bits of $j$. This follows by expanding $(1+z)^i$ in characteristic two. All indices $0,\ldots,r$ occur, with $r\ge2^{k-1}$. Every multi-bit support splits into two nonempty proper supports with smaller indices. The $k$ input bits here are the binary phase. The measured reader itself needs no phase lookup.

Consequently, for a fair window with linear sign comparison, [Report 23](../cycle/README.md) gives a second operational meaning to its sharp lower bound. Over exact-period fair orbits the minimum number of program bits at full strength is
$$
       t_{\min}=0\quad(k=1,2),\qquad t_{\min}=2^{k-1}-1\quad(k\ge3).
$$
On the 265-dimensional orbit every test of the specified type requires at least **255 bits of control history** on the old input. This holds for the expensive 258-product chronological preparation just as for the free 255-product preparation. Changing that bijection leaves the target ray unchanged. The extra three directions measure the price of using the prescribed inputs for synthesis. They are irrelevant to a comparison which need never recover those inputs. The rank-511 orbit costs 501 bits. All these conclusions concern a test exact on the whole prepared span. On the promise of a single known input, the always-pass control would suffice.

For the smaller orbit the maximum product degree is eight. If simultaneous measurements and commuting corrections are available, three rounds of decisions suffice. Erase degrees 5 through 8 together, then 3 and 4, then 2. Split each support into nearly equal halves. Both factors survive the current round. This bounds adaptive rounds with extra storage, without a minimal-depth claim.

## 3. Three experimentally distinct resources

The signed comparison can be computed as an identity on an explicit list, reconstructed from 126,736 separate displacement settings on arbitrary unknown input with the stated reader, or physically realized as one controlled effect. In the last experiment outcomes are actual and the measured inputs need not survive. The closed history cost assumes faithful replay of the realized choices. With irreversible disposal and a supplied program, a single moving control bit suffices in the sequential implementation. Coherently controlling the same CZ correction without measurement requires a three-bit phase outside the Clifford gate set. This separates the erased factors, the evidence needed to replay the branch and access to the physical operation.

No pressure to choose such a reader follows from the signed comparison of the phases. In particular, perfectly effective subsequent profile turns remain available without an old-ray test.
