# P — Physics: `polarized`, and how the twelve tags relate

Researcher field: physics. Date 2026-11-27. Written to the contract in `BRIEF.md`.

## How to read the marks

- `[read: KEY]` — I read the passage itself in the source named by KEY (list below).
- `[abstract: KEY]` — I read only the abstract.
- `[derived]` — a short step of my own from facts marked `[read]`; the step is shown.
- `[memory]` — from memory, not checked today. Not to be taken as fact.
- `[mapping]` — the physics fact is sourced, but treating it as the counterpart of a tag is my reading.

Wikipedia articles were read as plain-text extracts through the API. arXiv papers were read as
full-text HTML renderings (ar5iv). No primary paper older than 2005 was read; see `## Not read`.

### Source keys

Wikipedia (`https://en.wikipedia.org/wiki/<Title>`):
W-Pol `Polarization_(waves)` · W-Unpol `Unpolarized_light` · W-Polzr `Polarizer` · W-Jones `Jones_calculus` ·
W-Stokes `Stokes_parameters` · W-Mueller `Mueller_calculus` · W-Coh `Coherence_(physics)` · W-DM `Density_matrix` ·
W-Bloch `Bloch_sphere` · W-Biref `Birefringence` · W-OptRot `Optical_rotation` · W-CD `Circular_dichroism` ·
W-CircPol `Circular_polarization` · W-OptAx `Optical_axis` · W-Parax `Paraxial_approximation` · W-Coax `Coaxial` ·
W-Card `Cardinal_point_(optics)` · W-Hel `Helicity_(particle_physics)` · W-Chir `Chirality_(physics)` ·
W-Wu `Wu_experiment` · W-NW `Newton–Wigner_localization` · W-Wig `Wigner's_classification` ·
W-Irrep `Irreducible_representation` · W-VP `Vacuum_polarization` · W-CC `Coupling_constant` ·
W-AF `Asymptotic_freedom` · W-WT `Ward–Takahashi_identity` · W-Ren `Renormalization` ·
W-RG `Renormalization_group` · W-EFT `Effective_field_theory` · W-PD `Polarization_density` ·
W-Pzb `Polarizability` · W-EDM `Electric_dipole_moment` · W-Diel `Dielectric` · W-FE `Ferroelectricity` ·
W-SSB `Spontaneous_symmetry_breaking` · W-PT `Phase_transition` · W-TFIM `Transverse-field_Ising_model` ·
W-KW `Kramers–Wannier_duality` · W-Hyst `Hysteresis` · W-Rem `Remanence` · W-SpinPol `Spin_polarization` ·
W-QEC `Quantum_error_correction` · W-AL `Anderson_localization` · W-Ptr `Pointer_state` ·
W-Curie `Curie's_principle` · W-MW `Mermin–Wagner_theorem` · W-Geo `Geometric_phase`

Papers and encyclopedia entries:
- SHAO — Shu-Heng Shao, TASI lectures on non-invertible symmetries, https://arxiv.org/abs/2308.00747 (read §2.4, §3.1, §3.3, §6 footnote).
- SSS — Seiberg, Seifnashri, Shao, non-invertible symmetries on a tensor-product Hilbert space, https://arxiv.org/abs/2401.12281 (read the phase-diagram passage, eq. 2.54–2.55, and the constraint argument; abstract not read).
- BB09 — Bialynicki-Birula and Bialynicka-Birula, "Why photons cannot be sharply localized", https://arxiv.org/abs/0903.3712 (read abstract, §I, §II).
- BB05 — Bialynicki-Birula, "Photon wave function" (review), https://arxiv.org/abs/quant-ph/0508202 (read §1, §8).
- PCT — Eberly, Qian, Vamivakas, "Polarization Coherence Theorem", https://arxiv.org/abs/1712.10046 (read in full; it is short).
- PCT-X — experimental test of the same theorem, https://arxiv.org/abs/1901.05151 (abstract only).
- WOLF — E. Wolf, "Unified theory of coherence and polarization of random electromagnetic beams", Phys. Lett. A 312 (2003), https://doi.org/10.1016/s0375-9601(03)00684-4 (abstract only, through OpenAlex).
- LU — Lu and Chipman, "Interpretation of Mueller matrices based on polar decomposition" (1996), https://doi.org/10.1364/josaa.13.001106 (abstract only).
- SEP-QFT — Stanford Encyclopedia, "Quantum Field Theory", https://plato.stanford.edu/entries/quantum-field-theory/ (read §1 and the effective-field-theory passage).

---

## Polarized in this field

