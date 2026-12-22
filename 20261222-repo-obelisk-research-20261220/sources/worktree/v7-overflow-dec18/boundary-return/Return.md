# Why an odd cycle fixes the reader

## 1. Incidence before numbers

Fix a meridian. The two native setpoint depths of a point are x=1−h and y=r. A point is completely specified by (x,y). On the admissible positive square 0<x,y≤1 the diagonal is the boundary. For a<b, (a,b) is an exterior cell and (b,a) an interior point. Keeping both is essential.

Join two entries by identifying the second mark of the first with the first mark of the second. Ask that the two remaining marks meet on the boundary. For entries (a,b) and (c,d) these requirements say

    b=c,   a=d.

There is precisely one partner. It is the native swap. This is an equality test on the original projections. It can be evaluated with a static table. If a second entry must be *produced* from the first, without supplying any matching entry from elsewhere, every successful producer must return the swap. The identity fails on every strict pair. On a double mark it succeeds.

There is also an orientation check for this construction. To splice two entries without naming either field, connect one leg of each entry at each join, using each leg once. There are two matchings. Joining like roles twice selects the original entry. Joining unlike roles twice selects the reversed entry. In the convention where (a,b) is an arrow from a to b, only the second convention is consecutive composition followed by a diagonal check. Like-role matching is a different possible experiment on the same geometry.

Mark n≥3 ordered depths. The m=n−1 successive gaps admit two orientations each. Form the set of all sections Ω by choosing one orientation over each gap. Write it as binary words of length m. This set exists without demanding that every section be prepared. On an interval e=(i,j) of depths, test return on each gap from i up to j−1, and match like roles outside. The incidence matrix has entries zero or one, with

    J_e(x,y) = 1 iff y=x+u_e,   u_e = indicator of the consecutive gaps i,…,j−1.

All additions on words are binary. This formula is an output of the pairing test. It has one nonzero entry per row and per column. Inside the interval each gap was paired with its only possible return partner. With equal exterior end conventions, the boundary comparison string is the binary derivative of a section. The derivative of u_e consists precisely of the two endpoints.

A nonempty restricted set of accessible sections also suffices if each accessible section has a return partner within that set for every edge of a connected graph on the marks. Such a set is closed under all u_e. Taking binary derivatives identifies their span with all even changes of the comparison list by summing edges of paths. It follows that all sections occur. This additional availability condition is necessary for that physical interpretation.

## 2. The question and its cost

Put signed multiplicities f(x) on sections. Positive and negative copies have opposite marks. Join two independent copies of the list, count all successful ordered pairs with equal marks positively and opposite marks negatively. Allow cancellation. Thus the integer

    Q_e(f) = Σ_{x,y} f(x) J_e(x,y) f(y)

is forced by counting with the sign rule. Only the single bit [Q_e(f)=0] is required, for each requested interval e. There is no metric, probability, complex scalar, normalization, assumed exchange gate or interchange between experiments here. The preparations and the counting rule are extra inputs. Our zero tests work already on integer lists of arbitrary size.

A reading is the magnitude of a rational linear aggregate of the signed multiplicities. In symbols it is |w f|. Keeping its square or its value modulo overall sign is equivalent. The list of readings is made before e is named. It must decide the required zero bits on **every** integer list. A decoder can be arbitrary. We charge one per aggregate. This is a count of scalar channels, not a count of bits or of photons. We impose no local factorization, no orthogonality, no response symmetry, and no requirement to reconstruct a real-valued score. For rational rows all collisions over rational inputs scale to integer collisions.

**Theorem.** Let G be a nonempty simple graph of requested intervals on the n marks and N=2^m.

1. Exactly N readings are necessary and sufficient.
2. Every minimum reader consists, up to nonzero row scales and row order, of the N sign rows
   W_s(x)=(−1)^(s·x) **if and only if G is connected and has an odd cycle**.
3. Even without this graph condition, the translations for which every minimum reader has definite signs are exactly the even sums of requested masks. If the graph has c components the dimension of this subspace H is n−c for a graph containing an odd cycle and n−c−1 otherwise. A gap exchange is forced as a definite sign when its adjacent marks can be connected by an even number of graph edges modulo binary cancellation, allowing detached cycles. In a bipartite graph the marks must lie in the same component and color class.
4. The minimum number of distinct interval questions forcing the entire sign basis is n. For a path the missing ingredient is **one interval spanning an even number of gaps**. Every such interval suffices. A spanning tree uses only n−1 questions and always leaves a freedom.

Here a translation has definite signs if reading its translated input before taking magnitudes just multiplies the individual signed aggregates by fixed signs. In particular one can then forget the sign of each aggregate and reuse the record for that translation.

## 3. Proof from collisions

**Minimum.** Write M for the matrix of aggregates. If M has a nonzero kernel vector v and Q_e(v)≠0, compare v with zero. Otherwise choose x with (J_e v)_x≠0. The point list e_x has zero score and e_x+v has score 2(J_e v)_x. The records coincide. This proves rank N is necessary even for one interval. The sign rows attain it, since W Wᵀ=N I and

    N Q_e(f) = Σ_s (−1)^(s·u_e) |W_s f|².

**From deciding zero to diagonalizing a form.** At the minimum, M is invertible. Reversing the sign of any one recorded aggregate is an input reflection T=M⁻¹ diag(1,…,−1,…,1) M invisible to the record. Thus Q_e(Tf) vanishes whenever Q_e(f) vanishes.

