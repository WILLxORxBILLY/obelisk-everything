# G. General finite realization, composition and preservation

**L3 disposition:** the filled-carrier, homothety, old-pole and q-observer constructions below are historical conditional mathematics. Abstract compatibility, bounded product, association and finite-additivity arguments survive on their stated domains. S9/S10/H9/H10 supplies the revised geometry/interior/composition; no whole-model transfer is inferred.

> Edition1.4: this chapter's populated interior, slice coarsening and historical pole labels remain valid auxiliary/historical mathematics. They are not the current semantic assignment. proofs/surface.md gives the explicit surface-only replacement and assumption match; the original algebraic and geometric statements below are preserved.

This chapter supplies a family-level result, rather than interpreting the three- or four-token construction as universal. Every theorem below is written mathematics; existing `Semantics.lean` already kernel-checks the abstract downward-closed package-region theorem, and existing `Joined.lean` checks the selected scalar update/observation core. The full partition, prescribed contacts and general population construction here are not asserted to be newly kernel-certified.

## G0. Meaning and limits of the quantifiers

H24863 asks that the semantic space be occupied by what the axiom does not reject. H24867 names semantic resolution and the descriptive/normative axes. H26339 supplies discrete beliefs, their possible contact or noncontact with the worked surface, and a gap that may grow or shrink. H27035 leaves the interaction mechanism measurement-dependent. H24597 and H24660 require a declared adoption readout while retaining distribution and associations. L2R2824 revises that meaning to activation of commitment, and L2R2872 restricts corresponding operative readouts to positive values. Legacy adoption-named records below retain their bounded-data mathematics; a current application supplies activation evidence, retained coalitions/history and the compatibility rule, not a mere assent count. These are the source interfaces the construction connects. The finite represented belief universe, classical package-intersection semantics, cell placement, positive-score Tenet bridge, contact channel, metric and transition formulas are mathematical choices, not deductions of a unique author-approved instrument.

H34516 fixes the geometric referents: ideal maps to the local axiom A; the axiomatic cone/edges realize its theoretical allowance boundaries; the enveloping scaffold/obelisk is the observed representation of the ideal, as corrected by L2R2624; the perfect cone surface is the ideal theoretical representation. Consequently a source-linked application declares K=K(A), rather than choosing an unrelated K while claiming it follows from A. proofs/axiom-allowance.md supplies one optional formal candidate A_K for every finite downset, without replacing nonrejection by entailment or claiming Euclidean geometry follows uniquely from logic.

The result quantifies over every finite represented belief set and every nonempty downward-closed admissibility family on it. It therefore covers every such finite compatibility structure, not merely a list of named tokens. It does not claim to represent all human meaning in a finite vocabulary, preserve arbitrary truth-functional semantics, or derive physical causality from semantic geometry. The package worlds are partial admitted packages, not complete truth valuations. In particular the empty world prevents any represented positive token from becoming entailed merely by this nonrejection construction. Additional entailment data, if an application requires it, would be an additional interface.

## G1. Exact representability and its obstruction

Let B be a finite set, possibly empty, and write P(B) for its power set. A family K⊆P(B) is *admissible* when it is nonempty and downward closed: if W∈K and F⊆W then F∈K. Consequently ∅∈K. Tokens b for which {b}∉K are explicitly rejected, rather than silently deleted from B.

**Theorem G1 (necessary and sufficient finite intersection representation).** For a family K⊆P(B), the following are equivalent:

1. K is nonempty and downward closed.
2. There is a nonempty universe Ω and a region U_b⊆Ω for each b∈B such that, for every F⊆B,

   F∈K if and only if ⋂_{b∈F} U_b is nonempty,

   where the empty intersection is Ω.

When these conditions hold, one may take Ω=K and U_b={W∈K:b∈W}. In this representation every admitted package is itself an explicit witness.

*Proof.* For 2⇒1, the empty intersection is the nonempty universe, so ∅∈K. If F⊆W and the intersection for W contains x, then x belongs to all regions indexed by F, so F∈K. For 1⇒2, if F∈K then world F belongs to every U_b for b∈F. Conversely, a world W in that intersection contains F; W∈K and downward closure give F∈K. This also treats F=∅, witnessed by world ∅. ∎

This criterion is exact for this intersection interface, not a decree that all philosophical nonrejection systems must obey classical intersection semantics. The minimal obstruction to downward closure is B={b}, K={{b}}: the demanded nonempty b-region would force the empty package to be admitted too. A second useful obstruction is K={∅,{p,n}} with B={p,n}: a nonempty joint region necessarily makes both unary regions nonempty, contrary to this K. If K=∅, no nonempty semantic universe can represent its empty-package rejection. The surviving theorem is precisely G1 for downward-closed, nonempty K; other source interpretations require a different semantic interface rather than a falsified claim about this one.

