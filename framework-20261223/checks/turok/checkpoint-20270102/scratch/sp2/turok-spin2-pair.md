# Can a ghost parity pair the graviton with its spin-2 ghost? An Obelisk algorithm run

Agent-written, 2026-12-26, for Billy. It continues `turok-constraints.md`.

**Labels:** **[Lean]** proved in Lean. **[computed]** a script here computes it. **[source]** a paper says it. **[argued]** a short argument, not checked by machine. **[my reading]** no source says it.

## The answer

1. **No, not one that respects de Sitter symmetry.** There is only one candidate: plus for the graviton, minus for its ghost. Interactions break it.
2. **What breaks it is one process: three ghosts together.** Its strength is not zero, and it cannot be set to zero while gravity acts.
3. **So Turok's ghost parity works only where gravitons are absent.** That is exactly the limit he uses.
4. **One way out is still open.** The result needs detectors that can tell ghosts from gravitons. If nothing could ever tell them apart, I cannot decide it.

## 1. The setup

In Turok's limit the spin-2 part of gravity is the Weyl term alone, which is called conformal gravity. In de Sitter space it has two kinds of wave:

- **G**, the ordinary graviton.
- **P**, its ghost, with mass squared 2H². The literature calls it "partially massless". Its length has the opposite sign to the graviton's [source: arXiv:1406.2335].

**Why there is only one candidate [argued].** G and P are two different, unsplittable families under de Sitter symmetry. A ghost parity that respects the symmetry must give each family one sign. It must also make all lengths positive. That leaves G → +G and P → −P.

This candidate is exact only if no process has an **odd number of P waves**.

## 2. The four three-wave couplings [computed]

I computed them straight from the Weyl term, with no input from the literature.

| Waves | Number of ghosts | Result |
|---|---|---|
| G G G | 0 | not zero |
| **G G P** | 1 | **zero** (below 4 × 10⁻¹⁵ in 60 random cases) |
| G P P | 2 | not zero |
| **P P P** | 3 | **not zero** |

The P P P coupling has an exact form:

  2 · tr(e₁e₂e₃) · [ 1 − (s₁k₁ + s₂k₂ + s₃k₃)² / (k₁+k₂+k₃)² ]

Here k is the size of each momentum, e is the wave's shape, and s = ±1 is its handedness. It vanishes when all three waves have the same handedness, and not otherwise. I fitted the form to a few cases, then tested it on 60 random ones. The largest error was 3 × 10⁻¹⁵.

**Checks**
- **G G G** gives the published three-graviton shape of Einstein's theory, with the same constant in all 15 cases. Maldacena showed why it must: on these waves, conformal gravity acts like Einstein's gravity [source: arXiv:1105.5632].
- **P P P is not a boundary effect.** The only local term of the right size is tr(e₁e₂e₃) times a constant. The ratio is not constant, so P P P is a real coupling.

**It cannot be tuned away.** Joung, Li and Taronna show that symmetry fixes the P P P strength λ. For a ghost P, conformal gravity is the result, and the coupling is real. For a P with *positive* length they find λ² + 8πG = 0. That needs an imaginary coupling, unless gravity is switched off [source: arXiv:1406.2335].

## 3. From a broken parity to negative probability

**Theorem [Lean: `resolved_ghosts_need_exact_parity`].** Suppose detectors can tell ghosts from normal states, and nothing has negative probability. Then no process turns a normal state into a ghost state. The parity must be exact.

P P P is such a process: it takes "no ghosts" to "three ghosts". So its probability is negative. [Lean for finite systems, argued for the field.]

**How strong is it?** The strength is that of gravity itself: λ² has the size of 8πG. As gravitons decouple, it fades to zero.

## 4. What if ghosts cannot be told apart? [argued]

This is Turok's own situation in flat space, where his one-way rule gives the protection. For the spin-2 part I checked whether that rule can apply.

- Between two and four waves, the breaking terms push only one way, or not at all.
- From **five waves** on, some must push the other way. The reason is that Einstein's gravity has nonzero five-graviton scattering, and it sits inside the Weyl term.

So the one-way rule gives no protection. That does not prove that it fails. The answer here is **Unknown**.

## 5. The run (`Spin2.obl`, 9 judgments, all hold)

| Judgment | Result |
|---|---|
| `covers([spin2], safe)` | **Collision (`free_gravitons`, `coupled_gravitons`)** |
| `force(spin2, 1, safe)` | **Both**: gravitons alone do not decide it |
| `force(coupled, 1, safe)` | **Isn't** |
| `force(coupled, 0, safe)` | **Is** |
| `force(change(coupled, exact), 1, safe)` | **Neither**: no world has interacting gravitons *and* an exact ghost parity |
| `covers([coupled], safe)` | Determined |

Controls: 9 of 9 wrong verdicts were caught. The evaluator is mine, written from the record's dictionary.

## 6. Report

**1. What is forced.** Interacting gravitons bring the three-ghost process with them. No de Sitter ghost parity survives it.

**2. What is supplied.** De Sitter symmetry for the ghost parity. Turok's limit, where the ghost has m² = 2H². Detectors that can tell G from P.

**3. Minimum repair: one answer.** "Do the gravitons interact?" It decides all three worlds.

**4. Next irreducible reduction.** Can any real detector fail to tell a graviton from its ghost at every scale, and is the theory then safe?

## 7. The whole chain so far [my reading]

| World | Ghost parity |
|---|---|
| Turok's theory: stretch waves, flat space, no scale | works, at the lowest order they proved |
| Any mass split, once the field interacts | fails |
| Einstein term added by hand | fails |
| Einstein term made by curvature, stretch part | works, but the ghost is too light for Newton's law |
| The same world with interacting gravitons | **fails, if ghosts can be told apart** |

So ghost parity protects the *stretch* part of gravity, in a world with no scale of its own. I found no way to extend it to gravity as a whole. The two doors that I could not close are strong coupling, and ghosts that no detector can tell from gravitons.

## 8. Scope

- **Computed:** three-wave couplings of the helicity-2 waves, in exact de Sitter space. The ghost's helicity-1 waves were not computed.
- **Lean:** the step from a resolved ghost to exact parity, for finite systems.
- **Not covered:** a ghost parity that breaks de Sitter symmetry, when detectors cannot tell ghosts apart. For detectors that can, the Lean theorem covers every ghost parity.
- The ghost mass moves slightly away from 2H² when f₂ is small but not zero. I expect the coupling to change only slightly. I did not compute that.
- The three-ghost coupling itself is known in the literature. I did not find the closed form in the papers I read, and I did not do a full search.

## Files

| File | What it is |
|---|---|
| `Spin2.obl`, `run_obl.py`, `obl.log` | the run |
| `cubic.py`, `cubic.log` | the couplings, from the action |
| `checks.py`, `checks.log` | the boundary-term test and the closed form |
| `Resolved.lean` | 2 theorems, no `sorry`; needs the four earlier Lean files. `leanchecker` and `nanoda` accept it |
