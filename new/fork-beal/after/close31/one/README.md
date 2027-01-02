# Four paid products with all eight raw directions

[Actual input generator](tables.py) · [Source data](cases.txt) · [Search](search.cpp) · [Exact counts](check.csv) · [Rank-two reduction](Transvection.md) · [Rank-one reduction](../two/Drop.md)

**Theorem.** On one coupled block and one singleton, let the two additional residual readings span a plane as in [Report 30](../../rigid30/Profiles.md), with the singleton contributing nontrivially. No four products with **eight independent raw operand parts** compute the sign up to affine correction. Earlier products may occur in both operands of any later product. This covers all seven tags below. With only six of the readings one can indeed compute the same sign in four products. Thus merely having both redundant bits available is harmless here. Requiring all eight raw directions at this price is impossible.

## 1. Actual instances

Take x,y independently in Γ={0,1,2,4,8,15}. Take the six singleton labels with base two-bit word S and local contribution r as follows. The three unambiguous labels have (S,r)=(1,0),(2,0),(3,0). The others have S=0 and r=0,1,1 for a line, or r=1,2,3 for full. These are genuine free readings. Each bit has even parity on six labels. The common record is (S,Z,h) with Z=x+y and h=L(x)+r in binary arithmetic. Use exactly the coupled map L of [the generator](../../rigid30/profiles.py). The joint question is

    [S=3] + [Z in Γ except 0].

The last summand is [x=0]+[y=0], since every nonzero difference is realized by just one unordered pair. These are odd local signs. Any other odd representatives differ by free corrections. A linear correction constant on each reading fibre factors through the readings, since all differences of the original binary label coordinates are actual.

For each tag we take all 216 genuine assignments. Index the eight-bit word by 64S+4Z+h. An entry of −1 is unconstrained. We cross-check the exact support against [the 125-profile file](../../rigid30/profiles.json) with two inert singleton pairs suppressed. These seven cases exhaust nonzero singleton tags up to the simultaneous line permutations and local relabelings of Report 30. The identifier refers to that file's zero-based row.

| ID | Singleton | Pair | Occupied words | Final planes | Extensions | Viable extensions |
|---:|---:|---:|---:|---:|---:|---:|
| 37 | 1 | 2 | 125 | 6,694 | 43,920 | 0 |
| 38 | 1 | 4 | 143 | 1,624 | 3,840 | 0 |
| 39 | 1 | 5 | 140 | 2,206 | 4,272 | 0 |
| 40 | 4 | 0 | 96 | 8,960 | 1,044,480 | 0 |
| 41 | 4 | 1 | 132 | 6,400 | 864 | 0 |
| 42 | 4 | 4 | 154 | 802 | 0 | 0 |
| 43 | 4 | 5 | 151 | 1,060 | 192 | 0 |

All four gates are needed. Three would force a purely singleton optimal reading by [equality](../../price25/derivative/EQUALITY.md). But the given kernel projects in dimension at least three on the first paired site. Take a common displacement (u,u) of x,y with L(u) in the span of the singleton contribution. At S=0 that contribution has every difference in its span, so one can cancel L(u). The condition costs at most one equation on u. A purely singleton kernel projects in only two dimensions at each site and cannot contain this kernel.

## 2. Eliminate two gates without filling holes

Extend [the last-plane test](../../rigid30/Peel.md) to a complete check. A vector answer on raw space of dimension 2m is specified by an allowed set at each word. For a true full-rank m-gate program, take the two-plane of directions fixing the first 2m−2 raw rows. Pick its canonical basis and any linear complement. With s,t the plane coordinates and z the complement coordinates, the vector has the form

    P(z) + s g + t h + c (s+U(z))(t+V(z)).

Here c is the nonzero vector of final output coefficients. The simultaneous earlier answers U,V,P are affine combinations of z and the earlier gate outputs. Indeed the last two raw rows give invertible coordinates on the plane. Changing their basis modifies the product by at most an affine combination of the two factors, which is absorbed in the other terms. The slopes g,h may be chosen modulo c, since changing a factor by one absorbs the corresponding slope shift with a correction to P. The earlier raw parts stay independent on the complement.

For gate four, c=1, g=h=0. For each of the 10,795 planes and each of its 64 cosets keep every triple (U,V,P) consistent with all occupied words. An empty set rejects the plane. The number remaining is the final-planes column above. A mask of eight set bits means all eight choices remain. No missing answer is set to zero.

For gate three choose the plane in six bits, c among seven nonzero three-bit columns, and two slopes modulo c. Zero c would give a program without the third product and is impossible by §1. As a quick filter, each slope along a plane direction must lie in every corresponding difference set modulo c. Then, for every coset, try each x in its initial allowed set and all four choices of u,v. Test the other three entries

    x + g + v c,   x + h + u c,   x + g + h + (1+u+v)c.