Here is the decisive upgrade. The form Q_e consists of N/2 disjoint unordered pairs with coefficient two. Any rational quadratic form vanishing wherever Q_e does is proportional to it. Testing a point list first removes all diagonal entries. Testing sums of two nonpartners removes all nonpartner entries. Now put +1,+1 on one pair and +1,−1 on any other. Cancellation forces the two remaining coefficients to agree. These are finite tests for an arbitrary candidate quadratic form.

Consequently Q_e(Tf)=λQ_e(f). The fixed hyperplane of a reflection has dimension N−1. It cannot be totally null because polarization would place it inside its orthogonal complement for a nondegenerate bilinear form, of dimension one. Here N≥4. Thus λ=1. Equivalently a sign reversal of any recorded coordinate preserves the *whole score*. In recorded coordinates all cross terms therefore vanish,

    D_e = M⁻ᵀ J_e M⁻¹ is diagonal and invertible.                         (1)

This step derives linear recovery from zero tests, without assuming a quadratic decoder. At n=2 the hyperplane argument fails. Reading |f(0)|, |f(1)| decides if 2f(0)f(1)=0 but misses its sign.

**Even products.** Taking the ratio of two such diagonals gives

    D_e⁻¹ D_f = M J_e J_f M⁻¹.

Hence every translation J_h with h in H=span{u_e+u_f} is diagonal in the sense of item 3. Its rows satisfy w(x+h)=±w(x). In fact, if H is the entire cube, each nonzero row has a nonzero value at zero, and successive toggles determine every entry as a sign times that value. The signs form a character. Distinctness is forced by invertibility. This proves uniqueness up to scale and order without supplying the characters as a measurement basis.

**What the graph decides.** The binary derivative is injective on the gap words with fixed zero exterior bits. The u_e go to the vertex incidences of e. These incidences span the strings even in each component, of dimension n−c. The kernel of the edge-to-incidence map is the cycle space. If it contains an odd cycle, any expression as a sum of edges can be made even by adding that cycle. Otherwise the parity of the expression is well-defined, given by one color class in each component paired against the incidence. Enforcing even length removes exactly one dimension.

**Exact rivals.** For h outside H choose a binary sign χ_s with χ_s(h)=−1 that is +1 on H. It takes the same value on every requested mask.

* If that value is −1, weight input columns x of W by g(x)=2 for χ_s(x)=+1 and 1 otherwise. The new matrix M=W diag(g) works because g(x)g(x+u_e)=2 for every e. Every row has unequal magnitudes between x and x+h, so h does not have definite signs.
* If the value is +1, combine the rows at 0 and s by the invertible matrix with rows (3,4) and (−4,3). The two old rows have identical eigenvalues on all requested masks. Orthogonality of the two combining rows preserves (1) up to rescaling of diagonal entries. At h the two eigenvalues differ. The mixed rows have no definite sign there. Mixing each pair of characters t and t+s works as well.

This proves exactness of H. Adding one edge to a spanning path creates an odd cycle precisely when it spans an even number of gaps. More generally, from an existing graph that is disconnected, adding c−1 bridges connects it. If any component already has an odd cycle this is sufficient and necessary. Otherwise c edges are necessary and sufficient for n≥3 since the connected bipartite graph obtained after the bridges admits a new edge within one color class. These counts allow any missing interval to be installed.

## 4. Why local information disappears

Once the rows are fixed, group them by the sign for a particular gap i. Every field in one such subspace satisfies f(x+e_i)=±f(x). Thus **the signed difference of the two squared weights on every individual pair vanishes**. This holds after fixing all spectator sides. It is an algebraic equality before assigning probabilities.

If we now use ordinary quantum probabilities, each incident comparison is fair on every preparation certain of either sign. For a sign projection P and any incident comparison D the identity is P D P=0, since D changes sign under translation by e_i. It passes to mixtures and arbitrary reference multiplicities with the same representation. This is the loss of local distinguishability assumed in the [previous derivation](../side-exchange/Records.md). No independence between the two neighboring comparisons follows. Their product can remain perfectly known. Arbitrary row scales are irrelevant to the signed subspaces. They are not a calibration of physical detection probabilities.

In this basis the operators supplied by consecutive return are the single gap exchanges X_i. The native mark at one orientation gives Z_i. Adjacent comparison signs are Z_(i−1)Z_i with equal exterior caps. Each neighboring pair in the alternating list anticommutes, and all other pairs commute. For their positive projections one has P_j P_(j+1) P_j=P_j/2. Thus positive straightening fixes the loop parameter √2 and gives the previous [Ising path representation](../side-exchange/Proof.md). The full category requires additional coherence data.

## 5. Precisely what an odd cycle adds

For any three consecutive depths the three masks satisfy u₁₂+u₂₃+u₁₃=0. In particular

    D₁₂ D₂₃⁻¹ D₁₃ = M⁻ᵀ M⁻¹.

The positive sum of squares has appeared in the same recorded coordinates, although it was never requested. Every odd cycle gives the same identity with alternating inverses. The positive form here counts the sections equally. It is a derived finite form on signed lists, not a distance on the original meridian. For a general graph the readings of such an odd cycle constrain the signs inside its component even when more components remain.

The distinction from ordinary memory acquisition matters. In the composed flip algebra the third edge of a triangle is redundant for the matrix block size. For a minimum unsigned reader deciding cancellation, it fixes a relation that the first two decisions could not fix. This is a concrete sense in which an interval can be redundant for storage and indispensable for deriving what must be stored.
