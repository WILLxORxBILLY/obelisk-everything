# Finite identification of both buttons at the minimum active dimension

[Dimension test](FINITE-CUT.md) · [Six relations and every additional word](finite_rigidity.py) · [Compiler](buttons.py) · [Larger active devices](BUTTONS.md)

Take the [39-call experiment](FINITE-CUT.md). Strengthen the model for this theorem. One and the same k-dimensional system C undergoes two stationary unknown trace-preserving quantum channels. Everything else F is passive during the prefix. No separate memory, previous command length or environmental record may reach the reader. The initial state is common and independent of the choices. For each late question the joint binary decoder on CF is the same for every prefix, even at different lengths. It may be an arbitrary operation. There is no required separation of the two readers in this theorem.

**If the closed active system has the minimum k=256, a finite set of perfect correlations forces both physical button channels to be the native targets in one common basis.** The extra prefixes have at most 157 calls. With the readout suffix every test uses at most 199 calls. These are constructive upper bounds. There is no bound on passive finite memory. This dimension assumption is an equality case of a tested lower bound. The responses alone cannot establish the matching upper bound.

## 1. Turn agreement of signs into equality of channels

Use all 65,536 prefix types of the dimension test, with all 270 late questions. Perfect prediction makes their states pairwise orthogonal in support. For each pair one binary effect has probability one on the first state and zero on the other. The supports lie in different eigenspaces. Purify the input on an enlarged passive system. The enlarged states still separate by the same effects. The initial Schmidt support on the passive side has rank r≤k. The 65,536 nonempty orthogonal outputs all lie in dimension kr≤256². Thus r=k, all outputs are pure, and their vectors form a basis.

The common passive marginal must be tracial on that support, by summing all the basis projections and tracing out C. Hence the purified input is maximally entangled across C and its Schmidt partner. For each tested word every Kraus path therefore has vectorization parallel to the corresponding output vector. The channel of the word has a single Kraus direction, a unitary by trace preservation. The 65,536 unitary representatives are an orthogonal matrix basis.

**Both individual letters are unitary.** Select any one of those words, containing both letters. A nonzero path is an invertible product since it is proportional to the word unitary. All factors on it are invertible. Replace just one factor by any other Kraus map of its letter. The product is proportional to the first, possibly zero. Cancel on both sides. This leaves a single Kraus direction for each letter.

A new prefix passing all questions for message zero must now give the original zero ray. It is orthogonal to the other 65,535 basis vectors by the same separating effects. Equality of these rays on a full Schmidt rank input gives equality of unitaries up to scalar. In particular test the 19-letter baseline B for message zero. Test additional words W followed by B, also for zero. **Every such W acts as identity as a channel**, since the actual B is unitary and cancels. No inverse oracle or calibrated state was used.

## 2. Derive the grade algebra

All words here are chronological. Use equality modulo scalar until explicitly taking commutators. Let Sₐ,S_c be the ideal linear actions on the two grade bytes under forward conjugation. In [the script](finite_rigidity.py) the input consists of the actual signed table and positive-turn compiler. Test each of the following W before B.

* Empty, a⁴ and c²⁴. Now inverse letters may be written as three or 23 positive copies.
* Define Eᵢ to be cⁱ aa c⁻ⁱ, 0≤i<16. Its ideal grade eᵢ is S_c^(−i) applied to grade 1 on the first slot. The sixteen addresses are

      1 56576 221 12544 49 21248 83 6912
      27 35584 139 5376 21 58624 229 7424

  Their subset XOR table has 65,536 entries, so they form a basis. Test Eᵢ² and (Eᵢ Eⱼ)² for all i<j. The actual channels are commuting involutions. Write H(x) for the product selected by the basis expansion of x. This is a homomorphism from the additive grade space into unitary channels.
* For each letter l and each i test the chronological word l⁻¹, Eᵢ, l, H(S_l eᵢ). Thus the conjugation action of each actual button on H agrees with S_l. Relations on all grades follow by multiplication.

