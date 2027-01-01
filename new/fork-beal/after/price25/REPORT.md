# Report 25 · Why two triples cost 1,659 products

[Interactive atlas](atlas/index.html) · [Replay ledger](README.md) · [Full price formula](EXACT.md) · [Source checkpoint 7f0dbfeca](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7f0dbfecabaa69246fe58f4571d73717200596c2/new/fork-beal/after/bank24/FOUR.md)

## 1. The answer

**1,659 shared products are necessary and sufficient.** For the two independent triples, the joint answers span 1,681 directions including the unit. The 24 taps and the unit leave a dimension floor of 1,656. Two extra products cannot suffice. A single deleted direction in an optimal local computation would have to behave in two incompatible ways on the same zero test. Three extra products suffice.

| Question | Result | Argument |
|---|---|---|
| Can arbitrary sharing attain 1,658? | No | [Two axes](PAIR.md), [shorter general proof](SLICE.md) |
| What does the construction pay? | 54 local + 1,521 cross + 5 diagonal + 79 remaining = 1,659 | [Native source](TwoTriples.obl), [all inputs](full.log) |
| What if the two classes have sizes $k\ge\ell$? | $S=L+k+\lceil\ell/2\rceil-2$ for $\ell\le4$ | [Slice bound](SLICE.md), [code](CODES.md) |
| Can many large classes share that charge? | $S=L+k$ for one large class with the additional triples specified in `4 | [Matching family](MANY.md) |
| What about arbitrary multiplicities? | Exact six-cell rank formula and terminating minimum-program transducer | [Price and proof](EXACT.md), [implementation](price.py) |
| Can it produce a requested answer? | A unique list of basis terms by elimination on the actual row product | [Readout](READOUT.md), [native execution](Requests.obl) |

Here L always refers to the dimension floor of **that** calibrated route. The results distinguish an evaluated price from a finite method for computing one. For example the short bounds for two independent classes of five give **4,453–4,454**. The exact algorithm has no practical time guarantee there. The diagonal construction costs 4,454. Its optimality for unrestricted programs in that case is unresolved here.

## 2. The original test and the exact contract

The historical [algorithm source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/ALGORITHM.md) ``2.1–2.4 and 4.1 asks which required distinction a record loses and how to repair it through continuation. We start with [Report 24's measured instance](../bank24/core/README.md), replayed before release. In the 44 admitted signed histories, the empty record first confuses rows 0 and 3. The unique smallest repair among the seven installed comparisons uses indices 1,3,5,6. Call these taps a,b,c,d and the cell $z=a+2b+4c+8d$. All sixteen occur. Current sign is
$$q=a+b+c+d+bc(a+d).$$
Cells 0 and 3 have equal sign and the first turn gives opposite signs. Native `force` distinguishes an occupied answer, a free bit and an infeasible fibre. The subsequent `reuse` and `compile` tests give sixteen classes for the original four actors on the captured register. There are sixty different pulled-back questions. Their differences from q span a 13-dimensional space V containing the four input coordinates.

Replicate those admitted sites independently. [Blueprint 28](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3715d7ccca74d20d581dd4c8623802b26e3f0c5d/new/blueprint-incidence/REPORT-28.md) supplies the two-call switch syntax, cuts and permanent terminal. [Calibrate](../bank24/obtain.py) each column by changing one attained sign. For each common vector of independently specified local continuations, require **every joint product of the resulting rows**. One straight-line bank on the taps must supply all these answers by affine readout. Constants, fan-out and `other` on bits are free. Each new binary `change` product is paid once. The program may feed any earlier product into later operands. There is no fifth actor, arbitrary cross-future mixing within a product, supplied H, paid-cost exemption for a decoder or assumption about the historical source of the taps.

The continuing record has $16^m$ attainable states. The terminal and independent contexts permit a contrast at any one site, and V contains its coordinates, so the answers separate all these states. Retaining the four taps per site is sufficient. Changing the product budget changes how one can answer, even at fixed optimal record width.

## 3. Why the extra product is forced

Restrict a proposed program to the union of two class axes. Give all local contrast readings away. At excess $k-1$ the restricted program can retain only $k+1$ independent products. Exactly one is dependent on the larger axis, and the corresponding relation must give the other class answer on the smaller axis.

The [rank theorem](derivative/PROBES.md) and [its equality case](derivative/EQUALITY.md) force the remaining optimal k products on the larger axis to have free operands. The [signed expansion and slice argument](SLICE.md) now uses the same mask of earlier products on both axes. On a zero slice it has weight at most one on the large side and at least $\ell-1$ on the other. This rules out the saving for every $\ell\ge3$. The [independent three-site analysis](derivative/README.md) includes an explicit false positive to a weaker certificate. [The Lean slice proof](slice/README.md) and [the separate wedge calculation](wedge/README.md) give their precise hypotheses.

## 4. Where this goes beyond two triples

For every valid route let r be the rank of the calibrated columns and $a_j$ count independent j-site supports. With the unit included, the dimension is $B=\sum_j a_j13^j2^{r-j}$ and $L=B-1-4m$. If one type has multiplicity $k\ge3$ and every other type of multiplicity at least three is a triple, the surcharge is exactly k in either case below.

* There are one through $k-1$ additional triple types, and these together with the large type are independent.
* The types occurring at least three times span three dimensions, including the dependent case.

There can be arbitrary additional singleton and double types. [The construction](MANY.md) gives 193,705 products for the cycle with multiplicities 3,3,3,2 and 256,114 for 3,3,3,3. They are mathematical bills with checked recovery masks.

In full generality replace every local input by six actual cells and recompute the floor with 4 replacing 13 in the dimension polynomial. **The excess is unchanged.** It is the least extra dimension above the reduced demand that permits generation of the baseline rows by products confined to the enlarged space. [The finite formula](EXACT.md) uses relative closure under products and a kernel calculation. It permits all intermediate sharing. [Lean](Closure.lean) proves the abstract reachability and budget equivalence. The crucial lift preserves the initial sign and maps four restricted readings into V. It does not intertwine all turns. [Native case 19](atlas/answer.png) shows the failure. Thus this reduction prices the full controller without giving a smaller controller.

## 5. Verification boundaries

The native run evaluates 1,681 input rows of the two-triple bank. A separate bit-parallel run checks its 28,185,722,880 basis-output bits over every attained tuple and finds failures under all five diagonal deletions. These checks validate attainment. Impossibility of 1,658 relies on the proofs. The [ledger](README.md) separates Lean results, written steps and finite controls. None of the score multiplicities assign a probability to histories. The assertions concern mathematical execution on supplied legal records. No claim of historical retrieval, physical authentication, a new primitive, or a general complexity-class separation is made.
