# The One-Port Obstruction

**Obelisk · Causal Boundary Rigidity**

[Follow both circuits](FirstReturn.html) · [Circuit proof](Twin.lean) · [Rigidity proof](Probe.lean) · [Verification](Check.md)

**Charge and otherness alone leave the first return undecided.** The generated contact can compare its own charge with an internal reference in both circuits. It can have exactly the same response to the accumulated sign in both. One circuit still never encounters the vacant negative state needed to expose that response.

The decisive choice occurs at $BA$. The difference between the two circuits is one input to one reversible comparison routine, together with its uncomputation. Both use the same rule for recording a mismatch.

## 1. What the record forced

### The First Return Theorem

Write $A=0$ and $B=1$ for the original and generated contacts. The native signed bank multiplies on the right by $i$ and $j$ respectively. Let $q(w)$ be the product along a word, beginning at $+1$. The four **places** identify $q$ with $-q$. Set $o=1$ at the places of $i,j$ and $o=0$ at those of $1,k$. The native charge comparison with the displacement realizes this phase bit [in Lean](Probe.lean#L4865).

Write $m(w)$ for the mark. A **vacant first visit** means $m(w)=0$ and the current unsigned place has never occurred at a proper prefix of $w$. This condition is used to state a symmetry. The realization carries no list of visited sites.

Suppose the initial mark is zero. On vacant first visits the next mark depends only on whether the contact bit equals the phase, and the two possible responses actually differ. Leave the polarity undecided. Impose only three endpoint equations

$$
m(AA)=m(ABAB),\qquad m(BB)=m(ABAB),\qquad m(BAA)=m(BABAB).
$$

Then the following table is forced even for an arbitrary function of the entire history.

| History before the contact | Signed place | Mark | Next contact with the equality selector | Mark afterward |
|---|---|---|---|---|
| Empty | $+1$ | 0 | B | 0 |
| B | $+j$ | 0 | A | 0 |
| BA | $-k$ | 0 | B | 0 |
| BAB | $+i$ | 0 | A | 0 |
| BABA | $-1$ | 0 | B | 1 |
| BABAB | $-j$ | 1 | B | 1 under the full reusable law |

**Proof.** If $m(A)=0$, then $m(B)=1$. Following $A,AB,ABA,ABAB$ keeps the mark zero since each departure starts on a new place and uses the same comparison class as the initial $A$. But $AA$ has mark one. This contradicts the first equation. Thus $m(A)=1$ and $m(B)=0$. Every first visit now writes exactly on equality.

The four departures along $BABA$ each leave zero. The alternative contacts $BB$ and $BAA$ each write one. The two remaining equations give

$$
m(ABAB)=1\ne 0=m(BABA),\qquad
\boxed{m(BABAB)=m(BAA)=1\ne 0=m(B).}
$$

The boxed equation is the critical step. **There is no rule stipulated at the return.** A comparison on a fresh place fixes the outcome there by consistency. At both the empty history and $BABA$ the place, vacancy, phase and next contact agree. The central sign changes. These histories witness an observable difference. To exclude dependence on other hidden history one needs a sufficient state, as specified below.

[Polarity](Probe.lean#L3925) · [Return](Probe.lean#L3956) · [Six generated contacts](Probe.lean#L3977)

### The First-Visit Exchange Theorem

Let $u\sim v$ mean equality of the mark for **every** finite continuation, including the empty one. Require $pAA\sim pBB\sim pABAB$ at every prefix $p$. Call this law $D$. It implies all three endpoint equations. The signed product itself also obeys $D$.

For the closed device allow an arbitrary selector $p(m,o)$ of the two contacts. The following assumptions specify its interface.

* At either occupancy, changing phase changes the selected contact.
* Some histories with equal phase select different contacts. This gives the mark an effective role.
* Starting vacant, the first selected contact leaves the mark vacant.

Add **exchange** only on vacant first visits. If $u,v$ are such visits with opposite phases, then for each letter $c$,

$$
m(uc)=m(v\bar c).
$$

This never compares a return with a first visit. It mentions neither the accumulated sign nor the desired four-contact pattern.

**Proof.** The start and the first selected contact supply vacant first visits at both phases. Applying exchange twice through the other phase identifies responses at equal phase. Thus only equality versus inequality can matter. If these two responses were equal, both would be silent by the first selected contact. The 17 representative rows of $D$ can all be reached by propagation from silent fresh departures, sometimes using a different word representing the same row. [The explicit induction](Probe.lean#L4184) forces every mark to vanish, contradicting effective feedback. The First Return Theorem fixes the polarity. The first selected contact therefore has to be $B$. Each row of the selector has opposite outputs, and the two rows differ, so necessarily $p(m,o)=[m=o]$.

The first six selected contacts are $B\,A\,\boxed{B\,A\,B\,B}$. Consecutive comparisons in the box read **different, different, same**. No assumption of a finite receiver, irreversible write, or prescribed selector truth table enters this implication.

[Exchange reduction and forced word](Probe.lean#L4860) · [Selector controls](Probe.lean#L4943)

### The Unique Return Exception Theorem

Require additionally that $(q,m)$ suffice to predict the next mark for either input on all reachable histories. Write $E$ for the response determined by

$$
E(\epsilon)=0,\qquad E(wc)=E(w)\lor [q(w)=-1]\lor[c=o(w)].
$$

Then the entire package of initial vacancy, $D$, the three selector conditions, first-visit exchange and state sufficiency holds **if and only if** $m=E$ on every word and $p(m,o)=[m=o]$. The proof propagates equal signed states and marks through the 17 rows, with an explicit converse. It places no constraints on unused entries of a larger internal machine.

For vacant histories the fresh law has precisely one exception, $q=-1$ with input $B$. The vacant histories are exactly the five prefixes of $BABA$. After the first mark, all eight signed products remain reachable and the mark persists. The complete signed record has thirteen distinct futures. The closed run realizes them and the pattern occurs exactly once, starting at zero-based offset two. These are statements about contact boundaries. An eight-tick internal implementation has additional intermediate states.

[All rows](Probe.lean#L4100) · [Autonomous observer](Probe.lean#L4146) · [Equivalence and exception](Probe.lean#L4904)

## 2. What it did NOT force

### The One-Port Obstruction

Take any admissible pair of distinct active charges $x,y$ and put $a=F(x,y)=x\oplus y$. The incoming left charge is $x$ for $A$ and $a$ for $B$. Write $v$ for the current displacement and $f$ for the accessible tracking charge. A mixed write $t\leftarrow t+F(u,w)$ below denotes the existing reversible operation on full cells. At the visible level $+$ is XOR.

Borrow one visibly blank register $L$ on the left and one $R$ on the right. The **only** choice is $d=v$ or $d=x$. Perform these eight writes in order.

| Step | Target | Sources |
|---|---|---|
| 1 | L | $d,y$ |
| 2 | L | $f,y$ |
| 3 | R | $v,y$ |
| 4 | R | $L,y$ |
| 5 | L | $v,R$ |
| 6 | L | $f,y$ |
| 7 | R | $x,y$ |
| 8 | R | $L,y$ |

Compare the actual incoming left charge with $R$. Undo all eight writes in reverse order. The borrowed registers return to their original visible **and hidden** values. In both circuits write exactly if the mark is vacant and the comparison reports a mismatch. There is no contact-specific override. Each contact uses the same internal eight-tick routing device, distinct from the eight writes in the comparison routine.

| Signed input | Reference for $d=v$ | Reference for $d=x$ | Consequence if vacant |
|---|---|---|---|
| $+1$ | $a$ | $a$ | B leaves both vacant |
| $+j$ | $x$ | $y$ | A writes only on the right |
| $-k$ | $a$ | $a$ | B leaves both vacant |
| $+i$ | $x$ | $y$ | A writes only on the right |
| $-1$ | $y$ | $y$ | B would mark both |

These are comparison tests on boundary inputs, including hypothetical ones. In fact the full comparison result and restored workspace for $B$ agree on **all sixteen encoded states**. In particular both circuits can distinguish the two vacant central signs when tested directly. Both wires are live. The first choice implements the original thirteen-state observer. The second implements the early mark on every finite input history and at every contact of the closed run.

* With $d=v$ the word is $BABAB\,(BABABABA)^\omega$. At $BABA$ the vacant negative state is available.
* With $d=x$ the word is $BA\,(ABABABAB)^\omega$. Every history of length at least two is marked, the vacant negative state is unreachable, and the four-contact pattern never occurs. The distinct words $ABAB$ and $BABA$ produce the same full boundary state under every suffix.

The second circuit retains $D$, state sufficiency, effective feedback, both phase responses and the same first selected contact. It violates exchange already at $m(B)=0\ne 1=m(BA)$. The two visits are the start and $B$, and the two tested letters are $B$ and $A$. Thus checking the generated comparison in isolation cannot settle whether it will ever see its own sign while vacant.

[Clean comparator](Twin.lean#L31) · [Truth table](Twin.lean#L55) · [All finite words and closed runs](Twin.lean#L145) · [No vacant meeting](Probe.lean#L4603) · [No pattern at any offset](Probe.lean#L4643) · [Connected control](Probe.lean#L4922)

The model supplies active charges, the native signed bank and tracking flag, accessible comparison sites, borrowed workspace, initialization, routing and a guarded occupancy write. A reversible comparator does not make the whole latch reversible. The result rules out a universal implication for a class admitting these two choices. It does not derive those facilities or a privileged wiring from a lone axiom. If the proposed axiom restricted admissible source ports, that restriction would have to be stated and justified.

### The Invisible Comparator Theorem

There is a stronger obstruction if the question concerns the response to a sign **even when that sign is supplied by intervention**. Replace the early circuit's comparison routine by the following eight mixed writes. As before, compare the arriving charge to the final right register and uncompute all scratch work.

| Step | Target | Sources |
|---|---|---|
| 1 | R | v, y |
| 2 | R | f, y |
| 3 | L | x, R |
| 4 | R | L, y |
| 5 | L | v, R |
| 6 | L | f, R |
| 7 | R | x, y |
| 8 | R | L, y |

For every encoded state its raw B comparison equals the unsigned phase bit. Changing sign alone never changes that comparison. Yet the sign is in use. The raw A comparison differs at +j and −j at either fixed occupancy. The two occupied states are reachable. The latch masks the comparison once marked.

**Proof.** From the initialized early device the only vacant inputs at a boundary are +1 and +j. At both, the third comparator agrees with the early one on both letters. Every other reachable input is marked. The write guard then closes and the borrowed registers are restored. The next boundary is identical. Induction proves equality of the complete boundary box for every finite input word. The closed contact runs also agree. This argument observes the state at the boundary, excluding the intermediate scratch work, the wiring diagram and the raw comparator output.

This produces a collision even when the record is **the whole function taking every input history to its full boundary box**. The target is whether the B comparisons differ at vacant +1 and vacant −1. One circuit answers yes and one answers no. For this pair, supply vacant −1 and read the B comparison. That one bit separates them. Any sufficient repair must separate the same pair. The inserted state is unavailable by ordinary continuation. It is a supplied preparation, with no claim that it is free or unique.

[Sign independence](Veil.lean#L53) · [All histories](Veil.lean#L130) · [Complete collision and sharp repair](Veil.lean#L161)

## 3. Exact minimum repair

### The Two-Contact Test Theorem

In the original receiver family the mark update has twelve free Boolean entries, indexed by occupancy, contact and three readings of $q$ ($+1,\pm k$ together, $\pm i,\pm j$ together, and $-1$). There are 4,096 rules. Keep $D$ on the signed state. Call the response active if both central signs are reachable at a common occupancy and the two $B$ responses differ there. Then

$$
\begin{aligned}
\text{active}&\iff ABAB\not\sim BABA\\
             &\iff m(BA)=0\ \land\ m(BB)=1,\\
\text{pattern occurs}&\iff \text{active}\ \land\ m(B)=0.
\end{aligned}
$$

The pattern equivalence uses the native equality selector. Holding the entire $B$ transition fixed to the first rule fixes $m(B)=0$ and $m(BB)=1$. **One reading, $m(BA)$, is necessary and sufficient in the sense of auxiliary bit cost.** Other sufficient binary tags are possible. The two receivers agree on the whole given record and disagree on the target. Any sufficient tag must separate them. This sharp binary test is proved for this receiver family. It is not asserted for arbitrary histories.

[Finite classification](Probe.lean#L5033) · [Frozen B and one-bit lower bound](Probe.lean#L5048)

### The Three-Label Continuation Theorem

All collision and minimum repair arguments use $\texttt{Obelisk.recovery_iff_constant_on_fibres}$. Recovery on the image is possible exactly when equal records have equal targets.

| Given record | Required target | Minimum auxiliary alphabet | Fixed-width bits |
|---|---|---:|---:|
| Every reachable boundary box of the two early circuits | B sensitivity at the vacant central pair | 2 | 1 |
| Entire fixed B transition, under $D$ | Occurrence of the four-contact pattern | 2 | 1 |
| Early circuit after either $ABAB$ or $BABA$ | Corresponding original signed future | 2 | 1 |
| Current mark and phase | Next mark for both possible contacts | 2 | 1 |
| Current mark and phase | Mark under every finite continuation | 3 | 2 |
| No record | Mark under every finite continuation | 6 | 3 |
| No record | Full signed future of the original observer | 13 | 4 |

For one step the bit $[q=-1]$ suffices and the empty history collides with $BABA$ without it. For all continuations the empty history, $BA$ and $BABA$ share mark zero and phase zero. Their mark pairs after suffixes $B,BAB$ are respectively $(0,0),(0,1),(1,1)$. Three labels are therefore necessary. The tag that gives label zero at $+1,+j$, label two at $-1$ and label one elsewhere suffices together with the record. The five different vacant futures and the one always-marked future yield six without side information. These costs count classical labels for the specified readout. They do not price an entire physical controller or a quantum encoding.

[Branch collision](Probe.lean#L4697) · [One step](Probe.lean#L4742) · [All suffixes](Probe.lean#L4787) · [Six futures](Probe.lean#L4814) · [Signed observer](Probe.lean#L3035)

## 4. Next foundational reduction

### The Vacancy Criterion

Once the generated $B$ operation is fixed in the original family, the unresolved physical question reduces to whether the preceding $A$ must leave $+j$ vacant. For the two uniform comparators above this is exactly whether the first source is the current displacement or the held charge. Both are present internally. Both preserve the common squares. The proof locates a missing restriction on how the reference is formed before the return.

Exchange is a sufficient physical symmetry of the fresh responses. Extending that same local equality formula blindly to all returns fails $D$, as [the explicit control](Probe.lean#L4979) shows. The force of consistency lies in obliging this particular exception once the vacant path is available. Charge and otherness allow the path to close early.
