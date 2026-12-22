# When four labels force a light cone

**Obelisk · Causal Boundary Rigidity · Mathematical research note · 11 December 2026**

Take the first finite carrier on which perfect pairings can disagree. Give its four labels signed integer records. Permit an operation to rescale the two pair totals independently but treat both within-pair differences alike. Require the operation with the distinguished pair reversed to undo it up to uniform replication. The smallest nontrivial operation of this kind forces a quadratic cone. In fact there is a sharp transition for every rational gain.

| Question | Answer in this construction |
|---|---|
| When does a negative total become reachable? | At the smallest gain, precisely outside the future Lorentz cone. A finite witness suffices. |
| Is the quadratic form chosen? | Its coefficients are forced up to one common factor by the allowed operations. |
| Where do the three axes come from? | The three perfect pairings on the first ambiguous carrier supply the three distinct balanced contrasts. |
| Is continuity assumed in the test? | No. Finite integer words suffice. Passing to limits is an additional step if limits themselves are to be realized. |
| How much does the operation matter? | For rational gain greater than one, the exact transition is at $3+2\sqrt2$. Above it the test admits extra records. |
| Does this already describe physical spacetime? | A record is a vector of differences. Identifying it with displacement between physical events is a separate hypothesis. |

This note distinguishes the bare pairing result, the derived mathematics of a specified record experiment and the additional physical interpretations. The arithmetic core is checked in Lean. The general gain theorem is a written proof. No priority claim is made.

## 1. What the bare pairing law can force

A perfect pairing on a finite set is an involution with no fixed point. Two occurrences have only one such involution. Four have three. A carrier with arbitrarily many pairs is allowed. In the separate Obelisk one-exchange law $s(x)=y\iff x\ne y$ on a nonempty carrier, there are exactly two values. Taking two ordered slots supplies a four-element set. Allowing all pairings of those four elements still requires treating them as a set, without privileging the slot structure.

For the remainder choose the **least carrier admitting distinct perfect pairings**. Its size is forced by that question. We have not proved that nature must construct everything from minimal carriers.

**Obstruction to a bare clock.** Every pair of matchings $P,Q$ admits a simultaneous relabeling exchanging $P$ with $Q$. On each alternating component shift by one occurrence, leaving a doubled pair fixed. Consequently any name-independent binary relation on matchings is symmetric. A strict causal order on individual matchings invariant under all relabelings must be empty.

There is a stronger obstruction. An equivariant deterministic next-state function $F$ on matchings must be the identity. Swapping the two ends of any one pair in $P$ fixes $P$, hence fixes $F(P)$. The only way a single transposition can preserve a perfect matching is to exchange partners. Thus every pair of $P$ survives in $F(P)$. An autonomous time evolution on individual matchings needs some extra record, input, randomness, or broken symmetry. This is why the next construction retains records.

## 2. Three contrasts without coordinates in physical space

Use four signed counts $a,b,c,d$. They may be formal differences of two unsigned count tables. Introduce their total and the three comparisons of pair totals.

$$
\begin{aligned}
t&=a+b+c+d, &x&=a+b-c-d,\\
y&=a-b+c-d, &z&=a-b-c+d .
\end{aligned}
$$

Swapping the names of the two sides of a comparison reverses its sign. The three unordered partitions into two pairs are intrinsic. The coefficient table $H$ satisfies $H^2=4I$. Hence no record information has been lost. Permuting the labels induces permutations of the three contrasts and simultaneous reversals of any two contrast signs. These transformations already suffice below.

The contrast dimension is exactly three. An invariant symmetric quadratic expression has no cross terms because of the double sign changes. All three contrast coefficients agree by permutation. Before adding any comparison operation we have the entire family

$$A t^2+B(x^2+y^2+z^2).$$

Both a Euclidean and a Lorentzian sign are compatible at this stage. Neither is selected by relabeling.

## 3. Which operation decides the sign?

Distinguish one pair in any pairing. Assume additive integer updates with the following properties.

* The two pair totals are multiplied by positive integers $a_+,a_-$ respectively, with $a_+>a_-$.
* The internal difference in each pair is multiplied by the same positive integer $c$. No mixing occurs between totals and differences.
* Repeating the update with the two pairs interchanged restores the input up to uniform replication.

