# Making a contact necessary inside a long execution

## 1. What is forced

A slot is an occupied address in a declared bank. A hold forbids writes into it for the whole test interval. A held object can still act. A positive write uses a currently hot ordered pair and replaces the destination by its right product with the current actor. For grade arguments the operation is addition. No hidden actor, fresh role, silent write, deletion or replacement is allowed **inside** this interval. No upper bound on its length is given. The transfer under test is $A\to X$ with $B(A,X)=1$. A denotes the requested actor here, not necessarily letter A of the grammar.

### The no-hold dichotomy, any size

With all roles writable, the signed endpoint of this single write forces a direct use of its ordered addresses in every positive explanation **iff** the positive comparison graph has the isolated component $\{A,X\}$. This assumes signed group multiplication and permission to use the inverse of a hot operand, or equivalently positive repetitions for the order-dividing-four words here. No root independence is needed.

Proof. Distinct components have orthogonal spans. They can never interact under these writes by induction. A hit is its own inverse on grades, so the component partition cannot split either. In an isolated pair the changed X can have received only A. Otherwise some other J hits A or X. If it hits both, the writes
$$X\gets XJ^{-1},\quad J\gets JA,\quad X\gets XJ,\quad J\gets JA^{-1}$$
give the exact requested endpoint. The third hit compares grades $X+J$ and $J+A$, giving $1+1+1=1$. The second and fourth are hot. If J initially hits only A, first replace it by JA and undo that afterwards. If J initially hits only X, first replace it by JX. After the four writes restore it by multiplying by A and then by the inverse of the new X. Indeed $(JX)A=J(XA)$, and both cleanup comparisons are positive because $B(J,A)=0$ and $B(J,X)=1$. The construction never uses the directed request. Repeated positive uses implement an inverse since the actor stays fixed during them and the pairing stays hot. This proves both directions. See the 49,152 literal checks in [rivals.py](rivals.py). Origin 75's common-hot relay is a special case.

**Observability cost.** In the isolated case the whole current Gram matrix is unchanged by the hit. Therefore the endpoint cannot simultaneously *show* the change by internal Gram readings and force that direction among arbitrary positive explanations with no holds. This is an operational incompatibility, even if the signed endpoint itself is specified. A retained exterior anchor, an elementary edge constraint or an additional observable changes the question.

### One held marker is enough for a visible directed use

Prepare three roles with $B(A,X)=1$, J equal in grade to X, and every other occupied grade orthogonal to the three. Hold J. No other holds are needed for this claim. Then seeing $B(X_{\rm end},J)=1$ forces a directed use $A\to X$ **somewhere**. In fact the first effective write into X must be from A. Spectators cannot enter the component, X cannot act on itself, and before that first write J is cold to X. Equivalently only a write from A can change that measured bit. Thus a single post-comparison separates success from the initial state. Zero such readings do not. One held role is minimal for simultaneously visible and compulsory directed contact in the no-hold endpoint comparison above. This does not imply that the actor had its entry version when used.

Hold A as well. Then the first effective change of X uses both original versions provided the only version changes are those writes. It is necessarily the requested grade update. Moreover **each** use of A into X toggles $B(X,J)$, while a J write into X preserves it. The read therefore gives the parity of actual A uses, with no schedule and no sign sensor. If that bit must never decrease on permitted elementary steps, a final one forces **exactly one** such write. Additional spectator operations and J uses need not be excluded by this count. If the complete requested endpoint is required, check that separately or stop at first rise. The monotonicity restriction is supplied. Without it three direct writes agree with one on both grades and signs when $A^2=1$. Without the claim that effective writes exhaust version changes an equal-signed substitution can intervene before the first write.

### Sharp number of holds for entry versions in this chart

Allow holds on any subset that leaves X writable. A and J both have to be held to infer use of the **entry versions** from the displayed direct signed endpoint. On the isolated triple, address the roles by 0=A, 1=X, 2=J. [rivals.txt](rivals.txt) gives shortest avoiding words even if all spectators are held. Columns after the hold set respectively forbid any 01, forbid 01 before the first mutation of either input, or forbid 01 whenever its operands have both original signed values. A dash means unreachable. The search appends every positive right write and closes the finite set of triples and one history bit. The plane has three nonzero grades and two signs per grade. Relative sign $J=(-1)^c X$ and square $X^2=\pm1$ give four tables since $A^2=1$ and $AX=-XA$. Transport by the normal form $\pm A^u X^v$ proves coverage of every orientation and every actual hit. The shorter examples allow only ordered right products, so they remain obstructions if inverse writes are also granted.

For instance with $X^2=-1,c=0$, omitting the J hold permits `02 21 02 21`, even with A held. With J held alone `10 01 10 01 10` reaches the same signed endpoint without any 01 on the original signed inputs. With both held the first-change proof applies. This exact minimum is for this chart, under arbitrary-length positive explanations. It says nothing about an externally enforced atomic gate.

## 2. What the primitives leave supplied