Individual nonrejection does not imply joint nonrejection: K={∅,{p},{n}} has two nonempty unary regions with empty intersection. Conversely, singleton B or K={∅} is no failure of the theorem: all rejected-token regions are empty and all cone positions carry the empty world. Such a structure simply cannot supply an admitted contacting token for a nonstationary token-driven witness.

## G2. Full cone occupancy with arbitrary finite prescribed contacts

Fix an admissible K, and enumerate its N≥1 worlds as W₁,…,W_N. In the closed unit disk D⊂R² choose distinct interior anchors v_j=(c_j,1/4), where

c_j=−1/2+j/(N+1),  1≤j≤N.

Each c_j lies strictly between −1/2 and 1/2. The enumeration is a representation choice, not a ranking of ideals or beliefs.

Let Z be any finite set of distinct points on the unit circle. For each z∈Z specify a required-positive package P_z⊆B and, optionally, a required-absent package N_z⊆B. These constraints describe the intended occupant at that contact point. Multiple required tokens at the same point are collected in the one P_z; distinct points impose independent constraints.

**Theorem G2 (prescribed-contact criterion and full cells).** A disk partition (E_W)_{W∈K} with all cells nonempty, every anchor v_j in E_{W_j}, and with the occupant W(z) at each z satisfying P_z⊆W(z) and W(z)∩N_z=∅ exists if and only if

P_z∈K and P_z∩N_z=∅ for every z∈Z.

When these conditions hold, such a partition can be chosen Borel measurable.

*Proof.* Necessity: the prescribed occupant belongs to K, so downward closure gives P_z∈K; a member of P_z∩N_z could neither be present nor absent in that occupant. Sufficiency: away from Z assign (x,y) to the least index j minimizing |x−c_j|. Finiteness ensures a minimum and the tie convention makes assignment unique. At z∈Z override the assignment and give z to world P_z, which is admitted and omits N_z. Also assign the disk center0 to the empty world. No anchor lies on the unit circle or at0, so neither kind of override changes an anchor. All anchors lie inside the disk because |c_j|<1/2 and their second coordinate is1/4. At its anchor v_j the distance to c_j is zero and all other distances are positive, so its cell remains nonempty. This defines one occupant everywhere, hence a partition. The center thereby represents the empty package (no added token commitment); this is a conditional coordinate realization of H24871, not a claim that every standalone word has empty semantic content. Nearest-code comparison sets are finite intersections of closed or open half-plane conditions; changing finitely many singleton assignments preserves Borel measurability. ∎

In particular, a token b can have a content-aligned contact iff {b}∈K. Any finite collection of individually admissible tokens can receive distinct contacts, even when they are jointly incompatible. If they must share *the same* content-aligned contact point, their combined package must be admitted. The smallest co-contact obstruction is K={∅,{p},{n}} with both p and n required at the same point. They may contact opposite poles but cannot occupy one exact semantic point together. This is an obstruction to shared semantic occupancy, not a ban on physical interactions between inconsistent people.

## G3. Full nonapex composition and semantic resolution

Define the fixed cone

C={(x,y,h):0≤h≤1, x²+y²≤(1−h)²},

its apex a=(0,0,1), and, for 0≤h<1, F_h(v)=((1−h)v,h). For phase φ let R_φ be planar rotation. Put E_W^φ=R_φE_W and

R_b(h,φ)=F_h(⋃_{W∈K:b∈W} E_W^φ).

**Theorem G3 (full nonapex composition).** For every h∈[0,1), phase φ and F⊆B, every point of the cone slice F_h(D) has exactly one admitted-world occupant, and

⋂_{b∈F} R_b(h,φ)=F_h(⋃_{W∈K:F⊆W} E_W^φ),

where intersections are relative to F_h(D). This region is nonempty exactly when F∈K. Every prescribed contact occupant in G2 has the same token content as its inverse scaffold marker. Horizontal distances between corresponding slice points are multiplied by 1−h; distinct anchors remain distinct below the apex.

*Proof.* Rotation and F_h are injective bijections onto their images, so they transport a partition to a partition and preserve nonempty cells. A point belongs to all R_b for b∈F iff its unique occupant contains every b∈F. This gives the displayed identity. If F∈K, its own cell witnesses nonemptiness. If any occupant contains F, downward closure gives F∈K. The same argument treats F=∅ using the relative slice universe. At a prescribed point z the occupant P_z contains its required tokens, so its rotated and lifted images retain that content. Finally F_h(v)−F_h(v')=((1−h)(v−v'),0), whose Euclidean length is (1−h)||v−v'||; rotation preserves this length. ∎