These are operational assumptions. They are sufficient, and can be tested on four basis records. The third requirement is exactly $a_+a_-=c^2$. Integer coefficients on the original counts require $a_+\equiv a_-\equiv c\bmod 2$, since the entries of each pair matrix are $(a_\pm+c)/2$ and $(a_\pm-c)/2$.

The smallest possible larger total multiplier is eight. The unique triple there is $(8,2,4)$. To see the minimum, write the two multipliers as $d p^2,d q^2$ with $p>q$ coprime and $c=dpq$. For $p=2$, parity forces even $d$. For $p\ge3$ the larger multiplier is at least nine. For the first pairing, the resulting operation is

$$
(a,b,c,d)\mapsto(6a+2b,\ 2a+6b,\ 3c-d,\ 3d-c).
$$

The repeated letters on this line denote the four counts. The negative coefficients explain why signed records matter. This is not stochastic evolution of four classical populations.

For the general update divide out the positive common factor $c$, which cannot affect the sign of any future total. Set

$$\lambda=a_+/c=c/a_->1,\quad
g=(\lambda+\lambda^{-1})/2,\qquad h=(\lambda-\lambda^{-1})/2.$$

The first contrast and the total transform by

$$B_x(t,x,y,z)=(gt+hx,\ ht+gx,\ y,\ z).$$

Indeed $t+x$ doubles the first pair total and $t-x$ doubles the second. The other two contrasts are linear combinations of the within-pair differences. Interchanging the pairs supplies $B_x^{-1}$. The other two pairings supply $B_y^{\pm1},B_z^{\pm1}$. Every rational $\lambda=p/q>1$ can be realized by clearing denominators, for example with $(2p^2,2q^2,2pq)$.

**Metric rigidity.** Apply $B_x$ to $(1,0,0,0)$. Invariance demands $A g^2+B h^2=A$. Since $g^2-h^2=1$ and $h\ne0$, we get $B=-A$. Direct substitution proves sufficiency. With the total unit fixed, the unique invariant form is

$$\boxed{Q=t^2-x^2-y^2-z^2.}$$

This argument uses no continuity. The metric sign is already fixed by a single nonzero reversible gain and relabeling. A quadratic invariant alone does not establish which records are admissible.

## 4. A finite definition of the cone

Call a signed record safe if the total stays nonnegative after **every finite word** in the allowed updates, including the empty word. No square root, real coordinate, clock, probability or matrix positivity occurs in this test.

**Theorem A.** At the smallest update, for all integer records,

$$\boxed{\text{safe}\iff t\ge0\quad\text{and}\quad x^2+y^2+z^2\le t^2.}$$

Proof. The raw move replaces $(t,x)$ by $(5t\pm3x,\pm3t+5x)$ and multiplies $y,z$ by four. It multiplies $Q$ by 16. If $Q\ge0$ and $t\ge0$, the next total is at least $2t$. Induction proves safety.

For the converse divide by four at each step solely for the proof. If $t<0$ the empty word suffices. Otherwise let $D=x^2+y^2+z^2-t^2>0$ and let $u$ be the largest absolute contrast. Use a sign that subtracts. Then

$$t'=(5t-3u)/4,\qquad u\ge\sqrt{(t^2+D)/3}.$$

While $t>0$, this gives $t'<7t/8$. Meanwhile $D$ stays fixed. Eventually $5t<\sqrt{3D}$ and the next total is negative. If the starting total is zero and $D>0$, one step suffices. Clearing the positive factors gives the same finite witness using only integers. The Lean proof instead bounds an integer multiple of the deficit, with no limit argument.

**Concrete witness.** For $(a,b,c,d)=(3,1,1,-1)$, the total and contrasts are $(4,4,4,0)$. All six pair totals are nonnegative. First subtract along $x$, then along $y$. The raw totals are $4,8,-8$. A record can pass every static pair test yet fail under two operations. This is the causal boundary interpretation of the cone.

## 5. Sharp gain theorem

Let $G_\lambda$ be the group of normalized finite updates, without including relabelings as extra generators. Relabelings permute the generators, so inserting them does not change the total test. Set $c_*=(\lambda-1)/(\lambda+1)=(g-1)/h$.

