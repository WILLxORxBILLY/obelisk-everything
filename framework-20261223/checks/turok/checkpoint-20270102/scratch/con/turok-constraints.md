# Does the sign clash remain when gravity's constraints are kept? An Obelisk algorithm run

Agent-written, 2026-12-26, for Billy. It continues `turok-einstein-term.md`.

**Labels:** **[Lean]** proved in Lean. **[computed]** a script here derives it. **[source]** a paper says it. **[my reading]** no source says it.

## The answer

1. **Yes, the clash remains. It changes form.**
2. **The constraints do not remove the stretch wave in Turok's theory.** They remove it only when the Weyl term is absent. With the Weyl term, the wave comes back as one part of the heavy spin-2 ghost, with the same minus sign.
3. **The graviton itself can have the right sign.** With the constraints kept, there is a window where ghost parity holds in the stretch part and the graviton has positive length. This softens my last result.
4. **The new price is distance.** Inside that window the ghost must be lighter than about the expansion rate of the universe. Then Newton's law fails at every distance we can test. So this world is not ours.

## 1. The setup

This is full quadratic gravity: the Einstein term M²R/2, the term R²/(6f₀²), and the Weyl term −C²/(2f₂²). C measures the distortion of shapes. Turok's theory is the limit where f₂ goes to zero, with f₀² = −12λ².

I derived the second-order action from the metric itself, and used every constraint equation. H is the expansion rate of a de Sitter world.

One quantity controls the rest, the **total Einstein coefficient**:

  E = M² + 8H²/f₀²

The first part is added by hand. The second is made by curvature.

## 2. What the waves do [computed]

| Wave | Mass squared | Sign of its length |
|---|---|---|
| Graviton | 0 | flat space: +. De Sitter: sign of m² |
| Spin-2 ghost | flat: f₂²M²/2. De Sitter: **m² = 2H² + f₂²E/2** | opposite to the graviton |
| Curvature wave | flat: f₀²M²/2 | flat: **+6M²** |
| **Stretch wave** (spin-0 part of the ghost) | same as the ghost | flat: **−6M²**. De Sitter: **sign of −E** |

- **No Weyl term:** the constraint fixes the stretch wave completely. Only the curvature wave is left.
- **With the Weyl term:** the constraint only links the two parts of the metric. A stretch wave with a minus sign is left over.
- **In Turok's limit** that wave becomes a pure stretch of flat space. So it is the same φ that his theory uses.

**Checks.** The flat masses agree with the published ones [source: arXiv:1403.4226, arXiv:1705.03896]. The same mass m² comes out of the spin-2 part and, on its own, out of the spin-0 part. The lengths stay constant in time in all nine cases that I ran.

Salvio and Strumia rewrite quadratic gravity as "conformal gravity plus two extra scalars with an SO(1,1) symmetry" [source: arXiv:1705.03896]. That is the same pair of fields that carries Turok's ghost parity.

## 3. In flat space the constraints do not help

In Turok's limit the spin-2 waves decouple [source: arXiv:2607.00096]. The stretch wave and the curvature wave remain, with real gravity's signs. The scattering result from my last report then applies: *stretch + curvature → curvature + curvature* has amplitude of size f₀²/2 at high energy. It changes the number of ghosts by one, so its probability is negative.

## 4. In de Sitter space the clash moves

Ghost parity in the stretch part needs E < 0. The mass formula then forces **m² < 2H²** [Lean: `ghost_parity_forces_light_ghost`].

This has a good side and a bad side.

**Good:** the graviton has the right sign as long as m² > 0. That holds when 2f₂² < |f₀²| [Lean: `window`]. So there is a real window with exact ghost parity in the stretch part and a healthy graviton. My last report said that ghost parity and the sign of real gravity exclude each other. With the constraints kept, that is true for the *stretch* wave, but not for the *graviton*.

**Bad:** a ghost cancels the graviton's pull at distances shorter than 1/m. That is why Newton's law needs a heavy ghost. In the window, 1/m is about the size of the horizon or larger. So Newton's law has no room anywhere inside the horizon. And the other way round: a ghost with m² ≥ 2H² excludes this ghost parity [Lean: `heavy_ghost_excludes_ghost_parity`].

