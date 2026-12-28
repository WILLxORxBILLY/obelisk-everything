# Six readings, three equal sums

[Interactive demonstration](explorer.html) · [Analytic rank and signed response](Spectrum.md) · [Verification](Evidence.md)

**What survives removing geometry?** With observations alone, a partition. With actions, a smallest reusable state. With the additive comparisons present in the three studies, a common integer relation of rank four. Its six generators form three opposite pairs in an affine space of dimension three. Neither distance nor time was needed to find the pairs.

The important distinction is between a recovered relation and the explanation for it. The six objects below are normalized port operators, endpoint incidence vectors and signed phase characters. They play different roles in the original mathematics. They have exactly the same integer relations. The common structure is a subproblem in each study. The analytic rank of an elliptic curve, the zeros of ζ and singularities of a fluid are different targets. A [second theorem](Spectrum.md) connects central vanishing, reflection and the weights of fluid interactions directly.

## 1 · Begin with less than a geometry

Take a set of possible preparations, a menu of operations on them and a reading. There are no numbers on preparations. No distance, ordering of sites, global clock, ambient space, averaging or probabilities are required. Operations compose when the output of one enables another. A change in what is enabled is itself observable here. One may implement this with a distinguished unavailable answer.

Declare x and y equivalent if every permitted continuation, including the empty one, returns equal answers. They stay equivalent after every common next operation, since a continuation after that operation is another allowed continuation. Therefore each operation acts on equivalence classes. Any reusable deterministic record from which all future answers can be read must distinguish inequivalent classes. Mapping its reachable values to these classes gives a unique surjection respecting the actions. This is the minimality proof. It applies to infinite systems too.

This is precisely the logic of [recovery on fibres](../../obelisk-v7/core/Obelisk/Recovery.lean) applied to the complete response function. It gives a Markovian state in the sense that its present value suffices for the next update. A map preserving actions and readings induces a map of these quotients for a fixed menu, because it preserves all words. Identities and compositions descend. Changes in the menu require a fresh comparison. This is the functorial part of the construction.

The [Obelisk primitives](../../obelisk-v7/core/Obelisk/Primitives.lean) distinguish the interior field, exterior field, Γ and simultaneous admissibility. No numerical cone coordinate or order from that representation is used in this experiment. An admissible test links a preparation to a possible reading. The distinction between preparations that no test can separate disappears at this interface. This is a recovery argument, not a postulate identifying the interior field with a newly defined space.

**First obstruction.** Equality data alone admit a discrete metric as well as arbitrarily distorted metrics on the same quotient. Even a two-element quotient admits every positive separation. Disjointly duplicating each state in any invisible set and carrying the extra label unchanged through all operations gives the same responses with arbitrarily different hidden cardinality. No ambient dimension is forced. So the next step needs a stated operation beyond comparison.

## 2 · Allow addition of readings, with no coordinates on the inputs

Name six available objects by arbitrary tokens. Given a way to add their effects, ask whether two finite selections have equal total effect. Permit integer differences when the responses take values in a cancellative abelian group. Equivalently compare positive words on both sides. This is extra structure. It is available locally in each application below. No claim is made that arbitrary physical interventions commute.

Start with six formal generators. Quotient their free abelian group by all differences of words with the same response. A relabeling permutes the generators. Any additive realization that respects the observed equalities factors through this group, by extending its generator map and killing these differences. The kernel of a map to a particular realization records precisely the extra identifications that realization introduces.

In each of the three actual presentations the equality of sums of **distinct** pairs identifies a unique value attained three times. Every other pair sum occurs once. Name the opposite pairs (a,A), (b,B), (c,C). Then

    a + A = b + B = c + C = h.

No other independent integer relation occurs. To prove it, use these equations to eliminate B and C. The four remaining rows a,A,b,c are independent over the rationals in each realization, as the [exact row calculations](common.py) verify. Hence the common group is freely generated by four elements. Equivalently a,b,c,h are a basis. This proves equality of the entire relation kernels, beyond a match of a few counts.

### The geometry that follows

