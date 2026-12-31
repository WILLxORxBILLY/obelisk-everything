# What can be certified at the source?

**Theorem S.** Fix the unit, metric, calibration, symmetry and basis-reuse promise of Reuse-rigidity at unresolved rank six, in reference orthonormal coordinates. A reply is one freely chosen scalar cubic value on the **same stable candidate**, with known gauge and noiseless question delivery. Return the unordered frame or refuse a nonframe. No basis tests, map values, hidden labels, posterior or outputs of other circuits are supplied as side channels. The promise itself is free here.

| Task | Worst-case scalar replies | Scope |
|---|---:|---|
| No error, frame promised | 5 | Shared Aperture result |
| No error, allow the 20 basis impostors | **6 fixed**, or **5 plus one only on two transcripts** | Sharp even adaptive |
| One arbitrary false answer, frame promised | **9 fixed** | Sharp even adaptive |
| One arbitrary false answer, allow impostors | **9 adaptive**, no repeated row | Sharp among all binary questions |
| Same, fixed linear measurements through the six-row interface below | **10** | Sharp even allowing arbitrary linear recombinations there |
| No basis promise, exact, no noise | **10** | All unit-calibrated forms, sharp even adaptive |

The one-error budget is for the replies in one session. The model has no mechanism for replaying an evolving tensor at its original value. A drifting source qualifies only if its realized answers lie within the stated error model of a fixed target. Every query in the constructions is one actual trilinear evaluation in the mathematical model, including parity rows. Computing parity on five already corrupted bits would not supply this service.

## Audit and coordinates

Work over the binary field. Recover the bilinear product by raising the last index of C with g. Symmetry gives commutativity and invariance. Calibration gives idempotence of elements. These are weaker than idempotence of multiplication **maps**. The shared proof is sound. Polarization of the projection equation on the basis and pair sums makes the basis maps commute in characteristic two. Hence all maps commute, and moving the outside factors past each other gives associativity. Conversely associativity and element idempotence imply map idempotence. In the finite Boolean ring, the join of all elements is a unit. Distinct minimal nonzero elements have zero meet. Subtracting the sum of atoms below any element leaves no atom below the remainder, so gives zero. Multiplication by an atom proves independence. Invariance gives orthogonality and nondegeneracy gives norm one. These intrinsic atoms give the unique unordered frame. Its unit has all coordinates one since the pairing with x is its norm squared. Finiteness, nondegeneracy and calibration matter. This argument does not require a unit as input, but our **candidate census does** impose it in advance.

Subtract the reference diagonal $C_0(x,y,z)=\sum x_i y_i z_i$. Repeats vanish by calibration. The difference is alternating and factors through the quotient by the unit, via $x'_i=x_i+x_5$ for $0\le i<5$. Write its ten coordinates as a little-endian integer d in lexicographic triple order 012 through 234. For a question (x,y,z) of bit masks, form the ten three-column minors of the projected three-row matrix in that order, packed as h. Then the adjusted reply is
$$C(x,y,z)+C_0(x,y,z)=\operatorname{parity}(h\mathbin{\&}d).$$
There are 155 distinct nonzero h, one per 3-plane in five dimensions by the binary Grassmann count. This is a binary alternating **difference**, with all determinant signs equal modulo two.

[The independent census](cubic.py) constructs the six multiplication maps by these minors, tests each on its own columns, and then tests pair sums. The matrix is symmetric, so the column action in the script equals row action. We reproduce 1024 → 52 → 32. Both original Node checks were also replayed, including the 255 minimum panels of three extra **whole map** tests. Those are a different query unit.

## The sixth row and the separation argument

Take the five questions of Aperture in their published order, (1,2,4), (3,5,8), (3,5,16), (3,9,17), (5,9,17), giving rows R = (1,74,148,294,568). Pack their adjusted replies as u. The valid set G contains exactly one d per u. Among the false set, ten give u=0 and ten give u=7. Append h=62 from (23,24,25), giving S. At u=0 its valid answer is 0, at u=7 its valid answer is 1. Every impostor gives the opposite answer. The finite certificate is especially small. The differences to the valid member in each fibre run twice over
$$42,52,322,388,584,656,800,830,998,1016.$$
Each has odd intersection with 62. Thus lookup of u followed by that one comparison when needed suffices. There are at least 33 answer classes, proving the worst-case bound. With all unit-calibrated candidates allowed, follow the clean path for d=0. Fewer than ten rows leave a nonzero kernel element. It either gives a different frame or must be refused. Ten coordinate triples suffice.

## Exact error protection and a feedback separation

A row number below denotes a **mask of rows of S**. XOR the indicated rows to obtain h, then ask a triple for h. All used rows are decomposable, certified by [the triple dictionary and tree](decision.json). The four panels below have minimum distance checked on all nonzero inputs by [checks.py](checks.py).

| Message | Masks | Distance |
|---|---|---:|
| u | 1,2,5,8,16,30 | 2 |
| u | 1,2,3,4,8,13,16,21,27 | 3 |
| u | 1,2,4,7,8,11,16,19,29,30 | 4 |
| Six bits S(d) | 1,2,4,8,16,32,3,29,46,54 | 3 |

