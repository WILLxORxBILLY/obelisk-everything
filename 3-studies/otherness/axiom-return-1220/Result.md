# From two replies to the cone

[Source ledger](Sources.md) · [Lean](Probe.lean) · [Axioms](lean.log) · [Exact enumeration](verify.py) · [Output](checks.log)

The December record asks whether positivity implies charge and otherness. I keep that implication open until positivity has an interpretation. Under the weakest reading, existence of one thing, a singleton with equality and no changing action is a countermodel to a compulsory second participant. Its empty and full predicates still give two possible answers. An external question, an answer, a stored answer and another participant have different existence conditions.

Here is a shorter conditional route. It starts from an available two-answer question. It recovers the exchanges, the signed composition law, an exact distinction between four directions and every rational direction, and the cone of pooled comparisons. Nothing at the start says projective line, norm, dimension of space, Hamiltonian, probability, continuity or time.

## 1. Which uses were permitted?

1. Keep both possible replies as inputs. We can take the occupancy question on the empty subset and the whole of a nonempty set. This interpretation supplies those tests. Even a singleton works.
2. Permit the identity reply, constants and comparison of replies for difference. Reverse the input, or feed a previous answer into a question. Reusing one input twice will be tested separately.
3. Count finitely many histories with multiplicity. Our target is the excess of like over unlike answers relative to a reference, separately at each input. This is a specified reading. A bare yes/no test of existence does not count. Two histories may contribute to the same next reading before another operation.
4. Compare every ordered pair of histories in a batch, including the diagonal. Pool the resulting comparison totals across batches. Within a batch the histories can interfere in the count. Between batches only the totals are combined.

Everything through the integer construction uses finite tables or finite lists. Unlimited finite size is a resource. The unit convention, fractions and real completion will be named at their first use.

## 2. The sign before any signed number

Write the two answers as 0 and 1. A question f about an answer has row (f(0), f(1)). The constants, identity and reversal exhaust the four possibilities. Reversing the input S exchanges the two nonconstant questions. Reversing both input and output exchanges the constants. These are the two older dualities. They commute.

Now compare each reply with the input it answered. Call this operation D. Let N reverse both outputs.

    S(a,b) = (b,a)
    D(a,b) = (a,¬b)
    N(a,b) = (¬a,¬b)
    SD = NDS                 SDSD = N

The equation is a truth-table identity. The two original dualities are S and NS. **The second operation in the signed product is D.** Treating S and NS themselves as anticommuting permutations would give a false proof. D uses the same difference test again, now on the question and its own input. It connects the constant and nonconstant pairs.

The swap and this comparison generate the eight signed permutations of two slots. Indeed SDS toggles only the first slot. Toggle either slot or both, then optionally permute them. All eight actions differ on some row. For normal form NᵏSⁱDʲ, composition with NˡSᵐDⁿ gives

    (k,i,j) (l,m,n) = (k+l+jm, i+m, j+n)   mod 2.

Moving D through S creates the extra reversal. Associativity here is inherited from substitution of actual functions. This proves a local composition law. It does not select a temporal order of encounters.

Keeping just whether the row is constant forgets N. There are exactly two rows per retained answer. No decoder can recover the row, and one additional binary reply suffices. Use the first entry and reconstruct the second by disagreement with the retained bit. This is the recovery theorem applied to an attained collision. It does not assign an energy price to a bit.

## 3. A plane from the readings

Count a match to the reference as +1 and a mismatch as −1. A reversed answer exchanges the two counts. Normalize a single match to one. On finite lists any additive reading with cancellation of opposite answers has to be number of matches minus number of mismatches, by expanding the list. This proves uniqueness for that task. A positive count without cancellation would retain more.

Let (a,b) be those net counts for the two inputs. S becomes X(a,b)=(b,a), D becomes Z(a,b)=(a,−b), N becomes −I. Substitution of the constant first input gives R(a,b)=(a,a). Thus

    X² = Z² = I,   XZ = −ZX,   (XZ)² = −I.

