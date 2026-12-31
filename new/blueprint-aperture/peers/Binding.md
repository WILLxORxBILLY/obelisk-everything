# Binding, occurrence and independent perturbation

[Result](README.md) · [Reconstruction](Geometry.md) · [Reader](Receipts.md) · [Sources and replay](CHECKS.md)

## 1. Use the recovery judgment before assigning a meaning to a wire

Apply the [Obelisk algorithm](https://github.com/WILLxORxBILLY/obelisk-everything/blob/35a14ef2c9dcc66a7b775206a24e5c9aaa7b7729/algorithm-20261223/ALGORITHM.md) to admissible executions. A world specifies a bank, a selected frame, preparations, operations, actual connections, possible substitutions, a cut at which readings are taken and a release policy. A history includes the calls actually made, failures and refusals. Only the specified released data $R$ reach the decision maker. Test separately the four targets

1. the identity of a value,
2. which occurrence, if any, changed a specified wire,
3. whether that wire corresponds to a member of the elementary frame,
4. the isomorphism class of the selected contact graph, fixing the pins.

For a fixed experiment, exact recovery of $g$ is equivalent to

$$R(h)=R(k)\ \Longrightarrow\ g(h)=g(k)$$

on all admissible histories. One direction substitutes equals. For the converse choose one preimage per attained record. Its answer is independent of the choice. This is `Binding.factors` and the substitution criterion of [Observer 36](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af835edcd5d77c8f40b5e3aa55c6f3404bbc94cd/new/observer-composition/REPORT-36.md). If an independent encoder sees the case, the exact extra fixed width in the finite problem is

$$\left\lceil \log_2\max_r |\{g(h):R(h)=r\}|\right\rceil.$$

Index those answers locally. Fewer labels collide in a largest fibre. A circuit receiving only $R$ cannot implement a missing index. Width does not pay for a physical source of that index.

For adaptive queries couple two installations at equal exposed states. If every possible command gives the same release and again equal exposed states, induction on any finite strategy gives equal transcripts, including its next question, decision to stop and resulting verdict. This is `Operational.indistinguishable`. For common randomness fix the coins. With arbitrary hidden alternatives, one admissible pair of equal complete transcripts suffices against certainty. For stateful services one must compare consistent histories, not splice different alternatives at successive cuts.

## 2. What independence actually establishes

Grant even a free transitive family of $n$ commuting binary switches on the states. With a base state their products label the states bijectively by bit strings. For additive action on $V$ this says their offsets $u_1,\ldots,u_n$ are a basis. An elementary frame $F$ supplies a second basis. The columns of the change of basis are exactly the supports changed by the switches in elementary coordinates. Each changes one elementary factor iff this matrix is a permutation matrix, since independent unit columns cannot repeat. Freedom and transitivity require only invertibility. Requiring single-factor changes in the unknown frame would assume the relation at issue.

A more general interface may know some of the binding. An address is certified elementary precisely when its value belongs to every still admissible selected set (and, for a nominal claim, its particular occurrence is authorized in all of them). The entire correspondence is determined up to lawful renaming precisely when the surviving assignments have one such orbit. For the weaker target of a count, equality of the count across assignments suffices even if their underlying names differ. This is the weakest logical condition relative to the given alternatives. A trusted enumeration of factors is a sufficient implementation. Equivalent evidence can come from a separately proved constraint on those alternatives.

**Smallest membership failure.** Work in the separated plane $B(a,b)=1$, $q(a)=q(b)=1$. Positive production gives $c=a+b$ and recovers $a=c+b$. All three nonzero values are odd. Hold both actual switches and their tests fixed. Choose $F=(a,b)$ or $G=(c,b)$. The offset $a$ is respectively one elementary direction and the sum of both. [RankTwo](native/RankTwo.obl) evaluates all four input states and the independent toggle, including the zero input, and the reversible positive change of generators. The same two-state-of-the-world ambiguity works with one tested switch. A zero-dimensional bank has no such switch, a one-dimensional binary bank has only one nonzero direction and no nontrivial alternating contact. Rank two is minimal in this frame model. The two unlabelled graphs here are both one edge.

**Smallest shape failure in a separated bank.** Start with the four independent vertices $a,b,c,d$ of a path, pairing one on successive entries. Replace $a$ by $a+b$. It still hits $b$, newly hits $c$ and misses $d$. The new graph is a triangle with a pendant vertex. Replacement and inverse are positive productions. Both bases generate the same ten values. The path matrix has determinant one over the binary field. Separation excludes odd ranks and in rank two every basis gives one edge. [Small](native/Small.obl) implements the change. If formal independent generators with a degenerate form are admitted, the first three vertices already give a path and triangle, with six generated vectors and a radical. This last case is a formal vector model, not a claim that the native profile quotient separates three independent axes there.

If one requires the **entire nondegenerate plus-type odd locus** to be generated by exactly a basis, the first shape ambiguity is at rank eight. Here plus means a sum of hyperbolic planes. Rank two has only one odd value. At rank four the six split as two orthogonal triangles, with every odd basis inducing two disjoint edges (also enumerated). At rank six use even subsets of eight letters modulo complement with $q=|X|/2\bmod 2$ and dot pairing. The form descends, its only prequotient radical is the all-ones vector, and it is plus: the three independent coordinate half-sets on the eight binary triples span a totally singular three-space modulo complement. A maximal half-dimensional singular space gives hyperbolic coordinates by successively splitting a singular vector with a partner made singular by adding that vector if needed. The 28 odd values correspond uniquely to pairs. Positive addition joins incident pairs. Six pairs cannot connect eight letters, so cannot generate all 28 pairs. The rank-eight example below attains the claim. The eight auxiliary letters have no assumed relation to Ellis places.

## 3. The same controlled machine admits two graphs

Use $V=\mathbf F_2^8$ with the elementary verification basis indexed by $0,\ldots,7$. Pair basis elements at Hamming distance one of their **indices**. The resulting adjacency matrix $A$ satisfies $A^2=I$ over the binary field, by counting length-two walks. Set

$$q(x)=\sum_i x_i+\sum_{i<j}A_{ij}x_ix_j,\qquad S=\{x:q(x)=1\}.$$

An admissible selected set is an independent eight-subset of $S$ whose positive productions close to all 120 odd profiles. Edges are comparisons one. Fix the ordered induced path $P=(32,2,1,4,64)$ using integer masks in this verification basis. The two continuations are

| | Exterior | Columns $B(P,v)$, pin 0 low | Internal edges | Total |
|---|---|---|---|---|
| Cube | 8, 128, 16 | 10, 17, 21 | first–second | 12 |
| Rival | 41, 128, 16 | 2, 17, 21 | none | 10 |

In fact $41=8+1+32$. Both positive closures and ranks are checked directly. The same independently writable eight directions, chosen for instance as the verification basis, are available in both. In the rival, toggling 8 toggles three frame coefficients. Install also the very same Blueprint bank, probes, receivers, addresses, fixed readers, optional calculations and controls in both worlds. Read every change accurately. As long as no input, rule or output depends on which frame is elementary, the exposed transition is identical. This product construction works over **every** admissible frame. Even true addresses of all machine writes leave membership unresolved. Relative to the common record, arbitrary additional case-aware encoding would need 13 bits for the 7,632 pinned graph classes, 17 for 89,208 concrete sets and one bit for cube versus other. These are information prices only.

The two worlds withstand an additional, geometry-dependent test. For any pin-controlled update $x\mapsto x+\sum_i p_i\phi_i(B(P,x))$, let $K_i$ span the columns of distinct elementary factors forbidden to affect pin $i$ (all its nonneighbors other than itself). Changing a forbidden factor translates the argument by its column. Thus one-hop dependence holds iff $K_i$ consists of periods of $\phi_i$ for every $i$. Surjectivity onto sensor space follows by independence and separation. Different spaces could be separated by a linear functional. For both frames the nonzero annihilator masks at the five pins are respectively

$$\{1,20,21\},\quad\{2\},\quad\{4,17,21\},\quad\{8\},\quad\{5,16,21\}.$$

This covers all nonlinear functions of those five sensors, closed under compositions with the specified write support. It says nothing about external actuators writing to unpinned factors or new independent sensing inputs. [audit.py](audit.py) recomputes the actual period spaces. Their cube fibre has 21 pinned classes. Giving that extra verdict for free changes the optimal panel prices.

## 4. What authenticates a contact?

For a requested actor $a$ and a pre-update value $v$, let $s$ mean actual service on this recipient. Under exclusive access, one possible issued turn and no other changes, the observed target at the active cut is

$$v'=v+sB(a,v)a,\qquad B(r,v')+B(r,v)=s B(a,v)B(r,a).$$

