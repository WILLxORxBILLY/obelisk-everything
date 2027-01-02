# When can local physical frames be glued?

[Handle tests](HANDLES.md) · [Single-body test](MIXER.md) · [Native signed paths](loop.obl) · [Exact replay](loop.py) · [Lean](Loop.lean)

A different reference for each pair can pass many local checks. How accurate must they be to determine **one consistent assignment across a network**? In an L-edge loop, L≥3, a sufficient common lower bound on the largest native probability on each link is

    max_g π_e(g) > cos²(π/(2L)).

It is sharp even for real rotations in a single original quaternion plane, also preserving the marked quaternionic structure. On a triangle the cutoff is **3/4**. The same triangle admits the sharp directly testable criterion **p_e−2δ_e > 5/8**. Closure here is first in the 256 grades. The central lift has its own, different angular budget.

## 1. Physical premise and readings

At each vertex i fix a handle on the **same specimen**, represented in one lab space S⊗E by U_i, with the same U_i in every incident test. Put A_i(x)=U_i(J_x⊗I)U_i†. Independent reversible pullbacks to the common cut are allowed. Let U_ij=U_i† U_j, and use tracial data as in [Handles §4](HANDLES.md#4-a-sharp-joint-test-for-approximate-signs-and-approximate-common-support). Its distribution π_ij is given by the squared normalized Hilbert–Schmidt lengths of the E coefficients in U_ij=Σ_g J_g⊗D_g. This is exactly the measured Choi grade law. Reversal of a link preserves these probabilities. A second method uses signed relative interference of **the same word** at two handles. By expanding and tracing,

    r_ij(x) = Re τ(A_i(x)† A_j(x)) = Σ_g (−1)^b(x,g) π_ij(g).

This reading needs a relative path calibration. The cross-order interference δ in Handles cancels the two raw phases and is a different experiment. Use the native verdicts of [the 32-word execution](NATIVE.md) to identify b. Pick the most likely grade g_e of each edge. The link target is the *difference* of the two vertex addresses. A loop with nonzero sum refutes a global assignment. Conditioning on a different hidden body on every edge need not give a common set of U_i, and such contextual changes can violate the bound.

## 2. Sharp grade theorem

Define α_e=arccos √π_e(g_e). The result holds even for any proposed grades. If a loop has nonzero total t, some original axis x has b(x,t)=1. In the real Hilbert space of complex matrices with inner product Re τ(T†R), place the unit vectors A_i(x) in loop order, each multiplied by the cumulative signs of the earlier g_e against x. At the end the first vector returns **negated**. For each link the real inner product is at least 2π_e(g_e)−1=cos(2α_e). The angle metric on the unit sphere therefore gives

    nonzero grade around a closed walk  ⇒  Σ_e α_e ≥ π/2.

Only one witnessing x is needed. An even sharper test using the measured r values directly is to sum arccos[(−1)^b(x,g_e) r_e(x)] around the walk for each x. Every axis with odd accumulated sign requires a sum ≥π. This conclusion uses common unit vectors. With a common fixed state one can instead use the purified vectors after each action. The tracial hypothesis is needed for the displayed Fourier formula.

**Use without known directions.** The previous proof [bounds](HANDLES.md#4-a-sharp-joint-test-for-approximate-signs-and-approximate-common-support) c_e=Σ_g π_e(g)² below by w_e=p_e−2δ_e. Here p is the tracial transfer purity and δ is cross-sign failure. For w_e>1/2 the largest mass m_e exceeds 1/2 since c_e≤m_e. All remaining atoms contribute at most (1−m_e)² to c_e. Thus

    m_e ≥ (1+√(2w_e−1))/2.

In particular each w_e>1−sin²(π/L)/2 suffices to close an L-loop. The two scalar tests certify **existence** without naming the frames. To recover the actual dominant labels sample the Choi law or invert the same-word readings. For statistical use substitute simultaneously valid lower limits on p, upper limits on δ, or lower limits on masses. Allocate uncertainty across all edges and settings, including any data-dependent label selection. Point estimates alone give no exact verdict.

**Extremizer at the boundary.** Take H=J₁ with H²=−I, θ=π/(2L) and R=cos θ I + sin θ H. Put U_i=R^i for i=0,…,L−1 on S alone. The first L−1 transports are R. The closing one is −H R since R^L=H. Each dominant mass is cos² θ. The first grades are zero and the last is 1. Every p=1. For each of these local rotations the M_g of Handles are scalar, so 1−2δ=c=1−sin²(π/L)/2. Both cutoffs are attained. The H direction anticommutes with J₂ and commutes with J₃₉. R is real and commutes with the antiunitary J₃₉ K. These continuous rotations are physical examples from the native algebra, not an assertion that arbitrary angles are synthesized by the discrete dictionary. The exact L=3 replay uses (√3 I+H)/2. At equality it is possible for the true continuous frames to be perfectly consistent and for the **rounded grades** to fail.

For a connected graph choose a spanning tree. Assign address zero at its root and propagate by the edge XOR. It suffices to check the angular budget, or the exact grade sum, on every fundamental cycle. Then each other edge agrees with the propagated endpoints, so all walks close and the assignment is unique up to one common translation. In a complete graph the root triangles suffice, independent of the number of vertices. Label propagation and verification take linear time in vertices plus edges for fixed eight-bit grades. The angular guarantee is a sufficient condition for correct rounding. A failed numerical threshold may still have exact closure.

## 3. The central sign needs additional access

Even if the grade sum vanishes, the **ordered** product of proposed signed lifts G_e=(−1)^s J_g⊗I can equal −I. Orient edges by taking the actual inverse on reversal, including q(g). For example J₁J₂J₃=−I, whereas J₁J₂(−J₃)=I. Every grade-only and conjugation reading agrees. The [native test](loop.obl) uses the ordered first pair followed by all 512 signed closing words. It derives the triangular multiplication carry by comparison. The eight axis parities recover the total address, and fail to decide the signed identity. All eight plus one central bit suffice. Each single deletion fails on this set, with this particular menu.

Suppose now that interferometry really compares full transports U_ij to specified **lifts** G_e, with the identity on the same physical multiplicity space. This stronger assumption includes a common reference for the scalar phase. Let

    β_e = arccos Re τ(G_e† U_ij).

The spherical metric on unitaries is bi-invariant. Since the actual U_ij telescope, replacing them one at a time gives

    Σ_e β_e ≥ arccos Re τ(Π_e G_e).

This costs π/2 for any nonzero grade and **π for the negative center**. It costs zero for a correct product. Both bounds are attainable. For the nonzero example above propose I on the first L−1 links and −H on the closing link. For the central example use R with θ=π/L, so R^L=−I. Propose I on the first L−1 links and −I on the closing link. The true closing transport is −R. Every β equals π/L. These are proposed lifts. For L>4 they are also the nearest signed grades in the central example.

Thus a sum strictly below π excludes a negative lift on a grade-closed loop. A known reference at **one** vertex does not by itself calibrate the phase of every transport. Multiplying a single proposed edge by −1 leaves every conjugation reading unchanged. If the central signs of the actual edge lifts are arbitrary unknown bits, checking the center of each of the E−V+1 independent fundamental cycles is sufficient and information-theoretically necessary to **recover the full cycle-sign vector** by binary readings. Any desired vector occurs by independently flipping chord lifts. This count does not apply to a yes/no question with unrestricted global observables. None of these signs measures a physical fermion parity, a v6 mark, nor the degree-three class of [Junction](JUNCTION.md). Source occurrence still requires trusted access to the named handles.

## 4. Replay

Run `python3 -B loop.py "$OBELISK_LANG"` and `lean Loop.lean`. Native execution and the finite check cover all signed closing words on the first pair, all 6,720 ordered charged triangles in the actual representation, both L=3 extremizers over ℚ[√3], and all comparison witnesses. Lean proves telescoping and separation at arbitrary walk length plus the 5/8-to-3/4 arithmetic for integer masses, hence rational weights by common scaling. The angular and operator arguments are mathematical proofs here.