**Theorem B.** For rational $\lambda>1$ the following are equivalent.

1. $\lambda<3+2\sqrt2$.
2. The closure of $G_\lambda$ is the whole proper orthochronous Lorentz group in four dimensions.
3. The finite safety test on integer records gives exactly the future Lorentz cone intersected with the record lattice.

Above the threshold, the normalized generators freely generate a discrete group and there are spacelike integer records that are safe. The threshold is irrational, so there is no missing rational equality case. At the threshold this theorem makes no claim for real gains.

### Below the threshold

Here $c_*<1/\sqrt2$. Form the commutator $C=B_xB_yB_x^{-1}B_y^{-1}$. It fixes $z$ and $(1,c_*,c_*,0)$, a timelike vector. On the remaining negative-definite two-plane it is a rotation. Direct multiplication gives

$$
\operatorname{tr}C=(2-4u^2)^2,\qquad u=(\lambda-1)^2/(4\lambda),\quad 0<u<1.
$$

If the rotation had finite order, the trace would be an algebraic integer as a sum of roots of unity. Being rational it would be integral. The rational number $2-4u^2$ would then itself be integral, so $4u^2$ would be one of $1,2,3$. Only 1 is a rational square. It requires $u=1/2$, giving $\lambda=2+\sqrt3$, impossible for rational gain. Thus the powers are dense in the rotation circle. For the smallest update the two moving eigenvalues satisfy $256z^2-449z+256=0$.

Repeat for all signs on $x,y$. The closure contains rotation circles fixing timelike axes $(1,\pm c_*,\pm c_*)$ in the three coordinates $(t,x,y)$. To see that the tangent directions span the three-dimensional Lorentz algebra on those coordinates, the generator fixing a vector $v$ is proportional to

$$K(v)=\begin{pmatrix}0&-v_y&v_x\\-v_y&0&v_t\\v_x&-v_t&0\end{pmatrix}.$$

Indeed $K(v)v=0$, it is skew for the Lorentz form, and the stabilizer algebra of a timelike vector in this three-space is one-dimensional. The four axes span the three-space and $K$ is linear and injective. Repeating with the other coordinate planes supplies all three boosts and all three spatial rotations. Select six independent tangent directions. The product of their six circle paths has invertible derivative at zero. The inverse function theorem gives an open identity neighborhood in the closure. An open subgroup of the connected identity component is that component.

A spacelike vector can be sent to a negative total by a proper future-preserving Lorentz transformation. Rotate its spatial part onto one axis and boost against it with velocity greater than $t/\|\mathbf x\|$ if $t\ge0$. Strict negativity persists on an open neighborhood, so a finite word already detects it. Future-cone records are preserved by every generator. This proves the small-gain assertions.

### Above the threshold

Here $c_*>1/\sqrt2$. Choose a rational $q$ with $1/\sqrt3<q<\sqrt{2/3}\,c_*$. Start with $(1,q,q,q)$. Its $Q$ is negative. Write $\mathbf w=\mathbf x/t$ whenever $t>0$. Initially $\|\mathbf w\|<\sqrt2\,c_*$, so at most one component can satisfy $|w_i|\ge c_*$. Initially none does.

A signed generator in direction $\epsilon i$ with $u=\epsilon w_i>-c_*$ multiplies the total by $g+hu>1$. Its signed new component equals

$$\frac{h+gu}{g+hu}>c_*,$$

since the fraction is increasing and sends $-c_*$ to $c_*$. As $Q<0$ and the total increases, $\|\mathbf w\|^2=1-Q/t^2$ decreases. The new signed component therefore occupies the only possible region above the threshold. Every next letter except the exact inverse obeys the same premise. Induct on a reduced word. Every total stays positive. Clearing denominators and multiplying by four produces an actual integer record via $H^{-1}=H/4$.

No nonempty reduced word fixes this starting point or even returns it to the open region where every component has magnitude below $c_*$. This excludes relations and an accumulation at the identity, proving freeness and discreteness. For $\lambda=7$, $(400,236,236,236)$ is a witness. Its underlying counts are $(277,41,41,41)$.

