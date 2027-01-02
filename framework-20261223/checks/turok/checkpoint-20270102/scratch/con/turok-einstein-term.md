# Can ghost parity survive the Einstein term? An Obelisk algorithm run

Agent-written, 2026-12-26, for Billy. It continues `turok-push-obelisk-run.md`.

**Labels:** **[Lean]** proved in Lean. **[computed]** a script here computes it. **[source]** a paper says it. **[my reading]** no source says it.

## The answer

1. **Not if the term is added by hand.** In a real spacetime, with an Einstein term added, no ghost parity exists. Both signs of the term fail.
2. **Yes, if curvature makes the term.** In an expanding de Sitter world, Turok's theory makes its own Einstein term, and ghost parity is exact there.
3. **But that term has the wrong sign.** Ghost parity and the sign of real gravity exclude each other in this theory. This is the hard result of the run.
4. **Limit of the result.** All this is for the stretched-flat part of gravity only. Full gravity has more parts, and they could change it.

**Update, same day:** with the constraints kept, point 3 holds for the stretch wave but not for the graviton. See `turok-constraints.md`.

## 0. The setup

Write the metric as φ² times flat space. Give φ a partner field ψ. Turok's theory with an Einstein term b is then [computed, exact]

  (1/λ²) · [ ∂φ·∂ψ + ½ φ²(ψ − bφ/2)² ]

A stretch makes φ larger and ψ smaller by the same factor. Give φ charge +1 and ψ charge −1. Ghost parity swaps φ and ψ.

- Turok's own term ½φ²ψ² has charge 0, and the swap leaves it unchanged.
- The Einstein term adds φ³ψ and φ⁴, with charges **+2 and +4**. A cosmological term also has charge +4.
- Switching on the metric (φ = 1 + small waves) removes powers of φ. That adds charges **below zero**.

## 1. The one-way rule

**Theorem [Lean: `one_way_breaking_is_safe`].** Ghost parity may be broken. If every breaking term has charge on the *same side* of zero, nothing built from these processes has negative probability.

Why: a process and its reverse carry the same charge. So the product of two breaking terms cannot get back to zero, and only charge zero shows up in a probability. Breaking terms on *both* sides can cancel, and then the damage shows.

Bateman and Turok use this rule in their own case. Their proof says that no "positively charged operators" occur, so the negatively charged ones "cannot contribute to the trace" [source: arXiv:2607.00096]. What I add is the general rule, and that the Einstein term breaks it.

## 2. Eight worlds [computed]

I built one normal and one ghost oscillator with this potential, cut at 2, 3 and 4 quanta. For each world I looked for a negative probability among everything that can be built from the free energy and the interaction.

| World | Pushes up / down | Safe? |
|---|---|---|
| `empty`: no metric, Einstein term | up only | yes |
| `flat`: metric, no Einstein term (Turok) | down only | yes |
| `flat_up`, `flat_down`: metric and Einstein term, both signs | both | **no** |
| `de_sitter`: curvature positive, nothing added | both, but balanced | **yes** |
| `anti_de_sitter`: curvature negative | both | **no** |
| `de_sitter_plus`, `de_sitter_minus`: Einstein term added too | both | **no** |

`backgrounds.py` gives these results. A second de Sitter case, with another curvature, is also safe.

**It also shows in plain scattering.** Take b > 0 in flat space. The process *ghost + normal → ghost + ghost* has amplitude about −6λ² at high energy, which is not zero. The number of ghosts changes by one, so its probability is negative. This comes at a lower order than the decay in my last report. To see it, a detector must tell the two masses apart.

**A small term does small damage.** For fixed processes the most negative probability falls about as b² [computed]. The size depends only on b times the metric squared, which is the ghost's mass squared. So high-energy experiments of short duration do not see it.

## 3. Why de Sitter works

In de Sitter space the partner is a fixed multiple of the metric field: ψ = ρφ, with ρ = 2H², where H is the expansion rate. So a stretched swap, φ → ψ/ρ and ψ → ρφ, leaves the potential *and* the world unchanged [Lean: `constant_curvature_has_swap`]. Ghost parity is exact there.

If I expand Turok's term around this curvature, an Einstein term appears by itself, with b = 2ρ, together with the matching cosmological term [computed]. It is not added. It is the same term, seen from a curved world.

A term added by hand has no such swap. If a swap leaves the potential unchanged, then the added Einstein term and the added cosmological term are both zero [Lean: `swap_forces_no_einstein`].

## 4. The sign problem

**Theorem [Lean: `swap_is_ghost_parity_iff`].** The stretched swap makes all lengths positive exactly when ρ/λ² > 0.

