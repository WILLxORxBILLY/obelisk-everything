# C76 under arbitrary compositions of invariant interactions

**All finite depths collide.** On the guarded two-site quaternion boundary, even access to all four invariant coherent interactions, with arbitrary reuse and mixing, cannot distinguish the untwisted theory from C76. The twist sign on every expanded path is the difference of one bit at its two ends. A closed path therefore has sign +1. This proves equality before summing over paths.

**The exact repair within the 16 separately multiplicative rules is one use of any rule outside those four**, given its type. The unknown lift may stay hidden. An equality test on one signed return suffices. If a non-invariant rule is promised but its type is hidden, the two specific settings below together suffice and neither alone suffices.

[Main proof](InvariantComposition.lean) · [Guarded input](Probe.lean) · [Glossary](Glossary.md) · [Lean audit](invariant.txt) · [Guard audit](probe.txt) · [Full replay](full-replay.log) · [Checksums](SHA256SUMS)

![Two terms of the path expansion. A simultaneous turn leads to a second negative step, a single turn allows a negative return.](paths.png)

## Operational question

Take the same free boundary at an odd crossing of the quaternion chart as in the [tensor coherence study](../tensor-coherence/README.md). The target bit t is 0 or C76. Hold the chart, seed, and all externally chosen coefficients fixed across the two inputs. The record is the function assigning each allowed closed experiment its signed scalar. All finite continuations are allowed. No ambient group query, simple-line selection, individual summand readout, chosen translation or independent vacuum closure is supplied.

Retain free induction and restriction, their adjunction, the canonical monoidal maps and inverses of comparisons, offset-preserving tag-free seed operations, tensor and composition, matched cups and caps, mates, adjoints, cyclic return and the shared average on the entire current closed word. Allow a coherent interaction in any composable context, including inside further induction. Require **each elementary interaction** to be fixed by simultaneous relabelling. This is stronger than asking for a lift-independent answer from a chosen device. In fact the proof grants a larger set of operations at each step.

The guarded product is

    (n,e)(m,f) = (n + (−1)^e m + 2t e f mod 4, e ⊕ f).

Here e is the source-to-target offset and x = n mod 2 is rotation parity. The other input has grades y,f. The guarded comparison in Probe checks both products, central action, and the exchange-generator relabelling against the cached Obelisk modules. This is the point where the calculation is tied to C76. The decoder never reads that product.

## Which devices survive?

A natural scalar interaction on simple pairs multiplicative in each argument kills the square of the neutral rotation, since conjugation inverts the rotation. The exchange generator then also has image of square one. In complex phases the images are signs. TC.factors and TC.exactly reduce the problem to the 16 codes pqrs with phase

    (−1)^(p x y ⊕ q x f ⊕ r e y ⊕ s e f).

The eight grade-preserving changes (n,e) ↦ (±n+h e,e), h mod 4, preserve both products. On the two parity pairs they act trivially or by the simultaneous shear (x,y) ↦ (x⊕e,y⊕f). Invariance is equivalent to p=0 and q=r. The four codes are 0000, 0001, 0110, 0111. Any larger imposed group containing this shear gives the same negative conclusion for the separately multiplicative menu.

Write Z for central translation by z=−1 on free tags. On blocks U,V of offsets e,f a fixed gate applies Z to U if qf and to V if qe, with common scalar (−1)^(s e f). Hence the parity of the number of shifted exchange wires is qfe ⊕ qef = 0. More generally, the Fourier coefficient of shifts i,j vanishes whenever ie ⊕ jf = 1. IC.support_iff proves the converse for the 16 rules. These coefficients describe the expansion of the device. No branch control is needed.

## Why repetition cannot help

Number the quaternion tags 1,i,j,k,−1,−i,−j,−k by 0 through 7. Write X,Y,c for their low, middle and high bits. At each wire multiply its nested tags in order to get a single tag a. For a function F let P(F) be the XOR of F(a) over exchange wires only. A closed word has an even number of exchange wires. Set

    A = P(X)      B = P(Y)      C = P(c)      D = P(X Y)
    Φ = A (C ⊕ (1 ⊕ B) D).