Physics has not one sense but at least nine. They share a word and a picture (something picks a
direction). They do not share a definition. Each is given with its source, its edges, and how it
bears on the meaning in the brief: "having one definite direction, or one handedness, about an
axis, so that how far a given system takes it up depends on how it is aligned with that system."

### S1. Polarization of a transverse wave (optics)

**Definition.** A property of transverse waves that gives the geometrical orientation of the
oscillation. A transverse wave oscillates at right angles to its direction of travel. A
longitudinal wave (sound in a gas) oscillates along its direction of travel and has no
polarization `[read: W-Pol]`. For light the "polarization direction" is by convention the
direction of the electric field `[read: W-Pol]`.

**Kinds.** Linear: the field keeps to one line. Circular: the field rotates about the direction
of travel at a constant rate, in a right-hand or a left-hand sense. Elliptical: the general case
`[read: W-Pol]`. A fully polarized wave is written as a Jones vector: two complex numbers, the
amplitude and phase of two perpendicular field components. Multiplying a Jones vector by a
complex number of size one gives the same polarization state `[read: W-Pol]`. So a polarization
state is a ray in a two-dimensional complex space, not a vector.

**Who.** The Jones calculus: R. Clark Jones, 1941 `[read: W-Jones]`. Stokes parameters: G. G.
Stokes, given as 1852 in one article and 1851 in another `[read: W-Unpol, W-Stokes]`. Mueller
matrices: Hans Mueller 1943, first used by Paul Soleillet 1929 `[read: W-Mueller, W-Unpol]`.
The word "polarisation" itself: Malus, about 1811, by analogy with magnetic poles `[memory]`.

**The space of states is projective.** Pure polarization states map to the surface of the
Poincaré sphere. Opposite points are orthogonal states. The overlap of two states depends only on
their distance along the sphere `[read: W-Unpol]`. The same sphere in quantum theory is the Bloch
sphere, which is the complex projective line: pure states are "rays in a projective Hilbert
space" `[read: W-Bloch]`. Partly polarized states lie inside the sphere. The degree of
polarization is the length of the vector from the centre. Unpolarized light is the centre
`[read: W-Pol, W-Coh]`.

**Edges.**
1. *It needs a propagation axis.* The Jones description fixes the direction of travel as z and
   allows only x and y components `[read: W-Pol]`. The coordinate frame keeps one freedom:
   rotation about the propagation direction `[read: W-Pol]`.
2. *It needs the wave to be close to one axis.* The four Stokes parameters describe the
   polarization of a paraxial wave only, not a general non-paraxial wave `[read: W-Unpol]`. A
   paraxial ray makes a small angle to the optical axis and stays close to it `[read: W-Parax]`.
   In a tight focus the plane-wave picture fails and field components along the direction of
   travel appear `[read: W-Pol]`.
3. *Linear polarization is a line, not an arrow.* A polarization ellipse turned by 180° is the
   same state `[read: W-Unpol]`. So "one definite direction" here means an unheaded line.
4. *Handedness labels are a convention.* Two opposing historical conventions exist for which
   circular polarization is called right-handed; they differ by whether one looks from the source
   or toward it `[read: W-CircPol]`. One paper read today calls positive helicity left-handed
   `[read: BB09]`. The sign of the Stokes V component has the same ambiguity `[read: W-Stokes]`.
5. *The direction is not conserved under harmless operations.* A lossless birefringent plate can
   turn any pure polarization state into any other `[read: W-Jones]`. What a lossless element
   cannot change is the degree of polarization `[derived]` (a unitary map keeps the eigenvalues of
   the coherency matrix; the degree is fixed by them, PCT eq. 7).

**Bears on the tag.** Supports: the state space is literally projective, and the two species the
founder named (direction, handedness) are both points of one sphere. Cuts: the direction is
changed freely by reversible elements, so in optics only the *degree* is intrinsic to the beam;
the *direction* has meaning only against a second thing.

### S2. Polarizer, and Malus's law

**Definition.** A polarizer passes one polarization and blocks the orthogonal one. Its Jones
matrix is a projection onto a one-dimensional subspace `[read: W-Jones]`. Malus's law: a perfect
polarizer in a polarized beam passes the fraction cos²θ, with θ the angle between the beam's
polarization and the polarizer's axis. Unpolarized light passes at one half whatever the
orientation `[read: W-Polzr, W-DM]`.

**Head agent's finding checked:** confirmed as stated `[read: W-Polzr]`.

**Extension.** For partly polarized light of degree P the passed fraction is
½(1 + P cos 2θ) `[derived]`: the unpolarized share (1 − P) gives one half, the polarized share P
gives cos²θ (decomposition `[read: W-Unpol]`, law `[read: W-Polzr]`). So the *depth* of the
dependence on alignment is exactly P. At P = 0 there is no dependence at all.