Every relation above preserves total word length. The six generators therefore lie at degree one in a rank-four group. After passing to real coefficients that affine slice has dimension three. Subtract h/2 from each generator. Each opposite pair becomes ±v for one of three independent v's. Their convex hull is a combinatorial octahedron. Its eight triangular faces come from choosing one member of every pair. At the purely discrete level these eight choices and their shared edges already make sense. The real hull requires real affine combinations.

No angle or regular edge length has been derived. The group of permutations preserving the equalities has 48 elements, from three independent swaps and six permutations of the pairs. A real positive definite form invariant under **all** those permutations is unique up to scale. Each swap forces the corresponding off-diagonal entries to vanish. Pair permutations equalize the diagonal entries. That additional invariance would make the octahedron regular. Actual measured amplitudes can break the permutation symmetry. An arbitrary invertible shear preserves all integer equalities and changes lengths and angles.

## 3 · Derive the objects before comparing them

### The rank manuscript and Obelisk ports

[Example 13.21, p. 814](../bsd-reading-01a2913b/source/p813.txt) exhibits a quadratic response invisible on rank-one matrices. The earlier [port derivation](../bsd-reading-01a2913b/Report.md) uses the distinction frame to normalize the operator with image p and kernel k. The two orientations of every distinct pair satisfy P_pk + P_kp = I. Thus the three opposite pairs are AB / BA, AC / CA and BC / CB. In a frame their independent rows include the two diagonal units and one independent perturbation in each off-diagonal entry. Their integer span is all four matrix coordinates.

There is a prior question. Can we recover the distinction between images and kernels without being told the grid? The experiment hides the matrix labels, supplies a zero preparation, nine anonymous rank-one additions over the binary field and the determinant outcome. Two different moves applied to zero give determinant zero exactly when they share image or kernel. The six maximal mutually silent triples organize into two families of three. Intersections recover the nine grid sites up to independent permutations and exchange of the two families. [Decoder](run.py)

**The diagonal is not intrinsic to that grid.** Of the 84 ways to retain six sites, exactly six yield the three equal binary pair sums. They are the complements of the six possible transversals. Identifying the same distinction on the two sides selects one transversal. The normalized ordered-port study supplies that identification. The binary grid alone does not. This is the exact extra matching used to obtain the six operators. It does not prove the arithmetic rank equality.

### Riemann exterior samples

For four distinct sample tokens there are six possible off-diagonal readings. Their incidence rows are eᵢ+eⱼ. Complementary edges together use all four sample tokens. This gives the three equal sums. The independent rows span the integer vectors of even coordinate sum. Differences give eᵢ−eⱼ, and one edge then generates every even total. The span has index two.

**The equality is on endpoint incidence.** It holds separately for the numerators and denominators of the actual exterior kernel

    Kᵢⱼ = (gᵢ+gⱼ)/(xᵢ+xⱼ),      gᵢ = ξ′(1/2+xᵢ)/ξ(1/2+xᵢ).

There is no such asserted equality of the ratios themselves. The four-site comparison works for any four samples. It expresses a property of this measurement interface and does not distinguish ζ from another scalar function. The [anonymous-sample experiment](Spectrum.md) goes further using actual ξ readings, with both positions and individual values hidden.

### Navier–Stokes interactions

Supply a scalar reading of stretching on 128 anonymous preparations with seven named sign interventions. [The previous study](../riemann-flow-01a2913b/Flow.md) gives the physical preparation. The decoder receives no wavevectors or axes. For each subset of interventions subtract the readings with odd overlap from those with even overlap and divide by 128. Orthogonality of signs makes this the unique expansion on binary inputs. Exactly six nonzero terms survive, each involving three controls.

The native algorithm reduces 128 preparations to 16 reusable states for 14 current readings. The eight moves preserving the initial state form a binary group. Restrict each of the seven sign coordinates to this group. They are seven different nonzero binary characters. Triples whose sum vanishes form the seven lines of the Fano plane. The six active terms occupy six of these lines. **The remaining line is detected by the response equivalence, even though its coefficient is zero.** This is a binary incidence result. It does not establish an additional stretching term.

Binary shifts cannot resolve which of three phases enters with opposite sign. Keeping the promise of one negative member per triple, all 3⁶=729 choices have identical sign data. For each candidate take the integer group on seven generators modulo the six signed rows. Exact Smith reduction gives

