# Two expansions of nine into 27

[Grand synthesis](Synthesis.md) · [Interactive comparison](Reader.html#nine) · [Computation](nine.py) · [Output](nine.txt)

This joins the nine in T57 and T62, the terminal shell in K57, the signed parent experiment of J01, and T92's correction about consumption. The same 63 profiles support all four calculations. Two identical counts conceal different mathematical capabilities.

## Start with the nine rather than the planes

Take nine named questions a₀,…,a₈ around the silent cycle. A question gives zero on itself and the two neighbors and one on the other six. The [native rank decomposition](receipts/nine.json) constructs three binary cells and returns these labels in cycle order, with X in the low bits.

    1, 2, 8, 24, 31, 57, 25, 29, 49.

Call that set A. Its span has 64 vectors. The three triples of positions congruent modulo three each sum to zero. Hence every comparison record has even parity within each such block. There are 4³=64 such records and rank six realizes them all. The unsigned input here is just the nine rows. The coordinates and our subsequent operator ordering must be distinguished.

## Two different questions

**Growth.** Keep A and add the sums of its positively comparing pairs. Call this one-step set G. Repeat on all resulting profiles, keeping the earlier ones. The sizes are 9 → 27 → 36 → 36. Equivalently the eventual set is the smallest subset containing A closed under taking a third point of any positive triple. No choice of order or deletion is needed.

**Retention.** Inspect all ambient triples {x,y,x+y} of three distinct nonzero labels. Keep the participants of the triples that hit every original question, meaning at least one member answers one there. Call the resulting set R. This is [T62's operator](../forcing/retention/Retain.lean#L5) with all ambient profiles available as candidates. One fixed triple must pass all the old questions. They may be checked serially. It need not build a candidate by positive joins of old members.

Each hit means exactly two ones because the three rows sum to zero. The total weight of a passing triple must be 18, and each row has weight at most six by block parity. All three must therefore have weight six. Conversely a weight-six row has one zero in each block. Choose the other two rows to use the other two zero locations in each block, one apiece. They sum to the given row and complete a passing triple. Thus R has 3³=27 members. There are 6³/6=36 unordered passing triples. Reapplying retention gives precisely the original nine. The [historical proof](../forcing/retention/Retain.pdf) addresses that return.

**Now use the outputs.** Positive joins of R, with the operands kept, reach all 63 in just one step. The [new native calculation](receipts/nine-closure.json) checks the signed comparison records for each expression against all nine original probes. The interpreter permits references to earlier terms. Our program separately restricts each new join to a positive pair.

## Exactly where the sets differ

Let H be the eventual positive closure of A. Rotating the nine input positions permutes the 63 nonzero labels in seven orbits. Each row of this table represents nine labels. Its first label fixes the orbit under rotation. Weight is the number of positive responses on A.

| Representative | Weight | In G | In R | In H | Meaning |
|---:|---:|:---:|:---:|:---:|---|
| 1 | 6 | yes | yes | yes | Original nine |
| 3 | 2 | | | | Adjacent pair sums |
| 5 | 6 | yes | yes | yes | Shared new nine |
| 6 | 4 | yes | | yes | Only growth selects these |
| 11 | 6 | | yes | | Only retention selects these |
| 12 | 4 | | | yes | Second round of growth |
| 14 | 4 | | | | Remaining outside orbit |

The intersection G∩R has 18 members. The extra nine retained questions are exactly the sums of **three consecutive questions**. For instance 1+2+8=11. Of the three pairs here only 1 and 8 compare positively. Their sum 9 is silent with 2. The natural positive construction stops. The next argument rules out every longer positive construction from A as well. The retained triple {11,18,25} passes all original probes. Readability of a candidate and production of that candidate have separated on the same table.

## The quadratic obstruction is visible in all three studies

Use q(u,v)=u·v in the compiled coordinates. A quadratic refinement h of the comparison form with h=1 on all nine is unique because they span. Direct substitution gives

    h(x) = q(x) + B(25,x) = q(x+25) + 1.

Thus h has 36 ones and 27 nonzero zeros. It is elliptic. Each positive join of two ones stays at one. The 36 generated labels exhaust that bound. The orbit of 11 consists of zeros. Adding **any single one of those nine** to A suffices to reach all 63. For 62 the counts are 10 → 34 → 60 → 63. A general proof for any missing point is given in [the one-sign calculation](Weave-Foundations.md). This does not recover a lost calibration. It repairs the set of available actors.

**Signed production.** In the canonical split calibration negate exactly parent 25. The unanimous outputs become {1,2,5,6,8,24,40,56}. Their positive closure is exactly H as a set of labels. The [single-flip proof](Weave-Foundations.md) shows why. Both generating sets span the entire vector space. The construction identifies their closures relative to the displayed normal form. The bare cycle does not canonically single out a physical parent called 25.

**Comparison.** H is the complement among active labels of the elliptic locus of h. For each x in H, exactly 20 y in H have B(x,y)=1. Indeed h has signed sum −8, and the signed sum twisted by B(x,·) is +8 by translation. On B(x,·)=1 the sum is −8 among 32 terms. All positive pairs in H lie in triples inside H. The number of triples is therefore 36·20/6=120.

Every hyperbolic refinement has the form h+B(w,·) with h(w)=1, by the same signed-sum identity. Its 35 nonzero zeros meet H exactly on the 20 points having B(w,·)=1. The symmetric difference is 36+35−40=31 for every such refinement. This identifies the **score-120 terminal orbit** of K57 from the native nine. The score-56 and damaged score-58 studies concern a different selection. Their ambient population also has size 36. At 56 it contains a full elliptic locus plus nine further points, whereas H omits its own elliptic locus entirely.

The three 27-point sets G, R, and the absent locus are therefore distinct. R meets the absent locus in nine, G misses it, and R still recovers the original A under a second retention. These identities explain why the history of how a family was selected can matter even if all later operations are the same. For the two-candidate question G versus R, the one-bit membership test at 11 repairs the size-only collision. [Native repair](receipts/two-27s.json)