If all are allowed, retain the five-bit vector (u,v,x+uv c). These are the simultaneous answers required of gates one and two. Count an extension once when all sixteen cosets admit at least one vector. The CSV also groups extensions by the number of cosets with exactly one allowed vector. Different extensions may describe the same program.

## 3. Finish on four bits

The remaining raw inputs are four independent linear forms. Choose the first factor plane in 35 ways and a complementary second one in 16 ways. Use one basis each and four choices of feedback from A into B.

    A = (u·z)(v·z),      B = (a·z + i A)(b·z + j A).

This list of 2,240 possibilities suffices for the **span** of 1, the four bits, A and B. Dropping constants in the first product and normalizing its basis change it only by affine terms. Propagate those into the second raw pair, which remains complementary because the adjustment uses only first-plane coordinates and constants. Normalize the second basis and drop constants in turn. The span is unchanged. Its dimension is seven by comparing first the two fresh bits of B, then those of A.

For each possibility, the simultaneous answers must be a linear map from these seven-bit evaluation rows to five bits. If an output parity is forced at all sixteen rows, subtract its affine interpolant through zero and the four units. Its residue must equal that of 0,A,B or A+B. The program preindexes the pairs by these residues and takes the shortest applicable candidate list. When no parity is forced it tests the whole list. Gaussian elimination in order of increasing allowed-set size gives a basis of seven rows. Try each allowed five-bit value there. For each dependent row XOR the values at its indicated basis positions and require membership in its own allowed set. Early rejection occurs as soon as that row is determined. This tests exactly the required linear maps on the entire remaining support.

These are bounded finite computations. The first two loops have at most 10,795 × 651 × 7 × 16 configurations before pruning. Each final check can try at most 2,240 × 32⁷ maps, with sixteen evaluation rows and finite bit sets. The program streams the configurations. It stores a difference table with 8 × 256² integer entries and a 65,536-entry residual index, plus the small plane, row and search structures. This enumeration makes no asymptotic efficiency claim for arbitrary banks.

## 4. Controls and replay

* [Paired.obl](Paired.obl) evaluates the three-product coupled decoder of [Report 29 §4](../../force29/Spectral.md) and one singleton product, using only the six base directions. It checks all seven records, the reduced record, deletion of a base bit, ambiguous and empty fibres on the 216 assignments. The residual columns are test data, unused by this decoder.
* [Positive.obl](Positive.obl) uses eight independent raw parts, with feedback into both factors at gate three. The full-cube truth table is case 1. The exhaustive program accepts eight extensions. Flipping just word 47 (case 2) leaves zero planes. The original positive has degree at most five, as any four-product output does by substitution of the product symbols in reverse order. The flipped table has odd weight and therefore degree eight.
* [Four.lean](Four.lean) verifies the predecessor equations coordinatewise, a slope normalization, and two identities supporting [the hyperplane argument](Transvection.md). The C++ enumeration and the general deductions are outside Lean. All [native judgments](native.log) have failed opposite-polarity controls at unchanged values.

Run here with the same toolchain as Report 30.

    bash run.sh
    lean -DwarningAsError=true Four.lean | diff -u lean.log -
    python3 -IB controls.py "$FAST" | diff -u native.log -
    python3 -IB trans.py | diff -u trans.log -

These checks concern the algebra of the specified realized table. They supply neither physical observations nor a simultaneous answer to a different joint bank.

## 5. A live independent mask pair can succeed on two full singletons

[Coincident.obl](Coincident.obl) gives a countercontrol to extrapolating the theorem to the uncoupled profile 3. Each of two singleton sites has readings (base,residual) in

    (1,0),(2,0),(3,0),(0,1),(0,2),(0,3).

Label bits within a word are low bit first. Let i,j be the two bits of the XOR of the residuals, followed by the base bits x₂,x₃ and x₄,x₅. Set a=x₂+j, b=x₃, c=x₄+j, d=x₅. On these two sites take

    A = (a+c)(a+b+d)
    B = (a+A)(b+c+A)
    C = (i+c+d+A+B)(j+a+b+c+B)
    answer = C+a+b+A+B.

The raw parts are independent. The first four span a,b,c,d (their linear forms are a+c, a+b+d, a, b+c), the final two introduce i,j respectively. The two earlier-product masks at C are (1,1) and (0,1). Every gate is live. The exact answer on all 36 assignments is x₂x₃+x₄x₅. These assignments occupy 31 of the 64 words. On 22 missing words the circuit disagrees with the quadratic continuation, explaining why requiring full-cube agreement would lose a legal circuit.

The native check appends an inactive singleton product and uses all 216 assignments. There are 124 distinct records and deleting A from just the first factor of C gives 18 actual errors. The erroneous column is supplied as comparison data. Two further independent inactive singleton products give the five-site profile of raw rank twelve and price six. This affirmative isolated-axis result does not give a crossing or supply the other class.
