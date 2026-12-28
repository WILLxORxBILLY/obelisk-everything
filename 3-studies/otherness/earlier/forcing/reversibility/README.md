# Does otherness force complete reversibility?

12 December 2026 · Obelisk

**No.** Every individual exchange is its own inverse with the anchors held fixed. Four registers can each perform one such exchange on the old state, change every value, return every register, and lose an infinite family of distinctions. No fixed ports appear in the transition.

**There is an exact positive result.** In a finite network, saving a predetermined set of old registers guarantees recovery for every permitted choice of locally reversible rules exactly when that set meets every directed cycle of control.

[Four-register proof](Balanced.lean) · [One old value suffices](Record.lean) · [General criterion](FiniteNetwork.lean) · [Reversible implementation](Lift.lean) · [Replay](check.txt)

## 1. What is being tested

Take the [one-operator sentence](../axiom/Axiom.lean) with a frame of three distinct ports, as in the [previous execution study](../execution/README.md). The frame is a real hypothesis because the sentence admits degenerate cases. Write $S_{ab}x$ for the exchange of a target $x$ with anchors $a,b$. Coincident anchors skip the exchange. The axiom gives symmetry in the anchors, involutivity, transport through every exchange and reciprocity. In particular, for three distinct ports,

$$
 d=S_{ab}c\quad\Longrightarrow\quad S_{cd}a=b,\qquad S_{cd}b=a.
$$

A complete state lists every register, including any memory. We compare two possible ways to use the table. A sequential update reads the current registers and changes one target, leaving its controls in place. A simultaneous update computes all answers from the old registers and installs them together. The port sentence alone selects no rule for composing state updates.

The earlier sequential machine is reversible. Keep the controls available during each update, execute the last update again to undo it, then continue in reverse order. The [old formal proof](../execution/Register.lean) gives an inverse in the same machine class. A simultaneous state equation is an additional choice of dynamics. Implementing it on that earlier machine may require extra memory.

## 2. The first failure without fixed reference ports

Consider the following restricted question. Every register must be updated exactly once in a simultaneous round. Its own value is the target and two different other registers are the anchors. There are no constants, branches, extra readouts or hidden registers. Each formula uses exactly one exchange.

### Three registers always return

Three is the smallest possible width. Up to anchor order, the only rule is

$$
 T(a,b,c)=(S_{bc}a,S_{ac}b,S_{ab}c).
$$

Then $T^2$ is the identity. If any two entries agree, the triple is fixed. For distinct entries put $T(a,b,c)=(x,y,z)$. Reciprocity says $S_{ax}$ swaps $b,c$ while fixing $a$. By transport it swaps $y,z$. Applying reciprocity again gives $S_{yz}x=a$. The other two entries follow by cycling. [Triple.lean](Triple.lean) also proves the three replies remain distinct.

### Four registers can forget

Let the two pairs act on each other.

$$
\boxed{F(a,b,c,d)=(S_{cd}a,\ S_{cd}b,\ S_{ab}c,\ S_{ab}d).}
$$

Each register serves as target once and as an anchor twice. Both pairs act by permutations when the other pair is held fixed. All four outputs are kept.

Use the earlier frame with $o=$ *is*, $i=$ *isn't*, $e=$ *both* and $d=S_{io}e=$ *neither*. Prepare two more replies $r=S_{oe}i$ and $q=S_{ie}o$. These letters identify test inputs. The rule $F$ itself has no preferred frame. Then

$$
\boxed{
 F(i,r,o,q)=F(o,q,i,r)=(e,d,e,d).
}
$$

Here is the calculation. Reciprocity says $S_{oq}$ swaps $i,e$ and $S_{ir}$ swaps $o,e$. That gives the first and third outputs. Transport gives the other two,

$$
\begin{aligned}
 S_{oq}r &= S_{oq}(S_{oe}i)=S_{oi}e=d,\\
 S_{ir}q &= S_{ir}(S_{ie}o)=S_{io}e=d.
\end{aligned}
$$

