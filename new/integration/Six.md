# Six independent histories without a probe promise

## 1. What is forced

Of 376,740 six-edge banks on eight labelled sites, **376,124 fail**. Two graph shapes account for the 616 remaining labelled banks. This is a reduction of the unbounded problem. A surviving shape needs a proof for arbitrary words before it can be counted as sufficient.

Take all finite chronological words on A,B,C,D,E,F,G,H = 12,34,56,78,13,13,15,37. For each of six fixed positive targets retain the ordered list of names that fire. The answer is the complete extension response Z. No endpoint information or extension answers are supplied. We test equality on every pair of words. Refer to the [seven-target proof](Triangle.md) for the upper bound.

### The full response has an exact description by signed permutations

Put one token at each site. A command exchanges its two tokens. F also toggles a sign on both of them. Let p(i) be the initial token now at site i, and b be the set of initial tokens toggled oddly. It has even size.

**Two words have the same Z iff their p and b agree.** This is unconditional. Identify tree parities (omit F) with even site subsets by incidence. Write L for the inverse lift. Set h=E+F. Every old-name column f can be written as a site labelling u evaluated by XOR on the two endpoints of each tree edge, with an additional z=f(E)+f(F) on F. The tree gives u uniquely up to complementation.

After the word, the site labelling is
$$
v_i=u_{p(i)}+z b_{p(i)}.
$$
Indeed a tree turn swaps the two labels. F swaps and adds z to both. Thus the net displacement has site incidence u+v. Its F coefficient counts F firings. At an F step on tokens j,k the firing bit is
$$
u_j+u_k+z(1+b_j+b_k)
$$
using the signs just before the step. The last parenthesis is precisely the change of half the sign weight modulo two. Summing gives the promised formula
$$
Zf=L(u+v)+h\big( u\cdot b + z(|b|/2\bmod 2)\big).
$$
Conversely use z=0 and singleton labellings. The incidence gives the final site of every token, and the F coefficient gives each sign. Neither direction assumes these columns can be manufactured as old targets. [Sign.lean](Sign.lean) checks the Boolean transfer on a marked exchange and the accumulated sign formula for every list of token events. The interpretation of the two accumulators and the permutation argument are written proofs. [Arithmetic replay](signed.py) tests every column on all length-three words and on both sides of all 19 certificates.

### Exact residual question

Each target is an edge of a graph on the initial tokens. Either positive lift has the same firing list. If the incidence signatures of the eight sites are distinct, the final target pairs recovered from the lists determine the entire permutation by matching signatures. On pair ij the parity of F entries equals bᵢ+bⱼ. Thus for equal lists the difference of the two sign sets is constant on each connected component and has even weight.

| Shape identifier | Component shapes | Labelled count | Possible nonzero sign differences still to test |
|---|---|---:|---|
| 270 | Six-leaf star and singleton | 56 | All eight |
| 11 | Two three-leaf stars | 560 | Either star, or both |

On the six-leaf star it suffices to decide the parity of F contacts of **one** designated token from the six separate lists. The two-star shape needs one such bit per star. These are exact equivalences by the formula above. No one-probe hypothesis entered the reduction.

## 2. What is supplied

We count fixed targets. Repeated lifts carry the same information, so at most five distinct pairs already fail. With six distinct pairs, coincident site signatures let one route the two sites to A and insert A invisibly. This changes the response since the preceding transformation is invertible and A acts nontrivially. This excludes 195,244 banks.

[The enumeration](six.py) forms the complete relabelling orbit of each representative, checks disjointness and compares their union with the distinct-signature test on every six-edge subset. One counterexample per orbit suffices. Prepend a common tree word realizing the required relabelling. This preserves list equality and unequal responses by invertibility. Starting lifts and changes of lift during routing have no effect on projected firings.