**Edges.** A projection has no inverse: what the polarizer blocked cannot be recovered from what
it passed. A polarizer also *makes* polarized light out of unpolarized light `[read: W-Unpol]`.
Real polarizers leak; the leak ratio runs from about 1:500 to 1:10⁶ `[read: W-Polzr]`.

**Bears on the tag.** Supports the second half of the meaning exactly: uptake by a given system
is a function of alignment, and the function is known. Cuts: the polarizer is a property of the
*system*, and the system can impose polarization on something that had none.

### S3. Polarized against unpolarized: pure against mixed

**Definition.** A fully polarized beam is a pure state; it has a Jones vector. Unpolarized light
cannot be written as any single polarization state. It is a statistical mixture, with density
operator one half times the identity `[read: W-DM]`. Points on the sphere's surface are pure;
points inside are mixed; purity equals one exactly when the vector has length one
`[read: W-Bloch]`.

**Edge: a mixture has no unique parts.** Half right-circular plus half left-circular, and half
horizontal plus half vertical, are "completely indistinguishable" by experiment and count as the
same state `[read: W-DM]`. So unpolarized light has no fact about which polarized pieces it is
made of.

**Edge: polarization is a two-party property.** The theorem paper says so in those words and
shows the degree of polarization can be computed for any pair of orthogonal modes, not only spin
`[read: PCT]`.

### S4. Polarization and coherence

**Definitions.** Coherence is the correlation between field values at *different* space-time
points; polarization is the correlation between *orthogonal field components at one* point
`[abstract: PCT-X]`. The coherency matrix holds the second-order correlations of the two
components; the degree of polarization is the share of the intensity in its fully polarized part
`[read: W-Unpol]`. Wolf's unified theory derives the degree of polarization, the degree of
coherence and the spectrum of a beam from one object and shows each can change on propagation
`[abstract: WOLF]`.

**The theorem.** For two orthogonal components with visibility V (how well they interfere) and
distinguishability D (how unequal their intensities are): P² = V² + D². Without polarization the
known bound is V² + D² ≤ 1 `[read: PCT]`.

**Edge.** V and D each depend on which pair of components is chosen. P does not. A beam with all
its light in one component has D = 1, V = 0, P = 1. Seen in a basis turned by 45° the same beam
has D = 0, V = 1, P = 1 `[derived]` from the theorem.

### S5. Photon polarization, helicity, chirality

**Definitions.** Helicity is the projection of spin onto the direction of momentum; its sign is
"left" or "right". It is a constant of the motion. It is not the same for all observers: for a
massive particle an observer moving faster than the particle sees the sign reversed
`[read: W-Hel]`. Chirality is which of two representations of the Poincaré group the particle
transforms in. It is the same for all observers. It is *not* a constant of the motion for a
massive particle: a left-chiral massive spinor turns into a right-chiral one over time
`[read: W-Chir]`. For massless particles the two coincide `[read: W-Hel, W-Chir]`. A photon has
helicity +1 or −1; the value 0 is absent `[read: W-Hel]`. Circular polarization of a wave is one
photon helicity; linear polarization is an equal superposition of the two `[read: W-Pol]`.

**Head agent's finding checked:** confirmed, with one sharpening. Helicity "commutes with the
Hamiltonian" and is frame-dependent `[read: W-Hel]` — for *massive* particles. For massless ones
it is frame-independent.

**Edges.** A particle at rest has no direction of momentum and so no helicity `[derived]` from
the definition. For anything with mass, no single handedness is both lasting and agreed by all
observers `[read: W-Hel, W-Chir]`.

### S6. Parity violation: a system that takes up one handedness

**Definition.** Only left-chiral fermions and right-chiral antifermions take part in the charged
weak interaction. The coupling is proportional to the projection operator ½(1 − γ5)
`[read: W-Chir]`. Wu's 1956 experiment showed the weak interaction violates mirror symmetry, and
so gave a way to define left and right by operation `[read: W-Wu]`. The cobalt nuclei had to be
aligned by a "polarizing field" and kept cold; randomly oriented nuclei would emit equally in
every direction `[read: W-Wu]`.

**Head agent's finding checked:** confirmed `[read: W-Chir]`.

**Extension.** A massive particle of one helicity contains both chiralities, in a ratio set by
its mass `[read: W-Hel]`. So the weak interaction's uptake of a given particle is graded by
alignment, not all-or-nothing `[derived]`.

**Bears on the tag.** This is the closest thing in physics to the founder's sentence. One
particular system (the weak force) acts through a projector onto one handedness. The other three
forces do not `[read: W-Chir]`. Cuts: the handedness the weak force reads (chirality) is not the
one that is conserved (helicity), except at zero mass.

