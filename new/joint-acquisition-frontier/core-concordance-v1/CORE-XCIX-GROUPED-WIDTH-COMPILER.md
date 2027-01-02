# Core XCIX — A smaller deterministic native grouped-width compiler

## Result

The latest Papers lane proves a sharp logarithmic *order* for the adversarial recurrent dual-frame acquisition problem, with explicit linear-response width at most 3 log₂ n + O(1). This note reduces that constructive upper coefficient to **2**, with deterministic polynomial work, without changing the physical visitor contract. It also proves an asymptotically matching coefficient for the narrower fixed-setting frequency-decoder architecture, not for every possible controller. The general lower coefficient remains 1. The gap is now one leading logarithmic coefficient rather than two.

Pinned primary sources:
- [Correspondences31 / Width.md, 131f4186](https://github.com/WILLxORxBILLY/obelisk-everything/blob/131f4186a78cb1680b3bcd800b8857c1bbe174e6/new/correspondences/31/Width.md), §§2–4. Its lower bound survives adaptive settings and its upper algorithm uses polynomial interpolation with a field of size Q>4n³. It supplies the grouped F18/F8 acquisition mechanism and coefficient recursion reused here.
- [Correspondences31 / README](https://github.com/WILLxORxBILLY/obelisk-everything/blob/131f4186a78cb1680b3bcd800b8857c1bbe174e6/new/correspondences/31/README.md). Three observations are enough for exact unrestricted finite acquisition; recurrence and grouping are independently necessary assumptions.
- [Strict pair mechanism XI, 59e0f185](https://github.com/WILLxORxBILLY/obelisk-everything/blob/59e0f1858f9f385ead494c23d03ffec63907a499/new/multiscale-learning/11/PAIR.md). Algebraic two-register turn and separate implementation costs; not a physical validation of the source occurrence here.
- [Core XCVIII](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1f78a180cd0cef6dca24901c4b81747cb9ac3996/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCVIII-ACTUAL-SAMPLE-COST-PAIRFOLD.md). A finite scalar query budget is distinct from physical resolution. This proof concerns exact native linear bits, not noisy or continuous shots.

## 1. Exact contract

The unknown unordered frame consists of \(p_i=(Xe_i,X^{-T}e_i)\), X invertible binary n×n. Individual actors arrive in arbitrary recurrent order. Each setting may hold until a hit on a chosen nonzero primal linear filter r, then jointly acquire a sequence of at most w further linear bits from **that same** returned probe, as in the source F18/F8 turn. A hit excludes all previously recovered primal columns if r annihilates them. No source identifier, revisit of that particular actor, random-arrival distribution, or known deadline is assumed. All arithmetic after receipt of the bits is ordinary classical calculation. A field element is never a new physical primitive.

## 2. The deterministic double-hash compiler

Let Q=2^m be the least power of two strictly exceeding 4n³. Let w=ceil(log₂(2n²+1)); thus 2^w>2n² and w≤m. Work in a fixed binary polynomial basis of GF(Q), and fix any rank-w linear projection π: GF(Q)→F₂^w. As in the original compiler, pack each n-bit primal column x into the coefficients of P_x(t), degree ≤d≤n (allow the harmless degree bound d≥1).

For every a in GF(Q), instead of acquiring all m bits of P_x(a), issue Q settings, one for each b in GF(Q). The successful response is
\[
z_{a,b}=\pi(b P_{x_{a,b}}(a)).
\]
The actor may vary adversarially with both a and b. Multiplication by a fixed b, evaluation at fixed a, and π are binary linear maps on x, hence these bits are available by the same grouped F8 measurements on the F18-returned probe. Use one hit-indicator bit and w grouped data bits. They must come from the same occurrence; do not combine bits from different visitors.

For each a, enumerate all y∈GF(Q) and compute
\[
S_a(y)=|\{b: \pi(by)=z_{a,b}\}|.
\]
Let Y_a be the set of at most n values P_x(a) from the hit-eligible columns. There is some y∈Y_a with S_a(y)≥Q/n, by counting actual supplying values. For y∉Y_a and any v∈Y_a, multiplication by y−v is bijective, so exactly Q/2^w multipliers b solve π(b(y−v))=0. Union bound over all genuine possible v gives
\[
 S_a(y)\le nQ/2^w<Q/(2n).
\]
This is a deterministic exact bound, independent of the arrival stream. Therefore every value with score at least Q/(2n) is genuine, and this set is nonempty. Choose the smallest such field value in the fixed workspace representation. Call it \(y_a\). We have now constructed Q pairs (a,y_a) from legitimate but possibly different columns, i.e. exactly the input to the pinned interpolation stage. The comparison record is not a claim to have retained or authenticated the physical source.

Apply the original bivariate interpolation of weighted degree <Q/n and root recursion: some genuine polynomial has at least Q/n agreements; any polynomial distinct from all contributors has ≤nd agreements <Q/n. The original dimension argument supplies a nonzero bivariate interpolation polynomial since Q>4n³≥4n²d. Hence one genuine new primal vector is recovered and added; the chosen hit filter forces it outside the old list. Repeat at most n times to recover X up to column permutation, then invert transpose to obtain the P_i duals.

**Prices:** width w+1 ≤2 log₂ n+O(1) actual binary questions per successful occurrence, at most nQ² distinct settings/successful occurrences (versus nQ previously), O(nQ³) naive field operations for score tables and the source's polynomial interpolation overhead. No elapsed bound without recurrence deadline. With a supplied sliding W recurrence promise, at most nQ²W visits. The improvement trades more settings for strictly smaller asymptotic simultaneous width; it does not pretend to reduce every resource. The source's field construction and polynomial decoder are reused, not rerun in native .obl here.

## 3. Matching coefficient for the fixed frequency architecture

This lower bound is carefully narrower than the arbitrary adaptive setting lower bound in Width.md. Consider one stage with fixed nonzero linear hit-filter r (even at entry). The controller chooses a fixed finite menu of linear response functions A_j on the primal space, each of rank at most w, and treats any candidate x with agreement on at least 1/n of its observations as eligible for acquisition. Suppose it wants a certificate that **every** such candidate is genuine, by frequency alone. Then for sufficiently large n, width w with 2^w≤n²/2 cannot meet that certificate.

Choose uniformly a basis (v_1,...,v_n) all satisfying r(v_i)=1. These exist: map any basis with all ones for its filter to the desired r. Such bases give legitimate dual frames. All actors hit, so the adversary may choose any visitor. For each setting A of rank at most w, let q_A be the number of output buckets on the affine hyperplane r(x)=1, hence q_A≤2^w. If counts of basis vectors in its buckets are c_j, the number D of occupied buckets satisfies
\[
D\ge n^2/\sum_j c_j^2.
\]
For two different basis slots, their difference is uniformly distributed among the nonzero elements of ker r: transformations preserving r act transitively on the given bases and on those differences. The probability that both fall in the same A bucket is (2^{n-1}/q_A−1)/(2^{n-1}−1)≤1/q_A. Consequently E(sum c_j²)≤n+n(n−1)/q_A; Jensen for the reciprocal gives
\[
E D/q_A\ge \frac{n}{q_A+n-1}.
\]
A uniformly random x in the affine hyperplane collides with some actor output with exactly probability D/q_A for that basis. Excluding the n genuinely present vectors can reduce the probability by at most n/2^{n−1}. The resulting probability for a false x is therefore at least
\[
\frac{n}{2^w+n-1}-\frac{n}{2^{n-1}}.
\]
Average across the fixed finite menu. If 2^w≤n²/2 and n is large enough, this bound exceeds 1/n. There exists a particular basis and particular false x for which at least 1/n of settings have a legitimate actor with output A_j x. An adversarial visitor can choose that actor whenever it exists, with arbitrary valid choices elsewhere, extending the finite observations to a recurrent stream afterward. The false candidate is frequency-eligible.

Thus a generic fixed-setting linear agreement certificate with the 1/n threshold requires width ≥2 log₂ n−O(1). The explicit compiler above meets the leading coefficient (with the lower threshold 1/(2n) at the inner scoring stage). This proof does **not** imply that adaptive acquisition protocols or other decoders require that coefficient. Their remaining gap is open; it also does not apply to a retained entire profile or altered measurement menu.

## 4. Replay and next frontier

The companion script constructs finite-field multiplication tables, checks exactly Q/2^w zero collisions for each nonzero difference in degrees 4–8, and scores 24 adversarially biased streams per listed n/m fixture (including a two-coefficient polynomial). Every recovered-score value is genuine, and every false score meets the claimed cap. 19,650 hash/score checks, plus exact rational tests of the averaging inequality n=12..80. This is finite arithmetic evidence for the derived inner stage only; no new Rust, Lean, hardware or worldwide originality claim.

The important synthesis is that the original algorithm can perform a more economical **coherent group of questions** without introducing a new quantum primitive. The width bottleneck and the encounter-binding bottleneck are separate: reducing the field arithmetic width cannot create recurrence, or create an authenticated source event. The next objective is to close the remaining 1-versus-2 leading coefficient gap outside agreement-only decoding, and to price actual implementation on the shared fixture. The finite field used for compression is a workspace representation, not a new foundational postulate.