[Concrete banks, rival words and distinguishing columns](logs/six19.txt) give collisions for 19 of the 21 shapes. [Six.lean](Six.lean) checks each pair of six lists and a nonzero response discrepancy by reduction. The Python test also checks both lifts and all 256 columns. Shape numbers are just keys in [the input table](logs/pulses.txt), whose vertex numbers start at zero. The certificate report uses site numbers starting at one.

For example, use targets 24,26,28,13,15,37 and compare EFGH to GHEF. All six lists coincide. The column touching E alone gives different G coefficients. The flipped sign set is 1357. There is no need to restrict the answer to previously indistinguishable probe fibres.

## 3. The minimum repair

On each ordered two-case domain in the certificate, the common record leaves both answers possible. The least twin is (0,1). One more binary reading suffices on that domain and zero cannot. The extra column and listener certify a difference of answers. They are not part of the six inputs. [Native test](Six.obl) evaluates 17 of the pairs sharing the same A-only column and E-only listener. It encodes equality of the six logs by a constant supplied record after the separate Lean checks. The native result is free in each case. [Receipt](logs/six19.json).

The collisions persist after arbitrary common suffixes. The target pairs coincide, so subsequent lists agree. An invertible suffix preserves distinct total transformations. These witnesses do not settle the cost on the two remaining shapes.

## 4. The next irreducible reduction

The search inserted EF blocks in either of two copies of a common word. Each such block restores site positions and marks the two tokens then on 13. A target crossing that token pair gets two entries. While a list has an unmatched EF block, the search only allows common commands silent on it. The next block touching that list must cancel the outstanding entries on the other copy. This sufficient construction found 17 witnesses. No completeness implication is assumed. The [first search](logs/pulse-search.txt) tracked parity alone, insufficient to certify literal list equality. The second searched directed discrepancies and the resulting words were checked from scratch.

[A broader search](Runs.md) settles two more shapes and excludes a whole class of collisions on the remaining two. The unresolved alternative is a proof for any one surviving shape on all finite words, or a collision for each. A finite unsuccessful word search proves neither. In particular a high-degree center does not automatically give a majority decoder. On five sites with A=12, B=34, E=F=13, G=15, center 4 and leaves 2,3,5, BAEFAGEF and EFBAAEFG have equal lists but different F participation at the center. The [triangle decoder](Triangle.md) used a specific product relation missing from that star.

## Even the eight seed histories can fail together

The restriction to fixed **original names** has a definitive negative answer. The following equal-length words give identical named firing lists on A through H simultaneously.

```
ABCDGEHDEFHBDEFGCAEFGH
ABCDGEHDHEFBDGCEFAGHEF
```

This is the shape 273 collision with the same eight-command prefix. [SeedBank.lean](SeedBank.lean) checks equality on every row and unequal responses at the column touching A alone. [Direct verification](seedbank.py) checks that the difference on every column is the full nonzero wedge r∧h and displays [the eight lists](logs/seedbank.txt). The two words even have the same multiplicities. The result applies to any selection of the seeds as separate targets, regardless of repetitions.

For the unrestricted six-history problem **at least two constructed pairs would be necessary**. A six-leaf star contains at most three seed pairs by maximum degree. Two disjoint three-leaf stars contain at most four. Indeed only sites 1 and 3 have degree three in the simple seed tree, and they are adjacent, so using all three incident edges at one precludes using the other as a center. In that case any available other center of degree two must be 5 or 7. With 1 used fully, 5 is already a leaf and one edge at 7 leads to the used site 3. The case of 3 is symmetric. Thus a full three-edge center can contribute at most one further seed edge in the other star.

The geometric preparation counts are attainable. Take centers 1,3 with leaves 2,5,6 and 4,7,8. The two extra targets 16 and 38 are obtained by the positive products of G with C and H with D. For the single star take the six pairs joining site 1 to sites 2 through 7. In addition to seeds 12,13,15, make 14 from 13 and 34, 16 from 15 and 56, and 17 from 13 and 37. These are minimum preparatory products for the shapes. Unrestricted sufficiency of either shape remains open.
