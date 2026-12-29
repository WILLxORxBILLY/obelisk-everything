# Every act leaves a permanent product. Can the present prove an act occurred?

[Lean proof of the cut criterion](Birth.lean) · [Independent history enumeration](Birth.py) · [Earlier production model](../origin/Next.md)

Suppose a positive comparison appends a fresh item with the sum of its parents' profiles, keeping the parents and every other item. No deletion, retroactive change, replacement or undo. For this test take only these productive acts. The present supplies all items and all their mutual comparisons, with no timestamps or labels marking initial items. This tests [reading I](https://github.com/WILLxORxBILLY/obelisk-everything/blob/12d4219bfc239ed085a4c3f38200dcbac9b9b1e6/deep-pass-20261222/PREMISE-LEDGER.md#L34) under an explicit positive production discipline. It is a comparison of possible histories.

## The beginning can move

Any prefix of a possible history can instead be furnished as additional initial material. The remaining acts still give the same final table because each new comparison is determined by the retained parents. Thus the possible lengths from unspecified supplies are an **integer interval starting at zero**. A positive history is possible exactly when there is a triple of distinct present items a,b,c with

    B(a,b)=1,       Q_c = Q_a + Q_b

on the entire present table. The last act must provide such a triple. Conversely supply everything except c and compare a,b. The equations give every required new answer, including self-silence.

Bilinearity makes every pair of this triple positive and the sum of any two equal to the third. The same table therefore admits three different one-act histories. Even granting that a productive act did occur, **no individual pair of positions is forced to have been compared**, and no individual item is forced to have been produced, if the initial supply is unspecified. Each can be avoided by a different choice of the one-act explanation. This argument permits repeated profiles. A change to the starting supply is essential here. The [return result](Counts.md) instead keeps the initial state fixed.

## Known supplies give an exact criterion

Now fix the present finite set X and the specified initial subset S. Take as possible productions exactly the triples above, using named positions. A comparison can produce any still missing position with that required profile. Comparison at an earlier stage is the restriction of the final table, so every such construction really has the stated intermediate comparisons.

First check feasibility by starting at S and adding all available products in X until stable. If this misses an item, the proposed history is infeasible. For feasible data let F be any family of contacts. **At least one contact in F actually occurred in every compatible history iff** there is a proper subset T of X containing S such that

    every possible production from two members of T to an item outside T
    uses a contact from F.

Indeed the first product outside T proves necessity of using F. In the other direction, forbid F and keep adding available products. If there is no history avoiding F, the process stops at such a T. [Birth.exactCut](Birth.lean) proves both directions for any finite set and any allowed ternary relation, without presuming a chosen order. A singleton F tests a particular past contact. An unknown initial set with a specified family of candidates requires the test for each feasible candidate, potentially with different T.

This answers a positive version of the occurrence question. Actual present data and a specified origin can establish a past event without supplying the actual sequence. This uses a constraint on where new items could have come from. It does not oblige the expression to produce a missing item.

## How long a past can disappear into one table?

Take every nonzero profile of a nondegenerate alternating binary space of dimension n exactly once. Let N=2ⁿ−1 be the number of present items. For n=2 the minimum number of supplied items is two. For every even n≥4 it is exactly **n+1**. Hence the same full present table is compatible with all lengths from zero through N−n−1 in the latter case.

**Lower bound.** All products lie in the span of the supplied profiles. If just n suffice they are a basis eᵢ. Write each vector in this basis and form the binary quadratic function

    q(x) = Σᵢ xᵢ + Σᵢ<ⱼ B(eᵢ,eⱼ) xᵢ xⱼ.

Its polar form is B, so q(x+y)=q(x)+q(y)+B(x,y). It is one on each supplied vector. A positive product of two ones is another one. But q cannot be one everywhere off zero when n≥4. Choose distinct nonzero orthogonal x,y, possible since the orthogonal hyperplane of x has more than two elements. If both have value one then their nonzero sum has value zero.

**Construction.** Represent the space by even subsets of n+1 points with addition by symmetric difference and comparison by parity of intersection. The pairing is alternating and perfect since the only vectors orthogonal to all pairs are constant, and the all-ones vector has odd weight. This represents every space in question by repeatedly splitting off a positive pair and its orthogonal complement.

Supply the n pairs incident to one fixed point and one four-element set. The pairs produce every other pair. Comparing a known subset with a pair meeting it once exchanges one element for another. Hence one known set gives all sets of its size. From size k≥4 and size four choose sets meeting in just one point to produce size k+2. This is possible whenever k+2≤n. Induction gives every nonempty even subset. Append each new profile just once. For n=2 omit the four-element set. Taking progressively longer prefixes as supplied data realizes every intermediate length.

| Dimension | Identical present items across histories | Smallest supply | Possible numbers of productive acts |
|---:|---:|---:|---:|
| 2 | 3 | 2 | 0–1 |
| 4 | 15 | 5 | 0–10 |
| 6 | 63 | 7 | 0–56 |
| 8 | 255 | 9 | 0–246 |

Even fixing the length at its maximum in this family does not force a particular positive pair to have acted. Any positive ordered pair can be taken to any other by extending each to a symplectic basis. The final full set is invariant. A single history uses fewer pairs than there are positive unordered pairs, so its relabelings can omit any specified pair. By the same symmetry each named item can belong to an initial supply of minimum size.

## Why there are exactly 1,296 minimal supplies on fifteen items

One can also represent the four-dimensional space by even subsets of **six** points modulo complements. The all-ones vector is precisely the radical before taking the quotient. Each nonzero class has a unique two-element representative. The fifteen items are the edges of the complete graph on six vertices. A productive act closes a triangle along two incident edges.

Starting edges can therefore generate exactly the edges within each of their connected components. The minimum successful supplies are the spanning trees. There are 6⁴=1,296 by the Prüfer code, which records the neighbor of the least leaf as that leaf is removed until two vertices remain. To invert the code, connect the least remaining vertex missing from the remaining code to its first entry, remove that vertex and entry, and at the end join the last two vertices.

[Birth.py](Birth.py) finds all 1,296 directly by enumerating the five-element supplies, checks that no smaller supply works, constructs the longer histories and compares the cut criterion with complete history search on a small family. The dimension bounds and symmetries are written proofs.