### S7. Polarization of matter

Three different things carry the word.

- **Induced polarization.** A dielectric in a field gains dipole moment per unit volume. In most
  materials it is proportional to the field `[read: W-PD, W-FE]`. *Polarizability* is the tendency
  to acquire a dipole moment in proportion to the applied field `[read: W-Pzb]`. It is a response,
  not a state. "Polarizable" is not "polarized."
- **Permanent dipole (polar molecule).** Water has a dipole moment with no field applied
  `[read: W-Diel]`. In a field its energy is U = −p·E and the torque p × E turns it toward the
  field. Energy is lowest parallel, highest antiparallel, zero at right angles `[read: W-EDM]`.
- **Spontaneous polarization (ferroelectric, ferromagnet).** A nonzero polarization with no
  applied field, reversible by a strong enough opposite field, dependent on history, existing only
  below a transition temperature. First observed by Valasek in 1920 in Rochelle salt
  `[read: W-FE]`.

**Edge.** The dipole law goes as cos θ and tells head from tail. Malus's law goes as cos²θ and
does not. The first is an arrow; the second is a line `[derived]` from `[read: W-EDM, W-Polzr]`.

**Bears on the tag.** The polar molecule supports the meaning directly: one definite direction,
and energy of uptake set by alignment. Cuts: the field also *turns* the dipole. In matter the
system commonly produces the alignment it then rewards.

### S8. Order as polarization: symmetry breaking and the Ising model

**Definitions.** Spontaneous symmetry breaking: the laws have a symmetry that the lowest-energy
state lacks `[read: W-SSB]`. An order parameter is zero in one phase and nonzero in the other;
for a ferromagnet it is the net magnetization `[read: W-PT]`. In the quantum Ising chain
H = −Σ Z Z − g Σ X: for |g| < 1 the ground state breaks the spin-flip symmetry and is two-fold
degenerate (at g = 0, all spins up or all spins down along z); for |g| > 1 the ground state is
unique and keeps the symmetry (at g = ∞, every spin along +x) `[read: W-TFIM, SHAO §3.3]`.

**Edges.**
1. Spontaneous symmetry breaking cannot happen in a finite quantum system `[read: W-SSB]`. It is
   a property of infinitely many coupled units, not of one.
2. A continuous symmetry cannot break spontaneously at finite temperature in two dimensions or
   fewer with short-range forces `[read: W-MW]`.
3. *Both* limiting ground states are fully aligned product states. One is aligned along z by its
   own interactions, with two choices. The other is aligned along x by the applied field, with
   one choice `[read: W-TFIM]`. "Ordered" does not mean "aligned"; it means *aligned by itself,
   with a choice made*.

### S9. Vacuum polarization

**Definition.** A charge rearranges the virtual electron–positron pairs around it; they partly
screen it. "Charge renormalization in QED is vacuum polarization." The effect depends on the
momentum transferred, so the effective fine-structure constant depends on scale `[read: W-VP]`.
First discussed by Dirac and Heisenberg 1934; computed to first order by Serber and Uehling 1935
`[read: W-VP]`.

**Edge.** Here it is the *surroundings* that are polarized, by the object. The object's own
parameter then runs.

---

### The four things the head agent asked to have tested

**(a) "Polarized = pure, unpolarized = maximally mixed, so polarized presupposes coherence."**
First half: true `[read: W-DM, W-Bloch, W-Unpol]`. Second half: true for one kind of coherence
only. The kind is *same-point mutual coherence between two orthogonal components of the one
beam* — a fixed amplitude ratio and phase between them. It is *not* temporal or spatial coherence
(correlation between different times or places) `[abstract: PCT-X]`. The exact statement is
P² = V² + D² `[read: PCT]`: full polarization means that whatever is not carried by imbalance
between the two components is carried by their mutual coherence, in every basis.
Consequence for the tags. The stated meaning of `coherent` is "the parts of the expression fit
each other; implies nothing bigger than itself." The optics counterpart of *that* is purity of
the two-component state, and it is the radial coordinate of polarization: the distance from the
centre of the sphere. So in physics this is a real dependence, not a shared word: no direction
exists at the centre, and Malus dependence has depth P `[derived]`. `polarized` = `coherent` in
this internal sense *plus* a direction. It is independent of the other coherence: lamp light
through a polarizer is fully polarized and has almost no temporal coherence `[memory]`.