The Einstein term made by curvature is (ρ/λ²)(∂φ)². Real gravity has −3M²(∂φ)², where M is the Planck mass. **So ghost parity needs a plus where real gravity has a minus.**

The same clash is in the literature, seen from another side:

- The published running of quadratic gravity, put in Turok's variables, is −10λ⁴ for λ². That equals Turok's own result exactly [computed]. So the two theories do match.
- In those papers, the coupling fades at high energy only for one sign, and that sign "leads to a tachyonic instability" once the real Einstein term is present [source: arXiv:1705.03896, arXiv:1403.4226].
- Boyle, Turok and Vaibhav choose the *other* sign, "to avoid tachyons" [source: arXiv:2609.11750].

So the sign that gives Turok's good high-energy behaviour is not the sign that lives with real gravity's Einstein term.

## 5. The run (`Einstein.obl`, 11 judgments, all hold)

| Judgment | Result |
|---|---|
| `covers([added], safe)` | **Collision (`empty`, `flat_up`)** |
| `force(change(metric, added), 1, safe)` | **Isn't**: spacetime plus an added term is never safe here |
| `covers([metric, total], safe)` | **Collision (`flat_up`, `de_sitter`)**: having an Einstein term does not decide it. Where it comes from does |
| `force(change(up, down), 0, safe)` | **Is**: one-way breaking is safe |
| `covers([up, down], safe)` | **Collision (`flat_up`, `de_sitter`)** |
| `covers([up, down, balanced], safe)` | Determined |

Controls: 8 of 8 wrong verdicts were caught. The evaluator is mine, written from the record's dictionary.

## 6. Report

**1. What is forced.** One-way breaking is safe. An added Einstein term in a real spacetime is not. Curvature that keeps ghost parity makes an Einstein term with the opposite sign to real gravity.

**2. What is supplied.** Only the stretched-flat part of the metric is kept. The process family contains both the free energy and the interaction. The worlds are cut at a few quanta.

**3. Minimum repair: one answer.** "Does a positive swap leave the whole world unchanged?" With the two push directions, it decides all eight worlds.

**4. Next irreducible reduction.** Real gravity also has the spin-2 waves and the constraints. In ordinary gravity the constraints remove the stretch wave completely, so its minus sign does no harm. **Does the sign clash remain when the constraints are kept?**

## 7. What this means for Turok [my reading]

- Ghost parity is a property of a world with **no fixed scale**. Any scale put in by hand breaks it both ways.
- A scale that the theory makes by itself can be safe. Bateman and Turok expect this: they expect a mass gap and a nonzero average of (∂φ)² at low energy, in their field ϕ. My result gives a test for it: the scale must come with a swap that leaves the new vacuum unchanged.
- If the Einstein term came only from curvature, the coupling would have to be tiny. For the measured expansion rate and Planck mass, λ² ≈ 2 × 10⁻¹²¹. This compares sizes only. The sign is still wrong.

## 8. Scope

- **Lean:** the one-way rule and the sign theorem, for finite systems. The swap theorem holds for all real values of the fields.
- **Computed:** the eight worlds, for one pair of oscillators at 2, 3 and 4 quanta. This is evidence, not a proof, for a field.
- **Not tested:** full gravity, spin-2 waves, constraints, strong coupling, and particle detectors in de Sitter space.
- `swap_forces_no_einstein` rules out simple swaps of the two fields. In flat space other kinds of ghost parity also fail, at the lowest order that shows it: for b > 0 by the negative scattering process, for b < 0 by the growing waves.
- I did not do a full search for earlier work on the sign clash.

## 9. Corrections to `turok-push-obelisk-run.md`

- It said I had not settled the sign of the Einstein term. It is settled now: with Turok's sign, real gravity gives b < 0, the case with growing long waves.
- Its formula 1/λ² = 5 ln(Q²/Λ²) uses the paper's units, where λ is divided by 4π. In the units of the decay rates it is 1/λ² = 5 ln(Q²/Λ²)/(16π²). No conclusion changes.

## Files

| File | What it is |
|---|---|
| `Einstein.obl`, `run_obl.py`, `obl.log` | the run |
| `one_way.py`, `backgrounds.py`, `scaling.py`, `tree.py`, `*.log` | the worlds, the size of the damage, the scattering amplitudes |
| `OneWay.lean` | 18 theorems, no `sorry`; needs `PushLink.lean` and `GhostParity.lean`. `leanchecker` passes, and `nanoda` accepts the four main results and 39,712 declarations in all |
