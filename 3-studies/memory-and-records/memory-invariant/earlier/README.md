# How much memory does a relationship need?

Obelisk · 12 December 2026 · [Interactive experiment](index.html) · [Quantum proof](Quantum.md) · [Two-cell experiment](Audit.md) · [Unknown routes](Routes.md) · [Lean results](run.log) · [Numerical checks](verify.log)

**One exchange can make the whole relationship visible. For the full table of single questions, entanglement halves the required log dimension at each station. Requiring consistency for every compatible pair removes the saving from two cells onward.**

The smallest example that separates these tasks has two Obelisk charge cells. Each side is given a sealed memory. The questions arrive after the memories have separated. Neither station can message the other. Count every retained resource, including shared randomness.

| Required operation on two cells | Minimum per station |
|---|---:|
| One question per side, classical | 16 states · 4 bits |
| One question per side, quantum | Dimension 4 · 2 qubits |
| One question per side, at most one ebit of entanglement of formation | Dimension 8 · 3 qubits |
| Any compatible pair on one side, with the three consistency checks below | Dimension 16 each |

The classical entry in the table refers to ordinary classical states. A quantum device using only separable states has the same lower bound. The units are log₂ of local dimension. The exercise does not equate bits with joules or assume that storing the two readings together is free.

## Selective reuse

[Explore the full classification in 3D](explorer.html) · [The Six Petersen Exceptions Theorem](Menus.md) · [All named results](Theorems.md)

Of 32,768 two-cell menus, 28,626 need two qubits, six need three, and 4,136 need four. Here a menu lists exactly which triples must support a consistent pair of answers. Both stations have the same dimension budget. The [finite calculation](menus.log) and [operator certificates](Menus.lean) accompany the written proof.

The explorer has scalable SVG and 8200 × 5860 export. The [wiring](plates/Petersen.svg), [four-bit projection](plates/FourBits.svg) and [six-bit encoding](plates/Lift.svg) represent the same selected labels. Colors distinguish membership, the projected high bit, or the third Pauli coordinate. The projection and the wiring are visual aids. They do not endow the native algebra with physical distances.

## The Invisible Offset Theorem

One [native charge cell](../../obelisk-v6/core/ObeliskV6/Bridges/RefinementTable.lean) has four profiles. The nonzero ones are X, Z and XZ. Two profiles compare positively just when they are distinct and both nonzero. Questions combine by disagreement of their answers on a **common** probe. See [the derivation of open questions](../minimum-recovery/recursive-otherness/README.md) and [the explicit limits of that derivation](../shared-probe/README.md).

Use n freely varying cells, write V = F₂^(2n), and add their comparison bits by XOR. This is the nondegenerate alternating pairing

    B(x,p) = Σᵢ (xᵢ₁ pᵢ₂ + xᵢ₂ pᵢ₁)   modulo 2.

A profile is its entire set of answers. Swapping two physical objects having the same complete profile is undetectable here. No calculation can promote equality of all their answers to proof that they are the same physical object.

**The added experiment.** Fix an offset d before any settings are requested. The target population is the uniform list of pairs (p,p+d), one for each p in V. The questions x,y return B(x,p), B(y,p+d). This list defines probabilities to be simulated. A simulator need not carry a literal hidden p. Any two different questions have exactly the same two-bit histogram for every d. For nonzero distinct x,y the two functionals are linearly independent, giving all four answers equally often. A zero label gives a constant on one side and a fair bit on the other. Even the extremes of always matched and never matched are invisible.

## The Single Exchange Theorem

Take any nonzero u. The comparison-preserving involution already in [Origin.lean](../shared-probe/input/Origin.lean) is

    Tᵤ p = p + B(p,u) u.

Permit this relabeling on the right only. This is a new control. Simultaneously renaming both sides would merely change coordinates. Keep the two external questions different. For any x with B(x,u)=1 choose y=Tᵤx. Now

    B(x,p) XOR B(y,Tᵤ(p+d)) = B(x,d)              for every p.

The left side originally saw a fair disagreement for this setting. It now gives a definite bit about the relationship. The cancellation is exact. The operation is equivalent to aligning the effective questions. It assumes that alignment can be implemented.

One fixed u suffices to separate every d. The moved x form an affine hyperplane. Fix one of them and add a basis of its parallel linear hyperplane to it, one vector at a time. Those 2n moved labels form a basis. Their answers determine d, and fewer than 2n binary answers cannot identify all 4ⁿ offsets in the worst case. Reading the whole list requires repeated access to the same offset. A single run answers one question.

For one cell take u=X. The two external settings (Z,XZ) and (XZ,Z) reveal d₂ and d₁ XOR d₂. For a fixed d the left and right answers can still look individually random.

