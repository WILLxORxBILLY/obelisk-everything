# Can the reference survive an untrusted route?

[Report](../REPORT-47.md) · [Exact action](proof.py) · [Wiring search](wire.py) · [Continuous experiment](tour.py) · [Adversary](drift.py) · [Complete native generator](complete.py)

A phase convention is unnecessary for the finite cross term. A meaningful question still needs an observation boundary. This appendix varies what the boundary can do. The receiver has no hidden oracle for the trit pair, tail, operator or previous history. The research checkers have direct access to intermediate grades to audit every implementation. The anonymous native decoder gets only its computed counts.

## 1 · Frame cost and uniqueness of the missing rotation

With the letters of [47](../REPORT-47.md), each colour transformation is affine on nine pairs. At a given input colour each rail interaction adds either one offset to the other or does nothing, independent of the offsets. This is a permutation on the three positions of the distinguished b. For any fixed word the product of the nine permutation signs is positive. Each of the two rail letters swaps two positions at exactly six colour inputs. The anchor letters act trivially on offsets. The colour permutations reindex these factors. Consequently an action with constant transposition on the eight nonzero colours must have even permutation at zero. In the stated whole-action searches we require identity there as well.

The literal frame over one colour has six states. For a given colour pair the three permitted points of the 24-cell are distinct. Two representatives of each t give the same point under *every* future in the service. This follows because changes of the position of b depend only on colour and its current position. A three-valued label is sufficient. Three are also necessary to represent the three specified different points at that colour. This is a relative width. No route selecting or copying this trit is used.

[Search](seek.py) stores the nine pairs of returned grades in four-space coordinates. Each new letter acts bijectively on the whole table. A meet between radius r and radius r guarantees every word through length $2r$ was considered if the previous search excluded length $2r-2$ and both lengths $2r-1,2r$ are tested. All letters are involutions. The checker scans the entire new right shell and uses the shortest left distance. It gives 16,19,17 for H,Z,U and also 17 for each of the other two transpositions above the U colour action. These are whole-frame actions, including zero. The original clean Z on initially aligned signals can be obtained by C alone. That one letter leaves the offset order fixed on all colours and does not act as the new Z on the other two sheets.

**Ambiguity theorem.** Among real orthogonal actions on the 24 points above the prescribed U colour permutation, exactly three survive. They give the same old trit answers, some different signed ones. Exactly one commutes with the C of the old four-axis slice.

*Proof.* Divide by the exhibited U. For each of the four old coordinate axes, the image has to be one of the three points over its own colour. Test the $3^4$ candidate matrices for orthogonality and for preservation of the eight colour fibres. [The exact four-column test](proof.py) leaves precisely the three uniform cyclic shifts of t. This search is exhaustive even for arbitrary real matrices since the four images specify the matrix. Only identity commutes with C. All three resulting U lifts have square $-H$ and $(UR)^3=-I$. Thus even these tests of group relations and real metric preservation would miss the error. On the designated launch the actual words give the following values.

| Word | t | $\langle e_0,Ue_0\rangle_\mathbb R$ | d | E moving grades | U moving grades |
|---|---:|---:|---:|---|---|
| `YBYBAYXDAXABXAYAY` | 2 | $1/2$ | +1 | 4,12 | 11,12 |
| `XBYBYDYXCYBXCXBYX` | 1 | 0 | 0 | 13,10 | 2,10 |
| `BYAYDYCYABXAXYXAY` | 0 | $-1/2$ | −1 | 11,5 | 4,5 |

A single extra binary comparison is necessary and sufficient to answer the yes/no question “does the whole action preserve this C?” in this promised family. Compare slot 2 with 4. Equality with its opening bit singles out the first row in each bank. This price uses known relative slots or a reading of the initial reference bit if the bank is unknown. It is not required for the anonymous receiver below. The total numbers of hits in the three terminal graphs are 14,16,16 in E and 20,18,18 in U. The bank is identifiable at opening by totals 12 and 20. The total terminal count also singles out the first case *within this family*. A count congruent to zero could mean 16 or 20, so use the bank when comparing totals modulo four.

For unrestricted changes of the frame over different colours a single launch cannot certify the entire action. For example the kernel of colour action contains the pure tail transposition on every nonzero colour and identity at zero, by composing a corrected and a colour-only implementation with the same colour law. This works for both generating transpositions, using the clean one-letter Z and the clean U word `BYCDYXABXCDXY`. Conjugating by colour translations makes the exceptional colour arbitrary. Pure translations use only anchor letters. Products with two different exceptions implement one transposition at precisely those two colours. Commutators of two different such transpositions with just one common support point give a three-cycle isolated there. Thus choices on the eight nonzero colours are independent if the zero frame is unrestricted. One supplied t per colour leaves a transposition fixing that t. Two specified distinct t images per colour force its entire permutation. **Sixteen** tests at specified triples therefore suffice and are necessary to check this unrestricted boundary if the output colour and t are delivered. A different test policy is needed when only a single anonymous scalar is observable.

## 2 · Anonymous readings

