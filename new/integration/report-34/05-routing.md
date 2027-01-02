# 34.5 · Allow all 2,048 sign choices to interact

## What is forced

**Theorem 4 (finite exhaustion).** No five-qubit sender with real signed amplitudes and binary-linear addresses as below works. There is no restriction on the Boolean degree or synthesis cost of the signs. No Pauli readability is assumed. The exclusion holds in any aligned chart of Theorem 1. It combines two tests that separately miss constraints.

## What is supplied

Take input indices $a,b$ of four bits each and an output index $c$ of three bits. Consider the class
$$
 V|a,b\rangle=\frac1{\sqrt8}\sum_c (-1)^{s(a,b,c)}
            |Aa+Bb+Cc\rangle\otimes |c\rangle
$$
where $A,B,C$ are arbitrary linear maps to five-bit addresses. A constant address shift is immaterial. The 2,048 sign entries are independent before the constraints. Even if the prefactors were arbitrary real functions, a successful isometry onto this $32\otimes8$ space forces $I_8/8$ on each coordinate product. Thus all magnitudes must be $1/\sqrt8$ and $C$ must be injective. The result permits fixed output basis changes. Complex relative phases, sums within a column or nonlinear address routing are additional freedoms.

## Minimum repair and proof

For real $y,x$ on the inputs and real probe $z$ on the remainder the marginal equality implies the polynomial identity
$$
 \sum_h\left(\sum_{Aa+Bb+Cc=h}(-1)^{s(a,b,c)}y_a x_b z_c\right)^2
       =\|y\|^2\|x\|^2\|z\|^2 .
$$
Fixing two coordinate indices shows the remaining address map must be injective because a real cross term from a repeated address cannot disappear. For every relation $A\alpha+B\beta+C\gamma=0$ with two or three nonzero increments take the rectangle or cube on the corresponding pairs of indices. All opposite corners have equal address. For a rectangle the two opposite sign products must cancel, giving odd parity on its four signs. For a cube the four opposite sign products must balance exactly, giving even parity on all eight signs and requiring **exactly two** negative products. These are the coefficients of the corresponding mixed monomials.

There is also an isometry constraint. For any distinct $(a,b),(a',b')$ with $Aa+Bb=Aa'+Bb'$ the eight products at equal $c$ must balance, exactly four negative. This comes from the inner product of two different columns of $V$. Neither normalization of basis inputs nor testing real superpositions separately on each slot licenses dropping this test.

### Why four small cases cover all maps

Write $U,V_0,Z$ for the three image spaces in the five-space. If $U=V_0$, fixing one $c$ in the polynomial identity gives a real bilinear norm composition of sizes $16,16,16$. The square pencil divisibility argument of §34.3 excludes it. Otherwise $D=U\cap V_0$ has dimension three. Choose $D=\langle e_1,e_2,e_3\rangle$ and extend by $e_4$ in $U$ and $e_5$ in $V_0$.

If $Z=D$, restrict both inputs to $D$. In all other cases choose $e_1$ or $e_1,e_2$ spanning $Z\cap D$ and adjust the lifts $e_4,e_5$ by elements of $D$. If the projection of $Z$ modulo $D$ has dimension two, use lifts in $Z$ for both coordinate directions. If it is a line, it is a coordinate direction up to exchange, or the diagonal. Choose lifts so the single representative in $Z$ is respectively $e_4$ or $e_4+e_5$. In each case restrict the two input images to $\langle e_1,e_2,e_4\rangle$ and $\langle e_1,e_2,e_5\rangle$. The entire output index $c$ is preserved, so the same balancing equations remain necessary.

In binary integer coordinates $1,2,4,8$ on the restricted four-space the three cases have input bases $(1,2,4)$ and $(1,2,8)$. In the coincident case both bases are $(1,2,4)$. Independent permutations of the coordinates within the input and output slots are legal in this proof of impossibility.

| Basis of $Z$ | Free signs after parity and gauges | Balance rank | Surviving signatures | Full test rank | First empty rank |
|---|---:|---:|---:|---:|---:|
| 1,4,8 | 55 | 21 | 1,050 | 44 | 44 |
| 1,2,4 | 44 | 12 | 64 | 22 | 13 |
| 1,2,12 | 56 | 16 | 1,024 | 45 | 41 |
| Coincident | 13 | 5 | 0 | 9 | 5 |

### How the counts certify exclusion

[First replay](signs.py) works on 512 bits per restriction. Fix the three coordinate axes to positive by multiplying each input and output coordinate by a sign. This preserves both sets of tests. Eliminate all parity equations by binary row reduction, leaving affine expressions for signs. In each test only pair differences relative to the first pair matter, since simultaneous negation preserves balance. Insert these differences as independent linear directions whenever they increase the rank, handling their constants separately. Enumerate all values on the isometry directions, then branch on every additional independent bit. A test is applied when its last direction becomes available. Independence gives both possible extensions before filtering. No sign choice can evade an empty prefix. Survivors count assignments on the directions seen so far, never probabilities or a count of complete senders.

[Second replay](second.py) independently multiplies out the polynomials by grouping monomials at equal addresses. It uses no sign gauges, a different pivot scheme and a different order of filtering. It runs out of assignments at ranks $40,16,41,4$ respectively. The first geometry, for instance, gives 1,152 rectangle, 1,408 cube and 96 isometry tests. As a positive control the second implementation checks all 216 equations on the order-four quaternion fixture $a c b$ with the ordinary quaternion multiplication signs. The sixteen left-right multiplications are orthogonal as matrices. A single sign reversal fails. This guards against incorrectly ordering the middle factor or rejecting every architecture by construction.

The first run enumerates at most $2^{21}$ signatures at the initial step, then at most twice 84,864 surviving prefixes at any later step. This bounded exhaustion does not imply polynomial enumeration for arbitrary dimensions.

## Next irreducible reduction

The 5-bit addresses and real scalar entry restriction are doing real work. A general isometry in §34.3 has complex vector entries and may also have more than eight retained dimensions. No argument above puts it into this normal form.
