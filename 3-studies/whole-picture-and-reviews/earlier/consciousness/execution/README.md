# Can the question of otherness act?

[Replay the exchanges](index.html) · [Previous exponential threshold](../critical/README.md) · [Verification](check.log)

**Static otherness leaves execution undecided. An exact reversible memory can force it.** In the original example a system can compute the question $j=A+B+C$ even though its probes cannot see $j$ as a change. With a controllable register, writing the answer while restoring the original charge makes the exchange around $j$ executable. The exchange can be built even when $j$ can never be prepared as an individual control.

There are two claims to distinguish. The general result assumes a particular capability of memory. The small device below builds that capability using one joint operation and classifies every alternative joint turn in its stated model.

## 1. What fails without a register

Use the [comparison completion](../../Obeliskal-Theory/Otherness.tex#L156). Charges are profiles, addition is XOR, and $B$ is a nondegenerate alternating binary comparison. In the four-name example $B$ is one between distinct names and zero on the diagonal. In the internal span $H=\langle A,B,C\rangle$ the nonzero invisible charge is $j=A+B+C$. The bit $p(x)=B(x,j)$ detects a report that no internal charge can produce. Its value is the coefficient of D.

The operation under investigation is

$$T_j(x)=x+p(x)j.$$

[Earlier work](../../minimum-recovery/reciprocity/README.md#L52) identified this as the unique nonidentity comparison symmetry fixing the three internal names individually. The [operation classification](../../admissible-operations/README.md) already distinguishes mathematical symmetries from allowed controls. The question here is whether an actual program can synthesize the symmetry.

Even granting all four named turns, arbitrary composition, inverses and reuse of prepared names fails. Append the sum of the four bits as a fifth coordinate. Each named turn merely exchanges its position with the fifth. Every word preserves the number of ones. D has two marks and $D+j$ has four. The required operation takes one to the other. Each prepared nonzero axis still has two marks and merely swaps two coordinates. This argument survives adaptive choice of the next named turn.

The two systems with and without $T_j$ have identical static comparisons. Thus the implication from comparison alone is false even after considerable extra structure is granted. The separate [projective exchange proposal](../../forcing/axiom/README.md) concerns a different operation and is not assumed here.

## 2. Three writes leave exactly one hidden exchange

Let $V$ be any nondegenerate alternating binary space and $j\ne 0$. Attach an independent two-coordinate register $M$ with basis $d,e$ and comparison $[d,e]=1$. The joint comparison adds the two comparisons. Use sequential composition and arbitrary comparison-preserving changes of register coordinates. The latter require just the two turns around d and e, which each swap two of the three nonzero register labels.

Suppose a legal linear comparison-preserving device $G$ has this behavior **only specified on a blank register**.

$$G(x,0)=(x,p(x)d)\qquad\text{for every }x.$$

That is an operational premise. Exact return of the charge is stronger than return of its three readings. The register has four labels but records only one bit. Any bijection preserving all joint comparisons is automatically linear because testing the image of a sum against all images determines it uniquely.

Even requiring only the correct pointer $[m,e]=p(x)$ alongside exact return suffices. All output register labels on blank inputs must then be pairwise perpendicular, since the original charges already supply the entire joint comparison. In a binary plane they lie on one line. The nonzero label on that line reads one and can be named d by a change of register coordinates.

### Why the action on a nonblank register follows

Define a reference operation for a register direction $v$ by

$$W_v(x,m)=\big(x+[m,v]j,\ m+p(x)v\big).$$

The first component describes the effect of a preexisting register entry on the charge. This is where the hidden exchange comes from. Two cross terms cancel in the joint comparison, and applying $W_v$ twice restores both entries.

$W_d G$ fixes every $(x,0)$, so it preserves the orthogonal complement $0\oplus M$ and acts there by some register transformation $R$. Consequently $G=W_d(I\oplus R)$. Precede G with $R^{-1}$ to implement $W_d$. This proves existence. Operating an unknown device in practice can require calibration. Conjugating by the register cycle $d\mapsto e\mapsto d+e\mapsto d$ now supplies the other two orientations.

[Lean calibration](Writer.lean#L92) · [Lean forcing theorem](Writer.lean#L123)

### The calculation

For a blank register the steps in execution order are

| Step | Original charge | Register |
|---|---|---|
| Start | $x$ | $0$ |
| Write along d | $x$ | $p d$ |
| Write along e | $x+p j$ | $p(d+e)$ |
| Write along d + e | $x+p j$ | $0$ |

The second write feels the mark left by the first because $[d,e]=1$. The third clears the mark because $[d+e,d+e]=0$. The outside bit stays fixed since $B(j,j)=0$. In fact, for **any** starting register,

$$W_{v+w} W_w W_v(x,m)=(x+p(x)[v,w]j,m).$$

This [identity](Writer.lean#L46) isolates the exact coefficient. If the two directions are silent to each other, the sequence is identity. If they compare positively, the sequence acts by $T_j$ and restores every register state. An unaffected additional system can be included by extending every operation by identity.

## 3. The control experiment that distinguishes the premises

Allow the original charge to change but require all A, B and C readings to come back. In four dimensions the only possible output with the specified flag has form $(x+b(x)j,p(x)d)$. Preserving the comparison of any two blank inputs requires

$$b(x)p(y)+b(y)p(x)=0.$$

Choose one $y$ with $p(y)=1$. Then $b(x)=b(y)p(x)$ for **all** inputs. There are exactly two possibilities, even without assuming $b$ linear. A single outside trial with full charge readback distinguishes them. [Lean proof](Writer.lean#L154)

| Input D, blank register | A B C readings | Stored label | Original charge afterward | D reading |
|---|---|---|---|---|
| $W_d$ | 111 | d | D | 0 |
| $T_j W_d$ | 111 | d | D + j | 1 |

The second device can be implemented using just turns around $d$ and $j+d$. The two devices agree on the internal readings and the register for every input. Three reoriented writes with the second device yield identity because $T_j$ commutes with all three writes and $T_j^2=I$. The obstruction below excludes **every** alternative word for a system with only these weaker capabilities.

## 4. Exactly which internal couplings suffice?

Return to the all-positive four-name case. Allow A, B, C, d and e as turns. Additional turn axes can be any $q\in H\oplus M$ except j itself. Exclude D from the controls. Write each axis uniquely as

$$q=u+cj+m,\qquad u\in U=\langle A,B\rangle,\quad c\in\mathbb F_2,\quad m\in M.$$

**The exact criterion** is that at least one supplied turn has both $u\ne0$ and $m\ne0$. In ordinary terms the register must interact with a charge the internal probes can distinguish from silence. This criterion is equivalent here both to executing $T_j$ and to writing the bit with exact restoration.

### Necessity

Put $t=D+A+B$. The planes $U$, $\langle j,t\rangle$ and M are mutually perpendicular, with $B(t,j)=1$. Define a binary quantity

$$Q(u+aj+pt+m)=\mathbf 1_{u\ne0}+ap+\mathbf 1_{m\ne0}.$$

On each binary plane the indicator of a nonzero vector has the given comparison as its polarization. Expanding gives $Q(x+y)=Q(x)+Q(y)+B_{\rm joint}(x,y)$. Hence

$$Q(T_q x)+Q(x)=B_{\rm joint}(x,q)(1+Q(q)).$$

Every nonzero unmixed axis except j has $Q(q)=1$. This includes $j+d,j+e,j+d+e$. Every program made from these turns preserves Q. Both desired transitions from D, to $D+j$ and to $D+d$, change Q. The weaker write to $D+j+d$ preserves Q. [Lean word obstruction](Device.lean#L38)

### Sufficiency

The six axes $A,B,C,A+B,A+C,B+C$ are all available by conjugation, since $T_q T_r T_q=T_{T_q r}$. Under the named turns they are one orbit. In the four-position parity representation of the three internal names they are precisely the six pairs of positions, and the named swaps generate every permutation. The register turns independently permute its three nonzero labels.

Thus any one of the 18 mixed axes supplies $A+d$ by conjugation. With that one link, these short blocks suffice. Words run left to right. Parentheses around a sum denote one axis.

$$\begin{aligned}
 W_d &: \quad \big(A\ B\ (A+d)\ C\big)^2,\\
 T_j\oplus I &: \quad \big(A\ C\ d\ (A+d)\ C\ e\ (A+d)\ B\big)^3.
\end{aligned}$$

[Lean checks both blocks on all 64 inputs](Device.lean#L33). The second also applies in larger comparison spaces with the same six independent probes, since the span is nondegenerate and its orthogonal complement stays fixed.

**Why this is synthesis.** Every permitted turn fixes j, so no invertible word can send any different control to j. This holds even in the successful device. The action exists as a program although its axis remains individually inaccessible. The link $A+d$ itself is a real extra input. Free separate turns on A and d cannot create it.

### Minimal counts

Breadth-first enumeration stores the six images of a basis as the key for each linear transformation. The first visit gives its minimum word length. The [search](verify.py) exhausts the graph and independently checks the output on all inputs. These counts treat each supplied turn as one step.

| Supplied axes | Distinct maps | Fewest turns for $T_j\oplus I$ |
|---|---:|---:|
| A, B, C, D alone | 120 | Impossible |
| A, B, C, d, e | 144 | Impossible |
| All 12 unmixed nonzero axes except j | 576 | Impossible |
| A, B, C, A + d | 192 | Impossible, despite an exact eight-turn write |
| A, B, C, d, e, A + d | 23,040 | 24 |
| All internal and register axes of at most two names | 23,040 | 12 |
| All 30 nonzero axes in $H\oplus M$ other than j | 23,040 | 6 |

In the six-generator case the hidden exchange is the unique map at the maximum distance of 24. The first eight-turn write only needs four controls. The 192-map counterexample shows why the ability to reorient memory matters. In that smaller system the e coefficient stays zero from a blank register. Ignoring d reduces every step back to the three internal turns.

For a direct six-turn identity, take the seven nonzero sums of A, j and d. They are mutually silent. The product of their seven turns is identity because every diagonal coefficient occurs four times and every off-diagonal coefficient twice. Omitting j realizes $T_j$ with the other six. [Lean check](Device.lean#L37)

## 5. What the earlier register experiment already allowed

The [original program](../meter.py) used axes $q$ or $q+d$ for nonempty internal combinations q, then e for readout. The 24-turn construction above uses d alone as a turn. That permission was not explicit in the original program. The following separate test uses only the seven lifted axes and e, with freedom to compose them in a new order.

For the known all-positive table, use this 12-turn sequence, each row from left to right.

    Ad   BCd   ABCd   e
    Bd   ACd   ABCd   e
    ABd  Cd    ABCd   e

Juxtaposed letters on a single tile name a sum. In particular ABCd includes the hidden combination as part of an axis with the register. Executing ABC alone is never supplied. Removing ABCd as well, even with all six unlifted nonradical controls added back, leaves 1,920 maps and no hidden exchange. To see the obstruction, replace the register term in Q by $rs+s$ for $m=rd+se$. Its polarization is unchanged. Now d has value zero and e has value one. All remaining axes have value one and every allowed turn preserves this modified quantity.

**With no table supplied**, use this block

    Ad   Bd   Ad   e   ABd   Bd   ABCd   Ad

and six more obtained by successively substituting A → B, B → C and C → A + B throughout, reducing sums by XOR. Leave d and e alone. This gives the same 56 turns for all seven nonzero tables. The coefficient triple of the desired hidden axis is $(B(B,C),B(C,A),B(A,B))$ in the original three names. The program never receives these coefficients.

[Universal verification](universal.py) evaluates both the 12-turn tailored formula and the fixed 56-turn word in all 28 nondegenerate extensions of the seven tables by a fourth name, on each of 64 joint inputs. There are four extensions per table since the fourth must test positively against the one hidden direction. An independent replay also takes all $15\cdot14\cdot12=2,520$ ordered independent triples in the original space and all 64 inputs. Every one of the 161,280 trials gives the desired turn and restores the register. The 56-turn upper bound has no optimality claim. The case of a zero internal table lacks a unique hidden direction and is excluded.

## 6. Quantum check and scope

Use the [earlier Pauli representation](../README.md#quantum-reading) with one register qubit. The labels A, B, C, D, d, e are XII, ZII, YZI, YXI, IIX, IIZ. The hidden label is IZI. Use the Hermitian representatives with positive tensor signs. A turn acts by conjugation with $(I+iP_q)/\sqrt{2}$. It leaves a commuting operator unchanged and sends an anticommuting operator P to $iP_qP$. The [integer phase check](quantum.py) compares the selected 24-step circuit against the direct IZI rotation on all 64 Pauli operators. They agree including signs, hence the unitaries agree up to global phase. Interchanging B and C in the block gives the same binary action but flips the relative sign on D. This control checks why label agreement alone is insufficient.

The register's blank label is the identity Pauli in this representation. These are transformations of operator labels. The check makes no claim about copying an unknown quantum state or measuring incompatible observables.

## 7. Consequence for the proposed perspective

A system can use the correct flag while losing which member of an internally indistinguishable pair it held. A later external comparison can expose the loss. With exact memory and two positively paired orientations of the register, the system can instead interchange the members of that pair and clear the register. The very ambiguity that the internal probes cannot resolve becomes an operation.

The [earlier threshold](../critical/README.md) concerned which charges must be distinguished before later queries are chosen. Four bits are already necessary at eleven reachable inputs. With the coupling and meter controls, the hidden turn can now be implemented with no persistent register change. Returning D to the preparation menu then fills all sixteen inputs. Neither the original comparisons nor this calculation implies that a physical system has such a coupling, or that it has subjective experience.

## Verification

Run `bash check.sh /Users/will/Developer/obelisk-v6` beside these files with the built v6 checkout and the two existing workspace proof dependencies in place. The [log](check.log) records the Lean version, checkout revision, theorem axiom reports, exhaustive searches, uniform program and quantum phase checks. Lean verifies the general writer identities, calibrated implication and two possible lifts, the concrete exchange words and the obstruction for arbitrary lengths. The orbit argument, shortest-path counts, table-independent construction and Pauli comparison are written or computational checks outside Lean. The [viewer tests](test.cjs) require Playwright and Chrome. [Browser results](browser.log)
