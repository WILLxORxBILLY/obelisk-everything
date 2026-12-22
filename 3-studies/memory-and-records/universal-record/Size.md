# The First Boundary Memory Theorem

Let m=4ⁿ and r=log₂ m=2n. Consider every compatible triple on n cells, and ask only whether β remains at the minimum 2ⁿ after arbitrary additions. The minimum fixed-length classical predictive record requires

    (1+o(1)) m log₂ m bits.

This is a lower bound for predicting the full dimension as well. The matching upper bound proved here concerns only the first threshold. The argument treats labels as addressable. It measures state size and makes no constant-time update claim.

## Upper bound

Use the [Native Rank Theorem](Contract.md). Each triple t=(a,b,a+b) has incidence hₜ on the m−1 nonzero labels and wedge wₜ=a∧b in dimension d=binom(r,2). Choose an incidence basis of size A in the selection S. Keep all its triples. Let b be the dimension spanned by their wedges.

Define L(eₓ)=x and Q(eₓ)ᵢⱼ=xᵢxⱼ for i<j on unit label vectors, extended linearly. Then L(hₜ)=0 and Q(hₜ)=wₜ by polarization. Every remaining triple has redundant commutation equation. Its one fundamental dependency against the basis gives a sorting-charge row in dimension d. Keep just those remaining triples whose charges extend the span of the wedge equations and previously kept charges. At most d−b are needed.

This preserves every future floor answer. For a fixed nonsingular form K realized by linear Pauli coordinates, triple signs are corrected by label flips. The kept rows enforce all the original commutations and every original dependency sign. Any flips solving the retained triples therefore solve each discarded triple, since its incidence is the sum of basis incidences and its fundamental sign check holds. This remains true if additional triples are imposed using the same K and signs. Thus the retained triples are a sufficient record and can be reduced again after each update. This strengthens the earlier minimal-obstruction size argument to preservation of arbitrary continuations.

The restriction of Q to ker L is onto. The formal incidence on three labels eᵢ,eⱼ,eᵢ+eⱼ of the native vector space gives the corresponding unit wedge. Compatibility is unnecessary for this ambient count. Hence

    A−b ≤ dim(ker L ∩ ker Q) = m−1−r−d.

The retained subset has size at most m−1−r. There are N=(m−1)(m/2−2)/6 compatible triples by counting ordered independent orthogonal pairs. Enumeratively encoding subsets of size at most m−1−r uses at most m log₂ m + O(m) bits, by the binomial bound (eN/j)^j for size j. [floor.py](floor.py) implements the reduction.

## Lower bound

Decompose V into two tag spaces of k cells each and an orthogonal tail of t=r−4k bits, with t≥4. Use all outputs x=(A,B,w) with both tags and the tail nonzero. For each output independently choose u in w-perp other than 0 and w. Put v=w+u. Request just the triple

    a=(A,0,u),     b=(0,B,v),     x=a+b.

Here w-perp uses the native comparison on the tail. Every triple is compatible. Each x occurs only in its own triple. Consequently all these selections have independent incidence rows and fit the minimum with the native form. Their number is

    (2^(t−1)−2)^((4^k−1)^2 (2^t−1)).

Take any two selections differing at one specified output, allowing arbitrary further differences elsewhere. Name the first choice u and the second u'. We will add one common continuation separating them.

Choose P in the tail with B(u,P)=0 and B(v,P)=1. Here B in functional notation is the native comparison. Choose Q with B(u,Q)=1, B(v,Q)=0 and B(P,Q)=0. The first two vectors u,v are linearly independent and orthogonal. The equations force P outside their span. Thus there are 2^(t−3)≥2 choices of Q, enough to avoid P+Q=u'. Set c=(A,0,P), d=(0,0,Q). Arrange nine labels as

    a     b     x
    c     d     c+d
    a+c   b+d   x+c+d

The four inputs have only two nonzero mutual pairings, B(a,d)=B(b,c)=1. In particular they are independent. All six rows and columns are compatible. Their incidence dependency has odd native sign. To see this, the row and column equations would express the bottom-right label both as (ab)(cd) and (ac)(bd) in signed Pauli products. Exchanging b,c gives a minus sign.

