# OB-OVER-3: two Lean files of the package OVER (read in full, nothing run)

## 3-studies/otherness/axiom-return-1220
- **What the programs are:** No .obl files. One Lean file, Probe.lean (174 lines): 26 theorems, 16 definitions.
- **What is declared:** Rows of two bits (4). Integer pairs. Swap, output reversal, comparison of reply with input, parity. On pairs: X (swap), Z (negate second), R (repeat first), H = X+Z, C = 1+R.
- **What is built:** Sums of one, two or three signed permutations of a pair, and chains of H and C. No .obl words.
- **What is judged:** see In Lean. [OB-OVER-3-001, 002, 003]
- **In Lean:**
  - Bit rows: swap and comparison anticommute up to reversal. They match the library's name exchanges. Parity alone cannot return the row; parity plus the first bit can.
  - Two histories: a pair on an axis or diagonal stays there (`two`). Three histories give the shear (a+2b, b) and can leave (`jump`).
  - `allPairs`: closure under axes, diagonals, one flip, swap and that shear gives every integer pair.
  - With R: explicit circuits give (4(a+2b), 4b), (2(a+b), 2b) and diag(4, -8). With one history per stage (X, Z or R), equal magnitudes stay equal.
  - Polynomial identities: pooled determinant (two batches), cross reading determinant, t^2-x^2-z^2 = 4(ac-b^2), completed square, three counting identities (one without self-pairs).
  - 0 sorry, 0 axiom, 0 native_decide. Imports Obelisk (v7 library, outside this folder), Mathlib Ring and Linarith.
- **What result of the study this carries:** Result.md, "From two replies to the cone". "This termination argument is checked as allPairs." The program states less. allPairs assumes the closure; that circuits realise it is prose. Not in Lean: the normal-form composition law, X^2 = Z^2 = I and XZ = -ZX on integer pairs, the determinant-power-of-two classification, the witness 2I+X (determinant 3), the cone uniqueness, real closure.
- **What the programs show that the report does not say:** an explicit circuit (`dyadic`) for diag(4, -8), where the report argues by row and column steps. No contradiction found.
- **Not read:** nothing of the Lean file. The logs and verify.py that the report links are not in the folder.

## 3-studies/whole-picture-and-reviews/condition-audit-1220
- **What the programs are:** No .obl files. One Lean file, Probe.lean (298 lines): 24 theorems, 9 definitions.
- **What is declared:** Any group G and integer readings f. Degree at most one, two, three, by differences. Commutator K. The integer shear group (imported).
- **What is built:** Swap gaps f(xab)-f(xba), the skew part f(xy)-f(yx), and shear coordinates for each element. No .obl words.
- **What is judged:** see In Lean. [OB-OVER-3-004, 005, 006]
- **In Lean:**
  - A separating family of degree-two readings gives silent triple transfer, against any reference.
  - A nonnegative reading of degree at most three cannot tell ab from ba.
  - On the shear group, c has degree at most two; c^2 is not of degree three and is of degree at most four.
  - If p, q generate G: a degree-two reading tells pq from qp exactly when G maps onto the shear group with p to u, q to v.
  - Readings c(x), c(xv), c(ux) recover x. All right continuations recover only (a, c).
  - 0 sorry, 0 axiom, 0 native_decide. Imports Obelisk, Conjugate (found at 3-studies/otherness/earlier/forcing/transfer/), Mathlib.
- **What result of the study this carries:** Result.md, "Which conditions collapse?": "A pair-sufficient f with f(pq)≠f(qp) exists iff G maps onto the integer shear group". Same statement. Degree bounds and readout also match.
- **What the programs show that the report does not say:** nothing of weight. Paper only, as the report itself says: word collection, the histogram example (totals 6/6 and 12/10), minimality of two added contexts. No contradiction found.
- **Not read:** nothing of the Lean file. Its logs, audit.py and Readout.html are not in the folder.
