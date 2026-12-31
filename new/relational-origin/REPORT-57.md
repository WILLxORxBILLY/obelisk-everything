# 57 · The two live wires of the actual twins

[Refinement and proof](REPORT-56.md) · [Joint census](evidence/mk-twins.txt) · [Independent graph audit](evidence/mk-refine.txt) · [Native controls](evidence/mk-native.txt) · [Transport](evidence/mk-transport.txt)

## The same encounter in both installations

Use least-significant-bit-first columns from [Blueprint's audit](https://github.com/WILLxORxBILLY/obelisk-everything/blob/88882ddb0a47443ea5cd85fbff47a9c43714c1f9/new/blueprint-quadratic/audit.rs) and [resident emitter](https://github.com/WILLxORxBILLY/obelisk-everything/blob/88882ddb0a47443ea5cd85fbff47a9c43714c1f9/new/blueprint-resident/emit.py). The comparison matrices are $J_6=(36,20,11,4,2,1)$ and $J_8=(22,41,73,134,97,146,148,104)$. In both cases $E$ is the bit basis, $U$ replaces the first four columns with $14,13,11,7$. Both are orthonormal for $g=I$, so both have aggregate $L=J_r$. Their resident comparison graphs have 5 versus 9 and 12 versus 20 edges. Neither is the complete marked graph. A common chart is used to specify the two candidates in this proof. It is absent from the two-return circuit.

In **both** ranks, the same genuine hit $7\to39$ has difference 32, a resident value common to both frames. No first-actor name is an input to the ensuing decision. At each resident compute $d_v=\delta_v x$ on the before version $x$, and use that very signal on the after version $y$. Return simultaneously

$$S=\sum_v d_v,\quad C=\sum_v \delta_{d_v} y,\quad b=B(S,C).$$

| Rank | World | Nonzero first contributions | Nonzero second contributions | $S$ | $C$ | $b$ |
|---|---|---|---|---:|---:|---:|
| 6 | E | 1,2,8,16,32 | 2,8,16,32 | 59 | 58 | 1 |
| 6 | U | 11,16,32 | 16,32 | 59 | 48 | 0 |
| 8 | E | 2,4,16,32,64 | 4,32,64 | 118 | 100 | 1 |
| 8 | U | 13,11,16,32,64 | 13,32,64 | 118 | 109 | 0 |

In both installations $B(x,S)=1$, so using $S$ on $C$ writes the very signal $bS$ as a difference. Read it with $x$. This is an internal turn and comparison, with actual receipt on a hit. At $b=0$ the last turn is silent and its omission would be undetectable. The first contact word costs $2r$ syntactic turns plus the final turn, with a shared first intermediate per role, two pooled profiles, XORs, routing and the held versions. A direct comparison can omit that last turn. Uniform parallel incidence, exclusive pooling and availability of the two versions are real conditions. The width lower bound in 56 is attained even under the no-emission-on-two-misses restriction. There is no assumption of a free decoded $Jx$, location selector or third probe.

## Exact alternatives under feedback

The determinant shortcut from earlier work can be checked without computing a calibrated product in the live word. For any three operands the difference between $B(t,Y_E(x,y))$ and $B(t,Y_U(x,y))$ is the determinant of the four rows $15,Jx,Jy,Jt$ restricted to the low four bits. Indeed the difference trilinear form vanishes on repetitions by the common diagonal aggregate, vanishes with a low all-ones argument by orthogonality, and has value one at the first three low coordinate covectors by direct substitution. It therefore equals the determinant on the three-dimensional quotient. Repeated raw aggregate use generates the common span of $L^i x,L^i y$ by XOR. Rank three on that quotient is necessary and sufficient for a single final scalar triple from that span.

Here is an exhaustive partition of all ordered $B(x,y)=1$ pairs. The rows are disjoint, tested in order. Each pair can be realized by an F18 turn of $x+y$. Only the last two columns require the actor to belong to both possible resident sets.

| Earliest successful test in this list | 6 | 8 | 6 common | 8 common |
|---|---:|---:|---:|---:|
| Parallel $C$ with either $Lx$ or $Ly$ | 1,056 | 16,128 | 40 | 192 |
| Additional common aggregate span then a scalar triple | 864 | 4,032 | 24 | 0 |
| More general nested resident feedback | 0 | 6,528 | 0 | 64 |
| No scalar word at any depth | 96 | 5,952 | 0 | 256 |

The actual finite checks use the [synchronous subspace](mark/twins.py) and independently [refine both graphs](mark/refine.py) on every pair. The first unequal block parity appears after one or two strict refinement rounds on these instances. Those rounds are algebraic closure stages, each potentially costing many contacts. With only one retained nonzero operand and no second version, 48 of 63 possible values at six and **none** of 255 at eight separate E/U under unlimited feedback. This counts possible operands, without assigning a preparation law.

Two adjacent rank-eight controls make the obstruction tangible. Both have the same actor 16.

* For $1\to17$ there is no scalar distinction. In joint coordinates $(E,U)$ a closed subspace is spanned by $(1,1),(17,17),(22,22),(22,16),(119,119),(1,103)$. Each projection has dimension four. The graph check finds two visible odd classes, two even classes and two dormant vertices per graph. Real operands can differ while every internal scalar agrees.
* For $3\to19$ no linear preparation suffices. With $x=3,y=19$, the nested signal $Y(Y(x,x),Y(x,y))$ is 3 in E and 0 in U. The already present $y$ reads the distinction.

### Constructing the residents

Using the joint refinement, all 64 effective ordered pairs with common actor at six generate both respective banks. At eight **zero of 512** do. Even a selector bit and scalar-dependent routing cannot generate an inaccessible atom within a single world. The two rank-eight encounters $7\to39,\ 3\to35$ by the very same value 32 do suffice. The joint graph then has 16 separate active vertices. This gives a sharp minimum of two initial effective pairs for obtaining the full bank in either possible rank-eight world under the common-actor restriction. It says nothing about who would supply the two targets. The guarantee is for those preparations, with continuous reuse. Repeating an arbitrary pair can stay blind forever.

[Joint6.obl](mark/Joint6.obl) and [Joint8.obl](mark/Joint8.obl) use the same circuit in either alternative of a given rank. They compile a joint spanning bank with 10 and 13 vector returns respectively from 2 and 3 independent starting operands. These attain $2r-s$ for this stronger linear generation task. Each return uses $2r$ local turns. The output XOR masks in [the transcript](evidence/mk-joint.txt) make the actual columns, including each differing low atom, **without branching on a frame code**. The masks were compiled for the stated two possibilities and preparations. Final output positions are choices of the harness. Forget their ordering for the frame. No actor lookup or coordinate read participates in the internal terms. The external comparison panels after construction check the simulator. The selector alone costs much less. A minimum number of returns for only an unordered list of atoms is not claimed.

## Auditing the independent transports

The packet's separate calibrated experiment needs $D=J^{-1}$ to feed arbitrary coordinate probes. By self-adjointness a turn product on this carrier requires $D^2=I$. At eight $D=J$ and $\mathrm{rank}(D-I)=4$. For each listed set the four actors are mutually silent and summing their rank-one differences gives $D-I$. Therefore both words work. Fewer than four cannot work since rank of the difference from identity is subadditive under multiplication of invertible maps.

* [23,142,178,212](mark/Wire8x23.obl) and [43,77,113,232](mark/Wire8x43.obl) each cost 12 XORs to form independently from supplied axes, before reuse or optimization. Of 256 inputs, 16, 64, 96, 64, 16 activate exactly zero through four of the four turns respectively.
* At six $D=(32,16,8,52,10,9)$ and $D^2\ne I$. The alternating defect $J+D^tJD$ has columns $4,4,3,48,8,8$ and rank four. An orthogonal auxiliary carrying residual $R$ must realize this as $R^tJ_E R$, requiring at least four dimensions. This bound assumes one linear symplectic extension, zero initial auxiliary and no other data output. The [actual ten-dimensional word](mark/Wire6x512.obl) with auxiliary pairs $(6,7),(8,9)$ indexed from zero uses the packet's 13 actors in order, costing 28 independent basis XORs. Its columns are $96,80,136,308,522,521,68,131,304,651$. Its low-input residual has columns $1,1,2,4,8,8$. That is attainment, with no claim of shortest word. Three independent simultaneous direct-sum transports require twelve extra dimensions by additivity. Sequential reuse or other retained data changes the contract.

[transport.py](mark/transport.py) generates the full native batches in memory and archives smaller basis fixtures. Both actual eight-words were evaluated forward and backward on all 256 inputs and the rank-ten word on all 1,024 full inputs. For the 64 initialized six-input cases, forcibly clearing the auxiliary before applying the inverse loses restoration in exactly 60. Indeed the zero kernel of the rank-four residual has size four. The calibrated three-ingress checks retain each lifted operand, apply the resident word using the data-only embeddings, use the transported third probe on the result, and invert the three retained transports. At $(1,2,4)$ the last differences are zero on E and the lifted third input on U. All of this requires a **supplied** actor synthesis basis or equivalent operands. The four-turn metric transport does not make that basis appear.

## Which thing occurred?

[Select6.obl](mark/Select6.obl) and [Select8.obl](mark/Select8.obl) instantiate actual dataflow in the pinned interpreter. The ground-truth population bits are used only for external `force` and `covers` judgments. In the two live trials the selector agrees with the installed frame. In the larger population a different active source gives identical endpoint evidence and the opposite answer. Copying the actor or moving the entire population and its probes to equal-valued shadows preserves the observed bit. Missing one resident can alter the answer. Silent self-turn, omission and effective turn followed by exact inverse have identical terminal evidence. The equality in the latter three examples is an exact identity of all later terms on the restored inputs. No finite extra comparison on those inputs can help.

The stronger obstruction applies even with arbitrary adaptive follow-up. Replace the actual contact system by an isomorphic copy, move every allowed reference and response route along the isomorphism, and keep the original unavailable. Induction on allowed commands and observations gives the same transcript. A difference established outside the moved system would break the argument and is an extra incidence condition. For the route-specific contracts see [49](REPORT-49.md) and [50](REPORT-50.md). No old favorable test certifies today's source after a switch.

A transformation exists by a mathematical word identity. It acts effectively at inputs that it changes. It is enacted only under an actual allowed operation. A terminal comparison can force the value of a difference under an authentic one-step premise. It cannot force that premise, identify a silent issuer, or compel the next turn. The same equations admit an idle transition system and an active one. All the native tests concern the supplied programs.