**(b) "Polarization is defined only transverse to a propagation axis, so polarized presupposes an
axis."** True for S1 and S5 `[read: W-Pol, W-Hel]`. A two-number polarization state further needs
the wave to be paraxial, that is, all of it near one axis `[read: W-Unpol, W-Parax]`. False for
S7 and S8: a dipole or a magnetization is itself the axis and needs none beforehand
`[read: W-EDM]`. Does it make `polarized` depend on `coaxial`? In physics "coaxial" means several
things sharing one axis `[read: W-Coax]`. A beam with one polarization state is a bundle of plane
waves that share, nearly, one axis. So for a *beam*, yes: a single polarization state presupposes
that its parts are near-coaxial. For a single plane wave or a single dipole, no: it presupposes an
axis, which is weaker than things sharing one. See also relation R9, which runs the other way.

**(c) "Vacuum polarization is the mechanism behind running couplings."** True in QED
`[read: W-VP]`. The Ward–Takahashi identity ties the electron's two other renormalization
factors together `[read: W-WT]`, which is why the photon's self-energy alone sets the running of
the charge `[memory]` for that last step. Not true in general. In QCD the quark pairs screen but
the gluons, which carry colour themselves, anti-screen, and the net running goes the other way
`[read: W-AF]`. And the renormalization group "is a more general concept describing any sort of
scale variation" `[read: W-CC]`: Kadanoff's block spins run couplings with no vacuum and no
charge `[read: W-RG]`.

**(d) "The ordered Ising phase is the polarized one and the duality exchanges it with the
disordered one."** The duality does exchange them `[read: W-KW, SHAO, SSS]`. "Ordered = polarized"
needs the correction in S8 edge 3. What it implies:
1. Away from the critical point the Kramers–Wannier map "is not a duality relating two
   equivalent descriptions of a single system", it is a map from one phase to the other
   `[read: SHAO, footnote to eq. 6.10]`.
2. It is a symmetry only at the critical point g = 1, where there is no order `[read: SHAO §3.3]`.
   There it is the operator D = U·(1 + η)/2: a unitary times a projector. It is not invertible; it
   "annihilates all the Z2-odd states"; and D² = ½(1 + η)·T with T a one-site shift
   `[read: SHAO eq. 3.48–3.51]`. In the continuum D × D = I + η `[read: SHAO eq. 3.13]`.
3. D sends both ordered ground states to one and the same state, and sends their difference to
   zero `[derived]`: η flips every spin, so (1 + η)/2 turns "all up" and "all down" each into half
   their sum. The *sign* of the polarization is exactly the information D destroys.
4. D turns the local order operator into a non-local disorder operator attached to a line
   `[read: SHAO §3.1]`.
5. A system that keeps D cannot sit in a single ordered phase, nor in a single disordered one.
   The least it can do is hold two ordered states and one disordered state together: D "forces
   the co-existence of order and disorder" `[read: SSS §4]`.
For a tag meant to mark fit to one particular system: in this model the non-invertible symmetry
is present exactly where nothing is polarized, cannot see which way a thing is polarized, and is
broken by any single polarized phase.

---

## Counterparts

| Tag | Counterpart in physics | Exact definition | Source |
|---|---|---|---|
| heritable | (i) remanence and hysteresis; (ii) a constant of the motion | (i) State depends on history; magnetization left after the field is removed; the basis of magnetic memory. (ii) A quantity that commutes with the Hamiltonian, e.g. helicity. | `[read: W-Hyst, W-Rem, W-Hel]` `[mapping]` |
| irreducible | irreducible representation; elementary system | A representation with no proper nontrivial invariant subspace. Wigner classified particles as the irreducible unitary representations of the Poincaré group, labelled by mass and by spin or helicity. | `[read: W-Irrep, W-Wig]` |
| teleonomic | **No exact counterpart.** Nearest: relaxation to an energy minimum (a dipole turning into a field); flow to a fixed point; stationary action. | Physics describes these without a word for seeming purpose. | `[read: W-EDM, W-RG]` for the examples; the judgement is mine |
| coherent | coherence; purity | A fixed phase relation between waves, measured by correlation functions; for a two-state system, purity (vector length one on the sphere). | `[read: W-Coh, W-Bloch]` |
| falsifiable | **No counterpart inside physics.** Nearest: operational distinguishability. | Two preparations no experiment can tell apart are the same state. | `[read: W-DM]` `[mapping]` |
| indexable | **No exact counterpart.** Nearest: (i) a pointer state; (ii) a which-path marker, measured by distinguishability D. | (i) An apparatus state little disturbed by decoherence, the reading of a gauge. (ii) D = how well one degree of freedom marks another. | `[read: W-Ptr, PCT]` `[mapping]` |
| parameterizable | free parameters; coupling constants; Stokes parameters | A finite set of numbers that fix a state or a theory, the form held constant. Four Stokes numbers fix any paraxial polarization state. | `[read: W-Unpol, W-Ren, W-CC]` |
| corrigible | (i) error correction; (ii) counterterms | (i) Encoding into a subspace of a larger space so that local noise fitting a given error model can be undone. (ii) A finite supply of terms that absorb divergent corrections. | `[read: W-QEC, W-Ren]` `[mapping]` |
| localizable | Newton–Wigner localizability; also Anderson localization | Existence of a position operator and localized states for an elementary system. Exists for massive particles and massless spin 0, "but not for massless particles with spin." | `[read: W-NW, BB05 §8, W-AL]` |
| renormalizable | renormalizable theory | One for which a finite supply of counterterms removes all cutoff dependence; otherwise an infinite number of free parameters is needed. | `[read: W-Ren]` |
| coaxial | common axis; optical axis; paraxial | Several forms sharing one axis. The optical axis passes through the centre of curvature of each surface and is the axis of rotational symmetry. Paraxial: at a small angle to it and close to it. | `[read: W-Coax, W-OptAx, W-Parax, W-Card]` |
| polarized | senses S1–S9 above | — | — |