Full occupancy and exact joint compatibility therefore coexist on the same actual cone for *every* finite admissible K. No continuity of the discrete world-label map was assumed. Such continuity could not generally be added: the connected disk has only constant continuous maps into a finite discrete space, so two or more worlds cannot all have nonempty cells under that demand. The minimal example B={b}, K={∅,{b}} already obstructs a continuous surjective label map. Likewise a connected disk cannot be partitioned into finitely many, at least two, nonempty cells all closed (or all open), because each cell would then be both open and closed. These regularity demands are not in the recovered source; their failure is disclosed rather than hidden.

### Optional explicit semantic coarsening, beyond spatial compression

G3's metric scaling by itself is not logical abstraction. A separate finite observational quotient supplies a concrete semantic-resolution hierarchy when wanted. Index the same worlds by j=0,…,N−1 and let L be the least nonnegative integer with 2^L≥N. At level k∈{0,…,L} display Q_k(j)=floor(j/2^k). Each observed cell is the union of the exact E_W cells carrying that block index, so full occupancy persists. Level 0 retains every world, while level L collapses all worlds. If ℓ≥k, Q_ℓ(j)=floor(Q_k(j)/2^(ℓ−k)); hence coarsening composes, and its fibers only merge, never split.

Use k(h)=floor(Lh) for 0≤h<1 and k(1)=L; when N=1 every level is already trivial. This gives a declared stepwise abstraction scale attached to semantic height while the geometric horizontal scale remains 1−h. The enumeration and height thresholds are added observational choices, not author-ratified semantic rankings. No claim that a pairwise metric threshold is an equivalence relation is needed. At each level direct image preserves nonemptiness of every *joint region computed upstream*, but separate coarse unary regions can overlap spuriously; the G1 two-token incompatible-pair example demonstrates this as soon as their world blocks merge. Thus the precise gain in coarseness and loss of recoverable joint information are proved, not inferred merely from a height label. The main fine-cell compatibility theorem remains exact at every nonapex height independently of whether this optional observation is used.

## G4. Boundary contacts and roles without named-token assumptions

Fix c=(0,0,1/2) and q>0. Let B_q=c+(1+q)(C−c), with scaffold ∂B_q. The cone is fixed; B_q is a current auxiliary scaffold carrier. For z on the unit circle define

m_q,φ(z)=((1+q)R_φz,−q/2).

**Theorem G4 (same-token boundary contact).** Every m_q,φ(z) lies on ∂B_q. If b∈P_z, its inverse cone-base point (R_φz,0) lies in R_b(0,φ). This remains true for every q>0 and every φ.

*Proof.* The marker is c+(1+q)((R_φz,0)−c), so it belongs to B_q. All points of B_q have third coordinate at least −q/2. Every ball around the marker contains a point with smaller third coordinate and therefore outside B_q. Since C is compact and homothety continuous, B_q is closed; the marker belongs to its boundary. The content statement is G2/G3 at h=0. These arguments use arbitrary q>0 and φ, proving the claimed uniformity. ∎

Give any selected token b either no contact or one or more sites z whose P_z contains b. Define I(b)=1 when at least one site is selected for b, and I(b)=0 otherwise. This keying uses the same B as the holdings and semantic regions. The contact mechanism below uses I(b), so it is not unused label metadata. Contacts of rejected tokens are impossible under exact content alignment; dropping content alignment would be a different declared interface.

The four cardinal points Z₄={(1,0),(0,1),(−1,0),(0,−1)} can be assigned the roles is, ought, isn't, ought-not. If an application requires a specific package P_z at each pole, G2 gives the exact feasibility criterion. If it requires four distinct role tokens, B must contain four distinct tokens, each singleton admitted; these conditions are sufficient by assigning one to each cardinal. No joint admission of all four is needed because the sites are distinct. If distinctness is not required, one admissible token can occupy more than one role site. If roles are coordinate labels without asserted tokens, the empty package can occupy a site. Thus arbitrary K supports four geometric roles, but it does not necessarily support every demanded semantic-token assignment.

## G5. Conditional pole geometry and its frontier obstruction

Define the ambient metric d_φ(x,y)=||R_{−φ}(x_horiz−y_horiz)||₁+|x₃−y₃| and the available material-contact domain M_q,φ={m_q,φ(z):||z||₂=1}. The rotation is an isometry for this transported metric. The proof of J4 now applies without any dependence on B,K or N:

**Theorem G5 (uniform conditional pole geometry).** Intrinsic path distance inside B_q in metric d_φ equals ambient distance. The distance from m_q,φ((cosθ,sinθ)) to the apex is

1+q/2+(1+q)(|cosθ|+|sinθ|).