IC.Local grants arbitrary lists of block shifts with even total shifted offset, including more than the four gates generate. For every F with F(za) ⊕ F(a) constant, the extra changes cancel in pairs. IC.conserved proves by induction that the resulting parities survive all local operations. In particular A,B,C,D survive. This avoids assuming that every individual tag or its multiplicity survives.

Under shared translation by g, A and B stay fixed. Quaternion multiplication gives

    c(ga) = c(g) ⊕ c(a) ⊕ X(g)X(a) ⊕ Y(g)Y(a) ⊕ Y(g)X(a).
    ΔC = X(g)A ⊕ Y(g)B ⊕ Y(g)A
    ΔD = X(g)B ⊕ Y(g)A
    ΔΦ = X(g)A.

The last quantity is precisely the C76 exponent on a flat word. The correction for nested induction adds the XOR of the tag costs on exchange wires, where d([])=0 and d(g::s)=X(g)X(product s) ⊕ d(s). Put K = cost ⊕ Φ on the flattened word, using the cost before flattening. IC.telescope proves the exponent of **every** Route from a closed u to v is K(u) ⊕ K(v). Sequence cancels the intermediate bit, and reversal preserves the difference. There is no length, arity or nesting bound.

IC.all_depth sets v=u. IC.collision proves pointwise equality of the complete signed records. IC.impossible applies Obelisk.recovery_iff_constant_on_fibres to the two different targets in one fibre. IC.post preserves equality under arbitrary common postprocessing, including decisions based on previously read closed returns. The Lean record uses integer weights. Equality term by term also gives equality with common complex coefficients by linearity.

For a concrete example IC.nonempty checks the upper path in the first figure. A shared k sends (1,−k) to (k,1) with negative sign. Gate 0110 turns both to (−k,−1). A second k contributes another minus on return. A single turn instead permits cyclic return after the first minus. These are terms in a sum. The attaining experiment below uses the full trace.

![Reachability of the 16 profiles with and without an odd shift](profiles.png)

The independent graph check uses index A+2B+4C+8D. All 128 even masks of quaternion tags fall into 16 profiles of size eight. Of 1,024 translations, 256 give a negative step. All 1,024 balanced mask transitions preserve the profile. No profile admits a negative return. Adding a free odd shift makes negative returns possible from eight profiles. This quotient calculation checks the mechanism. The unbounded proof is the induction in Lean.

## Weakening separate multiplicativity

IC.Common allows a normalized scalar table j in a cancellative operation with identity. Require simultaneous invariance under the eight permutations and the scalar tensorator equation for **the same table** on both products,

    j(a,b) j(ab,c) = j(b,c) j(a,bc).

Comparing the equations involving two exchange generators and a neutral a forces j(2,a)=j(a,2)=1, since the exchange square changes from 0 to 2 in numerical labels. Relabelling and the equations extend this to exchange inputs. IC.descends reduces j to the two grades in each slot. The simultaneous shear pairs the Fourier summands with opposite signs at every odd shift. IC.walsh_cancel checks cancellation for every integer readout of a phase, so in particular it holds separately for each phase value by taking its indicator. IC.common_admitted therefore puts all contributing terms in the same local language. Independently, the common invariant sign equations have rank 62 on 64 entries, leaving four sign tables.

The common-table hypothesis matters. Invariance alone permits choosing different tables for different laws if the unknown input is available to the device designer. Neither a twist-dependent oracle nor arbitrary operations on extra reference systems are covered by this theorem.

## Exact attaining tests once a device is restored

![All 16 devices, with one attaining closure per nonfixed device](menu.png)

Use the same unlabelled free wire R twice, the full shared average and cyclic trace. For p=0 use the gate directly on the two wires. For p=1 insert the right neutral helper F1 after the average, act on the first wire and the helper, then close the helper by its matched duality and normalize by eight. The helper undergoes no independent vacuum average. Identity fixes all eight helper tags and Z fixes none. Thus for p=1 the normalized trace gives (I + (−1)^(r e) Z)/2 on the first wire. No sign calibration is required.

| Device | Setting chosen | Zero under either lift | C76 | Decoder |
|---|---|---|---|---|
| p=0, q=r | Direct | 2 | 2 | Collision at every depth |
| p=0, q≠r | Direct | −2 or 6 | 2 | Return equals 2 |
| p=1 | Right helper | 0 or 4 | 2 | Return equals 2 |