Head agent's findings on Kadanoff and on renormalizability checked: both confirmed
`[read: W-RG, W-Ren]`. Two extensions. Renormalization-group steps are lossy and "there need not
be an inverse" `[read: W-RG]`. And in the effective-theory view "'renormalizability' is a
misnomer": non-renormalizable terms are suppressed by powers of the cutoff and give predictions
with finitely many parameters to any fixed accuracy `[read: W-Ren]`.

---

## Relations

Each entry: the tags, the relation, the evidence, an example.

**R1. `polarized` presupposes `coherent` (internal sense); they are one thing along the radius.**
Evidence: test (a). Example: unpolarized light passes any polarizer at one half; no alignment
matters `[read: W-Polzr]`. Without it: a mixed state has purity below one and still, if not at the
exact centre, a direction.

**R2. `coherent`, `irreducible` and full `polarized` are the same thing for a two-state system.**
A pure state is a single ray `[read: W-Bloch]`; it is fully polarized `[read: W-DM]`; and it
cannot be written as a mixture of other states `[memory]`. Example: one photon in state
α|R⟩ + β|L⟩.

**R3. `coherent` and `indexable` are in tension, and `polarized` is their sum.**
V² + D² ≤ 1, and P² = V² + D² `[read: PCT]`. The more a degree of freedom marks which path was
taken (D), the less the paths interfere (V). `[mapping]`: D as the counterpart of `indexable`.
Example: light from one slit only, D = 1, V = 0.

**R4. `polarized` and `localizable` are in tension at zero mass.**
No position operator exists for massless particles with spin. The plain reason given: multiplying
by position destroys the divergence condition, which is the transversality that makes
polarization two-dimensional `[read: BB05 §8]`. Projecting onto one helicity is a non-local
operation in position space `[read: BB09 eq. 7–8]`. A photon's energy can be localized only
approximately. Its electric or its magnetic footprint, not both, can be localized sharply, and
only for an instant `[read: BB09 abstract and §I]`.
Each without the other: a massless spin-0 particle is localizable and has no polarization
`[read: BB05]`; a photon has polarization and is not localizable. With both: a massive electron
`[read: BB05]` — though even there two observers in relative motion "would not quite agree" on
the region `[read: BB05 §8]`.

**R5. `irreducible` implies one handedness at zero mass.**
The massless representations are labelled by a single helicity h `[read: W-Hel, W-Wig]`. A photon
carries both +1 and −1 only because mirror reflection is included `[memory]`. Example: a Weyl
fermion `[read: W-Hel]`.

**R6. `irreducible` + handed ⇒ not `localizable`.** R4 and R5 together `[derived]`.

**R7. `heritable` presupposes `polarized`, when heritable is read as remanence.**
What a magnet or ferroelectric keeps after the field is gone is its polarization; that is what
"provides the magnetic memory" `[read: W-Rem]`. A linear dielectric, whose polarization is
proportional to the field, keeps nothing `[read: W-FE]` `[derived]`. Other memories exist
(shape-memory alloys, rubber) `[read: W-Hyst]`; all need more than one stable state `[memory]`.

**R8. `heritable` and observer-independence split for handedness.**
Helicity persists and is frame-dependent; chirality is frame-independent and does not persist;
only without mass do they agree `[read: W-Hel, W-Chir]`.