It has precisely the four cardinal minima 2+3q/2. Reciprocal distance has precisely the same four maxima. Whenever the prescribed role packages satisfy G2, these geometric poles simultaneously have the requested admitted semantic content and boundary contact.

*Proof.* B_q is convex, and the line segment between its endpoints lies within it. In the rotated coordinates each segment coordinate changes monotonically, so its L1 length is exactly endpoint distance; every path length is at least endpoint distance by the triangle inequality. The displayed distance follows by subtracting a. Since (|cosθ|+|sinθ|)²=1+2|cosθ sinθ|≥1, equality holds exactly when one trigonometric coordinate is zero, namely the four cardinal points. Distances are positive, so taking reciprocals reverses their order. G2/G4 provide the semantic and boundary claims. ∎

The metric, contact domain, reciprocal potency and assignment are explicit hypotheses of this conditional construction. They do not prove a uniquely intended metric or empirical semantic potency. Over the entire scaffold frontier the scaffold apex has distance q/2 from a, smaller than the four rim distances; replacing M_q,φ by all of ∂B_q makes the four-rim global-minimum claim false. Reference shortest curves ending at the axiom-reference apex a do not entail a material trajectory reaches it: every actual state below retains q>0.

## G6. Full population records and derived finite-step preservation

The following preservation theorem concerns static states and finite-step observations. It does not assert that every step readout may persist over physical time. L2R2872 withdraws NZ. T3 in proofs/temporal.md now includes persistent zero controls; T2/T5 retain the law/observer and window distinctions. Operative reports require compatible positive activation.

Fix one immutable local axiom A with a declared fixed allowance interpretation K=K(A), and a finite nonempty participant/receptor set P. A record D contains, for every i∈P, its persistent identifier, declared score a_i∈[0,1], positive weight w_i with Σ_iw_i=1, held package H_i⊆B, its exact joint-permission tag [H_i∈K], and any additional typed attributes. The joint-admissible subclass has H_i∈K for every i; this is a construction restriction, not a source law that real people never hold inconsistent packages. Retain an arbitrary relationship graph G on these same identifiers, subgroup labels, and a declared evidence record. These are stored data, not reconstructed from an aggregate. Rejected holdings remain intact and tagged rejected: their individual contents can each have regions even when their joint region is empty. No single admitted-world occupant can contain a rejected H_i, by G1, but retaining that record and reporting the obstruction is always possible. Missing or contradictory evidence does not justify silently dropping beliefs. All co-adoption and clustering queries may inspect the entire record. Missing measurements require separate flags and partial readouts as in M2; they are not zeros.

For this constructed family choose the *same* bridge in all states:

Tenet(i,A) ⇔ a_i>0;   L1(D)=1 ⇔ ∃i∈P:a_i>0.

This bridge is a disclosed candidate, not a restriction on every permissible application. Holding b∈H_i does not automatically say that A is observed as a tenet; theoretical holdings can persist when all a_i vanish.

Designate the adoption measurement subrecord D_adopt (scores, measurement flags, participant/weight/association information and their adoption evidence), separately from geometric progress, morale and expenditure. For this bounded auxiliary family, let s be any declared readout D_adopt→[0,1]∪{missing}; the scores themselves are supplied adoption measurements, not derived from motion. Dependence only on this designated subrecord is an explicit measurement-separation requirement, not a theorem derived from boundedness. Algebraic bounds and positive-gap preservation also hold for arbitrary bounded functions of a larger record, but those functions need not satisfy the source construct. We write s(D) as shorthand for applying s to this projection. For the optional zero-preserving family S₀ require s(D)=0 whenever all scores vanish and measurements are available. This permits weighted means, medians and appropriately selected modes without asserting they are interchangeable. The *faithful positivity* property s(D)>0⇔L1(D)=1 is now required for corresponding available system readouts by L2R2872. Means with strictly positive weights satisfy it under this chosen Tenet bridge; some medians/modes do not. The broad G6 algebra remains valid without it, but only its compatible subfamily supplies current operative reports. To preserve that subfamily through updates, choose a readout with this property on all updated records, or verify the property on each available updated state; a bounded-vector update alone is not a proof of compatibility.

A state consists of (A,D,K,q,φ,h,β) with q>0, h∈[0,1), and β one of the apex display policies in G6 below. Fix once, or explicitly record, a feasible G2 contact assignment and its partition. Its content/contact/metric maps are the formulas above, not arbitrary state fields whose preservation must be postulated.

Define one constructed step by the following explicit data choices:

