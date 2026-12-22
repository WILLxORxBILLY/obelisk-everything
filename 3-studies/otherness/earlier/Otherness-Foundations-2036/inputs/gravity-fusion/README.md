# When does a geometric distinction require an energy distinction?

**Charge and otherness alone do not entail physical recovery.** A positive counterexample survives even after supplying a smooth spacetime, locally conserved positive dust and the exact observer settings from the Five-Circle Theorem. A conditional positive result comes from asking which charged packet preparations can meet through a common geometry without a singular layer.

The two directions of the argument have different logical roles. The counterexample rules out necessity from the stated starting information. The positive argument replaces the recovery assumption with explicit physical conditions that can fail. It supplies a reason for a universal gravitational weight in the specified packet sector. It leaves the existence of that sector and of those contacts open.

[Counterexample](Countermodel.lean) · [Contacts and collisions](Fusion.lean) · [Charge theorem](Sparse.lean) · [Neutral output](Neutral.lean) · [Lean replay](check.log) · [Independent checks](verify.log)

## The Equal-Energy Obstruction Theorem

The observable is the earlier spatial volume deficit
\[
 D(u)=15\lim_{r\to0^+}\frac{1-V_u(r)/(4\pi r^3/3)}{r^2}=G(u,u).
\]
The geodesic ball comes from the observer's spatial rest plane at its center. The equality follows from the normal-coordinate volume expansion and the Gauss equation at the center, where the slice has zero second fundamental form. See [Jacobson, Appendix A](https://arxiv.org/pdf/1505.04753#page=5). \(G\) is the Einstein tensor. No field equation is needed for this identity. Let \(E(u)=T(u,u)\), and denote the difference of the plus and minus observers' answers by \(\Delta\).

Take a connected spacetime with line element
\[
 -dt^2+dx^2+R^2(d\theta^2+\sin^2\theta\,d\phi^2),\qquad
 T=\rho\,dt^2,\quad \rho>0 .
\]
This is the product of a flat time-space plane and a round two-sphere. The dust is comoving and covariantly constant. In an orthonormal frame the Einstein tensor is
\[
 G=R^{-2}\operatorname{diag}(1,-1,0,0).
\]
The example tests a proposed derivation of a field equation. Imposing that field equation at the start would exclude the counterexample by assumption.

Use the exact ABC and CAD rest planes of the tetrahedral experiment. Their unit timelike midpoints and unit orthogonal spacelike directions are
\[
 U_P=(2,1,1,1),\quad N_P=(4,8,-3,3)/\sqrt{66},\qquad
 U_Q=(2,-1,1,-1),\quad N_Q=(4,3,8,-3)/\sqrt{66}.
\]
For the ordered triple \(ijk\), both directions have the form \([11(u_j-u_k)-(u_j+u_k-10u_i)]/\sqrt{1056}\). The measured velocities are \(u_\pm=5U/4\pm3N/4\). The time components \(5/2\pm3/\sqrt{66}\) are identical across experiments. This gives identical individual energies, not just equality after subtraction. Direct expansion gives

| Measured quantity | ABC | CAD |
|---|---:|---:|
| Energy density gap | \(30\rho/\sqrt{66}\) | \(30\rho/\sqrt{66}\) |
| Geometric gap | \(0\) | \(165/(4\sqrt{66}\,R^2)\) |
| Does the geometric gap reach 1 at \(R=1\)? | No | Yes |

The axial term in \(G\) exactly cancels the time contribution for ABC. It fails to cancel it for CAD. These are different unordered pairs, with equal positive energy gaps. The same charge labels, intrinsic preparations, exchanges and comparison table can be attached to either experiment because no premise ties them to that curvature. Holding a trial fixed and replacing the product space by flat spacetime also preserves the intrinsic data and energies while changing the CAD answer. An interaction that lets charge read the ambient geometry would be extra physics.

[Lean `twoScansImpossible`](Countermodel.lean) checks the readout obstruction at \(R=1\). [Symbolic verification](verify.py) checks the metric derivatives, conservation and membership in the two scan planes. The impossibility argument remains valid for a binary detector with a threshold in the indicated gap. Hence even a single selected bit can fail recovery. Separately, if the Einstein equation is imposed, general geometric distinctions still need not be energy distinctions. Flat and Schwarzschild vacuum have identical \(G=0\) and different free tidal curvature.

## The Three-Contact Theorem

Now add a particular physical model. These are **inputs**, beyond positivity and the relation that one charge is other than another.