No extra sign register is needed. An individual row yields (±1,±1), so its projective image has only two directions. The four original port directions arise as the two eigenlines of each of X and Z, **not** by declaring four corner vectors to be four rays. Those lines are (1,0), (0,1), (1,1), (1,−1). Their cross-ratio in the original pairing is −1. X exchanges the first two and fixes the last two projectively. Z does the reverse. This agrees with the frozen distinction table, up to the stated convention for names.

Over the rationals a symmetric bilinear form invariant under Z has zero off-diagonal coefficient. X makes the diagonal entries equal. Only a scale remains. This proves uniqueness *among invariant quadratic forms*. The diamond and square also respect these symmetries. An invariant norm need not be quadratic.

## 4. When does the square become round?

A stage takes the same incoming pair through one or more elementary histories and adds the resulting net counts. Each history is a word of the allowed single transformations. The stage feeds its sum to the next stage. The bounds here are for equal-weight branches with repetitions allowed. A branch cannot conceal another independently summed circuit. Ignore overall nonzero factors when comparing directions.

| Allowed histories | Greatest number added in a stage | Directions from (1,1), excluding zero |
|---|---:|---|
| X,Z,R | 1 | two diagonals |
| X,Z | 2 | exactly two diagonals and two axes |
| X,Z | 3 | every rational direction |
| X,Z,R | 2 | every rational direction |

**Lower bounds.** Copying or changing signs and swapping preserves equal absolute values. A sum of two signed permutations sends every axis or diagonal to an axis, a diagonal or zero. Factor the first signed permutation out, leaving I+g. This is the general statement checked in Lean as two. An axis is attained by I+Z. After quadratic reading and convex pooling these four rays give the trace-one diamond |x|+|z|≤1. Thus the signed word law by itself allows an exactly nonround answer.

**Without reuse.** I+X+ZX sends (a,b) to (a+2b,b). To reach any integral pair up to scale, make a≥b≥0 using signed permutations. Stop on an axis or diagonal. Otherwise replace a by a−2b. Its absolute value and b are both strictly smaller than a. Reverse the descent. This termination argument is checked as allPairs.

**With reuse.** Let H=X+Z and C=I+R. Then

    H(a,b) = (a+b,a−b)
    C(a,b) = (2a,a+b)
    CHX(a,b) = 2(a+b,b).

This is ordinary addition, projectively, from two returns at a time. Signs and exchange give subtraction and the other shear. Subtractive Euclid takes any nonzero integer pair to an axis. Reversing it constructs the requested direction. The first new direction can already be seen on (1,−1), which H takes to an axis, followed by C on (1,0) giving (2,1). With no R a third branch was essential. Constant substitution eliminates that extra branch.

There is a further simplification. Read the family all at once by forming arbitrary finite lists of rows. Every even vector is attainable by concatenating copies of (2,0), (0,2) and their negatives. The stage result answers the stricter question about bounded parallelism. It is not a lower bound for unconstrained lists.

## 5. Becoming able to prepare every direction still leaves a compositional obstruction

For the binary menu with R a single history is any matrix with one ±1 in each row and zero elsewhere. There are sixteen. A two-history sum has rows of type (±2,0), (0,±2), (±1,±1), or zero. The determinant has absolute value 0, 2 or 4. Include single histories to add 1. Every nonsingular product has determinant of absolute value a power of two.

Conversely, projectively the menu generates every nonsingular rational matrix whose primitive integral representative has absolute determinant a power of two. Indeed CHX gives the unit shear. Together with signs and swap it gives all unimodular integral operations by Euclidean reduction. H has determinant −2. Subtracting its first column from its second and then its first row from its second gives diag(1,−2). Any full rank integral two by two matrix reduces by integral row and column operations to diagonal form. To see termination, put a smallest nonzero entry first and divide neighboring entries by it, moving a smaller nonzero remainder to the pivot whenever one appears. Once both remainders vanish, clear the two neighbors. If the determinant magnitude is a power of two, both surviving diagonal magnitudes are powers of two. This proves sufficiency. Necessity for the primitive representative follows since removing an integer common factor divides determinant by its square.

