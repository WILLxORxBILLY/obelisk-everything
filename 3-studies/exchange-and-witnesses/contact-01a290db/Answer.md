# What can force the first contact and the next crossing?

[Previous construction](../frontier-01a290db/Report.md) · [Native contact test](native/contact.log) · [Native path check](native/verify_path.log) · [Control test](native/control.log) · [Lean](proof/Probe.lean)

**The boundary supplies a candidate contact. The requirement that it be readable twice selects a unique one in the stated path arrangement. The signed loop selects the conditional operation up to reversal if it must be realized on the receiving pair. Neither statement makes an interaction occur.**

## 1. Keep three questions separate

- Is there a configuration of allowed ports with these properties?
- Which candidate has the required responses to specified future interactions?
- Does the present wiring actually enable such an interaction?

The [recovery theorem](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean) asks whether equal records force equal targets. To test enablement, take the same boundary and comparison table with two possible Markov rules. One retains the present state. Another enables a specified pair. Both respect the static port equations. No record of the static equations can tell which rule was installed. Even imposing activity leaves multiple possible pairs. The [native collision](native/enable.receipt.json) uses the same alternating table and four possible menus, empty or one of three pairs. Distinguishing these four supplied menus takes two binary labels. Merely recording whether the menu is empty takes one. Neither label causes the event. The [formal check](proof/Probe.lean) proves the two-case obstruction for any constant record.

For an unmarked three-direction comparison every permutation preserves the off-diagonal ones. A deterministic selection respecting those symmetries would have to choose a two-element subset fixed by all six permutations. There is no such subset. This argument applies to the **unmarked comparison**. The original named distinctions and an actual wired path can carry more information. A symmetric rule could enable all three pairs, or choose a distribution over them. A unique realized pair does not follow from that distribution.

[ExteriorField](/Users/will/Developer/obelisk-v7/core/Obelisk/ExteriorField.lean) states the static scope. [PortAxiom](/Users/will/Developer/obelisk-v7/core/Obelisk/Readings/PortAxiom.lean) uses three distinct inputs for the fourth port. [FormationResult](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/FormationResult.lean) assumes a machine and permitted writes. [Participation](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/Participation.lean) intervenes on a particular existing transfer. The [v8 specification](/Users/will/Developer/obelisk-v8/SPEC.md) explicitly separates a comparison, a mathematical symmetry and authority to apply it.

## 2. The contact is already visible in the original forms

