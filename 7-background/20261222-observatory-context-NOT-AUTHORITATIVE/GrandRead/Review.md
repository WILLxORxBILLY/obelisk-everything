# Where a proof objection changes the reading

The [H3 reader](notes/H3.md) raised a specific challenge. If each stabilizer row has at most one free coefficient, can independent coefficients survive on two rows that touch only at zero entries? Yes for that premise alone. The two one-dimensional row spaces spanned by (1,0) and (0,1) can share their zero coordinate without relating their free coordinates.

I checked the actual manuscript in the [H3 package](/Users/will/Downloads/Phantom-Codes-End-to-End-20261220.zip), at `study/one_square_27985/POST.md`, sections 1 and 2. **The manuscript supplies a stronger local premise. The zero-coordinate objection does not defeat this propagation step.**

## Why the stronger statement holds

Work with the stated binary phase-free CSS presentation, pure checks of support at most four, every site covered in both colors, connected displayed supports and every normalizer word of support at most two in the stabilizer. For a fixed Pauli word x in the normalizer, the reading indexed by s is the weight of x+s. Let L be the rational span of the constant and all such readings for stabilizers of weight at most six. Write $g_i$ for the residue of the one-site Y character modulo L. These are vectors in a rational quotient. The observations concern weights of a mathematical word.

The opposite checks meet a row in even subsets by commutation. For a nonempty intersection the product has weight at most six. The mixed difference of the four weight readings is minus the sum of the Y characters on the intersection, so the residue sum vanishes. A pair gives $g_i=-g_j$. A four-site intersection gives a zero total.

If two sites have the same incidence to all opposite checks, the same-color pair on them commutes with the stabilizer and is itself in the stabilizer by the short-word hypothesis. An opposite check through either hits both. The second difference with the pair recovers the sum of their Y characters. If both incidences agree, the other pair relation equates the two characters on the normalizer. Otherwise a separating check of the first color gives a third difference equal to twice the character on the unique common site. The triple starts with support budget 4+2+4. It loses two at that site, one at the other site of the pair and at least one more because the two checks must intersect evenly. Thus all required vertices have weight at most six. Both Y characters are in L.

I independently enumerated every family of distinct nonempty even subsets covering a row of at most four labelled sites. The rational constraint matrix has one incidence row per subset and a unit row setting each twin residue to zero. Repeated subsets duplicate equations. There are 110 families. The nullspace is zero in 61 and one-dimensional in 49. In every latter case its normalized generator has only +1 and −1 entries. [Exact calculation](square.py) · [All patterns](one-square.json)

These scalar row operations apply to vectors as well. Either a row vanishes everywhere or each site on it carries the same nonzero vector up to sign. Now an overlapping zero row would force that vector to be zero. Traverse the connected row graph to obtain the global bound. Full local support is the missing implication in the objection.

Under the manuscript's pure-reading recovery of $D_P=1_{x_i=I}-1_{x_i=P}$ for P equal to X and Z, the remaining Y character is $1-2(D_X-D_Z)^2$. One square supplies one seed and hence all remaining signs using affine arithmetic. This verifies the disputed propagation inference. It is not a mechanization of the toric sharpness argument or a claim that one rational multiplication costs one Boolean `change` in .obl.
