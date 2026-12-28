# Where a distinction survives

This reading guide separates the [original D1–D7 and F1–F22 documents](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/) from realizations and historical claims. [Framework](../../framework-20261223/FRAMEWORK.md), [algorithm](../../algorithm-20261223/ALGORITHM.md), [study index](../../algorithm-20261223/STUDY-INDEX.md), [language](../../obl-20261223/OBL.md), [derivation](../../obl-20261223/DERIVATION.md), [v6 theory](../../2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md) and [definitions](../../2-core-and-proofs/20261222-repo-obelisk-v6/lemmas/DEFINITIONS.md) are navigation aids. The selected theorem sources below carry the hypotheses. The [operational reconstruction](../../recovery-20261228/reports/THE-OPERATIONAL-SPINE.md) and [recovered excerpts](../../recovery-20261228/reports/Codex-verbatim-load-bearing-excerpts.md) retain the distinction between history and later proof.

## Dependency map

Arrows indicate a construction or inference. A label on an arrow introduces an input.

```text
Comparisons of expressions                    Cases, readings, allowed questions
  | binary, symmetric, self-silent              | equality of records
  | and a positive pair                         v
  v                                           Fibres and invisible pairs
Other on bits = XOR                             | target --> force, freedom, recovery
  | comparison profiles and their span          | menu and view --> future equivalence
  v                                             | probability --> conditional entropy
Alternating binary pairing B                    | required pairs --> nonzero reports
  | transvections, silent spaces                | XOR closure + minimum --> saturation
  |                                             | common law --> parity entropy theorem
  +-- signed lift and square data --> Clifford realizations, split or quaternionic
  +-- graph presentation + local flips --> cycle invariants
  +-- chosen ports and gluing --> line composition, loss or recovery of junctions
  +-- specified forms and chart --> interior, interface, exterior

Private state, output and local uptake --> constraints on what can cross a contact
  | permitted actions + specified obligation --> compatible choices, sometimes one
  | hidden transition + preparation + observation --> possible indivisibility

Fusion, associativity, higher coherence and topological data --> candidate SymTFT
```

The two starting columns meet when the readings are comparisons. The recovery theorem applies well beyond binary linear algebra. Nothing in the diagram installs a priority, external agent, clock, law of probability, cost objective or required physical interpretation.

## The primitive calculation

