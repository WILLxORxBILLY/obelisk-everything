# How two boundary points can open into the two fields

Obelisk v6 · 11 December 2026 · [Source checkpoint a1c9250](https://github.com/WILLxORxBILLY/obelisk-v6/tree/a1c9250173d3c2802179d8e2067b66eeb194b351) · Written proof and exact checks

**Keep the setpoints. Change which ones go together.** Two distinct boundary points can become one exterior cell and its interior mirror. Repeating the operation returns both to the boundary.

    (a,a)   (b,b)   ↔   (a,b)   (b,a)       a < b

There is a precise sense in which this is the only genuine reversible interaction. Require the rule to work on anonymous records and to give the same answer when the boundary is read at a coarser resolution. The number of participants, conservation of endpoint occurrences and the exchange rule then follow. The resolution requirement is a substantive physical hypothesis. Section 6 gives competing dynamics with the very same boundary transition.

## 1. What is already in the geometry

On a single meridian use the two setpoint depths x = 1 − h and y = r. The inverse sends (x,y) to (r,h) = (y,1−x). With positive depths at most one, both orders are available. The exterior has x < y, the common boundary x = y and the interior x > y. The radial and vertical projections are

    R(x,y) = (x,x)          V(x,y) = (y,y).

The mirror interchanges x and y. In original coordinates, the two points (a,1−a) and (b,1−b) open into (b,1−a) and (a,1−b). These are exactly the other two corners of the meridional square. Their departures are opposite and they have the same two boundary points in reversed roles. No depth spacing, angle or separate port graph has entered.

Sources in Lean are [Pairs](https://github.com/WILLxORxBILLY/obelisk-v6/blob/a1c9250/core/Obelisk/Pairs.lean#L29), [ThreeOrders](https://github.com/WILLxORxBILLY/obelisk-v6/blob/a1c9250/core/Obelisk/ThreeOrders.lean#L34) and [Geometry](https://github.com/WILLxORxBILLY/obelisk-v6/blob/a1c9250/core/Obelisk/Geometry.lean#L64). These are setpoints. Identifying them with both tangent contacts of a form fails in [FormBoundary](https://github.com/WILLxORxBILLY/obelisk-v6/blob/a1c9250/core/ObeliskV6/Bridges/FormBoundary.lean#L49).

**Scope.** Work on the sector 0 < x,y ≤ 1, the part closed under the mirror with admissible positive boundary depths. The interior axis y = 0 would reflect to x = 0 off the admissible exterior. This argument does not assign dynamics to the apex, to that axis, or between meridians.

### Which reductions preserve these data?

A reduction of points that respects both projections sends a diagonal point (a,a) to some (f(a),f(a)), since diagonal points are exactly their common fixed points. Apply the projections before and after reducing an arbitrary point. Its image must be (f(x),f(y)). Preserving the two weak sides is equivalent to f being nondecreasing. Conversely every such f preserves both projections, the mirror and both weak sides. A strict point can become a boundary point under loss of resolution.

Thus the reductions of this part of the native geometry are exactly common ordered changes of depth bins. The full additive coordinate algebra is richer. A nonlinear reduction need not preserve sums of depths.

## 2. The interaction theorem

For every nonempty finite ordered set D of depth bins, take a configuration to be a finite multiset of ordered pairs in D × D. A multiset keeps repeats and forgets the order in which the records were presented. For a nondecreasing surjection f, write f* for replacing every endpoint by its image, retaining multiplicities.

Assume a deterministic bijection T on configurations at each resolution, satisfying

    f* T_D = T_E f*               for every merge f : D → E.

Equivalently it suffices to check single adjacent merges on standard ordered bins. This is a precise version of saying that unresolved depth distinctions cannot affect the coarse update. The theorem also applies if one only supplies a rule for a fixed population size throughout.

**Conclusion.** Population size is conserved. At each size separately the complete list is as follows. M mirrors all points.

| Anonymous records acted on together | All possible uniform reversible rules |
|---|---|
| Empty | Identity |
| One | Identity, M |
| Two | Identity, M, partner exchange S, MS |
| Three or more | Identity, M |

Here S replaces {(x,y),(u,v)} by {(x,v),(u,y)}. It is well-defined on an unordered pair of records. M and S commute and square to identity. Simultaneously reversing the two setpoint roles identifies S and MS. Requiring the radial and vertical roles to be retained separately singles out S among the two interactions. On two boundary inputs both interactions agree.

**One-sided result.** If all input and output records are required to satisfy x ≤ y, the complete list reduces to identity at every size. The reflected statement holds on x ≥ y. The freedom to enter both fields is essential for a uniform reversible exchange.

### Proof

1. **Count follows from a single bin.** Merging to one bin sends a configuration to just its size k. A bijection there induces a permutation of possible sizes. On two bins it must biject the size-k configurations with the configurations of the corresponding new size. The numbers of multisets of k objects drawn from four pair types, or three on one side, increase strictly with k. Hence every size is fixed. The inverse respects all merges too.

2. **The total use of each depth follows from reversibility.** Replace one bin by m consecutive bins and collapse them back. If the bin occurs r times among the endpoints of a configuration, it has at most m^r refinements. There are at least m^r / (2^k k!) distinct refinements. Temporarily number the records and assign the r slots independently. On the one-sided domain sort the two refined endpoints of any tied pair. Forgetting the temporary ordering and sorting can identify at most 2^k k! assignments. Bijection and commutation send each refinement fibre bijectively to the fibre of the updated configuration. Comparing growth for every m forces the same r. This argument never prescribed either endpoint marginal.

3. **Fully resolved inputs.** On 2k bins use every depth once. The records form a directed perfect matching. Merge consecutive labels i and i+1. Exactly two fully resolved matchings give the same collapsed input, obtained from one another by interchanging those labels. This includes the case where their arrow reverses. The update permutes the fully resolved inputs by step 2 and preserves each such two-element fibre as a fibre, so it commutes with the interchange. Adjacent interchanges generate all label permutations. This larger symmetry is a deduction. Only ordered bin merges were assumed.

4. **Recover the output matching.** Write a reference input as arrows aᵢ → bᵢ. Simultaneously permuting the indices preserves that input and must preserve its output. For k ≥ 2 the only two orbits of endpoints under those permutations are the a's and the b's. The k output sources must be exactly one orbit. Up to mirroring the output, it therefore has the form aᵢ → b_{π(i)}. The permutation π must commute with every permutation of the indices. For k ≥ 3, fixing i while permuting all the other indices forces π(i) = i. For k = 2 either permutation works. For k = 1 only arrow reversal is available besides identity. Since every matching is a relabelling of the reference matching, this determines the rule everywhere on fully resolved inputs.

5. **One side.** Here fully resolved inputs are unoriented matchings, with each pair written smaller endpoint first. The same merge fibres have size two unless the merged endpoints were partners, in which case they have size one. Thus the update again commutes with all permutations of labels, sorting within pairs after relabelling. Interchanging the two endpoints of any input pair fixes the input, so must fix its output. This is possible only if those two endpoints remain paired. Every pair is fixed.

6. **Repeated points and empty bins.** With every bin occupied, any configuration is the ordered collapse of a fully resolved matching. Split tied occurrences into consecutive distinct labels, preserving order within a tied one-sided pair. Commutation determines the output. With empty bins, first collapse them into neighbouring occupied bins. Step 2 keeps the empty bins empty, so the collapse is injective on the relevant configurations. This determines the original output as well. Each listed rule commutes directly with all merges. ∎

## 3. A second derivation without a finite grid

On the positive real meridian, fix k. Suppose a continuous reversible rule commutes with all strictly increasing reparametrizations of the depth interval acting simultaneously on every endpoint. This uses only invertible changes and continuity, with no exact binning postulate.

For distinct endpoints strictly between zero and one, a reparametrization fixing them can move any other interior depth. Applied to the inverse rule too, this forces every input endpoint to occur in the output. There are already 2k distinct endpoints, so there is no slot for an extra level, even the fixed endpoint 1. The output matching depends only on order because an increasing map can take any such ordered list to any other. At a collision of consecutive depths the two input matchings agree in the limit, so continuity gives the same collapsed output. The inverse on generic matchings is a permutation by equivariance and bijectivity. Thus each two-member fibre maps onto another two-member fibre, and the singleton fibres also match by finiteness. Steps 3–5 apply. Density and continuity include repeated points and depth 1.

An alternative hypothesis for a fixed k is continuity, bijectivity and never creating a depth absent from the input. On every finite alphabet the restriction is an injection of a finite set into itself, hence a bijection. The inverse therefore never creates a depth either. In any chamber of distinct endpoints the output matching is locally constant by continuity and therefore constant by connectedness. The same collision proof applies. Thus a physically meaningful substitute for resolution consistency is the absence of a new depth supplied by the interaction.

## 4. Which interactions are permitted?

A boundary launch anywhere excludes identity and global mirror as the two-record law. The classification now forces the same launch for **every** pair of distinct positive depths on that meridian. Neither a distance cutoff nor a nearest-neighbour list survives these hypotheses. Equal depths produce no change.

For two exterior records (x,y) and (u,v), the role-preserving exchange stays within the closed exterior exactly when

    max(x,u) ≤ min(y,v).

This is the overlap of their two depth intervals, including touching. It follows immediately from the output inequalities x ≤ v and u ≤ y. The repository already proves [crossed_cells_iff](https://github.com/WILLxORxBILLY/obelisk-v6/blob/a1c9250/core/Obelisk/Pairs.lean#L76). For disjoint intervals the very same rule places one output in the interior. For a strict overlap with all four endpoint inequalities strict, both remain exterior. At a touching point one can land on the boundary. A change of pairing is observable as a different multiset precisely when x ≠ u and y ≠ v.

Why not simply disable the exchange for disjoint intervals? For a < b < c < d take

    {(a,b),(c,d)}       and       {(a,c),(b,d)}.

Merging b and c into s makes both inputs {(a,s),(s,d)}. The disabled rule leaves the first there. The other input goes to {(a,d),(s,s)}. Hidden fine structure has changed a visible coarse answer. This is the obstruction in the one-sided theorem.

**Many records.** If an available interaction can be applied to selected participants with arbitrary other records left as spectators, all re-pairings with the same two separate endpoint multisets are reachable by S. Any reassignment is a permutation of vertical occurrences and transpositions generate all permutations. Even if one insists that every intermediate record stay exterior, sort the radial endpoints increasingly and remove inversions of the assigned vertical list. For x ≤ u and y > v with u ≤ v, both x ≤ v and u ≤ y hold. Every swap toward sorted order is legal. Both configurations thus reach the same sorted configuration and the path reverses. This gives actual moves on nonnegative integer populations beyond the signed linear span of [EndpointKernel](https://github.com/WILLxORxBILLY/obelisk-v6/blob/a1c9250/core/Obelisk/EndpointKernel.lean#L6).

Specifying participants is operational information. A unique anonymous update of an entire population cannot select a pair this way under the hypotheses. If the unary mirror can also be applied to selected records, the total multiset of depths alone classifies reachability on the two-sided domain. Orientation flips and partner exchanges can realize any matching of the endpoint occurrences.

## 5. What this changes about memory

For two distinct boundary depths there are two configurations with those same separate margins. They are the two boundary points and the two mirror-related off-boundary points. The boundary count separates them while every separate endpoint total agrees. The exchange interchanges them. If both are possible and future tests include boundary membership, an exact deterministic predictor needs to preserve this distinction. If the only future outputs are separate endpoint totals and every update preserves those totals, both histories remain indistinguishable. The concrete mechanism is the same one behind [SetpointSignal](https://github.com/WILLxORxBILLY/obelisk-v6/blob/a1c9250/core/Obelisk/Readings/SetpointSignal.lean#L9).

The [earlier port-memory calculation](port-memory.md) considers installing fresh independent edge registers. Here an exchange reuses existing endpoint occurrences. All-pair geometric availability alone does not supply arbitrarily many fresh registers, operators or an experiment that reads minimum dimension. A conversion between those experiments would require a preparation and readout law.

## 6. What the geometry cannot decide

**Same launch, different dynamics.** On two records let m and n be their respective maximum depths and t = |m−n| / max(m,n). Define H by acting within each record of maximum M on both its coordinates with

    h(z) = z(1+t)/(1+t z/M).

This strictly increasing function fixes M, so t can be recovered and the inverse uses −t/(1+t) in place of t. H is continuous, commutes with the mirror and positive common scaling within the domain, and preserves the side of every record. It fixes every pair of diagonal records and every mirror pair. Now T = H⁻¹ S H is a reversible continuous involution with the same scaling, mirror symmetry and every boundary launch as S. Yet on {(1/4,1/2),(3/4,1)} it gives

    {(33/124,1), (9/11,99/212)}

while S gives {(1/4,1),(3/4,1/2)}. The rival creates new depths. Neither the native geometry, mirror symmetry, a nonzero coupling, common dilation nor even observing every boundary launch singles out S on general inputs. This is a specific discriminator for the extra hypothesis in sections 2–3.

**Timing.** Any continuously parametrized family of the classified deterministic rules starting at identity stays at identity. For a fixed population size the list is finite, and a generic input distinguishes its members. Even an abstract real-time group action is trivial since each listed rule squares to identity and T(t) = T(t/2)². An exchange can be a discrete event. A clock, event selection or an enlarged continuous state still requires physical input.

## Evidence and audit

The classification and the competing law have written proofs, self-reviewed against the native point definitions. The primary verdict for a unique law from geometry alone is **refuted** by the conjugated exchange. The conditional classification is proved above. No Lean certificate is claimed for these extensions.

[check_interactions.py](check_interactions.py) is a standard-library verifier. Run `python3 -B check_interactions.py`. It constructs all fully resolved matchings and the actual fibres of every single adjacent merge. It tries every possible image of one reference matching and propagates forced images using the fibres, checking consistency and bijectivity. The independent enumeration produced the following counts.

| Participants | Two-sided matchings | Admissible rules | One-sided matchings | Admissible rules |
|---:|---:|---:|---:|---:|
| 1 | 2 | 2 | 1 | 1 |
| 2 | 12 | 4 | 3 | 1 |
| 3 | 120 | 2 | 15 | 1 |
| 4 | 1,680 | 2 | 105 | 1 |

The script also verified 12,488 individual merge comparisons including collisions, tested the rival with exact fractions, and compared actual exchange components with separate margins on 9,735 populations across both domains. These are bounded checks. The refinement argument and the arbitrary-size classification rest on the proofs above.

The relevant remaining empirical distinction is whether two preparations identical after a depth merge always give the same merged response. The clipped exchange and the smooth rival identify two different ways that can fail. The existing [independence of the two fields](https://github.com/WILLxORxBILLY/obelisk-v6/blob/a1c9250/core/Obelisk/SwapFields.lean#L91) permits additional dynamics. No rate, probability, preferred direction, or quantum realization was inferred.

## 7. Can the interaction choose its own participants?

There is a stronger result if the event may be random. In a population of k ≥ 2 records we can dispense with a nominated pair. The following law is derived under three conditions on a stochastic update.

- The two endpoint lists are separately conserved as multisets.
- Merging bins before the random update gives the same output distribution as merging them afterwards.
- For fully distinct radial and vertical occurrences, the probability of each transition between two matchings equals the probability of its reverse. Uniform detailed balance is only needed on these fully resolved states.

The first condition also follows from conservation **in conditional expectation** of every endpoint count together with a full-support stationary distribution on each fixed finite state space. For such a count F, stationarity and E[F(next) | now] = F(now) give E[(F(next)−F(now))²] = 0. Full support makes this true starting from every state. This argument is specific to the random extension.

**Classification.** At fixed k the most general law chooses a cycle type, then redistributes the vertical partners by a uniformly random permutation of that type. Its type probabilities may depend on k. They cannot depend on the depths, spacing, or current pairing. This description allows arbitrary simultaneous changes.

**Proof.** First separate all 2k occurrences. Number each endpoint list by increasing order. A pairing is a bijection π from radial ranks to vertical ranks. The two lists can interleave differently in the common depth order. Adjacent interchange of a radial and a vertical occurrence does not change the kernel. Merge their levels on both sides of that interchange. The projection is bijective on each matching space because the two roles remain distinct, even if the levels agree. The two projected kernels coincide by consistency. These interchanges connect all interleavings, so we can put the radial list first and the vertical list second.

Merge two adjacent radial levels. Every fibre now consists of the matching π and the matching πs obtained by transposing the corresponding two sources. The update kernel K, acting on functions of matchings, preserves functions constant on those fibres. Detailed balance makes K symmetric, so it also preserves their orthogonal complement. Consequently it commutes with the averaging projector (I + R_s)/2 and hence with R_s itself. Merging adjacent vertical levels gives the same statement for left multiplication. Adjacent transpositions generate every permutation, so

    K(τπσ, τρσ) = K(π,ρ)

for all permutations τ,σ. Set π to the identity by left multiplication. The remaining simultaneous relabellings act on π⁻¹ρ by conjugation, which exactly preserves cycle type. Conversely, permutations with the same cycle lengths are matched by renaming their cycles in order. Thus all entries of a given type agree.

When levels coincide, split them first, apply the uniform permutation and collapse back. Any two numberings of record occurrences differ by a permutation, so conjugation invariance gives the same resulting distribution. Empty levels cause no ambiguity by endpoint conservation. This also verifies the converse for every mixture of cycle types. ∎

**Smallest possible change.** A nonidentity permutation must move at least two occurrences. If an event changes the fewest possible partners, its permutation is a single transposition. There are k(k−1)/2 such choices, each with conditional probability 2/[k(k−1)]. The event frequency and any probability of doing nothing remain free. On repeated records, some attempted exchanges leave the recorded state unchanged. Conditioning on a visible change after merging bins can spoil consistency.

This is a direct rule for an unmarked boundary population. With distinct diagonal points and a minimal nontrivial event, every pair has equal probability of opening into its two mirror points. With repeated depths a and b, the weight for distinct a,b is proportional to the product of their multiplicities. The counts follow from indistinguishability and the event assumptions. No depth-dependent graph is supplied.

**A control for the assumption.** Choose two records uniformly, but switch only if their vertical depths run opposite to the order of their radial depths. Common monotone binning respects this sorting update because a collapsed comparison either keeps its order or makes the switch invisible. It favours one direction and violates detailed balance. In particular it never opens two diagonal records. A mixture of this control with uniform exchange still makes boundary launches possible and biases the reverse transition. So the merge condition alone does not determine a random interaction law.

The checker verifies the two controls on every three-record configuration in four bins and computes the equality classes of kernel entries under simultaneous row and column relabellings for k = 2, 3, 4, 5. It finds 2, 3, 5, 7 classes before normalization. The inference from detailed balance to the relabelling symmetries is the written argument above.