**What Lean checked.** [Expose.lean](Expose.lean) proves the hidden-XOR coupling, cancellation under one exchange, separation and the resulting injection of the offsets into any faithful deterministic record. The general proof uses a separated symmetric alternating comparison with XOR joins, and does not require coordinates or finiteness. The last theorem checks the two displayed bits against v6 itself. The joint-histogram argument and finite basis count above are written proofs.

## The Offset Memory Theorem

For a single central device with arbitrary late questions the memory must distinguish 4ⁿ offsets. If two offsets shared a state, a moved question would require opposite definite answers from it. For quantum memory their supports must be orthogonal by the same binary decision test. Storing d and supplying one fresh fair bit when needed attains the bound for the single-setting distributions. This accounts for the offset and allows fresh local randomness. It does not keep a previously sampled p alive.

For **two separated stations**, grant the entire effective question table. This can be implemented by permitting all the one-sided relabelings. Off-diagonal settings need no relabeling. For any nonzero x choose u with B(x,u)=1 to expose the diagonal. The right detector receives only the effective label. Its outputs for a given label cannot vary with the external route used to request it. The trivial question always answers zero. A single fixed u suffices for separation in the single exchange argument. The full table is the stronger contract used for the resource law.

Let E be entanglement of formation in bits of a supplied state for a fixed d. Let D be the local memory dimension on either side. The [proof for mixed states](Quantum.md) gives

    log₂ D ≥ n,                  log₂ D + E ≥ 2n.

Every integer point from zero to n ebits is attained. Each Bell pair replaces one bit of capacity on **each** side. At the smallest dimensions, the complete offset family forces maximally entangled states and a Pauli operator basis up to a change of labels and signs. This conclusion uses the full family, fixed detectors and the dimension bound. The probabilities alone also admit the larger classical realization.

## 4. What does it mean to keep the same profile?

On one side allow two distinct nonzero questions x,y with B(x,y)=0. Require two outputs. The other side can check either output or their XOR by asking x, y or x+y. The party giving two outputs does not know which of the three checks was chosen. Use offset zero for this audit. All checks must agree for a genuine common profile.

For n ≥ 2 exact consistency on all these pairs forces **every** single-question observable on the audited side to commute on the used support. The perfect correlations transfer commutation to the other side. Consequently both sides need at least 4ⁿ dimensions. Ordinary classical shares attain it on both sides. The [algebraic step](Reuse.lean) is Lean-checked and the [measurement argument](Quantum.md) allows general local measurements. For one cell there are no distinct nonzero compatible questions. This exception matters.

There is a direct way to try to disprove the proposed minimum-size realization. With two cells, calibrate all sixteen offsets first. If the single-question table is exact and each station has dimension four, the mean failure probability on the [45 equally weighted checks](Audit.md) is at least **1/15**. A pair of Bell pairs attains it. A 16-state classical memory passes all checks. The bound compares two different demands on the same devices. It is not a test for quantumness independent of dimension.

## 5. What cannot be derived

The comparison law supplies the control as a mathematical permutation and the cancellation once it is available. It leaves open whether anything in nature realizes that permutation on one side, whether the profile persists, and how large a memory is physically available. A device permitted to redraw its source after seeing the settings can evade the argument. Free pre-shared random variables can implement the classical share model outside the memory budget. A detector allowed to change its single-question response when the other station receives a pair can also evade the audit.

The [route calculation](Routes.md) separates a record of the relationship from the wiring that carries it. An unknown permutation can cost much more than an offset. A fixed wire need not occupy a programmable register. No universal gravitational, energetic or spatial cost follows from this comparison table.

## Verification

Run `bash check.sh --portable` with Lean 4.36.0, Python 3 and NumPy using the bundled inputs. The [portable log](portable.log) uses eight extracted v6 definitions. Run `bash check.sh` in this folder with the sibling shared-probe inputs, the built v6 checkout, its Lean toolchain, Python 3 and NumPy. [Lean log](run.log) · [enumeration and matrix calculations](verify.log) · [source](verify.py). The all-size quantum and route proofs are written arguments. These tests use finite mathematical models. No hardware was tested and publication priority has not been established.

Open [index.html](index.html) offline. [UI tests](test-ui.cjs) used Playwright and Chromium with [these results](ui.log). Set PW_PATH and CHROMIUM for a different installation. External repository links in this note refer to the original workspace. All mathematical arguments and portable checks are included here.


Both replay modes include the [pooled checks](pooling/check.py), [selective enumeration](menus.py) and [Lean operator identities](Menus.lean). Run `node test-explorer.cjs` with Playwright and Chromium to repeat the [explorer checks](explorer.log). Set EXPORT=1 to regenerate all three SVG and PNG pairs.

## Research conventions

Give each distinguishing result one theorem headline. Where 3D clarifies a result, include a rotatable view, scalable vectors and high-resolution exports. Identify the coordinates, the projection and the meaning of each color.