IC.single and IC.exact_boundary prove the iff for an added device, even with an unknown lift. Only p is needed to select the setting. Of the 12 nonfixed rules, eight work directly and eight with the helper, with four in common. The helper catches 1010, 1011, 1100, 1101 missed by the bare cycle. For an unknown but fixed non-invariant device, IC.hidden_lower exhibits collisions on 1010 for the direct setting and 0100 for the helper. IC.hidden_upper recovers C76 iff both returns are 2. The two-setting minimum is relative to this menu. No lower bound of two is asserted for arbitrary redesigned joint readouts.

## Reproduction and scope of verification

In this directory run `bash replay.sh` with the existing Obelisk packages, shared Lean cache, Python 3 and Node. It checks the parent receipts, runs Lean 4.36.0 on each file separately with `-j1 -DwarningAsError=true`, audits the printed axioms, replays the saved controls and reruns the finite computations. No Lake builds. The shorter `bash audit_run.sh` checks the staged results. On macOS `python3 -B figure.py` redraws the three static figures from saved data.

* **Kernel.** The main file includes 191 carried-forward theorems and 45 in IC. Probe has 12. Printed dependencies are contained in propext, Classical.choice and Quot.sound. No native decision procedure or added axioms. The proofs cover the guarded products, sign classification, phase cancellation, route grammar, recovery and trace formulae. The interpretation of categorical diagrams as these expanded paths, and linear extension from integer sums, are written arguments. This is not a formalization of arbitrary physical hardware or a reconstruction of an entire fusion 2-category.
* **Exact replay.** [verify.py](verify.py) recomputes the original phases in modular arithmetic for 192 gauged cases covering four quaternion graphs, eight boundary choices, three axes and both twists. The 24 auxiliary order-16 cases have twice the quoted scale. [Results](verify.txt) include 18,432 equivariance checks and 73,728 return terms. Each [row](returns.json) stores K, L, t, order, then two direct, two helper and two chosen arrays in lift order. Each array is in binary code order. [profiles.py](profiles.py) independently checks the quotient graph and common sign equations. See [profile results](profiles.txt) and [hidden device results](unknown.txt).
* **Obelisk.** [Frozen inputs](sources.sha256), [queries](queries.txt), [historical fixtures](replay/fixtures.log) and [subsequent controls](prior.txt) preserve the starting record. Native finite and local recovery replay the [invariant collision](blind-recovery.json), [known-rule search](recovery.json) and [unknown-rule search](unknown-recovery.json). The checked native SHA-256 receipts are [e591a522…](checked.json) and [c0693eaa…](unknown-checked.json). The finite search checks the enumerated settings. The proof above supplies the unbounded lower bound.

## 1. What the record forced

Every invariant operation in the stated language preserves the endpoint correction up to its actual twist cost. A negative step is possible, but every closed path pays back its sign. The complete invariant record has one fibre containing both targets.

## 2. What it did NOT force

Rows 0 and 24 keep the same graph, coordinate and axis while changing the twist. Every fixed rule gives the same two tested returns, and the proof extends the collision to every allowed continuation. A working label-independent decoder in the previous study still used a chosen non-invariant device. In this study the two-site boundary, odd crossing, shared average, signed trace, and the specified simultaneous action on simple labels are supplied. The result does not identify the two bulk theories or exclude other boundary preparations.

## 3. Exact minimum repair

Zero new operations fails at all depths. One use of any known nonfixed rule and the single bit “return equals 2” attain recovery with either lift. In the two-setting menu with an unknown nonfixed device, direct alone collides at (2,2) across twists for 1010, and helper alone collides at (2,2) for 0100. Testing both works.

## 4. Next foundational reduction

Drop the requirement that each insertion is fixed separately. Allow a shared reference transformed by the shear, require invariant initialization and readout, and ask whether an invariant joint protocol can retain a relative choice between two insertions. An externally selected gate, a shared hidden gate, and a coherent reference prepared from the permitted boundary operations are three different resources. The open question is which of the latter two can be realized without supplying a reference.