Use a complete sweep of the 28 unordered distinct contacts at the current cut. Only the count modulo four survives. Every sweep may choose a different ordering. Maintain low and high bits by
$$ h'\ =h\oplus(\ell\land b),\qquad \ell'=\ell\oplus b.$$
The first bit b can be placed directly into the accumulator. A full count costs 28 comparisons, 27 paid products and 53 disagreements with the implementation here. Neither knowing the graph nor a pre-existing value of C is required. Supplying the completeness of the unordered sweep is essential. The ability to claim an arbitrary total destroys identification. The cash value of a contact here is one scalar reading. Two available grades for a read are not two fresh rail copies.

Let $o(s)$ denote this count. The fingerprint of a chronological word $a_1\cdots a_m$ consists of o before and after each request. The word `BABDCD` has 47 distinct fingerprints on the 54 cuts. Equal fingerprints imply equal $(x,y,t)$ on nonzero colours or both have zero colour. Thus the cross term d is determined. This is a finite force certificate. The word is fixed independently of d. The longer word `ABABCDCD` has **54 distinct fingerprints**. [Checker](proof.py) verifies both implications and their cardinalities. The six-step walk then its reverse reads d with twelve attempts, 196 comparisons, 14 count bits before decoding and a two-bit reply. Reads on zero colour in the compiled d-only decoder are coded dark. The checker separately distinguishes these invalid cases. An application requiring a distinct refusal must expose the invalid-class flag as well.

[Exhaustive search](walk.py) tests every fixed word over all six letters through the preceding radii, even allowing *unreduced* counts. It proves the minimum of six for d with separate invalid handling or the point and eight for the literal frame. The asserted costs of six and eight are forward walk lengths with a reading at every cut, including the initial cut. The search does not optimize over adaptive words, hardware cost or all diagnostic statistics. With the full 48 clean points as possible inputs, a walk using only completed H,Z,U modules takes four blocks to recover d on E, three on U, and five to recover the full frame on either bank. [Further decomposition](routing.py) tests observation of even an anonymous entire graph. Conditional on a known colour and parity of the ordered tail basis, eight of sixteen fibres have a colliding pair even at this strength. An actual mark at any one of slots 1,2,3,5,6 repairs that particular collision over all fibres. The marked slot is an additional observation assumption.

## 3 · A short test if wiring is fixed but unknown

Assume each of the six letters actually attempts some fixed ordered pair of distinct slots in the original eight. Any of 56 choices is allowed for each, including aliases across letters. The observer has no channel naming either endpoint. Even a repeated letter still counts. This is a model of unknown static contacts. It permits no hidden switches. We remove the static condition in §4.

For each tested word observe o after the word from the opening state. Repeating the word backwards restores the state in this model. Enumeration leaves the following counts.

| Bank | All words through length 2 | Through length 3 | Simultaneous renamings |
|---|---:|---:|---:|
| E | 48 | 48 | 48 |
| U | 512 | 128 | 128 |

*Proof and execution.* A simultaneous initial comparison automorphism always preserves these answers by induction on F18. [Enumerator](wire.py) generates all initial automorphisms by testing $8!$ permutations. It branches on one representative for the first letter per automorphism orbit, then allows every choice for the other letters. On assigning a letter we can reject any failed single or ordered length-two comparison with a previously assigned letter. Repeating a letter is always identity. No other candidate can be lost. The surviving restrictions expanded by their actual orbits are checked for **set equality** with the simultaneously renamed target. In E a duplicated X in place of Y passes singles and fails AY. In U exactly 384 additional assignments pass all pairs. No single triple excludes more than 256. The two tests AYC and ADB together exclude every one. This gives a minimum of two extra triples after the full pair protocol. At most 132 turn attempts for six singles and 30 ordered unequal pairs with rollback, plus 12 for those two triples, suffice if each experiment is run separately. This counts terminal reads separately and does not claim a global minimum number of challenges.

## 4 · One uninterrupted identification, allowing state-dependent routing

Here is a stronger result. No hypothesis on *which* pair is chosen for a given command or even on constancy of that pair over states is needed. The experimental interface supplies a complete record of the actual six command symbols in order and the successive two-bit observations. Assume the **whole tested response process**, including any routing memory accessible to future requests, is deterministic, time homogeneous, and has at most 54 reachable states. It suffices that its minimal deterministic representation of future answers on all words has that bound. Redundant physical states are harmless. Each command must have a response on the claimed alphabet or a distinguished refusal. The verifier and its request tape are external to this bound. If they affect the plant through any extra input, the hypothesis has to account for it.

**General conformance theorem.** Let an intended n-state reachable deterministic machine have a word Q distinguishing all states by its prefix observations. Assume each intended command is a permutation, and the competing machine has at most n states. For each intended state s traverse one block Q and, separately, one block Qa for each command a, starting each at s. Arrange all blocks in a single Euler circuit. Append a last Q. The entire prescribed observation sequence is correct **iff** the competing machine from its start is observationally isomorphic on the reachable service.

