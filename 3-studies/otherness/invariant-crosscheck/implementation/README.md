# Can the network implement its own extinction?

**All four reported values can become identical. The entire network cannot reach unanimity by a finite sequence of in-place exchanges from a nonuniform start.** In the example below *every original value disappears from every location*. The complete final state still determines the complete initial state.

[Invariant and dependencies](Residue.lean) · [Eight exchanges](Witness.lean) · [Two-exchange transfer](Transfer.lean) · [Kernel report](kernel.log) · [Rational calculation](audit.py) · [Arithmetic checks](audit.log)

## The Generated Set Theorem

The [Obelisk port axiom](../../../obelisk-v7/core/Obelisk/Readings/PortAxiom.lean#L243) is a statement about a ternary table. It does not specify a memory model. Work with a table satisfying it and at least three distinct ports. For a literal exchange on live values, read registers $i,j,k$ and replace the value at $k$ by $S_{x_i,x_j}x_k$. Count every register, including controls and work registers. The address set is arbitrary. No auxiliary operation for deleting locations, overwriting a different location, or committing several mutually dependent writes is included.

Let $G(x)$ contain everything expressible by a finite exchange term in the values currently held. This is a mathematical set. The machine need not compute, identify or store it.

$$\boxed{G(x')=G(x)}$$

The new value is generated from the old state. In the opposite direction the two anchors are still present, so applying the same exchange to the new value expresses the old one. If an anchor aliases the target, its value is fixed by the guarded law. Structural induction on expressions gives both inclusions. Induction over a finite path gives the invariant. This does not require comparing two paths or keeping a record of the moves. It holds even if a different path and stopping length are chosen for each input. [Lean](Residue.lean#L89)

The generated set is the intersection of all exchange-closed subsets containing the current values. It need not be an orbit classifier. Two ordered arrangements of the same two values generate the same set even though every in-place exchange fixes each arrangement.

## The Last Three Theorem

One port generates only itself. Two ports generate only those two. A network starting with three or more distinct values must therefore retain at least three distinct values at every finite stage. If four designated outputs are equal, **at least two further registers** must contain distinct values different from the output. This is a lower bound on live port locations, independent of any decoding task. [Lean](Witness.lean#L255)

It is sharp even without adding registers if the goal is simply to reduce four different values to three. Start with $d=S_{a,b}c$ and let $e=S_{a,c}b$, $f=S_{a,c}d$. On the four original slots run ACB, ACD, CDA, where the first two letters give the anchors and the last is the target. The result is $(e,e,c,f)$. Covariance applied to $S_{c,d}a=b$ gives $S_{c,f}a=e$. [Lean](Witness.lean#L148)

## The Complete Replacement Theorem

Now reproduce the [previous collapse](../extinction/README.md) on the four **original** registers. Give the implementation two extra registers U,V both initially holding $a$. These are supplied copies, with no new independent port. The affirmative construction supplies a fixed word. It does not derive a scheduler. The impossibility result holds for every word.

Take any distinct $a,b,c$ and define

$$d=S_{a,b}c,\qquad e=S_{a,c}b,\qquad g=S_{b,c}a,\qquad v=S_{e,g}a.$$

| Gate | A | B | C | D | U | V |
|---|---|---|---|---|---|---|
| Start | a | b | c | d | a | a |
| ACB | a | e | c | d | a | a |
| BDA | g | e | c | d | a | a |
| BDU | g | e | c | d | g | a |
| CDA | e | e | c | d | g | a |
| AUC | e | e | d | d | g | a |
| UVC | e | e | e | d | g | a |
| UVD | e | e | e | e | g | a |
| AUV | e | e | e | e | g | v |

Every row reads the immediately preceding row. No external reference, equality-dependent branch or hidden register is used. The word reproduces the four visible answers on the distinct repair frames and on uniform inputs. No equivalence on arbitrary off-frame inputs is claimed.

Reciprocity gives $S_{a,g}b=c$ and $S_{a,g}c=b$. Covariance then gives $S_{a,g}d=e$, so $S_{e,d}a=g$. Also $S_{c,d}$ swaps $a,b$ and fixes $c$, so it takes $g$ to $e$. Thus $S_{e,g}c=d$. These are precisely the identities required by the word. [Lean](Witness.lean#L21)

The three final values are different. **Their set is disjoint from all four starting values.** To see the hardest exclusion, suppose $S_{e,g}a=b$. Reciprocity gives $S_{a,b}e=g$, while $S_{e,g}c=d$. The port law's gap condition forbids this. In its notation $b,d$ would both be in the image for $a,b,c$, and the gap exchange would send $b$ to $d$. This is the [earlier nonagreement argument](../port_pairs/Contacts.lean#L9) applied to the new circuit. The other exclusions follow from the fourth-port inequalities and involution. [Lean](Witness.lean#L268)

The rational example takes $(\infty,0,1,-1,\infty,\infty)$ to $(2,2,2,2,1/2,5/4)$. Run the eight gates in reverse on that final state to recover the initial one. That reversed list is a mathematical inverse. No history tape was appended during the forward calculation.

## The Frame Bijection Theorem

Every ordered triple of distinct values $(e,g,v)$ occurs, exactly once, as the final three values of a legal input frame. An explicit inverse is

$$a=S_{e,g}v,\qquad d=S_{a,g}e,\qquad c=S_{e,g}d,\qquad b=S_{c,d}a.$$

The fourth-port identities prove that these give a legal input. In particular $c\ne a$ by the inequality between the two different fourth-port answers. The forward map returns exactly the requested triple. Fixed-word injectivity gives uniqueness. [Lean](Witness.lean#L75) · [Final register](Witness.lean#L183)

Directly by [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7), an old labelled frame is recoverable from given readings exactly when identical readings require identical frames. Hold $e,g$ fixed and vary $v$, or hold $e,v$ fixed and vary $g$. Both alternatives exist since a fourth port is available. The two readings fail separately. Reading both U,V together with the common output suffices. This is the exact minimum among those fixed register readouts. It is not a bit count or a claim about arbitrary encodings. [Lean](Witness.lean#L191)

## The Transfer Theorem

There is a shorter way to see how an apparent erasure works. For $a\ne c$ and $x\ne a$ put $t=S_{x,c}a$. Then

$$S_{a,t}x=c,\qquad S_{a,t}c=x,\qquad t=a\iff x=c.$$

As a nested expression the result looks like a constant. As two actual in-place exchanges it is $(a,c,x,a)\to(a,c,x,t)\to(a,c,c,t)$. The old comparison has moved to two registers that started identical. It is possible to reconstruct even the exact old $x$ from what remains. On the two rivals $x=c$ and $x=z$ with $a,c,z$ distinct, the visible triple alone has a collision. Directly by [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7), the one comparison $t=a$ is necessary in information content and sufficient to repair that binary loss. [Lean](Transfer.lean#L9)

## The Missing Control Theorem

The same fixed sequence is injective on the complete state. The generated-set invariant is stronger in one respect and weaker in another. It holds under arbitrary adaptive choices, but need not distinguish every pair of histories.

For a deterministic selector assigning a finite exchange word to each initial state, the old state can be recovered from the final state **if and only if** the selected word can be recovered there. This follows directly by [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7). Equal outputs plus an equal word imply equal inputs by fixed-word injectivity. In the other direction, the old state determines the selector. [Lean](Residue.lean#L130)

For example, keep $a,b,c$ and choose between doing nothing when $x=c$ and exchanging $x$ with anchors $a,b$ otherwise. Both $x=c$ and $x=d$ then end at $c$. The unrecorded choice is an extra operation. Its one bit restores injectivity by the same fibre theorem. [Lean](Transfer.lean#L80)

## The Lost Dependency Theorem

Under simultaneous substitution the obstruction can be located. Call an old value lost when it lies outside the set generated by the new state. Each lost site's control expressions must depend on at least one lost old site. Otherwise both controls could be rebuilt and involution would recover that site's old value. In a finite network this forces a directed cycle of lost dependencies. Any ordering with all dependencies strictly earlier rules loss out. A cycle alone does not force loss. [Lean](Residue.lean#L143)

Two simultaneous writes already suffice to cross this boundary. From $(a,b,c,d)$ replace A by $S_{c,d}a$ and C by $S_{a,b}c$ using the old values in both expressions. The result $(b,b,d,d)$ is itself fixed by the same substitution. One old comparison separates the two starts, an exact binary repair directly by [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7). No in-place sequence on those four registers reaches that two-value state from the distinct start. [Lean](Witness.lean#L226)

This separates the [earlier disagreement circuit](../regeneration/README.md) from a rule for execution. It also explains why [BACKREACTION's test of a transformation](../../exchange-visibility/self-check/Results.md) depends on whether the same controls remain accessible. The new proof never assumes a duty to certify, an observer or a global inverse. It does specify the elementary write. The ternary law alone does not decide which write semantics a physical network realizes.

## Verification

Use `./check.sh` and `python3 -B audit.py` here. The checker uses Lean 4.36.0 with `-j1 -DwarningAsError=true` and prebuilt imports. The independent exact audit checks 720 ordered rational triples and 16,384 single-gate cases including coincident addresses. The search scripts in work found candidate words in restricted rational samples. No optimal word length is claimed. The universal results are the Lean proofs. The [two-session index](work/turns.tsv) aligns the PORTS and BACKREACTION turns by timestamp.