**Consequence.** Demanding safety under *all* qualifying integer updates gives the same cone, since the smallest one already suffices and the others preserve it. No selection of one preferred gain is required. In contrast, a theory permitting only one large gain and its orientations has the same invariant metric but allows more states. The permitted operations determine the boundary.

## 6. What becomes inevitable under completion

**Records.** The integer cone is exact without limits. Under rational mixing and normalization, every rational point of the ball $t=1,\|\mathbf x\|\le1$ is represented. Apply $H/4$ and clear denominators. Its ordinary real closure is the full three-ball. A physical stipulation that arbitrarily accurate preparations have realizable limits promotes this completion to a state space. The countable rational system itself is a counterexample to any claim that a continuum was logically required by finite pairings.

**Order and time orientation.** Regard records as displacements in an additive affine space, and set $p\preceq q$ if $q-p$ is safe. The cone adds and intersects its negative only at zero, giving a partial order. The uniform record points to the designated future because our detector tests for a nonnegative total. Reversing the detector polarity selects its opposite. None of this amounts to an autonomous succession of pairings.

**A clock.** On future timelike displacements require a nonnegative continuous clock reading invariant under the normalized updates, additive on collinear displacements in the same direction and equal to one at $(1,0,0,0)$. Density gives invariance under the whole connected Lorentz group. Any future timelike displacement can be transported to $(\sqrt Q,0,0,0)$. Additivity and continuity fix the reading there. Thus the only such clock is $\sqrt Q$, extending to zero on the null boundary. This uniqueness is a statement about an ideal clock once its calibration and behavior are specified.

**Space.** For a chosen unit future vector $u$, define simultaneous displacements by orthogonality to $u$ under the polarization of $Q$. In that three-dimensional subspace $-Q$ is positive definite. A change of observer changes the subspace, leaving the spacetime interval invariant. Without the choice of observer there is no preferred simultaneity. Without an identification of displacements between actual events, the construction supplies a record space and its order.

**Relative velocity.** On future unit vectors any continuous invariant distance additive along the orbits of a boost through the rest vector is determined up to scale. Boosts along one axis multiply the gains, so the additive length is $c\log\lambda$ for $\lambda\ge1$. Conjugating to that axis gives $c\,\operatorname{arcosh}\langle u,v\rangle_Q$, the hyperbolic distance on the unit hyperboloid. Taking the least normalized update to have displacement one sets $c=1/\log 2$. This negatively curved observer space already occurs for a flat spacetime. It cannot alone diagnose gravity.

## 7. Quantum mechanics with an explicit composition test

No complex scalar was used in the cone proof. After real completion, write

$$H=\tfrac12\begin{pmatrix}t+z&x-iy\\x+iy&t-z\end{pmatrix}.$$