For promised frames the first three lengths 6,9,10 are optimal for these distances. Puncturing one coordinate with distance 2 requires five remaining bits. Radius-one packing requires $32(1+n)\le 2^n$, excluding eight. Puncture distance four once to reduce to distance three. The packing argument also works for **adaptive** one-lie protocols by padding shorter transcripts and considering the truthful path and the n distinct paths obtained by the first and only lie at each position. These paths must be disjoint across distinct targets.

Now allow false candidates. S has 34 images. Direct enumeration over valid x and arbitrary basis-passing y gives
$$\{S(x)+S(y)\}=\mathbb F_2^6.$$
Every **nonzero** difference arises across distinct required outputs, even when all refusals count as one. Any fixed linear encoding through S correcting one lie must therefore have weight ≥3 on every nonzero six-bit difference. It would protect all 64 messages. Nine bits fail since $64\cdot10>512$. The last row of the table works. The same bound holds with known affine offsets. We make no fixed-nine impossibility claim for comparisons outside this span.

**Constructive adaptive proof.** First ask R. Keep 34 possible labels, one per S-image. At prefix u put all labels at prefix distance zero in A and those at distance one in B. For each further question with observed bit b let T be the labels predicting b. Update
$$A'=A\cap T,\qquad B'=(B\cap T)\cup(A\setminus T).$$
These sets are exactly the candidates with zero and one discrepancy by induction. Stop at cardinality ≤1. Otherwise try every unused decomposable h in span(S) in increasing order. Keep the first split with both subtrees feasible at depth one less. Reject at zero depth or when $(n+1)|A|+|B|>2^n$ for n remaining questions. This last pruning is sound for the stronger 34-label task. The finite witness is the 32 trees in decision.json, depth at most four. Nodes are [h,zero,one], negative leaves encode minus the one-based label index, zero denotes impossible. Equality of S ensures identical predictions even for the merged impostors. The exhaustive verifier follows each candidate with no error and a flip at each of nine possible depths, tests distinct rows, verifies label and refusal, and regenerates the entire certificate. This proves existence without trusting search completeness. Eight fails already on valid inputs. Even after prefix zero, choosing four distinct unused questions all at once in this span cannot separate all 34 labels. The verifier tests all 3060 four-subsets for disjoint suffix balls of radii one and zero as appropriate. This auxiliary test concerns the stronger label task.

## From the same resident to a neural input

Dynamics uses an **ambient** alternating pairing B, separate from coefficient g. In its rank-six twin fixture, B has rows 36,20,11,4,2,1 and is invertible. For each reconstructed orthonormal frame F in coefficient coordinates use it as columns in this ambient bank. Then $L=FF^tB=B$. To realize the coefficient question use $X=B^{-1}x,Y=B^{-1}y,Z=B^{-1}z$. At each v send Y through $T_v,T_X,T_v$ with $T_a b=b+B(a,b)a$. For $a=B(v,X),b=B(v,Y),c=B(X,Y)$ the difference to Y is $(c+ab)X+(ac+ab)v$. Sum before subtracting the known terms
$$ (6\bmod 2)cX+B(LX,Y)X+cLX.$$
The remainder is $\sum_v abv$. Pairing with Z gives C. This calculation requires precisely the mixed same-resident response or a faithful equivalent on the chosen questions. It does not require knowing v to choose the questions. The simulation initializes v from the latent world for verification only. The census checks 32×155 echoes. It does **not** assert that all 32 installations have the same positive generation closure. Dynamics proves the common-bank statement for the particular 5/9 and 12/20 twins. The other 20 candidates have no such atom installation, so are tested as adversarial reply tables only.

At rank six the echo implementation costs 18 turns per query plus six lane cancellations, five XORs, known corrections and scalar readout. Worst case 162 turns for nine queries versus 180 for ten. Stable replay, feedback routing, calibration and receipts are extra. At a cut after validation, retain a refusal flag or five frame bits. At least 33 discrete states are needed if refusal remains a demanded answer. If the task accepts only valid frames, 32 states suffice. Preserve the flag outside the learned module or reserve another symbol. Do not project a false candidate down to u and discard its status.

**Binding boundary.** For a history including the actual delivery status, an answer on the actual world exists exactly when every realized history fibre is target-constant. This is F16 applied to the full history. Within the specified single-lie decoder, an exact necessary and sufficient service condition is that each realized complete path end in a leaf labelled with the actual target (or matching refusal). A useful local sufficient contract is stable binding of requests, delivery of those same-source adjusted comparisons with at most one discrepancy and progress through the chosen stop. It is stronger than necessary for lucky paths. To certify the **event** as well as the value, the observed fibre must separately fix the actual recipient, occurrence and any required return. A copy taking the same turns can realize the identical transcript with a different recipient. A fixed valid substitute can even agree with every algebraic test while selecting the wrong frame. A stopped service can withhold the discriminating call. Neither signed features nor the correction radius resolves these problems. No value-only test establishes that physical contract.