| Free rank of that quotient | Finite factor | Orientations | With three equal pair sums |
|---|---|---:|---:|
| 1 | two independent factors of order 2 | 437 | 0 |
| 2 | one factor of order 2 | 276 | 0 |
| 3 | trivial | 16 | 4 |

The dimension-three claim fails for 713 rivals. Even dimension three fails to select the common diagram uniquely. We actually measure the signs by isolating a triple with three successive difference operations on the full Fourier response. A quarter turn on two members changes its cosine from 1 to −1 when their signs agree and leaves it at 1 when they differ. The common scalar coefficient cancels in the ratio. The measured orientation lands in the four cases with the three equal sums.

In the original numbering the six phase combinations pair as 124 with 347, 135 with 257, and 236 with 167. Each pair adds to φ₁+φ₂+φ₃−φ₇. These are three factorizations of the same phase comparison through different intervening modes. The integer quotient of the seven labels by the six actual relations is freely generated by three labels. Its dual gives the three continuous phase freedoms of the earlier translation experiment. No metric on these labels is selected. The three-dimensional space of freedoms and the three-dimensional affine slice above arise by different constructions.

## 4 · Force the same observation through all three representations

The following is a common, deliberately standardized diagnostic applied **after** the three extractions. Six named switches include or exclude individual rows. A legal next operation toggles one switch. The observed value is the selected sum. The 64 configurations and the matching are transported along a relabeling of the three pairs. Neither the original PDE nor the arithmetic function is claimed to execute these toggles autonomously.

| Representation | Exact sums / reusable states | Intrinsic binary sums / reusable states | Ambient binary sums / reusable states |
|---|---:|---:|---:|
| Ordered ports | 54 / 64 | 16 / 16 | 16 / 16 |
| Four sample pairs | 54 / 64 | 16 / 16 | 8 / 8 |
| Oriented fluid triads | 54 / 64 | 16 / 16 | 16 / 16 |

The [kernel logs](common.log) and [native receipts](native/) compare all 64 rows, with exact agreement of the induced equivalence classes after alignment. The 54 has a direct explanation. If s pairs are selected singly there are C(3,s)2ˢ choices, and only the number of complete remaining pairs matters, giving 4−s totals. Summing gives 54. Toggling any switch on which two selections differ changes their equal totals by opposite nonzero increments. The next reading separates them. Hence all 64 states are needed. Modulo two the increments become equal and the current sum suffices.

The eight-versus-sixteen discrepancy is a nontrivial obstruction. Reducing the abstract rank-four group modulo two gives 16 values. In the four-endpoint representation, reduction of each endpoint count modulo two has rank only three. For example a triangle and the empty selection have identical endpoint parities. Their numbers of selected edges have opposite parity. Supplying that one additional bit is necessary and sufficient. The total endpoint count divided by two is well-defined before reduction. On the kernel of ambient reduction it distinguishes the two possibilities. [Native repair](native/indexTwo.result.json)

This yields a portable warning for Obelisk. Changing coefficients before recovering the relations can erase a distinction that survives when the order is reversed. The loss occurs exactly where the integer span fails to be saturated at two.

## 5 · Cost and limits

For a binary response respecting the three equal sums, four of the six individual values recover all six. There are 16 possible assignments and exactly 12 working panels of size four. An optimal panel includes an entire opposite pair and one member from each other pair. These counts concern the common response, not samples of the full analytic function.

If all six tokens are anonymized there are 15 possible pairings. A test asks if two tokens are opposite, equivalently if the other four sum to zero in the intrinsic binary group. Exhaustive search gives **eight fixed tests** with 540 optimal panels, or **six adaptive tests** in the worst case. The native 12-probe limit requires a restricted panel run. The unrestricted 15-probe enumeration and adaptive minimax recurrence are separate calculations. [Checks](audit.log)

What survives the most severe stripping is the response quotient. The opposite-pair geometry becomes forced only after the specific additive comparisons have been earned or supplied. There is no canonical identification of one diagram's axes with another's. The 48 compatible correspondences are evidence of that ambiguity. No global time, Euclidean metric, causal propagation law or common physical space follows.