*Proof.* Take as edges the whole blocks with source s and target the resulting state. The in-degree equals the out-degree since each block is a permutation. The graph is connected because Q is a permutation, so its inverse is a positive power, and the block transformations therefore generate every original command. Reachability gives the circuit. At each recorded block start the next Q fingerprint is known. The final Q covers the final endpoint. Each of the n distinct required fingerprints must come from a distinct actual state. The bound implies there is exactly one actual state for each fingerprint. Thus every block start and endpoint is identified. The Q-only edges certify Q on every state. For an edge Qa we now know the state immediately before a by determinism of Q at that same start. Its endpoint is known too. As Q ranges onto the whole intended machine we recover **every** single-step transition. The first responses give the state outputs. This proves all future requests by induction and also proves any stated inverse at the response level. The converse follows by isomorphism. No candidate invertibility, reliable reset or unseen issuer labels enter the proof.

In this service $n=54,\ |Q|=8$, with six letters. The circuit has 378 blocks, $54(8+6\cdot9)=3348$ attempts. The final eight make **3,356**. One added state defeats this sequence. Divert X from the initial state to a private copy of its successor, with the same immediate output. From the copy do what the ordinary successor would do except on Y, where B is used. XY never occurs in the complete test. From the opening state the two machines disagree on XY in both banks. This is a state-dependent routing example on existing contacts with one extra hidden distinction. [Replay](tour.py) checks the explicit tour, the 324 transition certificates, every fingerprint and the 55-state adversary.

**What is certified.** This is equality of the future response act up to a common isomorphism. It identifies neither individual resident atoms nor silent ordered attempts with identical futures. The actual device may implement the entire response algebra by a different mechanism. Distinguishing historical source requires a view separating those implementations. With no credible bound, every finite test can be passed by a machine which counts the tested prefix and changes a later answer. Universal equality of the complete future function remains sufficient and necessary for the same observable service.

### The complete native run

[Generator](complete.py) emits a single native program per bank. All 3,357 two-bit readings during the identification are computed with the recurrence, compared against explicit expected values and accumulated into a sticky mismatch flag. The expected sequence is an installed test program, not an unexplained physical record. Reverse Q after the check, run the actual U word, read d anonymously and reverse U. The verifier reports its mismatch and acceptance of the requested positive return. The grade rows are also checked individually by an independent simulator. Each emitted judgment is reversed separately and must fail.

| Resource | E | U |
|---|---:|---:|
| Identification attempts | 3,356 | 3,356 |
| Restore Q, perform U, diagnostic and its reverse, reverse U | 54 | 54 |
| Unordered scalar replies | 94,192 | 94,192 |
| `change` | 97,609 | 97,611 |
| `other` | 194,341 | 194,840 |
| Live stock | 8 | 8 |

The seven diagnostic sweeps add 196 replies to $3357\cdot28$. The test needs a sticky flag, running two-bit counter, current reply and Boolean temporaries. The diagnostic decoder retains fourteen bits and uses an explicit decision formula. The compiled native files have single-assignment intermediate values and the evaluator can keep every value. No optimal memory or peak hardware bound is inferred. Full code and verifier state are resources. The 54-state hypothesis concerns the tested six-command device. The check does not use a hidden clock in that device or assume that scheduled requests must occur. No sequence of algebraic constraints can force an unissued request to happen.

## 5 · What a bare unlabelled transcript loses

Compare these chronological words, with an observation before, after and at every intervening cut.

| Experiment | Preparation | Diagnostic |
|---|---|---|
| Intended | `YBYBAYXDAXABXAYAY` | `BABDCD` |
| Drifting | `YBYBAYXDAXABXAYAX` | `YCDBCB` |

At the target the first cross term is +1 and the second zero. In both banks the complete unlabelled comparison graphs agree up to isomorphism at all 24 forward cuts. The inverse simply traverses these same graphs backwards and restores every initial value. The anonymous decoder, applied as if the intended operations had occurred, returns +1 in both cases. [E countermodel](controls/EDriftGraph.obl) · [U countermodel](controls/UDriftGraph.obl).

[Exact dynamic program](drift.py) keeps every cut reachable through a transcript-matching prefix, minimizing letter changes independently at each surviving state. It enforces a different valid d at the seventeenth cut. Graph isomorphism is exhaustive by permuting vertices within degree classes. With the graph demand, six substituted forward calls are minimal for both banks. With just counts modulo four, three in E and two in U suffice and are necessary. Each substitution is mirrored on rollback. For the 17-step preparation alone, even one changed terminal letter can preserve every unlabelled graph and change d to zero. All three examples distinguish a successful anonymous response service from the underlying effective contacts. They apply when intended commands can have hidden history-dependent substitutions. A delivered actual input record that includes the replacements, or a genuinely tested bounded response process, changes the service.

Thus the alternative histories lie in a Both fibre on the binary question “was the actual aligned cross term positive?” at their common weak view. Replaying a valid transcript or taking its inverse cannot repair that fibre. No common quantum interpretation forces a physical appointment of the roles.
