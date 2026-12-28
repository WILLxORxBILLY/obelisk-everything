# From a carried relation to an encounter between two records

[Interactive experiments](explorer.html) · [Boundary proof and implementation costs](Boundary.md) · [Evidence and reproduction](Evidence.md) · [Previous cyclic result](../frontier-01a290db/Cycle.md)

## The connection

Previously a supplied challenge caused one four-state record to advance. Now put **two live records** at the contact. Under the five conditions below, each advances by the same amount, equal to the present difference between them or its negative. The difference survives the very interaction it controls.

    d = y − x      (mod 4)
    (x,y) ↦ (x−d, y−d)    or    (x+d, y+d).

This is precisely the existing [FourStates.Bq and Bqinv](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean#L123). The reverse derivation is the result here. The physical realization brings a second finding. The least expensive implementation in the specified extended Ising menu can agree on every output label and every closed labelled braid while giving the opposite answer to an open interference test. The difference can be carried by a finite shared boundary state. Its least dimension is exactly two or four, depending on the implementation.

These are mathematical results in a defined model. The vocabulary and existing crossings have source links. The reverse derivation, experiments and boundary constructions are side-study results. No physical observation or literature priority is claimed.

## 1 · What selects the crossing?

A completed encounter has a current pair (x,y), each in a cyclic set of size four. We use the order [obtained in the previous study](../frontier-01a290db/Cycle.md) when the current relative reading selects a side reversibly. In this pass, an enabled contact acts by a function R on that pair. There is no incoming challenge letter. No outside clock, distance, angle, underlying grid or preferred first state is used.

1. **Common shift covariance.** Advancing both records by one before contact advances both outputs by one. Equivalently, displacements may depend on the present relative position alone.
2. **Agreement.** An equal pair stays at that pair.
3. **Reversibility.** The ordered outputs recover the ordered inputs.
4. **Local consistency.** On a triple, the adjacent words 121 and 212 give equal outputs. The numbers identify which pair acts. This is the braid relation.
5. **Detectable return.** Two identical successive crossings change at least one input pair. We assume no period, parity test, linking rule or orientation.

**Theorem.** The only possibilities are B(x,y)=(2x−y,x) and B⁻¹(x,y)=(y,2y−x) modulo four.

**Proof and finite certificate.** Write R(x,y)=(x+f(d), y+g(d)). Agreement gives f(0)=g(0)=0 and leaves 4⁶=4,096 choices. On the four inputs at fixed d the first output is a free translation of x. Thus reversibility is precisely the assertion that p(d)=d+g(d)−f(d) permutes the differences. This leaves 6 choices fixing zero times 64 first offsets. In these coordinates the formula is exactly

    R(x,y)=(x+f(d), x+f(d)+p(d)).

The [Lean certificate](proof/Probe.lean) enumerates the six permutations and 64 offset triples with kernel reduction. It compares both words on only (0,1,0), (0,2,1), (0,2,3) and requires a visible second crossing on some (0,d). Every survivor agrees on all 16 pairs with Bq or Bqinv. Substitution verifies both pass the premises. For example the two triple orders for B give (2x−2y+z,2x−y,x), and twice B gives (x−2d,y−2d). The inverse has the same square. This exhausts the space without assuming linearity.

| Test | Surviving laws |
|---|---:|
| Shift covariance and agreement | 4,096 |
| Also reversible | 384 |
| Also a detectable return | 352 |
| Also all triple identities | 2 |

**Three tests are minimal** when each reports only agreement of the two orders on a chosen input. There are four optimum panels after normalizing the first entry to zero. Write bc for (0,b,c).

    10 13 31       10 21 23       13 30 31       21 23 30

The [native search](native/force.log) uses the 168 distinct failure patterns of the 352 laws. A panel must hit every nonempty pattern. An independent enumeration tests all singles and pairs and finds none sufficient. Even adaptive testing must distinguish every failure on its all-pass path. This is a certification cost. Observing the actual outputs can reveal more.

**What fails on removal.** Each string below lists values on 0,1,2,3 in the original f,g convention.

| Removed condition | Rival satisfying the others |
|---|---|
| Agreement | 0022, 2200 |
| Reversibility | 0000, 0002 |
| Local consistency | 0000, 0112 |
| Detectable return | 0000, 0000. Ordinary interchange also passes the other four. |
| Common shift covariance | Leave even-even pairs unchanged, swap odd-odd and even-odd pairs, send odd-even (x,y) to (y,x+2). |

The final rival even commutes with both named dualities. The [separate enumeration](native/duals.py) finds 20 laws with those dualities and the other four conditions. **The two dualities by themselves do not select the crossing.** Common shift covariance is a substantive compatibility with the earlier cyclic dynamics. It does not imply that cyclic advance is a symmetry of toric fusion.

A pair with difference 1 or 3 traverses all four positions. The choice between the two contacts reverses that traversal. Difference 2 gives a two-cycle. Difference zero gives rest. Moving to another neighbor changes the available difference. No rule for bringing initially separated ports into contact or for selecting a first encounter has been assumed to follow from the algebra.

## 2 · Why this meets the original distinctions, surfaces and signed logic

Use the frozen chart 0 = *is*, 1 = *neither*, 2 = *is not*, 3 = *both*. Write x=u+2v and y=s+2t. The assignment of a particular Bell state to the origin is a supplied chart. In these bits the official crossing reads

    ((u,v),(s,t)) ↦ ((s, t ⊕ u ⊕ s), (u,v)).

Thus the low bit passes through, and the other record's high bit changes if the two surfaces differ. The second crossing returns both low bits and changes **both high bits** by u⊕s. This is checked against Bq in Lean. Equivalently the high-bit change is the polarization of the hyperbolic spin form on the two nonzero bosons X and Z. Its value is the sign exponent of their mutual linking. The composed XZ has fermionic spin. The two records over each boson are distinguishable even though their surface label is identical.

The same square is read in [ToricDatum.monodromy_is_linking](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/ToricDatum.lean#L59). [YetterDrinfeldR4](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/YetterDrinfeldR4.lean#L64) gives the known lift in which the degree of x acts on y by a duality. The five premises recover the underlying crossing up to direction. They do not fix all complex amplitudes.

This preserves a distinction in [FourStates](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean). One duality exchanges the electric and magnetic toric generators in the two-rail fusion interpretation. The other moves the proposed unit and hence cannot be a fusion automorphism. The projection assigning two distinctions to each boson is a different reading. [ToricLabellingForced](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/ToricLabellingForced.lean#L18) checks precisely which relabellings survive.

## 3 · Many records recover wiring

Label n strands by their origins. Give each its two bits (uᵢ,vᵢ). During any word, each crossing swaps record positions and increments the high bit of exactly one passing record by uᵢ⊕uⱼ. The inverse increments the other. This follows directly from the formula above.

For a braid returning every strand to its own position, let Aᵢⱼ be the parity of the signed linking number between strands i,j. Equivalently count positive crossings minus negative ones for this pair and halve before reducing modulo two. The count before halving is even. The result is a symmetric zero-diagonal binary matrix.

**Response law.** With L=diag(A1)+A in the binary field, the whole transformation is

    u′ = u,       v′ = v ⊕ Lu.

For one pair, its left-right order alternates at successive mutual crossings. If every crossing is positive, each record gets half the crossings. Reversing any sign switches which record receives that term, toggling both count parities and the linking parity. Summing over pairs proves the formula for every word. Every A occurs. Bring each desired pair together by adjacent moves, cross twice, undo the approach. The conjugated double contributes exactly that chosen edge.

Three consequences follow.

* A preparation sees the odd degrees in the cut between the two surface classes. A nonempty cut can be invisible if its active edges have even degree everywhere. Label counts alone can miss wiring.
* The number of fixed basis colourings is 2^(n + nullity L). The earlier double crossing gives eight fixed colourings at n=2. All pure histories with the same A induce the same transformation in this representation.
* The minimum number of **classical surface preparations** to recover all pairwise parities, with every change in v read out, is n−1. Prepare the first n−1 coordinate vectors. They give n−1 columns, and L1=0 gives the last. Conversely take the all-zero-response branch of any proposed shorter adaptive strategy. There exists a nonzero z orthogonal to every probe and to 1. Then zzᵀ is a nonzero symmetric matrix with zero row sums, hence an admissible L. It gives the same answers on that branch as no links. This is a collision against every shorter strategy.

Every basis of the quotient by the constant vector works. For n=4 the [native computation](native/links.log) finds 28 unordered optimum panels. The checker builds actual braid words for every binary graph through n=5. Its target is the pairwise parity response. A different topological invariant can distinguish further histories.

## 4 · The physical separation

The previous [six-strand study](../selection-01a2913b/Report.md) implements a known advance on one four-state record. It also addresses an unknown external operator at a gate slot. Here both records are inputs to one fixed joint map. They can be in coherent superposition. The old unknown-operator cost does not transfer to this access model.

For two Bell records encoded on one ten-strand vacuum path, an ordinary Ising braid cannot even realize all sixteen required label transitions. In a specified extension by four-Majorana rotations the sharp costs are as follows.

| Target | Minimum extra rotations |
|---|---:|
| Correct crossing of all basis labels | 1 |
| Correct labels, exact braid relation and agreement in phase on identical inputs | 1 |
| Official linear Bq action up to one overall phase | 2 |
| Official linear double crossing as a single compiled operation | 1 |

The 16 implementations at the second line are particularly informative. For **any** number of records, every closed labelled braid has the official amplitude under all sixteen. On an open superposition the same implementations produce an orthogonal result. The difference has a reusable finite-dimensional realization at the boundary.

[Read the proof, phase invariant, exact costs and boundary construction](Boundary.md)
