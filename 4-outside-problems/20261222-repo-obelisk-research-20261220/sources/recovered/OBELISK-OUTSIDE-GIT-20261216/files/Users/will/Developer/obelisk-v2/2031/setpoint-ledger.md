# The setpoint ledger: returned, lost and absent

Status: candidate reading above canon, written 2026-11-21. Everything here
holds under the assigned qubit chart of
[geometric dynamics §13](geometric-dynamics-investigation.md#13-a-quantum-operational-completion-of-the-cell-chart).
That chart is a chosen completion, not a consequence of the geometry. Nothing
here is canon, no physical system is described, and no claim of literature
novelty is made.

Verification: [check_setpoint_ledger.py](check_setpoint_ledger.py).

## 1. The design statement this note works out

Will, in Claude session `ea25a057-…`, between 19 and 21 November 2026 (the
transcript has the exact times):

- "the vertical setpoint isn't decided yet by design"
- "it is designed to read the amount of information returned and what is lost
  based on the complexity of a certain setpoint"

The note gives one exact reading of that statement. The result: under the
chart, each cell holds one bit, and its two setpoint heights split that bit
into three parts. The radial setpoint alone gives what is returned, the
vertical setpoint alone gives what is absent, and the gap between them is
what is lost.

"Complexity" is not defined in canon. Section 2 proposes a definition. Whether
it is the intended one is Will's to say.

## 2. Setpoint entropy

From [fields 3.1–3.2](../canon/fields.md), a cell `P=(r,θ,h)` has the height
pair

`a = h`, `b = 1-r`, `0 ≤ b ≤ a < 1`, `d = a-b`,

where `a` is the height of the radial setpoint `P_r` and `b` is the height of
the vertical setpoint `P_v`. Write `D=1-a` and `r=1-b`.

A point of the conical surface at height `t` has `r=D=1-t`, so its chart
state is diagonal:

`Q = diag(1-t/2, t/2)`.

**Definition (proposed).** The entropy of the surface setpoint at height `t`
is

`η(t) = h₂(t/2)` bits, where `h₂(p) = -p log₂ p - (1-p) log₂(1-p)`.

`η` increases strictly from `η(0)=0` at the base rim toward `1` as `t→1⁻`.
This note uses `η` as the "complexity of a setpoint".

[Reference 3.8](../canon/reference.md) says neither `h` nor `s` is identified
with Shannon entropy or computational complexity. That stands. `η` is a
function of height only once the chart of §13.1 has been assigned; it is a
property of that assignment and adds nothing to the meaning of height.

## 3. One bit, three parts

Let `ρ=Q(P)`. From §13.3:

- `Q(P_v) = diag((1+r)/2, (1-r)/2)` has the spectrum of `ρ`, so
  `S(Q(P_v)) = S(ρ) = η(b)`.
- `Q(P_r) = Δ_z(ρ) = diag((1+D)/2, (1-D)/2)`, so `S(Q(P_r)) = η(a)`.

**Ledger.** For every cell,

`1 = [1-η(a)] + [η(a)-η(b)] + η(b)`.

| Part | Value | Determined by |
|---|---|---|
| Returned | `1-η(a)` | the radial setpoint height alone |
| Lost | `η(a)-η(b)` | both heights |
| Absent | `η(b)` | the vertical setpoint height alone |

Each part is nonnegative because `b ≤ a` and `η` is increasing.

- **Returned** is the information left in the state after dephasing,
  `1-S(Δ_z ρ)`. It depends only on the cell's height.
- **Lost** is `S(Δ_z ρ)-S(ρ) = D_rel(ρ‖Δ_z ρ)`, the identity already in §13.3:
  the relative entropy of coherence, which is what dephasing removes.
- **Absent** is the entropy of the state itself. A single cell reads it as
  missing; section 7 shows part of it can be held between cells.

Edges:

- On the conical surface, `a=b`, nothing is lost.
- At the outer bound `r=1`, `b=0`, nothing is absent, and `lost = η(a)`. So
  the radial setpoint's entropy is the largest loss possible at that height.
- At the base rim, `a=b=0`, the whole bit is returned.

Worked rows:

| `r` | `D` | `a` | `b` | `d` | Returned | Lost | Absent |
|---|---|---|---|---|---|---|---|
| 1 | 0.6 | 0.40 | 0.00 | 0.40 | 0.2781 | 0.7219 | 0.0000 |
| 0.6 | 0.6 | 0.40 | 0.40 | 0.00 | 0.2781 | 0.0000 | 0.7219 |
| 0.9 | 0.3 | 0.70 | 0.10 | 0.60 | 0.0659 | 0.6477 | 0.2864 |
| 0.2 | 0.1 | 0.90 | 0.80 | 0.10 | 0.0072 | 0.0218 | 0.9710 |

## 4. The two readings have different orders

The radial reading needs `D=<Z>`, the expectation of one fixed observable on
single copies. It is first-order: affine in the state.

The vertical reading needs `r`, and by §13.2

`r² = 2 tr ρ² - 1`, with `tr[W(ρ⊗ρ)] = tr ρ²` for the swap `W`.

It is second-order: it takes two independently prepared copies, or full
tomography. No single-copy observable has expectation `r`, since expectations
are affine and `r` is not (§13.2's two pure states with Bloch vectors
`(±4/5,0,3/5)` have `r=1`; their equal mixture has `r=3/5`).

This is why §13.3 finds that the vertical projection is not a channel. A map
that outputs a second-order quantity of an unknown input cannot be a linear
single-copy map. Under this reading the non-channel result is expected: the
vertical setpoint is a readout of a different order, and the radial setpoint
is the only one of the two that is a channel.

This is consistent with [fields 3.4](../canon/fields.md): the pair `(a,b)` is
not "an independent pair of measurements". Here both heights are functionals
of one cell state.

## 5. Loss is a measure on the boundary interval

`dη/dt = (1/2) log₂((2-t)/t) = artanh(1-t)/ln 2`, so

`lost = ∫_b^a artanh(1-t)/ln 2 dt`.

`artanh(1-t)` is half the log-odds of the bit at height `t`. The density is
positive, decreases with height, diverges logarithmically at the base and
tends to zero at the apex. Departure `d=a-b` is the length of the interval;
the loss is its weight under this density. So loss increases with `d` at fixed
`a` or fixed `b`, and is not a function of `d` alone.

Two consequences:

1. **Additivity.** For `b ≤ c ≤ a`, the cells over `[b,c]` and `[c,a]` lose
   together exactly what the cell over `[b,a]` loses. These are the child and
   parent cells of the [interval fold](bit-preserving-fold.md).
2. **No mixed difference.** `lost(b,a) = η(a)-η(b)` is a potential
   difference, so its mixed second difference over the two endpoints is zero.
   The interval information `κ_ij` of [Shannon seams §2](shannon-seams.md) is
   exactly such a mixed difference. So the one-cell ledger carries no
   relational information of that kind. Everything in one cell is first-order
   in the interval structure.

## 6. A cell as a relay between its setpoints

Let `E` be the eigen-bit of `ρ`, with probabilities `(1±r)/2`, and let `Z` be
the outcome of a `Z` measurement. Preparing eigenstate `e` and reading `Z`
gives the joint law `p(e,z) = λ_e |<z|e>|²`, and

`|<0|e_+>|² = (1+D/r)/2`.

So `Z` is `E` sent through a binary symmetric channel with flip probability

`ε = (1-D/r)/2 = (1-exp(-ℓ))/2`, `ℓ = ln(r/D) = s_a - s_b`,

where `s=-ln(1-h)` is the scale of [reference 3.4](../canon/reference.md) and
`ℓ` is the logarithmic span of Shannon seams §1 and of §14.2. The flip depends
on the span only. Under end-to-end composition the correlations `D/r` multiply
and the spans add.

In this joint law `H(E)=η(b)`, `H(Z)=η(a)`, `H(Z|E)=h₂(ε)`, which is §14.2's
`H_v`, and

`lost = H(Z|E) - H(E|Z)`:

the noise the relay adds, less the part of the eigen-bit that does not arrive.

`E` and `Z` are not jointly measurable on one copy when `d>0`. The joint law
describes a prepare-then-read protocol, not a simultaneous observation.

## 7. Several cells: the relational part

For `n` separately declared cells with joint state `Ω` in `S_(n,+)` (§13.5),
write `(a_i,b_i)` for the heights of the `i`-th marginal. Then

`n = Σ_i [1-η(a_i)] + Σ_i [η(a_i)-η(b_i)] + [Σ_i η(b_i) - S(Ω)] + S(Ω)`.

The third term is the total correlation `Σ_i S(ρ_i) - S(Ω) ≥ 0`. It is the
part of each cell's "absent" reading that is held in relations between cells.
The last term is what is absent from the whole.

Two cells, each with `D=3/5`, using the examples of §13.5–13.6:

| Joint state | Returned | Lost | Relational | Absent |
|---|---|---|---|---|
| `τ⊗τ` | 0.5561 | 0 | 0 | 1.4439 |
| `Ω_class` | 0.5561 | 0 | 0.7219 | 0.7219 |
| `Ω_ent` | 0.5561 | 0 | 1.4439 | 0 |
| Pure product `r=1`, before CZ | 0.5561 | 1.4439 | 0 | 0 |
| After CZ | 0.5561 | 0.4094 | 1.0344 | 0 |

The first three rows have identical cells. No one-cell reading separates
them, which restates §13.5: the local projections cannot recover joint
correlations.

**Couplings diagonal in the joint Z basis.** §13.6 shows these preserve every
local `D_i`. They are unitary, so they also preserve `S(Ω)`. Hence under any
such coupling

- returned is unchanged,
- absent-from-the-whole is unchanged,
- `lost + relational` is conserved.

From a product input the relational part starts at zero, so the coupling can
only move bits from lost to relational. The last two rows show one instance.
The ZZ term of the quantum-state workbench is a coupling of this kind.

With the cells placed in an order, the same chain-rule algebra as Shannon
seams §2 splits the relational part into nonnegative conditional mutual
informations `I(i;j | between)`, with von Neumann entropies and strong
subadditivity. That ordered split is not checked here.

## 8. What this does not settle

- **The definition of complexity.** `η` is one proposal. Other candidates in
  this lane are interaction order and departure.
- **Two uses of "cell".** Shannon seams puts variables at boundary heights and
  treats a cell as an interval between two of them. §13 assigns one qubit to
  each cell. Section 6 relates them for a single cell. Agreement for many
  cells is not shown.
- **Order across meridians.** The ordered split of the relational part needs
  a sequence of cells. One meridian supplies it; nothing here orders cells at
  different angles.
- **The interior field.** `Q` is not defined for `r<D` (§13.3), so the ledger
  covers exterior cells only.
- **The cost of the vertical reading.** Finite-sample error of the two-copy
  estimate, and its growth where the loss density is large, is not derived.
- **Evidence.** These are identities inside the completion. They do not show
  that the model explains any system.

## 9. Verification

`python3 -B 2031/check_setpoint_ledger.py` runs nine tests, stdlib only:
the three-way split and the §13.3 gap on 5,000 seeded cells; the edge cases
and the worked rows; the loss density by finite difference and quadrature;
additivity and the vanishing mixed difference; the relay law, its joint
entropies and its composition; the two-copy swap identity and the non-affine
example; the five two-cell rows; a two-cell family with known spectrum; and
the conservation of `lost + relational` under random ZZ couplings of product
inputs. Sampled tests support the derivations and are not proofs. Nothing here
is formalized in Lean.

The relative entropy of coherence is established mathematics
([Baumgratz, Cramer and Plenio](https://arxiv.org/abs/1311.0275)); the swap
identity and total correlation are standard. This note adds their organization
on the canon's height pair.
