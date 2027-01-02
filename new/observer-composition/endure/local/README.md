# What the encounter cannot spend

[Finite proof](check.py) · [Reverse search](budget.cpp) · [Exact counts](checks.log) · [Chart construction](../../reach/shapes.py)

## An invariant with a converse

Let S be the present live roster. Let C(S) be the smallest set containing its grades and closed under the sum of two members whose binary alternating comparison is one. This definition specifies no target. If a positive hit replaces b by a+b, both new grades a and a+b belong to C(S). They still compare positively and their sum is b. Thus **C is exactly unchanged**, even if no later interaction will ever occur. This is an equality of potential expressions. It requires neither an actual inverse nor access to an earlier roster.

Use the original independent E and U installations of eight charged grades and the live F18 writes of [Report 53](../../REPORT-53.md). In this family C always has 120 members. It is all the grades of charge one. Fix a particular position j and a proposed new grade x. Form S' by changing only that position.

**Single replacement theorem.** The following are equivalent on this family.

1. Some finite string of algebraically positive live writes ends at exactly S', with all other positions restored.
2. C(S') equals C(S).
3. There is such a string using j as its only recipient.

Implication 1 to 2 is universal. Implication 3 to 1 is immediate. The converse from 2 to 3 has a finite proof below. It classifies the formal word envelope of every physical restriction. A particular service may withhold any of the necessary hits.

The distinction matters on the distance-six tree reached from U by 07 01 10 31 63 46 26 52. Its grades are

$$(13,4,43,71,16,32,91,142).$$

Grade 104 is the binary sum of 4, 43 and 71. Substitution at any of the corresponding three positions preserves rank and individual charges. The three replacements generate only 39, 20 and 36 grades respectively. Every other single substitution of 104 loses rank. **No amount of live work can install 104 while restoring the seven others.** This uses no chosen historical record or permission test. Two changed residents suffice.

## Proof and prices

For a table M write each candidate grade in the present basis as mask c. Its quadratic charge is the parity of its support size plus the number of edges induced on that support. This follows by expanding the supplied common quadratic refinement on charged basis elements. The charge is preserved by positive sums. Any roster generating all 120 must span the original basis. Thus a replacement satisfying condition 2 must have a charged x and a mask with bit j set.

**Expression lemma.** With repeated access to the original residents, C is exactly the set of grades obtained from one original grade by successively adding a positive original actor into a single accumulator. Moreover the minimum number of such steps equals the minimum number of internal nodes of a binary positive-sum tree with original leaves, repetitions allowed and no shared subexpressions. To see this, start from any leaf. Climb to the root, incorporating each sibling subtree in turn. To add a subtree p+q that compares positively with the accumulator, exactly one of p and q compares positively now. Incorporate that child first. The other now hits because p and q compare positively. Recursion incorporates every leaf once. The converse is a comb-shaped tree. This proof uses bilinearity. It may need the original grade of the starting position again. A real write into that position can lose read access to the old grade.

Consequently breadth-first search from the units by toggling bit i exactly when row i pairs positively with the mask computes C and all tree sizes. Starting only at the unit j and forbidding actor j instead computes exactly the live possibilities with sole recipient j. On 1,242 shapes, every C matches the 120 charge-one masks. Test every charged mask c having bit j. Of 581,664 cases, 569,410 succeed in this single-recipient search. For each failure, substitute c at j, recompute the incidence table, and run the first search there. Independence makes mask counts valid. There are 348 cases with 20 generated values, 7,720 with 36 and 4,186 with 39. None retain 120. This proves the remaining implication without assuming that other recipients can help. Counts use one representative per shape with all its positions, rather than a measure on actual cases.

**Cost of making a grade present anywhere.** Now choose the destination freely and allow a specified number of distinct recipient positions across the entire word. The target may already be present. Charge every effective write. No scratch position outside the eight is allowed. These minima concern the existence of words on delivered operands. No selector, code storage, enforced exclusivity or progress is provided.

| Recipients allowed | Feasible shape and target pairs | Worst finite optimum | Cases at unrestricted optimum |
|---:|---:|---:|---:|
| 0 | 9,936 | 0 | 9,936 |
| 1 | 149,030 | 27 | 123,926 |
| 2 | 149,040 | 13 | 148,832 |
| 3 | 149,040 | 12 | 149,040 |
| 8 | 149,040 | 12 | 149,040 |

Thus **two recipients suffice for existence and three suffice for optimality**. Both bounds are sharp. Only ten cases require disturbing a second resident even if the others could subsequently be restored. Two recipients cost one extra hit in 204 cases and two extra hits in four. E alone has worst optimum five, U six. The unshared expression price reaches 28 for grade 104 on the displayed tree. Live reuse of intermediate actors allows the following shorter constructions.

~~~text
2 recipients   61 21 51 31 41 51 10 20 70 01 40 60 10
Final grades   104 168 43 71 16 32 91 142
3 recipients   25 54 64 41 31 15 05 75 51 14 24 45
Final grades   13 136 43 71 227 104 91 142
~~~

The checker verifies every hit and the algebraic return in reverse order. Actual execution requires availability in that order.

**Search proof.** A state is a shape representative M, a target mask c and a mask W of writable positions. Every directed positive ij with j in W gives a successor. In the changed basis bit i of c is toggled precisely if bit j is set, because the old j equals the new j plus i. Apply one checked isomorphism from the changed graph to its representative to both masks. This change of coordinates costs no physical step and performs no grade permutation. Every concrete move projects to the listed move. Every abstract path lifts by keeping the accumulated alignment. Therefore one isomorphism per hit suffices even with nontrivial graph symmetries.

Reverse breadth-first search from every unit target on every drawing and allowed W gives exact minima. The inverse of an incoming edge undoes the alignment first, then repeats the same bit toggle. Minimize over W of each size. Equality at sizes three and eight forces every intermediate optimum by inclusion. A shortest word never needs a silent step in this formal envelope, since such a step changes no grade. History-dependent permissions can change that conclusion in a real service.

Run **python3 -B check.py** here with Python 3.12 and g++ supporting C++17. Compare standard output with [checks.log](checks.log). The value 255 denotes unreachable. These exhaustive finite checks are separate from the Lean proofs.