**Preparing the chart is a different menu.** The initial nine are connected. At the scheduled hit another H axis touches both participants. Positive-only rewrites preserve the component partition, so no amount of them can isolate the triple from these spectators. More sharply, the installed nine lifted columns $(v,1+q(v))$ are independent. The grades have rank eight and their only relation is the five mutually hot axes, with lifted defect $5+10=1$ mod two. This persists along the hits because positive addition is linear on this lift. Two equal-grade columns in the prepared bank are lifted dependent. Thus preparation needs at least one departure from positive shears and teardown needs another. Here one reversible update of a **silent** recipient by `other` is authorized in each direction. Silent `turn` does nothing. Silent `produce` gives zero. Computing `other` is not physical permission to write it.

**Observed sign.** With the signed law in [README](README.md), the terminal duplicate created by the chart satisfies $J=(-1)^c X$ with c known per chart. Every input sign assignment on the eight independent roots extends uniquely to a grade character. Products, inverses and the silent signed update all transport this reorientation. J and X have the same grade, so the relative sign is unchanged. That proves calibration for the reached banks. It does not calibrate arbitrary earlier faults that violate the entry relation. For the literal hit $X'=(-1)^d XA$,
$$
 (JA)^{-1}X'=(-1)^{c+d}.
$$
This is a single relative sign read at equal grade. Correct by d before teardown. The implementation must access the actual three roles and preserve their orientations. A J fault w changes the result to $d+w$ in exponent after calibration. The detector alone cannot distinguish these worlds. A perturbation shared with an equally affected reference cancels. The construction supplies no independent extra-error correction guarantee from [14](../14/Recovery.md). The service phase of a full route is the formal parity plus the actual net discrepancy, not the marker grade. A local signed receipt must be sampled before unpreparing J. A pure conjugation oracle for an unknown operator would not expose its scalar.

## 3. Minimum repair and synthesis on the original banks

[search.cpp](search.cpp) searches for a profile-level preparation. A,X remain recipients of no preparation steps. Track each outsider by its two pairings with the pair. Enumerate hot shears into outsiders. Also track the unique grade relation, toggling its actor coordinate when its recipient participates. Rank candidates by the number of outsiders still coupled, closeness of the relation to a triple containing X but not A, and the presence of the desired shadow patterns. Keep up to 600 candidates per level with deterministic path tie-breaking. The stopping condition before the silent write is a sole coupled outsider J of shadow X, and another slot K of grade $J+X$. Thus J and K are cold. Add K to J. A bounded search failure would prove nothing. All 48 contexts have a returned witness [charts.txt](charts.txt). [physical.py](physical.py) verifies every comparison, isolation, nonzero role, bound on X uses, signs and inverse without trusting the search. This achieves the lower bound **one silent write each way**, with no further birth. There is no claim that the total number of positive operations is shortest.

Example, E first A. Digits are actor then recipient.

```text
installed   1 96 100 8 16 99 36 128 67
positive    04 12 50 83 78 58 15 68 81
silent      28
prepared    98 228 4 75 17 3 36 128 128
request     67
```

Slot 8 is J. A read of its incidence with slot 7 changes from zero to one. J was made using the actual **pre-hit** X once under the stated source contract. No separately installed positive child or independent grade has been assumed.

**Signed teardown without a stored X.** Every chart uses X as preparation actor exactly once. Let Y be its recipient. If $B(Y,A)=0$, use X forward. On undo Y has become YX and hits A. Right multiply by A and then by $(XA)^{-1}$, both legal, since $A(XA)^{-1}=X^{-1}$. If $B(Y,A)=1$, use $X^{-1}$ in preparation instead. Undo on $YX^{-1}$ by XA then A, both legal, since $(XA)A=X$. In detail $B(Y+X,X+A)=1+1+1=1$, and after the first multiplication the grade is $Y+A$. This choice avoids all standalone order corrections. Every other step undoes in ordinary reverse order with the actual inverse, first undoing the one silent write. The reverse service undoes this entire circuit. It recovers the old chart from the popped actor and previous grade. It does not read a supplied reverse label.

For preparation length L including the silent write, the effective forward cost is $L+1+(L+1)=2L+2$. The observed lengths are 8 through 12. Counting inverses as permitted single writes is explicit. An inverse of a negative-square actor can instead take three repeats. Each full route pays 14 outer structural steps for original installation and return. Forward chart totals are 170–184 E and 156–176 U on the 44. Double those totals for full inverse plus forward, then add 14, hence **354–382 E and 326–366 U** before optional sign repairs. Pay two stationary responses as well. If comparing once after each central forward hit add eight comparison replies. Reading a relative sign at every such hit adds eight sign replies and, if implemented as the displayed word, two multiplications and one inversion per read. Checking both ends of a pulse costs two comparisons instead of one. Checking continuously for monotonicity requires access at every possible transition, unbounded for unrestricted words. The eight original signs, ambient implementation and authorized hold mechanism are not free consequences of the calculation.

## 4. Next irreducible reduction

What remains is source binding **of the writes, holds and reads themselves**. One fixed chart produces the working comparison without a new address, external sign reference or supplied chronology of intermediate steps. A realization that computes the chart on an equal-valued shadow still passes every numerical test. [Receipt](Receipt.md) factors out exactly which further observations separate a split in the declared once-per-leg experiment.
