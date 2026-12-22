# How much of the history can be read?

[Main theorem](Report.md) · [Compare wirings](explorer.html#read) · [Exact calculation](native/overlap.py) · [Native checks](native/overlap.log)

## One universally recoverable bit

Take n ≥ 1 contacts, one use each, in the [access model](Report.md). Allow all four interventions at every contact. Write tᵢ = eᵢ + 2zᵢ and M = Σtᵢ mod 4. Require only correct final action on the four amplitudes. The environment includes every exterior record.

**Theorem.** A function of the input word is perfectly recoverable from the final environment in every exact implementation if and only if it factors through eₙ. If the total M is also supplied, replace eₙ by (M,eₙ). The measurement can depend on the implementation. It has to work on every word in that implementation. The conclusion stays exact when restricted to implementations attaining the minimum dimension 2ⁿ.

**Necessity of retaining the final parity.** Compare two histories whose last parities differ. Exchange the last input labels. The relative operation at that position reverses up to a scalar, while the relative output shift changes by twice an odd number. The [last mismatch argument](Report.md) forces zero overlap even if all earlier labels are unrelated. The spans of the two last-parity classes are perpendicular. Measuring their projections recovers eₙ.

**A basis for each fixed high-bit word.** Fix any z string, and vary all e strings. At the last differing position the labels differ by one and the later labels are identical. The same proof gives 2ⁿ orthogonal unit vectors. In a minimum-size environment they are a basis. Within each fixed last parity they form a basis of the corresponding 2ⁿ⁻¹-dimensional subspace, since the two perpendicular spans already exhaust the dimension. In particular, with uniform independent low bits, averaging over them gives exactly I/2ⁿ for every high-bit string. No exterior measurement then reveals anything about z. Supplying the high bits instead lets an observer choose the correct basis to recover every low bit. The two statements hold for *every* minimal device.

**Criterion for one device.** Join two histories when their environment vectors have nonzero inner product. The connected components give exactly the finest perfectly readable partition. Indeed an effect returning one on a unit vector and zero on another has these vectors in its 1 and 0 eigenspaces. They are orthogonal. Thus each edge forces equal readings, and equality propagates along paths. Conversely, different components have orthogonal spans. Projecting onto the spans realizes the component reading. With an announced M first restrict to that value. This turns a question about all quantum measurements into the ordinary Obelisk recovery test on component identifiers. The identifiers encode possible error-free readings, not the states themselves.

## A local freedom that changes what survives

Use the real single-use construction in §4 of the report. At every encounter after the first, include the immediately preceding spare p. On both sides of the transformed call insert the same fixed operation C applying a real orthogonal involution R to p when v=1. The control is the current high payload bit in the chosen Bell coordinates. No information about the input label is provided.

    C (X_s Z_v X_u) C = X_s Z_v X_u
    C X_v C = R_p X_v.

The first operator preserves the control and commutes with C. The second flips the control, so exactly one copy of R acts. The same phase cancellation and carry still work. Up to an overall scalar the output factors as the desired payload and

    η(t) = R^(z₂)|e₁⟩ ⊗ R^(z₃)|e₂⟩ ⊗ … ⊗ R^(zₙ)|eₙ₋₁⟩ ⊗ |eₙ⟩.

Here R is applied to the previous spare only. Each encounter has the same local rule whenever that spare exists. The previous spare must be accessible along this wiring. A permanently exported record would exclude this operation. The construction uses exactly n spare qubits.

Take R = (X+Z)/√2, the Hadamard. At fixed eₙ the previous factors range independently over |0⟩, |1⟩, |+⟩ and |−⟩. Each computational vector has nonzero overlap with both Hadamard vectors. For fixed earlier e bits any basis choices are connected, since changing a basis at one factor gives nonzero overlap. To join any two different earlier bit strings use the computational basis for one and the Hadamard basis for the other. Their overlap has modulus 2^(-(n−1)/2).

Even with M given, every such basis choice remains available for any e string of the required parity. Choose z₂ through zₙ freely, then z₁ is fixed by the total and has no effect on η. Thus one connected component remains per feasible (M,eₙ). This proves sharpness in both versions. For n=2, announcing M and e₂ already determines e₁. For n≥3 it does not.

## A falsification with the same visible operation

Compare words 010 and 122, with digits denoting t, read in encounter order. Both act by S, and both end with e₃=0. Their first bits differ.

| R | Exterior for 010 | Exterior for 122 | Squared overlap |
|---|---|---|---:|
| Identity | 010 | 100 | 0 |
| Hadamard | 010 | −,+,0 in the X,X,Z bases | 1/4 |
| X | 010 | 010 | 1 |

For the Hadamard choice 010 and 100 are orthogonal, yet 122 has positive overlap with both. All three total one modulo four. A reading that works on every word cannot distinguish the first two either. This is the mechanism behind the [native first-bit collision](native/observable3.result.json). The two binary words alone would give the opposite impression.

**A stronger statistical control.** For R=X the environment stores bᵢ=eᵢ XOR zᵢ₊₁ for i<n and bₙ=eₙ. Suppose the z bits are independent fair bits independent of the entire e string. Conditional on any e string, the first n−1 stored bits are uniform. This remains true with M given because z₁ absorbs the single parity constraint. For each feasible (M,e) and each prefix of b there is exactly one z word. Thus the exterior supplies zero additional information about earlier e bits given M and eₙ, even to an imperfect estimator. The assertion uses this explicit distribution. Perfect readability in the theorem above is distribution free.

## Scope

The dimension lower bound tests a binary family with z fixed. The readability theorem asks for a single measurement working on the full four-letter family. Their combination separates three questions. How much room must exist? Which function of the past can be read in all implementations? Which earlier readings can a particular wiring preserve? The answers are 2ⁿ dimensions, the last parity, and a wiring-dependent set of functions. This is consistent with a Markovian description on the full present state.

The [checker](native/overlap.py) verifies the operations on every input column including arbitrary previous spare states, using integer coefficients in the basis 1, √2. It enumerates all four-letter histories up to length five for the three wirings. It computes the components before calling the Obelisk finite operation at lengths two through four. The native run decides recovery from those components. It does not assume access to an oracle that reports the history.
