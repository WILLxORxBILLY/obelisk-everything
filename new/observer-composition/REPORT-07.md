# 07 · Which line remembers the missing junction?

[Binary calculation](REPORT-06.md) · [Homogeneous identities in Lean](boundary/Directions.lean) · [Exact arithmetic and decoder](boundary/directions.py) · [Native witness and coverage tests](boundary/Outputs.obl)

**Two outer lines can identify a junction that neither touches.** The result depends on whether one can tell the two calculations apart. If each line has forgotten the roles of its own ends and the two lines have also lost their roles, there are two possible junctions. With three lines the answer depends on which terms were reused. One family remains ambiguous at every finite length. Keeping the original operands available removes the ambiguity on the third line in another family.

## 1 · What belongs to the claim

This is the rational port calculation already present in Obelisk. The [dictionary, rows 02, 03, 15 and 16](../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md#L114) distinguishes bare identifiers from port directions. [PortGraph](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/core/Obelisk/Readings/Games/PortGraph.lean#L38) describes meeting, [SharedPorts](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/core/Obelisk/SharedPorts.lean#L94) gives the common root, and the [step 82 line action](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e8ca99f/framework-20261223/checks/Ports.lean#L106) is harmonic conjugation. The [walkthrough §30](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c3305f4c/obl-20261223/DERIVATION.md) explains why a binary end and a projective boundary port must be distinguished.

The [two-ends calculation §§3–4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/03294f53/new/two-ends/README.md) already separates a commutator witness of the junction, multiplication of actions, and composition to an outside line. This report asks what happens **using those same two legs again**. Each construction below is a case to which F15 applies. The register does not mandate this list of tests, give private contexts to a partner or command a new meeting. A line acting on a direction is a mathematical operation of the projective realization. The native `.obl` test checks declared directions, composition and coverage. It has no new instruction for applying a matrix. No projective operation has been assumed in deriving Report 06.

Take a genuine common direction $p$ and two other distinct directions $a,b$. Write $[u,v]=u_1v_2-u_2v_1$. The direction of a nonzero vector is unchanged by rescaling. The dictionary matrix of a line, applied to $w$, is exactly

$$ E_{u,v}w=u[v,w]+v[u,w]. $$

Expansion gives the three coordinates of `el`. It fixes both ends projectively. It is symmetric in them. In a basis formed by its ends it has opposite nonzero eigenvalues. Rescaling any input representative just rescales the resulting action. Write $\{a,b\}$ for the outside line observed through unordered incidence. The native ordered roles can matter to later permission, as in [Roles.obl](https://github.com/WILLxORxBILLY/obelisk-everything/blob/03294f53/new/two-ends/Roles.obl). Forgetting those roles is an explicit reduction of the record.

**Three answers from the same input.** Both leg actions preserve $p$, hence so does any word in them. The nonzero commutator has image and kernel $p$. The ordinary composition $\operatorname{compose}(ap,pb)$ gives $O=\{a,b\}$, which omits $p$. Varying $p$ with $a,b$ fixed disproves recovery from this output. If only $O$ survives and all subsequent arguments agree, no deterministic continuation can separate those origins. The next result uses the existing legs. It cannot recreate destroyed information.

**What if ends are opaque?** In the identifier-only fragment, start with the same triple and use endpoint selection, line formation and composition, with no other direction. Induction gives no endpoints outside that triple. Every genuine returned line omitting the junction therefore uses exactly the two outside identifiers. Even branching on tests invariant under renaming cannot change the record when a permutation fixes both outside identifiers and exchanges the junction with a fresh admissible one. This proves failure at every finite length whenever those two junctions are admissible. Giving the complete list of exactly three possible identifiers could reveal the missing one by exclusion. That would be extra information. The following construction needs the line action in the existing directional dictionary.

## 2 · A second composition with no new starting direction

For each side act by its own leg on the opposite outer direction. Those outer directions are present in $O$. Define

$$ a'=E_{p,a}b,\qquad b'=E_{p,b}a,\qquad S=\{a',b'\}. $$

Equivalently form the two legs $a'p,pb'$ and take their outside line. A local calculation needs its own leg and the outside result if that result is available. No previous occurrence or third reference direction is an argument. The two outputs $O,S$ are each invariant under exchange of the original sides. Both miss $p$. Indeed

$$ [p,a']=[p,a][p,b],\qquad [a',b']=3[p,a][p,b][a,b]. $$

**Theorem.** The two results, with their calculation roles retained, recover $p$ exactly. Put $M=E_{a',b'}E_{a,b}$, $m=E_{a,b}p$ and $c=[p,a][p,b][a,b]^2$. Direct expansion gives

$$
 [p,m]=-2[p,a][p,b],\qquad Mp=9c\,p,\qquad Mm=c\,m.
$$

Thus $p,m$ are independent and $c≠0$. It follows that

$$\boxed{p=\operatorname{im}(10M-\operatorname{tr}(M)I),\qquad m=\ker(10M-\operatorname{tr}(M)I).}$$

The two sides of this display denote directions. Independently rescaling the representatives of either returned line multiplies the displayed matrix by a common nonzero factor. Exchanging the ends of either returned line changes nothing. No sign convention, normalization of lengths or comparison of magnitudes is needed. [Directions.lean](boundary/Directions.lean) proves the polynomial identities on integers. Clearing denominators covers every rational triple. Image and kernel follow in the displayed basis. Once $p$ is recovered the original unordered **pair of legs** follows from $O$. No private state or occurrence identifier follows.

The ratio nine has a short derivation. Choose coordinates in which $p=∞$, $a=-1$, $b=1$. Use $p$ as first basis direction, then translate and rescale the finite chart to fit the two other directions. These coordinates are for proof only. The leg through $p,u$ sends $z$ to $2u-z$ by the formula for $E$. So $a'=-3,b'=3$. The action of the line $L_t=\{-t,t\}$ is $z\mapsto t^2/z$. The two actions in the indicated roles send $z$ to $9z$. In these coordinates $m=0$. Swapping the roles inverts the ratio and selects the other direction.

## 3 · If the roles vanish

Consider **any** output construction on a genuine triple which is invariant under exchange of $a,b$ and commutes with projective changes of coordinates. These properties hold for the displayed constructions because the bracket gains just the determinant of the coordinate change. Consider outputs consisting of lines with unordered ends, each line separately invariant under exchange, each omitting $p$. The hypotheses exclude named anchors and an ordering hidden in a choice of representatives.

In the chart just used, exchanging the two sides is $z\mapsto-z$. Its only fixed points are $0,∞$. Thus every such output must be $L_t$ for a nonzero rational $t$ up to sign. A line containing $p$ instead would have to be $\{∞,0\}$. The line $O$ was never the only possible invariant construction in the projective algebra.

**One line fails.** The projective inversion $z\mapsto t^2/z$ fixes $L_t$ as an unordered line and moves $∞$ to zero. Transform the entire starting triple by this map. The output is unchanged and the junction differs. This is an F15 collision, which defeats even a decoder allowed to use arbitrary external arithmetic on that output.

**Two lines without calculation roles always fail.** For $L_s,L_t$ use $z\mapsto st/z$. It interchanges them and again moves the junction. In particular for $O,S$ this changes the origin to $p'=0$ with outer ends $±3$. This explains precisely why one known role in §2 matters. The distinction is which operation supplied which result. A global date is unnecessary.

**The exact test for any finite collection.** Write $T$ for the multiset of distinct or repeated positive representatives $t$, using positive representatives only to avoid doubling signs. With at least two distinct lines, the two candidates for the junction are the two common fixed directions of the product of any distinct pair of line actions. In the chart these are $∞,0$, since the product acts by a nonunit ratio of squares. This unordered pair is intrinsic. If another starting triple produces the identical multiset, there is a unique projective map taking the first ordered triple to that other one, by the same normalization. It must preserve the pair of candidate directions. Any such map moving the junction has the form $z\mapsto d/z$. Consequently a second answer exists **if and only if**

$$ T=\{\min(T)\max(T)/t : t∈T\} $$

with multiplicities. Necessity follows by matching smallest to largest. Sufficiency follows by applying that inversion to the whole input. The formula uses rational order just to write the finite test. Equivalently test for any nonzero constant with the indicated reciprocal symmetry, modulo signs.

## 4 · Two ways to reuse the very same operands

In either case compute $O=L_1$ and $S=L_3$ as above. Forget order within and between the output lines.

* **Use each newly obtained pair of legs for the next reflection.** At $(-t,t)$ the two outputs are $(-3t,3t)$. The first $N$ lines have multipliers $1,3,9,\ldots,3^{N-1}$. Inversion by $3^{N-1}/z$ reverses this entire list. No finite unlabelled collection of this form identifies $p$. The alternative origin may depend on $N$.
* **Reuse the original legs on the new outer ends.** Applying the leg at $-1$ to $3$ and the leg at $1$ to $-3$ gives $-5,5$. The multipliers are $1,3,5$. A reversal would have to send $3$ to $5/3$, absent. So the three anonymous lines determine $p$. More generally the update $t\mapsto t+2$ gives $1,3,\ldots,2N-1$. For $N≥3$ the second smallest times the second largest is $3(2N-3)>2N-1$, ruling out reciprocal symmetry.

For a direct check, compare junction $∞$ and outer ends $±1$ with junction $0$ and outer ends $±9$. The first rule gives $1,3,9$ and $9,3,1$ respectively. For the second rule the competing triple gives $9,3,9/5$, against $1,3,5$. The symmetry argument above excludes every other rival as well.

Thus two named outputs suffice, and **three is sharp when each output is separately side-symmetric, omits the port and has no name or order in the retained collection**. The second policy needs the original legs during construction. They are not part of its final test record. The first policy can be calculated from the newest legs alone. Neither is asserted to be the inevitable dynamics. A procedure retaining just the latest single outer line has a different record again.

## 5 · A falsifiable finite test

[Exact source](boundary/directions.py) checks 3,360 ordered distinct triples from sixteen primitive rational directions. The decoder sees only the proposed records. It tries every possible pair of calculation roles, takes the image in §2, reconstructs the proposed outputs and rejects any mismatch. The two-line and geometric three-line cases each had precisely two candidates. The retained-original three-line cases each had one. The search for a missing junction does not loop over the finite sample grid. The image formula proposes every possible rational answer.

[Outputs.obl](boundary/Outputs.obl) uses five concrete inputs, including $p=∞$ with outer ends $±1$ and its rival $p=0$ with outer ends $±3$. It verifies genuine compositions, the original witness tests and F15 collisions. Its anonymous read is even coarser, the XOR of endpoint incidence over disjoint output lines. On these five cases it succeeds for the retained-original third output. The general theorem keeps the pairing of the ends into lines. It does not infer that forgetting those pairings always works. [Data](boundary/evidence/lines.json) · [Arithmetic log](boundary/evidence/directions.log).

## 6 · What this settles about participation

The [sovereign meeting](../../1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md#L2140) has two private continuations and a boundary operation. A construction can use the same operands again without adding a private proposition that an earlier use happened. The second and third lines exhibit a difference in what the present collection entails. When the prescribed outputs agree for two different junctions, no history-free update fed only those outputs can tell them apart. When the outputs force one junction, any continuation needing that direction can in principle use the present answer. Availability of a decoder to a given owner is a separate question of permitted operations.

The coordinate triple here is part of the existing projective formulation. Nothing here converts an abstract F2 comparison into rational directions, demands an owner expose its opposite end, or selects a physical update from the algebra alone.
