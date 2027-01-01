# The quadratic parity record is sharp

A fresh two-site program can encode an arbitrary labelled simple graph on m vertices in its **terminal parity function** on n=2m+1 physical sites. Thus any record answering every terminal parity question has at least 2^(m choose 2) values. This lower bound concerns actual reachable programs, with no input labels, fresh unit weights, no translation commands and only predetermined taps and draws. The symmetric matrix upper bound is sharp in order. The accompanying [test](LowerParity.py) compiles every graph through four vertices, checking the resulting words by literal odd-history propagation.

Work with the binary vector of word multiplicities modulo two. Let X denote a single-site flip, N=I+X its all-ones two-by-two matrix, and juxtaposition on distinct sites the tensor product. For sites a,b from left to right, the draw is I+X_a+X_a X_b. Temporarily include known translation X_b after it. This gives

    W = X_a + X_b + X_a X_b = I + N_a N_b.

Known translations commute past all future draws. Delete them from the schedule by correcting each later prescribed tap on its site and tracking the resulting final translation. These corrections depend only on the fixed schedule. They introduce no control and the proof below shows the terminal translation need not be supplied to infer the graph from parity.

**Moving a logical slot.** Put a data bit at a and a blank at b. Apply W and tap a to logical zero. The two input basis columns on b are |1> and |0>+|1>. Thus b now carries the old amplitudes transformed by

    T = [[0,1],[1,1]],   T³=I.

The old site is blank. This works in both directions because W is symmetric in the two coordinates. It works on arbitrary correlations by linearity. Travelling out and back gives T² on the original slot, so a blank neighbour allows every power of T with a bounded number of operations.

**Adjacent exchange.** Place logical slots at odd positions 1,3,...,2m−1, and leave the even positions blank. Move the left member of an adjacent pair one site right, undoing T by a local T². Each of these now physically neighbouring slots has an outside blank. We can execute W, or we can conjugate W by opposite powers of T. Indeed

    T N T⁻¹ = [[0,1],[0,0]],    T² N T⁻² = [[0,0],[1,0]].

The two conjugates each fix 00,11 and shear the pair 01,10 in one of the two opposite orientations. Composing the first, second and first exchanges 01 and 10 and fixes 00,11. Return the moved slot and correct its T. Thus a logical nearest-neighbour W costs seven fresh draws and six taps, and a logical SWAP costs 45 draws and 42 taps. The construction uses only the required parity transformation. It does not assert unique paths or deterministic physical erasure.

**Readout.** For each graph edge, move its two labelled logical positions together using adjacent swaps, apply W and reverse the swaps. This is O(m³) operations altogether. Represent a word by its monomial in commuting variables x_s with x_s²=1, write t_s=1+x_s, and work in characteristic two. Thus t_s²=0. From the all-zero word the actual physical terminal parity polynomial is

    product_{s in final offset}(1+t_s) times
    product_{ij in E}(1+t_{2i+1}t_{2j+1}).

The coefficient c(S) on a square-free set S is the parity of all terminal words containing ones on S, obtainable even by requesting those positive coordinates alone. Singletons recover the offset, and the edge bit between positions a=2i+1 and b=2j+1 is

    c({a,b}) + c({a}) c({b}).

Consequently even all one- and two-site positive terminal parity queries force a quadratic number of retained bits. No initial graph or externally retained wiring description is available free in this cut bound.

## Canonical compression

The streaming matrix need not itself be a canonical name. After interior elimination, suppose it is nonzero, in the block form [[A,H],[Hᵀ,0]], H full column rank k. Let C be the n by (n−k) matrix whose columns give the canonical reduced basis of ker Hᵀ, normalized so that its pivot rows J form the identity. The exact terminal function is

    det(Cᵀ A C + Cᵀ diag(x) C).

Indeed extend C by columns D with HᵀD=I and change boundary basis by [C D]. In the determinant expansion the interior vertices then pair with the D coordinates, leaving this displayed minor. Every invertible binary basis has determinant one.

The coarsest record consists of the zero tag or the pair (C, Cᵀ A C). To see necessity, the terminal function is multilinear in x and known on every word, so all its coefficients are determined. Its top degree is s=n−k. The degree-s coefficients on sets I of size s are det(C_I)²=det(C_I), by the determinant expansion. One of them is nonzero. They recover the column space by selecting the first base J and using one-row exchanges to recover each other row in identity coordinates. With the other x coordinates zero the polynomial becomes det(Cᵀ A C+diag(x_J)). Its coefficients give all principal minors. The one-position minors give diagonal bits, and the two-position minors then give off-diagonal bits since squaring fixes binary values. This includes s=0 with constant-one output. Sufficiency also holds under all future fresh continuations because terminal parity determines every subsequent linear parity update. To resume from the canonical pair, take H a basis for ker Cᵀ and A supported on J×J with that stored submatrix. All conversions are polynomial by binary row operations.