1. Select a locally held token b∈⋃_{i∈P}H_i, or a null channel with I=0, a control u∈[−1,1], and a dimensionless τ∈(0,1). Use an available readout a=s(D)∈[0,1] of the *input* record.
2. Set q_next=q(1−τ a I(b)u).
3. Choose any new scores in [0,1], any new positive normalized weights, and any new held packages in P(B), with permission tags computed from K and the same participant IDs; choose any new typed attributes/graph. These form D_next. Recompute Tenet and L1 from those new scores using the same bridge. Such updates are explicit data choices from specified domains, not a demand that an unknown map preserve compatibility.
4. Choose any φ_next∈R, h_next∈[0,1) and either β_next. Reconstruct regions, scaffold, contacts and metric from the unchanged K/partition and these new coordinates. A different contact assignment may also be chosen, provided its finite positive/negative constraints pass G2; reconstruct its partition by G2 rather than assuming an arbitrary reassignment is sound.

The local channel rule explicitly ties the driving token to the retained population associations. Unheld tokens may retain potential semantic contacts but do not drive this local law. An application may separately declare an external-exposure channel set and permit b from that set; that is an added input bridge, not inferred local adoption. For missing s(D), this particular measured transition is unavailable; the application may declare a separate transition and unsigned report. We do not replace missing adoption by zero to force the formula to run.

**Theorem G6 (constructive preservation over the whole finite family).** For every finite B, admissible K, feasible prescribed contact assignment, nonempty finite P, and every initial state just described, every constructed step and every finite sequence of constructed steps has all of the following simultaneously:

- immutable A, full keyed participant/holding/attribute/graph record, correct joint-permission tags and the identical score-to-Tenet bridge; if updates select holdings in K, the joint-admissible subclass is preserved;
- bounded available adoption readout, with no adoption computed from progress;
- strictly positive q, the same fixed cone, an enclosing scaffold and genuine boundary contacts for the same belief tokens used by the transition;
- full nonapex occupancy and exact individual/joint compatibility, horizontal resolution scaling, feasible pole semantic assignments and the conditional rim-metric theorem;
- upstream compatibility unchanged by either apex display branch;
- the separate transition and observation laws of G7 on their stated domains.

*Proof.* The initial record exists: choose all scores zero, weights 1/|P|, all holdings ∅, any graph, q=1, φ=0, h=0 and either β; G1 ensures ∅∈K. A contact assignment exists with no required contacts, or with any G2-feasible requirements. The full record construction also accepts arbitrary initial holdings by retaining them and computing their permission tags; only a claim of joint realization of one participant’s package requires its membership in K. For a step, 0≤a≤1 and I∈{0,1}, |u|≤1 imply 1−τ≤1−τaIu≤1+τ, and 1−τ>0. Thus q_next>0. Every chosen new score, weight and held package satisfies its type by its explicit selection, and package permission is recomputed exactly from K; selecting all holdings in K preserves that optional subclass; Tenet is recomputed by the same definition. The formulas in G2/G3 and the allowed coordinate domains prove occupancy/compatibility/resolution, while G4 proves actual boundary contact at the new q and φ. G5 proves the pole statement for these same coordinates. Neither β choice alters those formulas. G7 is algebra on the very q update performed here. Hence all claims hold after one step; induction establishes every finite sequence. No assumption that an arbitrary transition preserves these conclusions occurs. ∎

This supplies state-space nonemptiness for *every* admissible finite K and population P, not only the named-token case. An arbitrary readout could be everywhere missing, so existence of a measured step additionally needs an available input readout; the mean specialization below provides explicit active numerical inputs and inactive boundary inputs (the latter do not give Measured V). It does not claim nonstationary dynamics when the necessary channel or readout is absent. Finite empty populations can also be represented as inoperative with no normalized empirical weight vector; they fall outside the nonempty-population measurement formula, rather than receiving fictitious normalized weights.

For constant τ the same bound gives q₀(1−τ)^n≤q_n≤q₀(1+τ)^n. With varying τ_k∈(0,1), replace powers by the finite products. No finite step reaches zero. Asymptotic attainment and divergence depend on controls; the theorem does not assert convergence.

Scores, holdings and graphs can change without losing the record because D_next retains all their identifiers and values. If historical associations are needed, append them to the evidence history rather than confusing a current record with a time series. With fixed K, arbitrary holdings updates retain exact permission tags; admissible holdings updates suffice to remain in the optional joint-admissible subclass. Changes to the allowance K or the invocation's axiom/ideal A are not among these allowed updates. This is not a proof that revising an axiom preserves its identity.

## G7. Observation, identifiability, growth and decay uniformly

**Theorem G7 (separate observation for the general constructed law).** For q>0 set

g=(q−q_next)/(τq).

When a>0, define the signed observation n=(q−q_next)/(τqa); when a=0 declare this inverse observation unsigned/nonidentifiable. For the update in G6,