**R9. `coaxial` and `polarized`: exact alignment with an axis can blind a system to direction.**
In a uniaxial crystal, light travelling along the optic axis sees one refractive index
"regardless of its specific polarization" `[read: W-Biref]`. More generally `[derived]`, by
Curie's principle that the symmetries of causes appear in effects `[read: W-Curie]`: a system
unchanged by every rotation about the axis cannot prefer any transverse direction. It can still
prefer a *handedness*: optical activity occurs in fluids, which have no preferred direction, and
only in chiral ones `[read: W-OptRot]`.
So the two alternatives in the tag's meaning differ in kind. "One definite direction" needs a
second axis across the first. "One handedness about an axis" is the only polarization that
survives full symmetry about that axis.

**R10. `polarized` (wave sense) presupposes an axis; for a beam, near-coaxial parts.** Test (b).

**R11. `parameterizable` presupposes `coaxial` for polarization.**
Four Stokes numbers suffice only for a paraxial wave `[read: W-Unpol]`.

**R12. `renormalizable` implies `parameterizable`; not the reverse.**
Renormalizable means finitely many parameters suffice `[read: W-Ren]`. Without it: Fermi's theory
of the weak force has its parameter and is non-renormalizable, with a cutoff near the W mass
`[read: W-Ren, W-CC]`.

**R13. `renormalizable` and `polarized` are linked in QED and nowhere else necessarily.** Test (c).
Independent in general. Scale-stable and unpolarized: the Ising critical point. Scale-stable and
polarized: the zero-temperature fixed point where every spin points one way `[read: W-RG]`.

**R14. `renormalizable`, `localizable`, `parameterizable` in one sentence of a secondary source.**
The influences of high-energy processes "are localizable in a few structural properties" that an
adjustment of parameters captures `[read: SEP-QFT]`. Here "localizable" means confinable to a few
parameters, not locatable in space.

**R15. `corrigible` presupposes `localizable` errors and a named error model.**
A code corrects "local noisy errors" for noise that "conforms to a particular error model"
`[read: W-QEC]`.

**R16. `corrigible`, `heritable`, `polarized` coincide in a magnet.**
Rate-independent hysteresis "makes a durable memory possible" `[read: W-Hyst]`. The stored bit is
the direction of polarization; neighbours pull a flipped spin back `[memory]`.

**R17. `renormalizable` implies a kind of `corrigible`.**
Renormalizable = the corrections can be absorbed by a finite set of counterterms with the form
unchanged `[read: W-Ren]` `[mapping]`.

**R18. `falsifiable` once needed `polarized`.**
The test of mirror symmetry required aligned nuclei; unaligned ones would have shown nothing
`[read: W-Wu]`. One case, not a law.

**R19. `teleonomic` and `polarized`.** A dipole in a field turns toward alignment as if seeking
it; the cause is a torque `[read: W-EDM]`. Nothing formal beyond that.

**R20. `polarized` and non-invertibility.** Three separate non-invertible maps were read today.
The polarizer (a projector) `[read: W-Jones]`; the renormalization step (lossy) `[read: W-RG]`;
the Ising duality operator (unitary times projector) `[read: SHAO]`. The third has the same shape
as a polar decomposition with a projector for its positive part `[derived]`. In polarization
optics the standard decomposition of an element is into a diattenuator (passes by alignment), a
retarder (turns the state, loses nothing) and a depolarizer `[abstract: LU]`. Rotation of the
plane of polarization by a chiral medium is a pure retarder effect `[read: W-OptRot]`, so a
detector that reads only total intensity is blind to it `[memory]`.

### Rows, left to right

- *Inward row.* `irreducible` → `coherent`: the same thing in a two-state system (R2); no rung.
  `coherent` → `parameterizable`: independent; unpolarized light is fully parameterized
  `[read: W-Stokes]`. `parameterizable` → `renormalizable`: a real rung (R12).
- *Error row.* Physics relates `heritable` and `corrigible` (R16) and little else.
- *System row.* `localizable` → `polarized`: not a rung; a tension (R4).

### Columns

- *Germs.* `irreducible` and `heritable` are not independent in representation theory: an
  irreducible representation is named by its conserved labels `[read: W-Wig]`.
- *Conceptual.* `coherent` and `indexable` trade off (R3).
- *Formal.* `corrigible` leans on `localizable` (R15); all three meet in R14.
- *Foundational.* `polarized` leans on an axis (R10); `coaxial` can erase direction (R9);
  `renormalizable` meets `polarized` only in QED (R13).

### Earlier tag presupposing a later one

R5 (`irreducible` ⇒ handed, zero mass). R7 (`heritable` ⇒ `polarized`, as remanence).
R11 (`parameterizable` ⇒ paraxial axis, for polarization). R18 (one experiment).

### `polarized` against each of the other eleven

heritable R7, R8, R16 · irreducible R2, R5, R6 · teleonomic R19 · coherent R1, R2, R3 ·
falsifiable R18 · indexable R3 · parameterizable R11 · corrigible R16 · localizable R4, R6 ·
renormalizable R13 · coaxial R9, R10.