Add the other five triples to both selections. With the second selection the incidence remains independent. The nine labels have only one output with both tags nonzero, namely x. Other output rows still have private pivots. The alternative letter (A,0,u') is outside the grid. Its same-tag candidates there are a,c,c+d. The first is excluded by u'≠u, the second by B(w,P)=1, and the third by the choice of Q. Thus the alternate triple has a private pivot too. The five remaining grid rows are independent since an even collection of rows and columns of a three-by-three array of distinct labels must be empty or all six.

Finally force the comparison form to be native or zero. The compatible wedges span its annihilating hyperplane of dimension d₀−1 with d₀=binom(r,2). Use all pairs of elementary bits from different cells and then the wedges of (e₀+e₂ᵢ,e₁+e₂ᵢ₊₁) for i≥1. The latter tie all the within-cell coefficients together. Add to both selections enough triples from the second selection to span its current wedge space together with the five grid rows. Then extend that span to the full hyperplane using the indicated compatible wedges. Every last extension is incidence independent by Q. The second selection still admits the native form and signs. The first contains the complete grid, so its sole possible nonsingular form fails. The probe uses at most d₀+4 added triples.

Taking k=⌈log₂ n⌉ for sufficiently large n leaves (1−o(1))m outputs with log₂ m−O(log n) independent bits per output. This proves the lower bound. For n=4 and k=1 the construction gives 6^135 distinguishable floor states, requiring at least 349 bits. The [replay](replay.log) verifies all 4,050 ordered local comparisons there, then tests 50 pairs of full selections with the native rank calculation. [Example](separate.json)

# The Half-Square Theorem

When the [disjoint products](Phases.md) are fixed, the minimum record for predicting **all** future dimensions uses n²/2 + O(n) classical bits. These are different inputs from the unrestricted first-boundary calculation above.

For the upper bound let H be a subgroup of (Z/4)ⁿ. Its mod-two image P and the subspace E={x : 2x in H} satisfy P ⊆ E. Write their dimensions as a,b. Choose E, choose P inside E, then choose lifts of a basis of P modulo 2E. The lifts together with 2E generate H. There are at most 2^(j(l−j)+j) j-dimensional subspaces in a binary l-space by counting ordered independent lists and dividing by at least 2^(j(j−1)) bases. Hence the total exponent, including choices of dimensions, is at most

    b(n−b)+a(b−a)+a(n−b)+O(n)
    = b(n−b)+a(n−a)+O(n) ≤ n²/2+O(n).

For a lower bound take k even near n/2, h=n−k. Use graphs of maps over Z/4 given by the k equations [I M] on k+h coordinates. Each row of the k by h matrix M is required to have odd sum. Distinct M give different kernels with all-odd solutions, hence different predictive states by the [phase separation proof](Phases.md).

The entry 2 is forbidden in an actual phase row. We show that most of these row spaces have a basis avoiding it. Sample the parities of the rows of M independently and uniformly among odd binary vectors. Choose high bits arbitrarily. For each i take a combination of all rows except i with coefficients ±1. Its left parity vector has ones everywhere except i. The k such vectors form an invertible matrix modulo two because k is even. Any choices of signs therefore give an invertible change over Z/4.

In the right part, columns with odd sum already avoid 2. On the columns with even sum, changing a sign toggles the high bit by the corresponding matrix entry modulo two. We can zero all those high bits if the restricted binary columns on the k−1 selected rows are independent. Their full set of even-sum columns is proper because the sum of k−1 odd rows is odd. For a fixed nonempty proper column subset J, its restricted entries are independent fair bits before conditioning, since fixing an odd row sum leaves any proper sublist uniform. The probability that all those columns have even parity and sum as vectors to zero is

    2^(−|J|) · 2^(−(k−2)).

Indeed conditioned on evenness the columns are independent uniform vectors in a (k−2)-dimensional space. Summing over subsets and i gives a failure bound k·2^(2−k)(3/2)^h, tending to zero. Successful changes produce only 0,1,−1 digits, with even support because every original row had even sum. Every resulting row is an allowed compatible triple. This gives (1−o(1))·2^(2kh−k) distinguishable states, proving the leading constant. [audit.py](audit.py) checks the construction on 80 sampled matrices up to 64 cells.