g=aI(b)u,  n=I(b)u if a>0.

Thus n∈[−1,1]; on an operative measured invocation V=a n=g. If I(b)=1 and a>0, n recovers the governing input u. If I(b)=0, n=0 and does not recover the latent input u. If a=0, all controls give q_next=q, g=0, and no function of only (q,q_next,a,I,τ) can recover all controls when a contacting channel exists.

*Proof.* Subtract q(1−τaIu) from q and divide by the stated positive denominators. This gives g and n. Bounds follow from I∈{0,1} and |u|≤1. At a=0 choose controls +1/2 and −1/2 with all observed inputs equal: both outputs are q, so a single-valued inverse would have to return two different values on the same input. With I=0 the same argument applies even for a>0. The observation then correctly identifies only effective control Iu=0. ∎

The factor τ is normalized per step, not a physical derivative. A dimensional observation must state its clearance and time units before using this formula; G7 does not furnish that calibration. When participant data change during a step, n uses input a=s(D), not s(D_next). Substituting the output readout generally gives a different result and is not the inverse theorem.

Reporting retains M4's tags. With no selected axiom the report is Absent; with a known A and L1=0 it is Inoperative; an operative invocation lacking evidence for its declared activation or dynamics readout is Unsigned (unidentified latent control alone does not make a defined effective observation unsigned); when operative and both numeric readouts are available it is Measured with V=a n. The historical operative median-zero tuple under the positive-score Tenet bridge is now incompatible with the system readout rule, not a current Unsigned or Measured witness. Supplying an independent dynamics observation cannot repair that incompatible L2 interface. At known zero system activation the state is inoperative; missing activation remains missing. Inoperation is not converted to a measured zero.

**Corollary G7a (nonvacuous signed behavior, exact condition for this family).** If the input record D contains a held token b with {b}∈K, L1(D)=1 and s(D)>0, there exists a feasible contact-enriched full state sharing that input record D from which both positive V/shrinking q and negative V/widening q steps start. This is an existence claim for the contact assignment; a preexisting all-noncontact assignment remains stationary. Choose a contact for that held singleton and controls ±1/2. Conversely, a token-driven step of this law with nonzero gap change requires a locally held admitted contacting singleton, available a>0 and nonzero u. If K={∅}, or all admitted readouts vanish, every such step is stationary. These are exact structural obstructions, not unproved empirical assertions.

*Proof.* G2 permits a contact for that locally held singleton. The law then gives q_next=q(1∓τa/2), with positive factors and the stated strict inequalities; G7 gives n=±1/2 and V=±a/2. For necessity, nonzero τqaIu requires a>0, I=1 and u≠0; G2's content alignment gives the admitted singleton, and the channel selection rule makes it locally held. ∎

With the mean instrument and any nonempty P, putting score 1 on one participant and 0 elsewhere, and assigning an admitted singleton to that participant’s holdings, gives a positive operative record with a locally held contact channel; all-zero scores give an inoperative record with the *same* bridge, IDs, holdings, K and contacts. Thus every K with an admitted singleton has active growth/decay and inactive states in one coherent state space. Arbitrary readouts are not claimed to share this positivity property.

For fixed q,τ and negative contacting u, q_next=q(1+τa|u|) strictly increases with a. Since cone residual volume is a strictly increasing function of q, the same comparison holds for its one-step widening. This is a theorem of the selected constitutive family. It does not follow from the chain V=L2×L3 alone and does not prove that human adoption causes decay. If productive work is unavailable, restricting the controller to u≤0 is an additional availability rule; it does not require q=0.

A useful general statement separates what is uniform over other transition laws. Suppose a declared deterministic law is q_next=q f(a,u,I), with f>0 on its allowed parameter domain. Then positive-gap preservation follows for every finite trajectory exactly as above. Recovery of u from (q,q_next,a,I) at fixed a,I is possible on the attainable image if and only if u↦f(a,u,I) is injective. Necessity follows by two controls with equal output; sufficiency defines the inverse on its image. For a set-valued transition law, attainable-output sets for distinct controls must be pairwise disjoint, and that condition is likewise necessary and sufficient for unique control recovery. The original formula has this property for aI>0 and fails it for aI=0. A general admissible dynamics family therefore need not use this particular ODE or normalizer, but cannot claim identification without a separation property.

## G8. General apex-loss and temporal realization

At h=1 every F₁(v) equals a. For any finite K retain upstream permission p(F)=[F∈K] and consider two displays on *all packages* F⊆B:

- tagged display (a,p(F));
- total display a.