If the actor hits the reader, this is the effective contact bit. The special self-reference $r=v$ gives $B(v,v')=s B(a,v)$ using one pairing and a retained old value. If the target is restored first, both endpoints agree. If both reader and target are moved by the same turn, all pairings agree. A legitimate miss and a skipped contact both give zero, even under perfect value access. To infer an attempted miss one needs an invocation witness or a trusted service premise. To infer *why* the difference occurred one must exclude other causes, including other writers, replay and substitutions. There is no assumption that a history has to produce a later distinguishing response.

For an intended profile with possible displacements $D$ including zero, rows $C$ can exclude all wrong profiles iff $D\cap\langle C\rangle^\perp=\{0\}$. Subtract the two read vectors. This is the value test in [Origin 39](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0d07df444ced0ffaed3a8c97741df224624d0d4d/new/relational-origin/REPORT-39.md). A second copy at the same value has displacement zero. No choice of value rows disambiguates the two tokens. [Alias](native/Alias.obl) uses the minimum three distinct **named** slots for a positive actor and two equal recipients. Alternation rules out the actor as either recipient. The names are separable by literal line membership. A claimed route may be unchanged even when the tap follows the wrong recipient. Only a read tied to the actual versions establishes that occurrence. A skipped effective turn and a restored turn already agree at the terminal cut on two distinct values. With just repeated application of that same hitting turn, two applications are the shortest positive return.

[Origin 38](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0d07df444ced0ffaed3a8c97741df224624d0d4d/new/relational-origin/REPORT-38.md) can force a tour on a continuing service under its junction hypotheses. That does not force the intended operands. Reports 24–27's completion obstruction likewise survives. A finite panel certifies a conclusion on the supplied population. It cannot exclude extra uninspected sites or an unobserved missed encounter on an open population. An extra silent or uninspected component is an explicit extension whenever those alternatives are admitted.

## 5. Foundation boundary

[ELLIS-choice](https://github.com/WILLxORxBILLY/obelisk-everything/blob/720a5ae973593896881da964d0a1f45afcbed51c/framework-20261223/related/ELLIS-choice.md) distinguishes the made bank from the net selected to carry lengths. We replay its two choices, cube-to-branched-row passage and entry test. An ordered table transports a basis uniquely by linear extension and preserves the quadratic form since all basis charges are one. This gives renaming equivalence of equally tabulated frames, without picking the table. [ELLIS-frame](https://github.com/WILLxORxBILLY/obelisk-everything/blob/720a5ae973593896881da964d0a1f45afcbed51c/framework-20261223/related/ELLIS-frame.md) concerns maps from full silent sets on paired planes. Its signed forms and the additional length-bearing net of the later formulation are separate premises from an inventory of perturbable inputs. A fixed reader inside the system incurs its own comparison and transport choices.

F18 supplies $T_a v=v+B(a,v)a$ and retains the actor. In the exact [32-word ledger](evidence/replay.txt), `turn` is word 12. Word 18 is `enact`. Words 1–5 declare names, lines and cases, 6–11 handle bits, comparisons, sums, products and branching, 12–14 implement turn, braid and positive production. Words 15–18 test a witness, compose lines, compile and enact on the supplied objects. Words 19–26 decide coverage, forcing, switches, perpendicularity, cancellation, derivations and reuse or reversibility judgments. Words 27–32 address building, encoding, decisions, asymptotic blindness and verdicts. They can check released relations and compose legal acts. The simultaneous two-world interpretation preserves every one of these operations on the common arguments. No inference from F14–F22 or a count of dictionary words can distinguish worlds with that same interpretation.