* A finite multiset \(w\) of packet labels describes a local preparation. Each label \(i\) has a future momentum \(p_i\) with positive time component and has a charge. Take a fixed laboratory volume unit. Its kinetic stress contribution is \(P(p)=pp^{\mathsf T}/p^0\). Thus the energy in the laboratory is \(p^0\). The total matter stress is the sum. The equations below use upper indices, contracted against covectors.
* An unknown symmetric response \(H(w)\) gives the local Einstein tensor components in a common frame. The same preparations give the same response across the different arrangements used for contact tests. This is a strong reproducibility and locality hypothesis. No relation between \(H\) and total stress is supplied. The response can initially depend on every label, charge and multiplicity.
* For each single-packet insertion, the region with the packet and the region without it can meet along each of three independent hypersurfaces tangent to the packet momentum. These are three alternative preparations of the interface. The rest of the population is held fixed. The metric joins with continuous first derivatives, is piecewise smooth and has no singular surface curvature.
* Some selected pairs of unlike charges moving at different velocities can fuse into a packet carrying the sum of their momenta. The product has the same three tangent-contact tests against its background. At the fusion interface the incoming and outgoing geometries again admit a regular join. The exact connectivity and background requirements are stated below.

A geometric fact supplies the contact constraint. In a continuous first-derivative metric, a finite jump in the Einstein tensor has zero normal flux:
\[
 n_\mu[ G^{\mu\nu} ]=0.
\]
One derivation integrates the contracted Bianchi identity across a thin slab. The connection terms are bounded, and only the normal jump remains. See [Mars and Senovilla on regular junctions](https://arxiv.org/pdf/gr-qc/0201054#page=32). Equivalently the tangential and mixed second derivatives match across the join in an adapted chart, leaving a normal second derivative jump. [verify.py](verify.py) contracts the general normal Hessian jump symbolically at a flat first jet. The statement that the required joins exist is independent of this geometric necessity.

Apply the constraint to \(B=H(w+i)-H(w)\). For the three test normals \(n_r=p^0e^r-p^re^0\), \(r=1,2,3\), we get
\[
 p^0 B^{rj}=p^r B^{0j}.
\]
These normals span the annihilator of \(p\). Symmetry now forces
\[
 B=a_i(w)P(p_i),\qquad a_i(w)=B^{00}/p_i^0 .
\]
The coefficient is still entirely free. Tangency is independently compatible with the matter flow because \(n_r(p)=0\). In the explicit timelike example the test normals are spacelike. One, two and three independent normals impose ranks 4, 7 and 9 on the ten components. With two normals a symmetric tensor on a two-plane survives. See [`wallShape`](Fusion.lean).

## The Charge Fusion Theorem

For an allowed reaction let \(p,q\) be the incoming momenta and \(r=p+q\) the outgoing one. Use a common normal covector with \(n(p)=p^0\), \(n(q)=q^0\). Such a spacelike normal exists. Pick a spatial unit vector \(m\) perpendicular to both spatial momenta and use \(n=(1,2m)\). Its squared norm is 3. The ordinary matter fluxes match since \(nP(p)=p\), \(nP(q)=q\), \(nP(r)=r\). The idealized reaction may change rest mass. Its physical availability is an assumption.

With all other packets fixed, insert \(i\) first and \(j\) second. Applying the geometric junction law at fusion, with \(b\) the neutral packet's weight, gives
\[
 a_i(w)p+a_j(w+i)q=b(p+q).
\]
Distinct velocities make the momenta linearly independent. Therefore \(a_i(w)=a_j(w+i)=b\). Reverse the insertion order to get \(a_j(w)=a_i(w+j)=b\) as well. These are equalities between response coefficients deduced from allowed joins. There is no assumption of a common energy-to-geometry decoder.

A connected graph of such reactions in the empty background makes every single-packet weight the same number \(\kappa\). With an available partner for each insertion in each background, the coefficient stays unchanged under addition. The next theorem cuts this requirement down. See [`step` and `fusionLaw`](Fusion.lean).

## The Spectator Theorem

**Different-velocity spectators need no extra fusion tests.** Adding packets to a multiset in either order gives the same configuration. Thus
\[
 [a_i(w+j)-a_i(w)]P(p_i)
 =
 [a_j(w+i)-a_j(w)]P(p_j).
\]
The two packet tensors are independent at distinct velocities. Both differences must vanish. This uses commutation of the population labels, with no linearity of \(H\).

Delete every spectator of different velocity from the calculation of \(a_i(w)\). If the remainder is empty, the vacuum calibration applies. If it consists entirely of packets comoving with \(i\), use one allowed fusion with a different-velocity partner \(j\). This gives \(a_i(w)=a_j(w)\) in that remainder. All its spectators can now be removed from \(j\)'s calculation, so \(a_i(w)=a_j(0)=\kappa\). Summing the increments gives
\[
 \boxed{H(w)=H(0)+\kappa\sum_{i\in w}\frac{p_i p_i^{\mathsf T}}{p_i^0}.}
\]
Consequently if \(H(0)\) has zero gap for the tested equal-norm observers, every fixed detector \(d\) satisfies
\[
 \boxed{d(\Delta D)=d(\kappa\Delta E).}
\]
This is the physical recovery postulate **as a consequence of the specified packet and contact hypotheses**. The detector need not be regular in this direction of implication. The argument allows a complete graph of available unlike charges, or a connected selection. It requires neither differentiability in packet counts nor a continuous family of population values.

[`sparseFusion`](Sparse.lean) states the reduced requirements. [`chargeRecovery`](Sparse.lean) specializes them to charge labels and an arbitrary otherness relation with selected physical edges. Its `realize` hypothesis is precisely where a distinction must become an executable contact. Merely writing a relation does not implement it. A single gain across different physical event families requires a common response law or further links between calibrations.

**Deletion check.** Only checking reactions in vacuum leaves the counterterm \(\binom{m_i}{2}P(p_i)\) for the multiplicity of a chosen channel. It is invisible in every unlike vacuum pair test and passes the tangent walls. One comoving spectator exposes it. The response can distinguish correlations in a packet history unless some mechanism rules them out.

## The Neutral Fusion Theorem

Take two distinct velocities and two opposite charges at each. The only allowed reactions are
\[
 p_++q_-\longrightarrow r,\qquad p_-+q_+\longrightarrow r,\qquad r=p+q .
\]
The input graph has two components. Each route determines a common weight internally. Calling both products neutral says nothing about whether the product carries a record of its route.

The normal geometric energy flux increment of either product is \(\kappa_{\rm route}(p^0+q^0)\). **Equality of just this scalar across the two products forces the two weights to coincide** because the total energy is positive. Complete identity of the output packets would suffice. No ability to identify all their internal data is needed. The sparse spectator argument then works for the four inputs. [`outgoing` and `neutralJoin`](Neutral.lean) verify this implication.

A sharp control uses \(p=(1,1/2,0,0),q=(1,0,1/2,0)\) and two neutral product labels with the same momentum. Give one component weight 1 and the other 2, including its own neutral product. Every individual collision balances, yet the outgoing geometric energy fluxes are 2 and 4. Reversing the charge on a fixed \(p\) packet retains the energy gap \(105/64\) for the observer pair \((5/4,-3/4,0,0),(1,0,0,0)\), while the geometric gap doubles. This is a contact-algebra countermodel. The product spacetime above is a separate geometric countermodel.

## The Twenty-Channel Theorem

A finite full-rank instance uses the ten spatial velocities \(0,\ \pm e_i/2,\ (e_i+e_j)/2\) for \(i<j\), each with both charge signs and laboratory energy one. Their stresses span the ten-dimensional symmetric space. The central velocity fixes the time-time entry, opposite pairs isolate three time-space entries and three spatial diagonals, and the last three velocities isolate the spatial cross terms.

Label the velocities \(0,\ldots,9\) as in [verify.py](verify.py). List \(+j,-(j+2\bmod10)\) for \(j=0,\ldots,9\), consecutively. Each of the 19 successive links joins unlike charges at different velocities. The gain-equality system has rank 19. Removing any link splits the path, allowing two gains unless independent relations tie the outputs. Nineteen is minimal for connecting twenty labels by pairwise equality links without additional identifications. [Checks](verify.log) include all reaction normals, the contact ranks and the deletion tests.

Spanning ten real dimensions does not populate every stress tensor by nonnegative integer combinations. The proof pertains to realized packet sums. The graph and algebra are consistent, for example with \(H=\kappa T+\beta g^{-1}\), but the algebra does not construct a global spacetime realizing all the alternative joins.

## Boundary of the deduction

The starting charge relation determines which labels count as other. It does not provide clock normalization, Lorentzian momenta, stress, reproducible preparation of an interface, absence of a singular layer, or a fusion menu. An arbitrary relabeling-invariant hidden variable can survive a neutral output. The positive argument gives an independent set of contact experiments that would be sufficient and identifies how they can fail. It predicts neither the value nor the sign of \(\kappa\). The zero response remains possible. Free tidal curvature remains outside the selected source observable even if the postulate holds.

The earlier [six-beam analysis](../gravity-collisions/README.md) used differential compatibility of a smooth kinetic response. This argument works directly with increments on finite multisets, at the cost of requiring the stated interfaces. The physical existence of those interfaces is the next open question.

## Verification

[Lean output](check.log) records a fresh four-module build with warnings as errors. Lean verifies the observer arithmetic, the packet algebra, both sequences of contact implications and the output-flux theorem. [Symbolic checks](verify.log) independently differentiate the product metric and verify the finite example. The spacetime interpretation, link to regular junction conditions and physical realizability have the scopes stated above.

```sh
shasum -a 256 -c SHA256SUMS
./check.sh /path/to/built/obelisk-v6
python3 -B verify.py
```

The build used Lean 4.36.0, a built Obelisk v6 checkout at `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8` and SymPy 1.14. The checkout supplies Mathlib and `Obelisk.Recovery`. The sibling six-beam study is optional background.