Then $\operatorname{tr} H=t$ and $4\det H=Q$. The cone is exactly the positive Hermitian cone because the eigenvalues are $(t\pm\|\mathbf x\|)/2$. This is the familiar [Hermitian representation of Minkowski space](https://www.ks.uiuc.edu/Services/Class/PHYS480/qm_PDF/chp11.pdf). Here it is a representation of an already derived integer test.

**Local measurement.** Require probabilities to respect mixtures. On normalized states each affine two-outcome probability is $p(\mathbf x)=a+\mathbf b\cdot\mathbf x$. Its range lies in $[0,1]$ exactly if $\|\mathbf b\|\le\min(a,1-a)$. Equivalently $p=\operatorname{tr}(EH)$ with $E=aI+\mathbf b\cdot\boldsymbol\sigma$ and $0\le E\le I$, using the three Pauli matrices. If all such tests are available, the single-cell effects are exactly the qubit effects. The normalized transformations preserving total in the connected completed Lorentz group act by all spatial rotations. This identifies the local reversible rotation group, **provided** those limits act operationally on the cell. Boosts need not preserve total. They cannot all be interpreted as deterministic normalized quantum channels.

**Finite composites.** Use the operational framework of [de la Torre, Masanes, Short and Müller, Theorem 2](https://arxiv.org/pdf/1110.5482#page=2). Assume identical qubit systems, local tomography (joint local statistics distinguish all states), local preparations, measurements and reversible rotations, ordinary mixing and valid probabilities. Transformations extend to spectators and can be reassigned to any corresponding copies. Assume a single allowed reversible gate $G$ with allowed inverse such that for some local rotation $R$, the transformation $GRG^{-1}$ is outside the product group of local rotations.

This gate need not have a continuously adjustable parameter. Take a continuous local path $R(t)$ from the identity to $R$. Then $G R(t)G^{-1}$ is a continuous path of allowed reversible transformations starting at the identity and ending outside the local group. It supplies the continuous reversible interaction in Theorem 2. Under the paper's hypotheses its conclusion is standard quantum states, measurements and transformations on finite composites of qubits. A concrete gate satisfying the premise is controlled bit flip, which conjugates a control-axis rotation into a rotation generated by a two-site product. Its availability is additional to the pairing law.

The resulting classification is finite qubit quantum theory under those composition conditions. It does not derive a Hamiltonian, field content or arbitrary infinite-dimensional quantum theory. A model permitting only separable mixtures and local operations can have precisely the same local ball while lacking entangling dynamics. This shows why the interaction premise matters.

## 8. What gravity can be forced to do

The finite program above fixes a local cone and a quadratic form. Gravity brings a different question. How are frames at distinct events identified? Giving identical four-label apparatuses a common global frame is consistent and flat. Assigning independent Lorentz connections between apparatuses is also consistent with the same local tests. Around a square, putting identity on every connection has trivial holonomy. Putting one of the normalized boosts on one link and identities on the others has nontrivial holonomy. The onsite tests cannot distinguish these assignments alone. No loop of comparisons at a single cell establishes spacetime curvature.

### 8.1 A derivation in the spherical sector

Here is a direct connection to the workspace results in gravity-cells/selection.md, dimensions.md and Join.lean. After Theorem A the positive cone required by the update theorem has an operational derivation. Its propagation interpretation is an additional input.

Take an additive repeated write $T=I+D$ on the real cone with $T^2=I+2D$ and $T$ positive. Then $D^2=0$ and $T^m/m\to D$, so $D$ is positive. For nonzero $D$, the image of the order unit is nonzero and cannot be an interior element, since applying $D$ again gives zero. A boundary ray of the three-ball cone is extreme. Every positive input is bounded by a multiple of the order unit, so the entire positive image lies on this one ray. Positivity and square-zero now force

$$ D(t,\mathbf x)=a(t-\mathbf s\cdot\mathbf x)(1,\mathbf s),\quad
\|\mathbf s\|=1,\ a>0.$$

Indeed the positive functional multiplying this ray must vanish on the same ray, so its coefficient vector is a positive multiple of $(1,-\mathbf s)$. The direction and gain remain free. In particular if no direction is supplied and full rotational covariance is required of one fixed write, the only such write is zero. This is a concrete obstruction to extracting a nonzero source from an undistinguished cell alone.

On an ordered table of $N^2$ addresses require nonnegative writes preserved under all order-preserving insertions of labels. There are only three possible address classes $<,=,>$. Their fractions are $(N-1)/(2N),1/N,(N-1)/(2N)$. If the mean write vanishes as $N\to\infty$, positivity forces both strict-class maps to vanish. Thus a uniform average leaves $1/N$ of the equality write. Repetition adds exactly. This recovers the attenuation argument of the workspace without stipulating an inverse radial law.

To give this a physical reading, orient $\mathbf s$ radially, let every address cover equal area on a round sphere, set $r=hN$, and identify the common updated quadratic symbol with a propagation metric. Write $u=t+\rho$, $w=t-\rho$ for the radial decomposition $\mathbf x=\rho\mathbf s+\mathbf y$. The selected update sends $u$ to $u+F w$ with $F=2a\,j(v)/N$ for accumulated count $j(v)$. Negating the resulting form and setting $t=V,\rho=V+R$ yields

$$2VR+(1-F)R^2+\|\mathbf y\|^2.$$

With $\|\mathbf y\|^2$ the angular cotangent norm on the sphere of radius $r$, this gives, in the opposite spacetime sign convention,

$$ds^2=-f(v,r)\,dv^2+2\,dv\,dr+r^2d\Omega^2,\qquad f=1-H(v)/r,\quad H=2ahj(v).$$

A smooth limit and a common propagation law for probes have been assumed. Independently, on this metric the angular Ricci component is $1-f-r\partial_r f$. Thus vanishing angular Ricci curvature is equivalent to precisely this radial dependence. Substitution gives only $R_{vv}=H'(v)/r^2$ nonzero. The verification script computes all sixteen components. With $H=2G M$ this is the ingoing Vaidya sector and the constant-mass exterior is Schwarzschild. See [the spherical radiation geometry](https://arxiv.org/abs/gr-qc/0308013). The value of $G$, the orientation of the incoming stream and identification of its energy are not predicted by the update.

### 8.2 General metric dynamics

Once a smooth four-dimensional spacetime metric is supplied, restrict its field equation's geometric side to a symmetric, divergence-free, natural rank-two tensor of the metric through second derivatives, with no extra background fields. [Navarro and Navarro's treatment of Lovelock's theorem](https://arxiv.org/abs/1005.2386) leaves precisely the linear combination $\alpha G_{\mu\nu}+\beta g_{\mu\nu}$. Nonzero curvature response and a universal linear source give $G_{\mu\nu}+\Lambda g_{\mu\nu}=\kappa T_{\mu\nu}$, with constants still to be specified. An exactly flat vacuum sets $\Lambda=0$. The physical assumptions are doing real work. Higher derivatives, extra fields or a separate connection enlarge the possibilities.

## 9. What is forced at each step

| Desired conclusion | Sufficient assumptions and remaining choice |
|---|---|
| Unique interval | First ambiguous four-label cell, additive signed records, reversible pair-total gains and equal treatment of both internal differences. Unique invariant quadratic form up to scale. |
| A continuous geometry | Finite safety tests already identify the lattice cone. Completion of normalized rational mixtures gives the full ball. Realizing limits physically is a further requirement. |
| Three spatial directions | Three independent pair contrasts on the minimal cell. Calling them spatial requires interpreting records as event displacements. |
| Physical time | Additive event displacements, choice of time orientation, standard of duration and clock covariance force proper time on inertial segments. |
| Causal orientation | Nonnegative final total chooses a cone sheet. The bare law is invariant under exchanging the order of two matchings. |
| Gravity | The stated table assumptions and propagation identification force a spherical radial response. General relativity follows only with the stated natural metric dynamics assumptions. |
| Quantum theory | Complete local effect and rotation availability, identical locally tomographic qubits, and the interaction test give finite qubit quantum theory. |

The central falsifiable difference is already arithmetic. A system allowing the smallest reversible update rejects every spacelike record in finite time. One allowing only sufficiently large jumps can retain extra records forever. Both obey the same pairing law and preserve exactly the same quadratic form. Measuring which operations are available is therefore essential.

## Verification

Run `./check.sh /path/to/built/obelisk-v6` with Lean 4.36.0, the checkout's built Mathlib, and Python 3 with SymPy. PairGeometry.lean checks the minimal gain arithmetic, change of variables, quadratic identity, diagonal coefficient implication and the full integer safety equivalence. The executable checks verify exact matrix identities, the invariant-space rank, the tangent span at the smallest gain, a grid of 83,521 records, the general commutator trace, the large-gain control through length seven and the Ricci tensor. Finite controls do not prove the infinite-word gain classification. The density, freeness and physical implications are written deductions, with published inputs identified above.


### Replay of the distinguishing experiment

Start with counts $(277,41,41,41)$. The contrast vector is $(400,236,236,236)$, with $Q=-7088$. At gain seven it satisfies the all-word safety proof above. At gain two, subtract along the following axes using the raw integer maps. The total first increases and then fails.

| Step | Axis | Total | x | y | z |
|---:|---|---:|---:|---:|---:|
| 0 | — | 400 | 236 | 236 | 236 |
| 1 | x | 1292 | −20 | 944 | 944 |
| 2 | y | 3628 | −80 | 844 | 3776 |
| 3 | z | 6812 | −320 | 3376 | 7996 |
| 4 | z | 10072 | −1280 | 13504 | 19544 |
| 5 | z | −8272 | −5120 | 54016 | 67504 |

A positive initial count table and a Lorentz invariant shared by every update do not decide the outcome. The allowed finite comparisons decide it.