Swapping the starting pairs swaps the output pairs, which are identical. The four original entries are pairwise distinct. Every exchange has distinct anchors on these trials and moves its target. The output $(e,d,e,d)$ is a fixed point. No later repetition can distinguish the starts.

**Infinitely many starts give this very same output.** Fix any two distinct output ports $e,d$. For each $i$ outside that pair, take $o=S_{ed}i$. Reciprocity gives $S_{io}e=d$. The first input coordinate is $i$, so different choices give different complete states. The [infinity theorem](../axiom/Unbounded.lean) supplies infinitely many choices. [Balanced.lean](Balanced.lean) proves this entire family.

Thus **four is sharp under the stated restrictions**. This argument uses neither a metric nor an ordering among ports. It compares two complete configurations directly, with no equivalence of preparations or probability rule.

## 3. How much memory repairs the symmetric example?

**One old register is sufficient.** [Record.lean](Record.lean) proves that $z\mapsto(F(z),z_1)$ is injective on all four-register states, including repeated inputs. Pair swaps and within-pair symmetry give the same conclusion for any one position.

To see how, write the output as $(u,v,w,z)$ and retain the old first value $a$. Transport gives

$$
 S_{wz}a = S_{ab}u.
$$

If $u\ne a$ and $a\ne b$, the common-anchor law determines $b$ uniquely. Now $c=S_{ab}w$ and $d=S_{ab}z$. The equalities $u=v$ and $w=z$ detect repetition within the two original pairs. In the remaining case $u=a$, one of $c,d$ is $a$. The position of $a$ among $w,z$ identifies which. The other two unknown values are recovered by the three-register inverse with one fixed controller.

Every supplementary record that permits recovery must take infinitely many values on the displayed family. A finite number of fixed binary flags cannot suffice. One port has infinitely many possible values. This result counts distinct residual states and does not assign a physical storage capacity to a port.

**Recovering an initialized state and reversing an entire machine are different requirements.** For a second four-register rule [Four.lean](Four.lean) proves the same sharp one-port recovery bound. Its two groups of outputs are

$$
 (S_{bc}a,S_{ac}b),\qquad(S_{ad}c,S_{ac}d).
$$

The first group can be inverted given $c$ using $T$. The second can be inverted given $a$. [OnePort.lean](OnePort.lean) constructs a permutation of the full five-register space. First write $c$ reversibly into the extra register, then update the second group using $a$, then the first using the saved $c$. The extra port starts blank when the requested four outputs are wanted. The whole machine remains bijective for arbitrary initial contents of that port. This implementation uses the earlier copier with a prepared frame. The symmetric example above has a proved one-port recovery result. No five-register circuit for that particular symmetric rule is assumed here.

## 4. What changes if fixed references are available?

With two fixed references $a\ne b$, just two changing registers suffice. Let each control the other's exchange,

$$
 L(x,y)=(S_{a,y}x,y),\qquad R(x,y)=(x,S_{b,x}y).
$$

Both $L$ and $R$ are involutions. Thus the sequential compositions $RL$ and $LR$ undo each other. In the simultaneous version take $x=S_{a,y}b$ with $y$ different from both references. The same two local formulas now give three different outcomes.

| Evaluation | Full dynamic output |
|---|---|
| Left then right | $(b,y)$ |
| Right then left | $(x,a)$ |
| Both read the old state | $(b,a)$ |

In the last row involutivity gives the first value and reciprocity the second. Even if $a,b$ are retained as additional registers, the complete output is always $(a,b,b,a)$. Either old $x$ or old $y$ recovers the input. [Pair.lean](Pair.lean) gives the exact set of inputs mapped to $(b,a)$.

**Two safeguards checked separately.** If coincident anchors are forbidden even on unrelated inputs, [Distinct.lean](Distinct.lean) constructs a collision using the fixed-point-free partner. If both outputs really depend on each other, loss is still avoidable for some rules. [SafeLoop.lean](SafeLoop.lean) constructs an involution using the earlier selector. Each target is exchanged at the fixed pair $e,d$ exactly when the other register is $e$. That exchange preserves the condition of being $e$, so applying the rule twice cancels. The test is implemented by an exchange expression.