Take Eₚ=(p,p), E_q=(q,q). Under the existing chart hypotheses of [onInterface_iff_coincide](/Users/will/Developer/obelisk-v7/core/Obelisk/Distinctions.lean#L211), each is on Γ₀. Direct substitution in [SharedPorts.cross](/Users/will/Developer/obelisk-v7/core/Obelisk/SharedPorts.lean) gives

    cross(Eₚ,E_q)(w) = 4 [p,q] [p,w] [q,w].

Two distinct directions over an ordered field therefore determine the ordinary excitation (p,q) up to a nonzero factor. The resulting form vanishes exactly on the two directions. These two original excitations do not share a port. Their resultant is [p,q]⁴. The cross identity produces a form, with no premise that it is written into the next state. In characteristic two its factor four vanishes. The next argument reduces a different object, the ordered operator, before forming its determinant polar comparison.

For Pₚ(w)=p[p,w], the image and kernel are the same direction p. The determinant polarization of Pₚ and P_q equals [p,q]². For the integer representatives in [Distinctions](/Users/will/Developer/obelisk-v7/core/Obelisk/Distinctions.lean#L50), reduce those operators modulo two. Throughout this study the actual label (a,b,c,d) uses **rows (a,b),(−d,c)**, determinant ac+bd. Thus the coincident-port entry of (x,y) has label (xy,x²,xy,y²) modulo two.

| Port | Representative | Entry |
|---|---|---|
| is | (0,1) | IZ |
| is not | (1,0) | IX |
| both | (1,1) | JJ |
| neither | (1,−1) | JJ |

The last two are distinguishable over the original field. Their binary reductions agree. The rule applies here to specified primitive integer representatives, with no canonical reduction of an arbitrary real ray. Chart examples exist at (r,h)=(½,½) for the first two and (1,0) for the last two. The two chart coordinates alone lose which ray gave them.

These three entries are disjoint in the [bosonic Lagrangian square](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/Games/LagrangianSquare.lean). Each pair anticommutes. For IX and JJ the remaining corner is IZ. A subtlety caught by the [native comparison](native/portComparison.receipt.json) is that the table on the three entries has rank two. The row for IZ equals the XOR of the rows for IX and JJ. In the full square, IX+JJ differs from IZ by JI, a nonzero label invisible to those three rows. They are not identical operators.

## 3. The two-use test selects IX and JJ

Use all three possible pairs above. For a pair r,s admit every four-bit word w=(a,b,c,d) with B(w,r)=B(w,s)=1, where B is the polar form of ac+bd. The representative is XᵃZᶜ ⊗ XᵇZᵈ. The target is w. A reversal of the overall representative sign does not affect the comparison.

**First use.** On slots 0,1 the five surrounding bonds Q₁…Q₅ have sign changes (a,c,a⊕b,d,b). Compare prior and final signs, or prepare a known joint sector. Allow any two distinct non-neighboring bonds, so their projectors commute. The six possibilities are 13, 14, 15, 24, 25, 35. No change of measurement basis is made.

**Reuse.** In a separate exposure to the same family of challenges, now acting on slots 3,4, use the prior Bell signs u,v and return through either exterior bond. Measure changes in D′=Z₃Z₄ and T′=−J₃J₄. The sign changes are

    left  (a⊕b, b⊕c⊕d)
    right (a⊕b, a⊕c⊕d).

The second components differ by the first. Either side therefore has the same distinguishing power. The full formula includes the bare JJ sign a⊕b⊕c⊕d. Setting that sign to one is justified only for families that demand JJ. These are two functional tests on the candidate family. They do not assume that one exposure to an unknown challenge supplies a second copy.

| Pair | First panels recovering all four words | Successful prior/side combinations on reuse |
|---|---|---:|
| IZ, IX | none | 8 of 8 |
| IZ, JJ | 14, 24 | 0 of 8 |
| IX, JJ | 13, 15, 25, 35 | 8 of 8 |

The first row fixes b=d=1. To read c requires Q₂, which is adjacent to both bonds that could still read a. The second row fixes b=1 and a⊕c⊕d=0. The two return bits then have only two joint outcomes. For example 0100 and 0111 collide. The third row fixes d=1 and c=a⊕b. Q₁,Q₅ read a,b. Either return also separates all four. Withholding either requirement leaves a rival. [Native and independent local compilation](native/requirements.local-output.json) · [112 rational quantum preparations](native/verify_path.log)

**How much choice was in the apparatus?** Among all 18 disjoint square pairs six pass both tests. Restricting to the coincident-port entries is essential. Even there, allowing R₃ before the challenge and R₃ inverse after it makes Q₂,Q₄ read c⊕a⊕b and d⊕a⊕b. For IZ,IX these become c⊕a⊕1 and a. This recovers all four words, so uniqueness disappears. The [extra basis check](native/change.log) covers all four prior signs. The resource added here is one matched change of basis, costing two letters. This is an important restriction because the previous study already permits braids elsewhere. We cannot claim unconditional uniqueness in that larger menu.

## 4. What forces the side rule?

The [previous cycle](../frontier-01a290db/Cycle.md) assumed the current relation affected the choice. There is now a direct test independent of assuming a nonconstant rule. For challenge 1011 a policy g(u,v), zero for left and one for right, induces

    F_g(u,v) = (1⊕u, v⊕g(u,v)).

Consider all 16 deterministic rules. Each can distinguish four fresh challenges at a known start. Four preserve the four sectors under every fixed challenge. Both constant choices survive those tests. Therefore activity, distinguishability and reversibility together still do not force conditional control.

[OneLaw.loop](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/UnaryOther.lean#L184) gives a stronger operational specification. Apply change after mark twice. The first slot returns and the second reverses. **Require this specific challenge on the actual two Bell labels to implement that operation.** Then

    F_g²(u,v) = (u,1⊕v) for every u,v
    if and only if g(u,v) = u or g(u,v) = 1⊕u throughout.

The square being a permutation forces F_g to be injective. If g differed between the two v values at fixed u, the two inputs would merge. Thus g depends only on u. The double action reverses v exactly when the two choices at u=0 and u=1 differ. Conversely either choice is change after mark for one reference value. [Lean proof using the existing loop](proof/Probe.lean#L32)

The native engine recovered two minimum two-test panels for certifying this loop among unrestricted policies by asking whether two applications flip the second bit at each start. Under prior reversibility a single such test suffices. One further single-use orientation reading separates the two surviving rules. [Guard results](native/control.log)

## 5. Can the control actually be implemented?

For the selected family and g=u the required second bit is v⊕1⊕a⊕u(a⊕b). [BinarySign.crossing_eq_and](/Users/will/Developer/obelisk-v7/core/Obelisk/Readings/BinarySign.lean#L21) supplies precisely that product. The native Boolean compiler matches the actual quantum receipts on all sixteen inputs. Every affine Boolean rule misses at least four of sixteen. Thus one crossing product is sufficient and necessary in the XOR, constant and binary product model.

There is also a physical obstruction. Fix any challenge-independent braid before and after one use of the Pauli challenge. Every Ising letter conjugates a Pauli into a Pauli up to phase. For a final fixed Pauli reading, moving the challenge through the suffix can change the sign by a factor depending only on w. Its effect relative to another challenge must be identical for every initial sector. The desired second sign has mixed difference one when u and e=a⊕b both vary with a held fixed. Therefore a fixed braid circuit of this kind cannot implement the whole family. This proof also covers a fixed spectator preparation, with no adaptive operation or extra output decoding. It does not rule out larger instrument menus.

A constructive implementation on Bell sectors is to read Q₉, route the challenge through Q₇ or Q₁₁ accordingly, and use the same side for the inverse crossing. The sign u is sufficient and necessary at that routing decision, up to relabelling. The other sign alone fails. The sign can be retained in the active contact during the operation, so the implementation needs no global clock. A sharp read is harmless on the specified sectors and can dephase their superpositions. On the left the neighboring slot can acquire Z. The [native control calculation](native/control.py) establishes a decoder and a circuit on records. The connection from the bond outcome to the physical actuator is a supplied resource.

The remaining proposition has a precise target. Derive from an earlier interaction why the branch measuring Q₉ is available to the operation choosing Q₇ or Q₁₁ and why challenge 1011 on these labels must realize the signed loop. The static definitions do not contain that assignment. The exact signed loop, once assigned here, already determines the policy up to reversal.

## Reproduction

Run `bash verify.sh` in this folder. [Verification](audit/verify.log) · [Earlier 50 requests replayed against the pinned binary](audit/replay.log) · [Lean dependencies](proof/verify.log) · [Contact enumeration](native/contact.py) · [Independent path calculation](native/verify_path.py) · [Changed menu](native/change.py). The replay uses existing cached Lean objects, no builds. The seven new Lean results cover the chart implication, cross identities, unobserved menu, classification, signed formula and affine obstruction. The path enumeration is checked computationally. The fixed-braid argument is a written proof. Prior source work and all frozen inputs were read only.