---

## Against

1. **The non-invertible symmetry and polarization exclude each other in the Ising case.** The
   symmetry holds only at the critical point; a system that keeps it cannot be in one ordered
   phase; the operator maps both polarized states to one state and kills their difference
   `[read: SHAO, SSS]` `[derived]`. The model's own `N² = I + η` is this case.
2. **"One direction, or one handedness" joins two things physics keeps apart.** They differ by
   symmetry (R9), by the law of uptake (cos θ for an arrow, cos²θ for a line; S7), and by what
   survives a change of observer (S5).
3. **In optics the direction is not a property of the one thing.** Reversible elements move it
   anywhere on the sphere `[read: W-Jones]`. Only the degree is invariant, and the degree is the
   earlier tag `coherent` under another name (R1). What is left for `polarized` alone is a
   relation between two things. The brief says every tag describes one expression alone.
4. **Polarization is often made by the system.** Polarizers make polarized light from
   unpolarized `[read: W-Unpol]`; fields turn dipoles `[read: W-EDM]`; Wu's field aligned the
   nuclei `[read: W-Wu]`. The brief says a tag is never a status.
5. **Spontaneous polarization is collective.** It needs infinitely many coupled units
   `[read: W-SSB]`. There is likewise "no interesting non-invertible symmetry in quantum
   mechanics" `[read: SHAO §2.4]`; quantum mechanics there means a system with no spatial
   extent (the gloss is mine).
   Both belong to constructions, not to a single unit.
6. **"Ordered" and "polarized" are relative to the variables chosen.** The disordered Ising
   ground state is fully aligned along another axis `[read: W-TFIM]`; the duality turns an order
   variable into a disorder variable `[read: SHAO]`.
7. **`localizable` is said to name no system; in physics it names one.** Newton–Wigner
   localization is not agreed between moving observers `[read: BB05]`; Anderson localization is a
   property of a wave in a particular disordered medium `[read: W-AL]`.
8. **`renormalizable` is not all-or-nothing in present practice** `[read: W-Ren]`.
9. **In vacuum polarization the roles are reversed.** The larger system is what gets polarized;
   the thing taken up only has its parameter changed `[read: W-VP]`.
10. **Ordering faults:** the four cases listed under "Earlier tag presupposing a later one."
11. **Three tags have no honest counterpart in physics:** `teleonomic`, `falsifiable`,
    `indexable`. The nearest notions are given and marked `[mapping]`.

---

## Not read

**Wanted and not read (primary sources).** Malus 1809–1811; Stokes 1852; Poincaré 1892; Jones
1941; Born and Wolf, *Principles of Optics*; Wolf 2003 beyond the abstract; Mandel and Wolf;
Newton and Wigner 1949; Wightman 1962; Hawton's papers claiming a photon position operator does
exist; Kramers and Wannier 1941; Kadanoff and Ceva 1971 on disorder variables; Kadanoff 1966;
Wilson; Lee and Yang 1956; Wu et al. 1957; Pancharatnam 1956; Lu and Chipman 1996 beyond the
abstract; any quantum field theory textbook. The Stanford Encyclopedia entry on symmetry breaking
was not fetched. Wikipedia was rate-limited during the pass; every article in the key list was in
the end fetched, but most were read in the sections that bear on these questions, not end to end.

**Claims made from memory (each is marked `[memory]` where it appears).**
- Malus coined "polarisation" about 1811 by analogy with magnetic poles.
- Polarized lamp light has almost no temporal coherence.
- A pure state cannot be written as a mixture of other states.
- The photon carries both helicities only because parity is included.
- That the Ward identity makes the photon self-energy alone set the running of the charge.
- All physical memories need more than one stable state.
- Neighbouring spins correct a flipped spin (the magnet as an error-correcting memory).
- An intensity-only detector is blind to a pure retarder.
- Not used above but adjacent and unchecked: the Pancharatnam phase equals half the solid angle
  enclosed on the Poincaré sphere; the disorder operator has a nonzero expectation value in the
  disordered phase; in a non-abelian gauge theory the running also takes vertex and ghost terms.

**Steps of my own (each marked `[derived]`).** The Malus law for partial polarization; the
invariance of the degree of polarization under lossless elements; the basis-dependence example
for V and D; that the duality operator sends both ordered states to one state; the Curie
argument in R9; the cos θ against cos²θ contrast; R6.

**Mappings that are my reading (each marked `[mapping]`).** Remanence for `heritable`;
distinguishability and pointer states for `indexable`; operational distinguishability for
`falsifiable`; error correction and counterterms for `corrigible`.