Every rational rank-one map is also available up to scale by placing I+Z between suitable unimodular operations. Zero is I+(−I).

**Witness.** 2I+X has determinant 3. Every individual rational output direction it gives is reachable. No binary circuit in this menu implements that same projective transformation on all inputs. Agreeing on three distinct projective inputs already forces proportionality for invertible matrices. Three parallel histories implement it immediately. If independent unrestricted sums of entire circuits are permitted, 2E₁₁=I+Z and its row and column permutations generate twice every integer matrix by addition. The obstruction belongs to the precise stage rule.

## 6. Where the square comes from

Take a batch with a₊ matches and a₋ mismatches at one input. Ask whether two replies agree, for every ordered pair, including self-pairs. The net count is

    a₊²+a₋²−2a₊a₋ = (a₊−a₋)² = a².

For different inputs the cross count is (a₊−a₋)(b₊−b₋)=ab. Thus a single batch supplies the symmetric table

    [ a²  ab ]
    [ ab  b² ].

The same binary comparison used to produce the sign has produced the quadratic reading. The Cartesian pairing is essential. Removing the diagonal changes the first result to a²−(a₊+a₋). One reply of each kind gives −2 instead of zero. Pair only matching indices and cross counts can differ even for equal margins. Pairing is a substantive operational assumption.

For several batches keep their separate pair counts and add. Put A=Σaᵢ², B=Σaᵢbᵢ, D=Σbᵢ². The result is exactly sufficient for any subsequent linear probe (u,v) followed by the same comparison, since the result is Au²+2Buv+Dv². It is also necessary. The probes (1,0), (0,1), (1,1) recover A,D and 2B. Every adequate record must separate distinct triples. This minimality concerns the partition, not a lower bound of three arbitrary encoded integers.

The determinant is the sum over i<j of (aᵢbⱼ−aⱼbᵢ)², by expansion. Thus zero determinant means all nonzero replies lie on a single line. Positive determinant means two independent directions survived. A zero record is the apex. These tests precede any radius.

    t=A+D,   x=2B,   z=A−D
    t²−x²−z²=4(AD−B²).

Every rational positive semidefinite symmetric table is reached up to positive scale. For A>0 decompose it as A(1,B/A)(1,B/A)ᵀ plus (D−B²/A)(0,1)(0,1)ᵀ. For A=0 the cross term vanishes. Clear denominators and compensate for each constructed vector's scale by integer replication of batches, after one common positive rescaling. This produces actual finite counts. Real closure gives exactly t≥√(x²+z²). The real completion is extra. No irrational point was obtained by finite counting.

**A second uniqueness argument.** Suppose a nonzero closed convex pointed cone in the real symmetric tables is invariant under M↦GMGᵀ for every allowed binary stage G including R in the menu. Some integral v has vᵀMv nonzero for a nonzero member M, by the three probes above. Rank-one operations wvᵀ then put all integer outer products wwᵀ of that sign into the cone up to scale. The opposite sign anywhere would put a line in the cone. Therefore all members have that semidefinite sign, by density. Convexity and closedness fill that entire semidefinite cone. Choosing the sign of a match selects the positive one. This independent route uses neither an assumed Euclidean norm nor the original P3 state postulate. It assumes a symmetric-table carrier and stability under the actual operations.

## 7. Both fields and the boundary from the same counting rule

Keep the two batches distinct and let a probe evaluate each before asking whether their answers agree. The signed cross count is now a product of two linear readings. Write [p,w]=p₁w₂−p₂w₁. The quarter turn XZ makes an ordinary linear reading into this bracket up to the choice of orientation. Hence the cross reading of batches with vectors p,k is

    F(w)=[p,w][k,w].
    4 det F = −[p,k]².