**Theorem G8 (uniform loss accounting).** Both displays preserve the same upstream compatibility data, population, contact law, cone and gap; neither preserves spatial distinctions. The tagged display recovers permission exactly. The total display recovers permission if and only if permission is constant on P(B). For admissible K this means K=P(B). If K is proper, ∅∈K and any rejected F have equal total display and unequal permission, proving impossibility of recovery. Under either display, if at least two distinct admitted packages exist, those packages lose their distinct individual identities at the apex. When K={∅}, including B=∅, there is no such pair and no claim of pair-identity loss. None of these conclusions asserts arithmetic 1=0.

*Proof.* The upstream state is not changed by either display definition. All spatial outputs equal a. Projection of the tag recovers p. A function of a constant display is constant, so it can equal p exactly when p is constant. Nonempty downward-closed K contains ∅, so the only constant case is all packages admitted. Distinct admitted packages have the same permission tag and the same spatial output. ∎

Direct images of the *actual joint region* still preserve emptiness under every map, including constant collapse; intersecting separately collapsed unary images need not do so. G1 with K={∅,{p},{n}} gives the minimal strict counterexample. This distinguishes upstream joint compatibility, enriched package displays and lossy unary visual overlap for every finite family.

For continuous time, choose a fixed operative full record with a=s(D)>0 and a locally held admitted contact channel. For any locally integrable effective control e(t)∈[−1,1], set

q(t)=q₀ exp(−τa∫₀ᵗ e(r)dr).

On every finite compact interval this is positive and absolutely continuous, with qdot=−τa e(t)q almost everywhere; its separately defined observation −qdot/(τaq) equals e almost everywhere. This equality alone does not certify pointwise identity or the optional historical NZ property: T4 gives e=1_Q, whose actual derivative observation is 0 everywhere despite the control satisfying NZ. The actual zero observer is now permitted, while derivative existence at every time still needs its own justification. This integrability/regularity is an explicit assumption for this continuous candidate, not imposed on arbitrary source dynamics. All G2–G5 interfaces are reconstructed from the same q(t), and hence preserved. A continuous phase φ(t) is permissible but unnecessary for pointwise compatibility; arbitrary phases preserve the algebraic boundary/contact assertions.

Constant e=±1/2 produces nonzero signed readout and strictly positive finite-time gap. On [−1,1], e(t)=t and q(t)=exp(−τa t²/2) give one isolated zero, with widening before and shrinking after zero. H34516 identifies T3 as L3; these examples satisfy even its old NZ restriction, which L2R2872 withdraws. A continuous signed readout taking both signs on a connected interval must attain zero by the intermediate value theorem, so the former strictly-never-zero interpretation cannot cover it; that interpretation is retained only historically. A stationary interval now satisfies the source policy. T2–T3 construct the positive-activation contacting and stationary/null-channel branches and retain the old NZ obstruction only under its additional premise. Time in these exponential examples is normalized, or τ has inverse-time units; τ is not silently the dimensionless Euler step coefficient.

### Time-varying continuous adoption without a mean-only replacement

The fixed-a branch witnesses do not exhaust the family. On a compact interval J, fix the same finite participant IDs, holdings (including their permission tags), attributes and graph, and choose continuous score functions a_i(t)∈[0,1]. With fixed positive weights, the explicitly chosen mean a(t)=Σ_iw_i a_i(t) is continuous by finite sums; the full participant record remains present. More generally any zero-preserving readout in S₀ that is continuous on the score cube gives a continuous a(t); continuity is a condition on that selected instrument, not a claim about every mode-selection rule. Suppose a(t)>0 on J and choose continuous u(t)∈[−1,1] with a fixed locally held contacting channel. Define

q(t)=q₀ exp(−τ∫_{t₀}ᵗ a(r)u(r)dr).

The integrand is continuous, so differentiation gives qdot=−τa(t)u(t)q(t), q stays positive, and the separate observation −qdot/(τa(t)q(t)) recovers u(t). The chain V(t)=a(t)u(t) is continuous; all same-state semantic/contact interfaces hold pointwise by G2–G5. Every bounded continuous u is now permitted, including a zero plateau; if optional NZ is separately assumed it transfers through the pointwise identity. Constant u=0 gives q=q0 and defined L3=V=0. At least one score is positive at each time because a positive weighted mean cannot have all-zero inputs (and, in the S₀ generalization, zero-preservation gives the same conclusion), so the same Tenet bridge makes the invocation operative throughout. No desired invariance has been assumed: it follows from score domains, the positive readout and the explicit exponential solution.