**Architecture.** Two meet. Two change. Two remain two. In the [deterministic interface](../../obl-20261223/checks/Obl.lean#L344), where the state and update maps have been supplied, the joint result is

$$(s,t)\mapsto(\operatorname{take}_A(s,\operatorname{put}_B(t)),\operatorname{take}_B(t,\operatorname{put}_A(s))).$$

Both inputs to the uptake maps use the old emissions. Neither expression has to inspect its peer's private state. The type alone allows constant or silent projections. Whether private states change cannot be inferred by looking at just one public column. A turn on a profile and the outer line returned by a composition describe particular readings of a meeting.

**Binary algebra.** For arbitrary expressions the comparison $D$ is supplied. On a two-element answer alphabet the only symmetric, nonzero, self-silent comparison is XOR. An anchor $a$ has profile $p_a(x)=D(a,x)$. Passing to sums of profiles identifies comparison-equivalent expressions. The extension

$$B\left(\sum_i p_{a_i},\sum_j p_{b_j}\right)=\bigoplus_{i,j}D(a_i,b_j)$$

is well-defined because a zero profile vanishes on each anchor and symmetry handles either side. It is alternating and nondegenerate on that image. The free presentation before quotienting may have a radical. One positive pair gives a symplectic plane, and every finite-dimensional such image has even dimension. The transvection $T_a(v)=v+B(a,v)a$ squares to the identity by self-silence. Its fixed inputs are one reason to distinguish a total mathematical turn from a positive interaction.

**Formation.** With the supplied reading operations `other` gives XOR and `change` gives the product of bits. Affine expressions have even XOR over the four two-bit cases. The product has odd XOR. The [dictionary](../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md) and [Fundamental](../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/Fundamental.lean#L360) relate the four-case obstruction to the alternating determinant on two comparison charges. Product placement, constants and sharing determine a resource question. Being computable from a joint record does not make a product a free affine reading.

## Which orthogonality?

1. **Pairs and questions.** $S^\perp$ consists of pairs agreeing on every member of $S$. By [Perp](../../3-studies/memory-and-records/earlier/minimum-recovery/perp/Perp.lean#L37) a target descends to the record exactly when it belongs to the double polar. No weights or distances enter.
2. **Binary pairing.** $A^{\perp_B}$ consists of profiles silent to $A$. For linear readings on the entire space the hidden differences form this annihilator. Restrict the domain and some of those differences can vanish from the experiment. Self-silence is normal for an alternating form.
3. **Signed incidence.** Write a binary answer as $Y=(-1)^T$. A pair is blind to it iff the signed difference vector $e_x-e_y$ has zero dot product with $Y$. For a target-opposite pair it is the sum $e_x+e_y$ that has zero dot product. Under equal weights the target is orthogonal to the constant on that pair. This is where changing the vector in the orthogonality statement reverses the answer.
4. **Weighted functions.** Set $m=E[Y\mid R]$. The residual $Y-m$ is always orthogonal to all functions of the record. $Y$ itself is orthogonal to all of them precisely when $m=0$ almost surely, equivalently $H(T\mid R)=1$ bit. Orthogonality to just one column is weaker. Exact recovery on the support is equivalent to zero residual variance and zero conditional entropy. Full support is needed for a conclusion about every permitted case.
5. **Characters.** Summing over the whole binary cube gives orthogonal characters. Weighted products satisfy $E[\chi_s\chi_t]=a_{s\oplus t}$. Under uniform mass on nonzero words, distinct characters have inner product $-1/(2^d-1)$. Under any positive law on $N$ distinct reports the full family spans all real functions on those reports by inversion. Centering removes one dimension, giving covariance rank $N-1$, the finite calculation behind the historical G00579 claim. This rank counts directions in a real function space.
6. **Operators.** Orthogonal projections and orthogonal state vectors presuppose an inner product. Anticommutation of signed generators is an operator relation. Neither is the combinatorial definition of blindness.

For the fair-pair test, maximize residual entropy over two equiprobable opposite-answer cases chosen for the question. The maximum is one on failure of recovery and zero on success, taking the empty family to have value zero. That extremum and entropy under a fixed population law answer different questions. For a single Bernoulli bit, independent copies disagree at rate $2p(1-p)$. Its doubled value $4p(1-p)=1-(EY)^2$ and $h_2(p)$ determine one another. They are different numerical functions. [Entropy](../../3-studies/memory-and-records/earlier/minimum-recovery/entropy/Entropy.lean#L58) checks the folded recovery. [Shannon](../../2-core-and-proofs/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Information/Shannon.lean) also uses a loss relative to uniformization. In bits $D_{\mathrm{KL}}(P\Vert U_2)=1-h_2(p)$, which runs the other way.

## Where the algorithm enters

Fix the cases, currently retained readings, target, allowed tests and costs. Partition the cases, return a collision if a target varies within a fibre, and test prospective repairs against **all** target-opposite pairs still inside the fibres. For the next use, check agreement of permissions and named successor records under the chosen actions. Include refusals if observable. On a finite deterministic interface iterating this refinement gives equivalence by all observable futures. The empty continuation protects present readings. The resulting classes describe sufficient memory for those experiments. Their count is separate from the number of gap reports, Shannon entropy, program size and acquisition cost.

[First-session studies](FIRST-SESSION.md) show how selection changes with the survival question. [Continuation](continuation/README.md) tests a stronger interpretation of eventual occurrence. The algorithm can test a specified obligation without itself constituting a rule for sovereign expressions.

## What else can be joined?

| Topic | Established or conditional calculation | Input that still matters |
|---|---|---|
| Interior and exterior | [FormBoundary](../../2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/FormBoundary.lean) gives $4\det(\rho-hI/2)=(1-h)^2-r^2$. In the chart the strict interior is positive definite, the lateral boundary rank one away from the zero apex, and the strict exterior indefinite. | A chart, scale convention, parameter range and field. A rational indefinite form can lack rational null directions. A rank-one locus, an observable boundary and a topological defect require separate identifications. |
| Orientation and sign | [SignBit](../../framework-20261223/checks/SignBit.lean) restricts a symmetric additive self-silent turn-invariant bit killing the radical to zero or $B$. [ConstitutiveDistinctions](../../2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/ConstitutiveDistinctions.lean) isolates the no-preferred-nonzero condition. | Realizing a nontrivial central sign and choosing squares are distinct steps. $q=xz$ and $q'=xz+x+z$ have the same polar form. They give split and quaternionic signed planes. A square of $-I$ gives order four in the lift. |
| Clifford and statistics | [SpinBoundaryN](../../2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/SpinBoundaryN.lean) checks $W_vW_w=(-1)^{B(v,w)}W_wW_v$ and $W_v^2=(-1)^{q(v)}I$ in the chosen tensor realization. A bosonic maximal commuting family also has $q$ zero throughout. | An anticommuting family, fermionic occupation operators, physical exchange and a spin-statistics theorem are distinct levels of structure. No particles follow from the binary pairing. |
| Entropy and operators | [OneBitClifford](../../2-core-and-proofs/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Information/OneBitClifford.lean#L180) relates a one-bit Rényi-2 gain in both complementary sectors to anticommutation. [Born](../../3-studies/memory-and-records/earlier/minimum-recovery/from-otherness/Born.lean#L58) obtains the two-state response. | Finite real symmetric projections, a Lüders operation and specified preparations for the first theorem. An affine effect on the whole ball bounded in $[0,1]$ attaining both endpoints for the second. |
| Gauge | [AllSizes2](../../framework-20261223/checks/AllSizes2.lean) compares binary edge data up to vertex flips by loop sums. The scale quotient identifies equivalent presentations under a different action. | One must identify the allowed changes of representative and the actual observables. Gauge equivalence alone does not prescribe gauging, an anomaly or a dynamical field. |
| Fusion and SymTFT | [MirrorTwoCategory](../../2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/MirrorTwoCategory.lean) shows the swap moves the original cocycle class. The symmetrized class extends to $D_8$. Gauging a specified subgroup enters the proposed non-invertible construction. | Higher coherence and categorical theorems cited in that source, changed cocycle data and gauging. A sandwich requires a topological bulk and boundary conditions. Erasing the junction in $AB,BC\mapsto AC$ alone gives none of those data. |
| Indivisibility | [Divisible](../../2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/Dynamics/Divisible.lean) uses a reversible four-cycle labelled 0011. Uniform preparation within a label gives identity, identical columns, then swap. No stochastic map can separate two identical columns. | A hidden dynamics, preparation and an observation. Neither phase nor quantum interference is needed for this obstruction. |

The indicated files are sources for these statements. The local replay receipts in this study certify their explicitly listed targets only. No global Lean build or completeness of the historical archive is claimed.

## Reading order

Begin with one pair, then fibres, products and repair. Pass to the space of differences and minimum XOR covers. Introduce probability explicitly and compare the laws in [the ideals study](IDEALS.md). Next examine futures, continuation, two ends and the role of a retained junction. Follow the binary form into signed lifts, gauge, Clifford examples and the geometry of the charts. Test indivisibility before invoking amplitudes. Finally ask what additional data make a fusion or topological construction work. Curvature, energy, mass, locality, causal order and gravity need their own derivations or countermodels.
