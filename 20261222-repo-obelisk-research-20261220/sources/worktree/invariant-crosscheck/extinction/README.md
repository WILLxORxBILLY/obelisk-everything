# The Four-Register Extinction Theorem

**Self-dependence alone does not force persistence.** A network can reconstruct each of four different values from the other three. It can use those very reconstructions to exchange all four values into a fifth, leaving the complete state identical to one that was uniform all along.

There are two distinct quantifiers. A particular distinction can die. A single law made of exchanges on each site's own value cannot erase all distinctions on every possible input. Two-value configurations are frozen in this class. Both results use the [guarded port axiom](../../../obelisk-v7/core/Obelisk/Readings/PortAxiom.lean#L243) with at least three distinct ports.

[Kernel proof](Consensus.lean) · [Six-register proof](Extinction.lean) · [Four-register proof report](consensus.log) · [Combined check](kernel.log) · [Independent exact arithmetic](audit.py) · [Check results](audit.log)

## Construction

Use four slots A, B, C, D. Only their four values survive an update. Every site computes its controls from the other three old sites and applies one exchange to its own old value. This is a choice of wiring and simultaneous substitution. The axiom does not prescribe this choice, a time parameter or a physical mechanism for discarding work registers.

Pick any distinct ports $a,b,c$. Put $d=S_{a,b}c$ and $e=S_{a,c}b$. The [fourth-port theorem](../../../obelisk-v7/core/Obelisk/Readings/PortAxiom.lean#L275) makes all five ports different. The input is the exact four-value repair configuration from the [earlier reconstruction proof](../regeneration/Probe.lean). Nothing is wired to a particular port value.

Each site calculates its missing value $u$ from its peers. It then evaluates the same expression for $e$ with that estimate substituted for its own slot. The columns give its actual instructions on arbitrary old data.

| Site | Peer estimate $u$ | Locally computed $v$ | Helper $y$ |
|---|---|---|---|
| A | $S_{c,d}b$ | $S_{u,c}b$ | $b$ |
| B | $S_{c,d}a$ | $S_{a,c}u$ | $a$ |
| C | $S_{a,b}d$ | $S_{a,u}b$ | $b$ |
| D | $S_{a,b}c$ | $S_{a,c}b$ | $b$ |

On the chosen input, each estimate is correct by involution and reciprocity. Consequently all four independent evaluations give $v=e$. No participant receives a copy of $e$ from another participant.

For actual local payload $x$ the last gate is

$$T(x)=S_{y,\,S_{u,v}y}x.$$

With the peers held fixed, $T(T(x))=x$ for **all** payloads. Changing the old payload always changes that site's answer. On the prepared input $x=u$, and $u,v,y$ are distinct. Reciprocity gives $S_{y,S_{u,v}y}u=v$. Every final gate operates on three distinct ports. The full update therefore satisfies

$$G(a,b,c,d)=(e,e,e,e)=G(e,e,e,e).$$

The second equality is coincident-anchor identity. The uniform state is fixed forever. Both inputs also solve the original four peer repair equations exactly. This is the difference between an equation and an update. Iterating only the peer reconstruction fixes both inputs. Using each reconstruction to set the final exchange makes them coincide. Once equal, a deterministic continuation cannot separate them by their origins.

In the rational harmonic example the four input values are $(\infty,0,1,-1)$. The four generated anchor pairs are $(0,4),(\infty,1),(0,4/3),(0,-4)$. All four answers are $2$. The numerical chart serves only to exhibit the calculation.

## The Three-Register Barrier Theorem

The size bound is for a particular instruction set. Each site acts on its own previous value by any finite sequence of exchanges. Each anchor can be any exchange expression in the **other** old sites. No port constants, independent workspace values, payload replacement or copying into the output are available. A step may be repeated.

With three sites $x,y,z$, the controls for $x$ can only be $y$ or $z$. All terms over two ports stay among those ports because exchanging with distinct anchors fixes both, and equal anchors act identically. Thus the possible outputs at the first two sites lie in

$$\{x,S_{y,z}x\},\qquad \{y,S_{x,z}y\}.$$

If $x\ne y$ the sets are disjoint. With three distinct inputs this follows from the fourth-port theorem including its last inequality. If the third value repeats one of the others, every exchange fixes its payload. This proves that unequal sites remain unequal in each round with at most three sites. Four is sharp for reaching unanimity from a nonuniform state in this class. [Lean](Consensus.lean#L117)

## The Two-Value Persistence Theorem

At any size, if only two values occur, every internally generated control lies among them. Hence every site keeps its own value, even if all sites are accessible in control synthesis. This rules out a universal reset for this instruction set. A model that permits arbitrary projection into an output slot has different constraints. [Lean](Consensus.lean#L158)

## The Same Comparison Theorem

Take exactly the same slots A and C containing $a,c$ in both initial arrangements. In the first, put $b,d$ in the remaining slots. In the second, put $a,c$ there. Every site is correctly reconstructed in both cases. Both arrangements use the same simultaneous update.

$$
(a,b,c,d)\longmapsto(e,e,e,e), \qquad
(a,a,c,c)\longmapsto(a,a,c,c).
$$

The first loses $A\ne C$ permanently. In the second the paired sites supply each other and $A\ne C$ holds forever. Only the surrounding values changed. [Joint Lean statement](Consensus.lean#L183)

## The Update Order Theorem

Commit A, then B, C and D, recomputing each gate from the current values. Each write fixes all its controls and is an involution on the complete state. Running D, C, B, A undoes it on **every** input. In the displayed rational example the forward result is $(2,4/3,120/83,-12/5)$. Simultaneous substitution and sequential composition use identical local formulas. Only the latter is guaranteed to be reversible. [Lean](Consensus.lean#L142)

## The Hexagon Extinction Theorem

There is a second test for dependence of a **relationship** on itself. It also avoids choosing a distinguished slot in the wiring. Place six sites on a ring. Each acts on its own value with the two neighbors as anchors, using the same old data everywhere. Arrange them in order $X_0,Y_2,X_1,Y_0,X_2,Y_1$. The X sites hold $a$ or $b$ and the Y sites hold $c$ or $d$. These 64 configurations are closed under the rule.

A site switches exactly when the neighbors disagree, by reciprocity. Encode each triple by the pair of comparisons between its first site and the other two. This describes all within-triple equalities, with four patterns per triple. Call the two patterns $X,Y$. When two X sites update, their neighbor pairs share the third Y site. Their switch decisions disagree exactly when the other two Y sites differ. Thus the new pairwise disagreement is the old one toggled by the corresponding Y disagreement. The calculation holds in both directions.

$$(X,Y)\longmapsto(X\oplus Y,X\oplus Y)\longmapsto(0,0).$$

Here $\oplus$ records componentwise disagreement derived from the port operation. Holding the other pattern fixed, each output is injective in its own prior pattern. All 16 relative patterns merge. On all 64 raw inputs the final triples are uniform, with four possible pairs of absolute values. Choose the four representatives $aaa,abb,bab,bba$ and similarly $ccc,cdd,dcd,ddc$. On these 16 inputs even the complete raw state converges to the very same alternating ring. This second example preserves the fixed difference between the two rows. The four-site example eliminates every unequal pair.

Updating X first and using its fresh values for Y instead gives $(X\oplus Y,X)$ and returns the entire raw input in three rounds. [Lean](Extinction.lean#L74)

## The Exact Repair Theorem

Directly by [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7), a supplementary tag succeeds exactly when records with identical output and tag have identical requested answers.

* For the four-register update, the old comparison $A\ne C$ is true on the distinct input and false on the uniform one. The complete new records coincide. One saved comparison bit is necessary and sufficient. This bit is absent from the update. [Lean](Consensus.lean#L56)
* For the 16 ring representatives, recovering the old pair of patterns after one round requires four tag values. All four $(X,X)$ give the same reading, and storing $X$ attains the bound. After round two all 16 readings coincide, so 16 tag values are necessary and sufficient. These are two and four bits respectively. The bit encoding and actual port values give the same fibres because each pair of possible port values is distinct. [Lean](Extinction.lean#L138)

## Connection to BACKREACTION

[The earlier disagreement argument](../regeneration/README.md#the-disagreement-circuit-theorem) traces a difference between solutions through a cycle of dependencies. [The moving anchor calculation](../../exchange-visibility/indispensable/Results.md#the-moving-anchor-theorem) tracks one live value with the remaining controls fixed. [The direction study](../../exchange-visibility/direction-memory/Results.md) distinguishes a local loss from a reversible whole. Here all sites reconstruct correctly and each is reversible with controls fixed. When the controls vary with the history, the entire four-register map can still lose the distinction. If an implementation carries old controls or scratch values forward, they belong to the complete state and the displayed collision need not hold for that enlarged system. The construction supplies a closed mathematical update, with no claim about a mandatory physical process.

## Reproduction

Run `./check.sh` and `python3 -B audit.py` here. Lean 4.36.0 checks both files with `-j1 -DwarningAsError=true` against prebuilt imports. The proof uses no admitted lemmas. The audit directly evaluates the rational harmonic law on 336 ordered starting triples and checks the 64 ring configurations, including every one-position perturbation. It is an independent finite check. The Lean result is quantified over port models with the stated axiom and three distinct elements. [Turn index](work/turns.tsv) aligns the two session histories through the requests in progress.