Here the off-diagonal entry of the symmetric form is half the mixed coefficient. This is precisely the original ExteriorField excitation. The two vanishing directions are the two batch directions. Interchanging the batches loses their roles. Retaining the roles gives the operator P(p,k)w=p[k,w]. Direct substitution gives the serial composition

    P(p,k) P(s,t) = [k,s] P(p,t).

The middle comparison decides whether the entire product disappears. Associativity is immediate because the same two internal factors occur in both bracketings. This operator reading requires keeping the output vector and a signed input count. A scalar F alone is insufficient. For p=(1,0), k=(0,1), the ordered operators are diag(−1,0) and diag(0,1). The quadratic reading is identical. Composing on the right with the first operator gives a nonzero map in the first case and zero in the second. With the unordered pair retained, exactly one role bit is necessary and sufficient for distinct ports. Coincident ports need none. This is a local repair with the pair representatives supplied.

Two independent directions therefore give opposite determinant signs under two choices of pairing.

* Within each batch and then pooling gives the interior for independent directions.
* Across the two batches gives the exterior for independent directions.
* Dependence gives the common rank-one boundary for nonzero forms, after selecting positive orientation. A cross product of oppositely oriented parallel vectors is negative semidefinite. Taking a positive ray requires an explicit sign convention. The zero form stays separate.

For the **same two** vectors, the determinant of their pooled table is [p,k]² and the determinant of their cross reading is −[p,k]²/4. One and the same integer decides both. Over the rationals an arbitrary indefinite form need not factor rationally. The real factorization uses two real roots. This construction does not equate every rational exterior site with a finite batch.

## 8. The original setpoints and the residual

Write the pooled table as (tI+xX+zZ)/2. Equal treatment under X and Z leaves just a scalar matrix. The unique invariant table of trace one is I/2. This proves the direction of invariant subtraction. Choosing to subtract a share h from a trace-one table is the comparison protocol in the earlier work. Then t=1−h and r²=x²+z². The boundary equation is r=t on the nonnegative side. Holding either label fixed gives the setpoints (r,1−r) and (1−h,h). The finite unit restriction, the apex and the exterior site conditions in Primitives still apply. A rational r is an additional restriction for rational coordinates.

With J=XZ and Q=(tI+xX+zZ)/2 the old residual returns as

    4(JQ)² = (r²−t²)I = −4 det(Q) I.

A nonzero boundary form gives a square-zero action. Strict interior gives negative square and exterior positive square. Reading the same algebra as a continuous evolution needs a generator and time. In the earlier energy study, identifying a particular axis as visible and a second axis with an interaction required a specified Hamiltonian. Neither the match count nor the signed word law selects it.

## 9. What has and has not been removed

The argument replaces postulating a projective line, a harmonic quadruple, two anticommuting matrices and a positive state cone with explicit operations on finite replies. The projective chart is a quotient by overall scale. The common Euclidean coefficient follows from the table coordinates and determinant. The cone is already determined on rational rays. The derivation does not make every operational permission a consequence of existence.

A constant-only instrument on an inhabited world defeats mandatory contrast. Two alternatives with just reversible substitution and no pointwise comparison defeat the signed loop. A static four-table description allows no next event. A record keeping only agreement parity loses the sign. A two-branch reversible instrument gives the diamond. Removing diagonal comparisons destroys positivity of the count. A weighted or differently selected pairing requires a new proof. A microscopic law that treats generated replies as new participants is still an extra claim.

For independent slots the existing signed multiplication extends by counting crossings mod two. Independence and the rule for combining slots enter there. Even round local triples can have a nonround join, as the replay shows. The real quarter turn squares to −I but anticommutes with X and Z. It cannot itself be a commuting complex scalar. A shared complex phase, a tensor product rule, a physical real-time dynamics and the cost of an observation each need their own evidence.

The point at which the implication stops is now explicit. Can a participant use two histories of the same reply together, preserve opposite answers as cancellable contributions, and reapply the comparison to their full Cartesian pairing? These are mathematical constructions once histories are available. The singleton and inert two-state examples exclude their compulsory physical availability under mere existence. The claims here concern the specified finite experiments and their closure.