## 5. The rule for arbitrary networks

Let an arrow $k\to j$ mean that register $k$ is permitted to control the permutation applied to register $j$. With all controls fixed, each target update must be a permutation. A chosen set $B$ of registers is saved before the simultaneous update. We require a guarantee for **every** rule allowed by this wiring. A particular rule may require less memory.

For a finite network, the following statements are equivalent.

1. The saved set $B$ meets every directed cycle.
2. The entire output and the old values in $B$ uniquely determine the input for every allowed rule.
3. For every allowed rule, some permutation of the enlarged state space implements the output and these saved values when the extra registers start blank.

Consequently the fewest predetermined old registers needed for this guarantee is the minimum size of a directed feedback vertex set. With no saved registers, all permitted rules are guaranteed reversible exactly on acyclic wiring. These are statements about a specified type of backup. They make no minimality claim about arbitrary encodings of registers.

**Sufficiency.** If two old states produce identical outputs, every register at which they differ needs a predecessor at which they differ. Otherwise its permutation is the same on both trials, so the two old values must agree. If the saved registers also agree, any remaining differences would form a nonempty set outside $B$ with every vertex having a predecessor in it. Finiteness then yields a missed cycle. For a constructive decoder, start with the saved old values and invert each other target once all its old controls are known. [Recover.lean](Recover.lean) proves both injectivity and a recursive inverse for the remaining dependence.

**Necessity using just the exchange.** Given a missed cycle, let each active register get its control $y$ from the preceding register. The rule on a target $x$ is

$$
 x\longmapsto S_{i,S_{y,o}i}x.
$$

With $y$ fixed this is an involution. If all the old cycle values are the same $p$ outside $i,o$, reciprocity returns $o$ at every target. Other registers can stay fixed. Changing $p$ gives infinitely many distinct inputs, all with identical complete outputs and identical backups. Each active exchange has distinct anchors and changes its target on these trials. [Cycle.lean](Cycle.lean) · [Feedback.lean](Feedback.lean).

**The full extension.** The [earlier copier](../duplication/Copy.lean) gives a reversible update of a backup register with the property that a blank becomes the selected old value. After writing all backups, use their contents wherever a saved register serves as a control. For each fixed backup configuration, the remaining dependencies are acyclic, so every target state has a unique predecessor. Undo that step, then undo the writes. The argument works even on nonblank memory. This construction requires access to the indicated controls and a prepared frame. [Lift.lean](Lift.lean) · [FiniteNetwork.lean](FiniteNetwork.lean).

For infinite wiring the exact condition is well-foundedness after the outgoing control edges of saved registers are removed. Every nonempty set of unsaved registers must have a member with no predecessor inside that set. An infinite chain extending backwards can obstruct recovery even without a finite directed cycle.

## Scope and verification

The two rules for using exchanges have different consequences on the same table. The bare axiom gives the elementary inverse. It leaves open whether a simultaneous replacement of several mutually controlling values is admissible as an elementary physical process. The counterexample proves that the table alone cannot guarantee global reversibility under that interpretation. The positive constructions show how to preserve a complete record in the stated machine models.

The [clean replay](check.txt) covers 13 new and 19 earlier Lean modules. The [exact arithmetic examples](verify.py) supplement the unbounded proofs. They check 216 triples, 1,296 four-register assignments and 1,024 five-register states, plus all 64 loop-free directed graphs on three vertices with each of eight backup choices. These are small, streamed checks. The proofs do not rely on a search cutoff.

Use Python 3.9 or later. Full proof replay needs the prebuilt Obelisk v6 checkout with Mathlib at the revision in the log. It compiles in a temporary directory with warnings treated as errors.

    python3 verify.py
    bash check.sh /path/to/obelisk-v6
    shasum -a 256 -c SHA256SUMS
