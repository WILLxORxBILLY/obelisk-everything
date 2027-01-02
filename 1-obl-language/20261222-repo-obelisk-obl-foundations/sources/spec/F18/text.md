## F18. The turn
Given the comparison pairing B (F8):

$$\boxed{T_a(x) = x + B(a,x)\,a}$$

If a and x are silent to one another, the target is unchanged; if they compare positively, it changes by a. Laws: `T_a² = I` and `B(T_a x, T_a y) = B(x, y)`. A reversible transformation emerges from the comparison algebra. Discharges the D6 row "Turn".

**Verified (session cell 35, 448 random D with a positive pair, |U| ≤ 6, 20 random a each):** `T_a² = I`, `B` preserved, and `T_a` linear (`T_a(x+y) = T_a x + T_a y`) in every case; nontrivial turns occur.

**Why it works.** `T_a(T_a x) = x + B(a,a)·B(a,x)·a`. The involution law therefore rests exactly on **self-silence** `B(a,a) = 0` (F2, lifted in F8). Without self-silence, the turn would not be reversible.

**On the charge plane** (exhaustive):
| Turn by | is | isn't | both | neither |
|---|---|---|---|---|
| `T_is` | is | both | isn't | neither |
| `T_isn't` | both | isn't | is | neither |
| `T_both` | isn't | is | both | neither |
Each turn fixes its own charge and *neither*, and swaps the other two. The three turns generate all 6 permutations of {is, isn't, both}: the full symmetry group of the charge plane (Sp(2, F₂) ≅ S₃).

**Identification (standard, not yet source-checked).** `T_a` is a *symplectic transvection*. Transvections generate the symplectic group of (V, B). In the Pauli reading (F8), symplectic maps of V are Clifford operations modulo Pauli phases; the charge-plane turns are the single-qubit Cliffords permuting X, Y, Z.

**Status relative to execution.** The turn is a reversible, deterministic, exact transformation of profiles. It is a candidate *ingredient* of the execution law (A1), but not yet a law: nothing so far says which turns may occur, when, or what record they leave. Irreversible steps (recording, consumption, disclosure: ports) are still to be supplied.