Pull every inserted aa of the 39-letter code back through its preceding baseline segment. It is E₀ conjugated by that segment, so the previous relations give exactly H of the corresponding insertion column. Consequently the 65,536 prefix channels are the baseline after H(t). Removing the common baseline shows that representatives of H(t) form an orthogonal basis of the full active matrix algebra. This is where the constant-length native code links physical capacity to the particular two-letter presentation.

Take actual unitary representatives. Their commutators are scalars, hence multiplicative in both variables and of order dividing two. Write them as (−1)^β(x,y). The alternating binary form β is nondegenerate. A radical element would commute with a full matrix basis and be scalar, impossible for a nonzero grade by orthogonality. The two actions S_l preserve β. By the [positive word compiler](BUTTONS.md#2-the-ideal-deployment-that-generates-the-tests) they generate the transvections x↦x+b(v,x)v for every original axis v on either slot, where b is the two-slot polar sum. Invariance forces β(v,y)=0 whenever b(v,y)=0, by pairing y with the transform of any x with b(v,x)=1. The two nonzero binary linear functionals β(v,·) and b(v,·) therefore coincide. The axes span. Thus **β=b**.

Fix phases on a hyperbolic basis to square to identity. Paired generators anticommute and all other pairs commute. Splitting the two eigenspaces of one generator and identifying them by its partner, eight times, gives a single basis identifying every H(x) with conjugation by Jₓ. The identification is at channel level. No square of an arbitrary physical phase has been measured.

## 3. Remove the residual grade shifts

In those coordinates an actual letter has form J_r Uₐ or J_s U_c up to scalar. Indeed removing the target leaves an operation fixing every grade line. Its signs multiply, hence are one polar character. Removing that grade then commutes with a full matrix algebra. There are 32 possible binary degrees of freedom in r,s before further constraints.

For a signed charged label z write T(z) for the compiled positive turn, cubed for the negative sign. For each row below take the chronological word

    l⁻¹, T(z), l, T(−U_l z U_l†).

Reduce adjacent powers by the two tested orders. Each ideal word is an identity channel. Test these W before B too. The fourth column is the cumulative rank of the binary conditions on r,s.

| Slot and positive grade z | l | Calls in W | Rank |
|---|---|---:|---:|
| 1, 1 | a | 56 | 2 |
| 0, 167 | a | 56 | 4 |
| 1, 167 | a | 56 | 6 |
| 1, 35 | a | 56 | 8 |
| 1, 221 | c | 138 | 14 |
| 0, 71 | a | 56 | 16 |

To reproduce the rank, start the displacement at zero and update by d↦S_l d+r for a and d↦S_l d+s for c. Require final displacement zero. Apply the recurrence to each of 32 input basis vectors and reduce the output rows by binary elimination. [Replay](finite_rigidity.py) also checks each ideal word by all 270 signed pullbacks. The kernel has dimension sixteen. The common conjugations by J_u give pairs

    (u+Sₐu, u+S_cu).

The script verifies membership and rank sixteen on the sixteen basis inputs. They exhaust the kernel. One common change of basis thus removes both shifts. This proves the claim. The ideal Bell implementation attains the minimum and all the tests.

## 4. Scope and reproduction

Run `python3 -B finite_cut.py` then `python3 -B finite_rigidity.py`. The additional list has 177 entries including the empty baseline case and 176 distinct W. Use `zero_ticket(w,i)` for each W from `loops()` and late question index i. Secure the cut after the prefix and keep the verifier's ticket private. Only the prescribed setting and suffix go to the readers. The [full support experiment](BUTTONS.md) treats much larger active devices with separate readers. A hidden clock with extra active levels can defeat every bounded list.

At minimum the post-prefix decoder effects are fixed on the purified basis by the corresponding sign bits. Their internal implementation remains free. The theorem identifies pre-cut channels on C. Unitary phases, a designated external owner, behavior after a final measurement and physical parity are separate targets. No robustness of the full channel identification at nonzero error is claimed. The finite score inequality survives without assuming minimum size. See [sources](GROUND-SOURCES.md) for dense coding and earlier self-tests.