**The size of the gap.** Tests of gravity exclude such extra waves below 0.05 eV [source: arXiv:1705.03896]. Ghost parity needs a mass near today's expansion rate, 1.4 × 10⁻³³ eV. The two differ by a factor of about **3 × 10³¹**.

## 5. The run (`Constraint.obl`, 13 judgments, all hold)

"Safe" here means: no negative probability from the stretch part.

| Judgment | Result |
|---|---|
| `covers([weyl], stretch)` | Determined: the Weyl term alone decides whether a stretch wave is left |
| `force(weyl, 1, safe)` | **Both** (`flat_full`: no, `ds_turok`: yes) |
| `force(change(weyl, room), 1, safe)` | **Isn't**: Weyl term plus room for Newton's law is never safe |
| `force(change(weyl, total), 1, safe)` | **Isn't**: Weyl term plus positive E is never safe |
| `covers([total], safe)` | **Collision (`no_weyl`, `flat_full`)** |
| `covers([weyl, total], safe)` | Determined |

Controls: 12 of 12 wrong verdicts were caught. The evaluator is mine, written from the record's dictionary.

## 6. Report

**1. What is forced.** With the Weyl term, a stretch wave always survives the constraints. Its sign is opposite to E. Ghost parity in the stretch part needs E < 0, and so a ghost with m² < 2H².

**2. What is supplied.** The Weyl term. The limit of small f₂. A world that is exactly flat or exactly de Sitter. The de Sitter world must also have no scale put in by hand.

**3. Minimum repair: one answer.** Given that the Weyl term is there, "is E positive?" decides all the worlds.

**4. Next irreducible reduction.** Only the stretch part has been tested for ghost parity. The ghost also has spin-1 and spin-2 parts, and these have negative length in the window. **Is there a ghost parity that pairs the graviton with its spin-2 ghost?**

## 7. What this means for Turok [my reading]

- **Three things cannot all hold at once** in this theory: the Weyl term, this ghost parity, and Newton's law inside the horizon.
- Dropping the Weyl term removes the ghost. But then the theory loses the property that made it attractive, which is that its infinities can be controlled.
- Ghost parity may still describe a world with no scale of its own, such as the very early universe. There, a ghost as light as the expansion rate is not a contradiction.
- For today's world his programme needs something new: a scale that the theory makes by itself, together with a ghost parity that fits the new vacuum. Bateman and Turok expect such a scale at strong coupling. I cannot test that with these tools.

## 8. Scope

- **Lean:** the logic from ghost parity to a light ghost, and the window. The mass formula goes in as a definition. It is derived by script, not in Lean.
- **Computed:** lowest-order waves only, in flat space and in exact de Sitter space.
- **Taken from papers:** that the spin-2 waves decouple in Turok's limit, and the 0.05 eV bound. That a ghost cancels gravity at short distance is standard and was not rederived.
- For the `ds_heavy` world, "not safe" rests on E > 0, and on the published result that a heavy spin-2 ghost gets a complex pair [source: arXiv:2611.10128].
- **Not tested:** ghost parity for the spin-1 and spin-2 parts, strong coupling, matter, and a slowly changing expansion rate.
- I did not do a full search for earlier work on this exact clash.

## Files

| File | What it is |
|---|---|
| `Constraint.obl`, `run_obl.py`, `obl.log` | the run |
| `geom.py`, `derive.py` | the second-order action, from the metric |
| `modes.py`, `scalars.py`, `desitter.py`, `*.log` | masses, lengths and the de Sitter cases |
| `Constraint.lean` | 4 theorems, no `sorry`; needs `OneWay.lean`, `PushLink.lean` and `GhostParity.lean`. `leanchecker` and `nanoda` both accept it |

To rerun: `python3 derive.py scalar`, `python3 derive.py tensor`, then `modes.py`, `scalars.py` and `desitter.py`.