For a concrete nonconstant family valid for every finite nonempty population, give every participant score a_i(t)=1/2+(1/4)sin t, retaining distinct IDs and any chosen associations. Their common readout is a(t)=1/2+(1/4)sin t∈[1/4,3/4], and arbitrary permitted holdings/graphs remain recorded. Distinct participant trajectories may instead be chosen, for example scores 1/2+(1/4)sin(t+θ_i), whose positive weighted mean stays in [1/4,3/4]; this retains heterogeneous dispersion and association. With u(t)=t on J=[−1,1] the readout has an isolated zero and both signs, whereas u≡±1/2 gives nonzero signed readout throughout; both are subclasses compatible with the clarified source ruling. These are continuous, genuinely time-varying adoption constructions within the same finite structural family, not a demand that every application use a mean or sinusoidal scores.

Bounded measurable a(t),u(t) also give an absolutely continuous positive q and the observation identity almost everywhere on the subset where a(t)>0. As T4 proves, that identity does not give a pointwise observer identity or transfer an optional NZ property. NZ is no longer required. At zero adoption, the inverse remains unsigned and cannot recover latent control; no continuity assumption repairs that algebraic nonidentifiability. Readouts need not be continuous for the discrete construction G6. A mode can jump when modal dominance changes; that fact limits a continuous-mode claim rather than invalidating the source-named mode as a discrete instrument.

## G9. General heterogeneous work accounting in the same carrier

The scaffold carriers B_q are nested in q, and the residual Ω_q=B_q\C has volume C_gap(q)=vol(C)((1+q)^3−1), strictly increasing for q>0. Fix the same nonempty participant set P and any allocation shares λ_i≥0 with Σ_iλ_i=1, and productive returns κ_i≥0. These need not equal adoption weights or scores: they are separately stored typed attributes, preserving their associations to participants. Let K_eff=Σ_iλ_iκ_i.

**Theorem G9 (family-level input/removal realization and obstruction).** If K_eff>0, every shrinking step of G6 admits exact heterogeneous input accounting with required-input density ρ=1/K_eff: put W=C_gap(q)−C_gap(q_next)>0, total input E=W/K_eff and participant input E_i=λ_iE. Then Σ_iκ_iE_i=W. For a widening step set removed region empty and reopening region Ω_qnext\Ω_q; for a shrinking step use removed region Ω_q\Ω_qnext and no reopening; for a stationary step both are empty. In all three cases change in residual volume equals reopened minus removed volume. These sets refer to the very same q transition and cone carrying the semantic/contact model. If K_eff=0, positive removal cannot be produced by any finite E≥0 under this nonnegative linear allocation/return law.

*Proof.* Nested carriers give the stated set differences and volume identity. For shrinkage, Σ_iκ_iλ_iE=K_eff E=W. If K_eff=0 the left side is zero for all finite E, contradicting W>0. The widening/stationary definitions give the identity directly. ∎

A prescribed density ρ₀>0 and this fixed allocation/return law agree on positive removal exactly when ρ₀K_eff=1. Thus density and return parameters cannot be independently declared compatible without checking that equality. The theorem supplies a nonempty family with arbitrary heterogeneous returns having positive allocated effectiveness. It does not infer a work law from geometry, equate effort with stored energy or physical joules, or prove entropy. The J8 numbers λ=(3/4,1/4), κ=(1,1/2), ρ=8/7 are one instance; the statement no longer depends on them.

## Exact completed scope

G1 characterizes the finite package-intersection interface rather than pretending it represents every possible logic. G2/G3 construct full semantic occupancy for every admitted finite structure, with exact prescribed-contact feasibility and disclosed regularity obstructions. G4/G5 join those contents to genuine scaffold boundary contacts and feasible semantic poles. G6 derives finite-trajectory preservation from explicit updates, retaining participant associations under one declared Tenet bridge. G7 separates law, product observation and identifiable control throughout the family. G8 completes both apex display branches; H34516 settles T3=L3, while L2R2872 withdraws mandatory NZ; P12 permits persistent zero and retains NZ only as a restricted premise. G9 joins heterogeneous effort/removal/reopening to the same carrier and supplies its precise zero-return obstruction.

These results establish conditional mathematical coherence and family-level nonvacuity with exact failure criteria. Readout, population bridge, admissibility interpretation, metric and mechanism remain application parameters. Only the exact author-attributed retained apex status remains an interpretation question handled by branch theorems; H34516 does not select tagged versus total display. T3 identity remains settled; L2R2872 permits persistent zero. The all-finite-family static theorem remains intact; a positive-activation sole no-contact channel has constant q and a defined zero effective observer. It is an admitted null-channel extension, while latent control identification and incompatible contact/height requirements remain genuine limits. Empirical causal applicability, cone optimality, novelty and physical bridges remain empirically or separately mathematically unestablished. None of those limitations makes the finite-family existence and preservation theorem merely a named-token example, and none licenses a whole-theory empirical completion claim.
