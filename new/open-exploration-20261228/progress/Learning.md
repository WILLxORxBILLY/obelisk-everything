# What if the observer knows only the present answers?

[Previous theorem with known support](../occurrence/Memory.md) · [One-pair table](Repeat.obl) · [Exact enumeration](learning.py) · [Output](learning.log)

This question belongs to the pending **majority** formulation in [Majority](../occurrence/Majority.md). It uses a different view and action law from the signed tour. Take one copy of every vector of a nondegenerate binary alternating space V of size N ≥ 4 at birth. Keep all products. We give the observer only the entire current majority display Y, the rule and the initial population. No elapsed time, prior transcript or support is supplied. Subsequent products can be chosen and the complete display read after each one. A policy must preserve every whole display attainable from the actual starting point, for every history consistent with what it has observed. The question is about guaranteed reconstruction on one evolving population, allowing a different finite stopping time for each starting history.

**Main findings.** A display can dictate the only safe product, forever, while the count advances and nothing visible changes. In other cases safe observations can certify new safe choices. There is an exact decision procedure for success even though counts are unbounded.

## 1. The safe first products

Write n(x) for the old multiplicity of a nonzero product x and S for its support. By [Persistence.recover](../occurrence/Majority.lean), an addition preserves all attainable displays iff its product already belongs to S. Thus a safe first product must belong to every support giving Y.

For nonzero probes let m(y) be the integer excess of positive over negative votes. Y consists of the positive margins. Write P(x) for the probes with B(x,y)=1. Define

    C_x(m) = sum of m(y) over P(x).

The [inverse identity](../occurrence/Memory.md) gives C_x(m) = (N/2)n(x). The two matrices here are square on nonzero points, so the inverse works both ways. Any rational margins with all cuts C_x nonnegative can be realized up to a common positive scale. Clear denominators, take the cuts as counts, and the actual margins are the proposed ones multiplied by N/2. Products in any order are legal. The same scale can be used for a finite family.

**Forced product test.** Put H = Y outside P(x) and U = span H. Then x is a safe first product iff there exists y in P(x) with the entire translate y+U contained in Y.

*Proof.* Identify a product with its linear form b = B(x,–). Suppose its cut vanishes. For any linear form f vanishing on U,

    C_f + C_(f+b) = C_b + 2 sum of m(y) over f(y)=1, b(y)=0.

Every term in the sum is nonpositive, since otherwise y would belong to H. Both cuts on the left are nonnegative, hence zero (include the zero form with cut zero). On V/U all nonzero coset sums of the margins must now vanish. Indeed the cuts of those sums against every linear form vanish. The square matrix of nonzero binary evaluations is invertible over the rationals since its row Gram matrix has diagonal half the quotient size and off-diagonal one quarter. No whole b=1 coset can be positive.

Conversely, if no b=1 coset is entirely positive, give each yes there margin 1 and cancel its coset total on one no in that coset. Give each member of H margin |Y|+1 and put zero elsewhere. Every form vanishing on U has cut zero. Every other form hits H and has positive cut despite all negative terms together. This realizes Y without x. ∎

The **largest possible support** is all x hitting Y, simultaneously realized by one batch per yes. Consequently the display determines the exact support iff Y consists of all nonzero points of its span W. In that case every x hitting Y passes the translate test. Otherwise choose a missing nonzero z in W and a basis of W drawn from Y. Choose a coordinate form taking 1 on z and extend it. Its silent basis members span its kernel in W. The one positive-side translate in W is missing z, so that product is optional.

**A forced infinite sequence conditional on continuing.** Let Y=P(x). One copy of x suffices to give that display, so nothing else can be guaranteed safe. The cut at x is positive, making x safe. Adding x reinforces all answers, and the one-product explanation remains possible with one higher count. By induction every preserving policy that keeps acting must add x forever. It learns neither the original count nor even whether any other product occurred. For the latter, the maximal support also gives this same display and includes other products. Only the product is forced. Different acting pairs can make it. There is no deduction that another act occurs.

[Repeat.obl](Repeat.obl) tests this with one pair, x=1 and Y={2,3}. The five histories in [repeat.py](repeat.py) include all four possible supports. Every safe repetition leaves the display unchanged. A single potentially unsafe addition of 2 distinguishes the first two histories. This is a stronger obstruction than optional idling.

At the other extreme take a basis in dimension four together with its sum as Y. Every nonzero form hits an even number of these five points and misses at least one. No two of the five sum to another. A full positive translate is therefore impossible. There are past acts and each actual history permits repeats, yet no first act is certified safe by the display alone.

## 2. Exact recovery with no bound on elapsed time

For a nonempty display the following is a finite **test for failure**. Choose a nonempty set L of nonzero probes. Let A consist of products that vote exactly the displayed answers on all of L. For each product b outside A require a separate rational vector of margins such that

1. each vector has margins at least 1 on Y and at most 0 elsewhere, with all cuts nonnegative,
2. its cut at b is zero,
3. all these vectors agree everywhere outside L.

Failure of guaranteed counting is equivalent to feasibility for **some** L. This is a finite union of rational linear feasibility tests. It involves no limit on the number of past products. If Y is empty the starting history is empty.

**Why feasible means failure.** Use common scaling to obtain actual histories. Any safe policy must stay in A as long as they are indistinguishable, since there is a witness missing each other product. Inside A it reinforces the old answers on L and adds identical shifts outside L. Thus they remain indistinguishable. If all the witnesses happen to coincide, that history has support contained in A. Every margin on L then has absolute value equal to the same positive length. Add one more candidate vector by slightly increasing one margin on L, keeping its sign. Cuts cannot decrease. Scale the entire family together. This gives distinct histories in counts with the same obstruction. There is at least one product outside A because every nonzero probe admits both votes.

**Why this exhausts failure.** Start with all integer histories compatible with Y. Intersect their supports to get T. For a probe with some voter in T opposing its original answer, repeat that voter until the answer crosses. At a yes-to-no transition the margin is zero, at a no-to-yes transition it is one. Subtract all known shifts since the start. Monitor every step and record any incidental crossings too. Thus a probe already crossed requires no further test. This process measures the original margins of all probes with an opposing voter in T. Each individual crossing takes finite time. The algorithm need not know an upper bound.

Restrict the candidate set by the measured equalities and recompute T. This only enlarges T. The individual feasibility and support tests with fixed integer observations are decidable by integer linear arithmetic. Repeat while a new margin can be measured. There are at most N−1 discoveries. If the counts are unique, return them. Otherwise take L to be the probes on which all of the final T reinforce the original answer. It is nonempty since all other margins are known and the inverse is exact. Now T is contained in A, so every b outside A has an omission witness in the final candidate set. They agree outside L. These are precisely the requested vectors. Thus no policy can do better in the sense of guaranteed exact counting. ∎

For enumeration one may choose A first, intersecting the sets of voters agreeing with individual probes. Enlarge L to all probes unanimously reinforced by A. This preserves A and only relaxes the equalities. It suffices to use probes unanimously reinforced by the initial forced products, since every feasible obstruction includes those products in A.

## 3. When safe observations reveal further safe actions

Call a probe locked initially if all initially forced products reinforce its displayed answer. Suppose exactly two probes a,b are locked, with the same answer, and a+b says yes. **Every count can then be learned safely.**

First measure all margins except at a,b by the crossing procedure. Group the product forms by the two bits they assign to a,b. Within a group all cuts have the same unknown contribution, so the largest cut in each group can be located using measured margins alone.

Let M be half the sum of margins outside span(a,b). The average cut in group 00 is M, including the zero form. Thus M ≥ 0. This uses the fact that evaluation on a point outside that span is evenly split in each group. The average cuts in groups 10 and 01 are

    M + m(a+b) + m(a)    and    M + m(a+b) + m(b).

If both answers are yes these are strictly positive. If both are no, the average in group 11 is M + m(a) + m(b) ≥ 0, again implying both displayed averages are strictly positive. The two known maximizers are therefore guaranteed present, whichever compatible counts are actual. They supply opposite votes at each of a,b. Measure both remaining margins and invert. This argument uses only the reading and legal additions.

## 4. Complete finite classification for 16 meanings

There are 15 possible nonzero probes. The empty display is handled separately. The rows count displays, with no probability distribution over histories.

| Guaranteed outcome | Displays | Classes under change of basis |
|---|---:|---:|
| No universally safe first product | 10,136 | 9 |
| A safe first product exists, exact counting can fail | 22,055 | 31 |
| Every margin directly measurable with the initial safe products | 51 | 3 |
| Further safe products must be inferred to guarantee counting | 525 | 2 |
| Total | 32,767 | 45 |

Both classes in the last positive row satisfy the two-probe theorem. Using integer IDs 1–15 as binary coordinates for probes and **dual** coordinates for products, representatives are Y={1,…,9} and Y={1,…,13}. The locked pairs are (8,9) and (14,15) respectively. Both displays span the full space. This also proves that expanding the safe alphabet is essential for a universal guarantee there. Take large positive margins on Y and zero elsewhere. All cuts are positive since Y spans. Perturb one locked yes upward or one locked no downward slightly. The cuts stay positive. These two possible beginnings agree off the locked pair and cannot be separated using only the initial safe products.

### Replay and scope

[learning.py](learning.py) enumerates each orbit by elementary binary coordinate additions. These generate the full linear group by elimination, with products relabeled by the inverse transpose. This preserves the product-probe evaluation table, which is all the reduced problem uses. This is no claim that an arbitrary linear map acting identically on both sides preserves the alternating form. Each representative is checked by exact rational arithmetic, including an independent omission test per product. The general proofs above are written. The search used Z3. The published classification can be checked without it.

**Solver-independent replay.** Run `python3 -S -B verify_log.py` here. The [checker](verify_log.py) verifies each orbit and full disjoint coverage. For all omitted products it constructs the required integer margins and checks the inverse directly. For the 31 ambiguous classes it checks [explicit families](obstructions.json) with distinct margins, identical visible answers, agreement outside L, and only reinforcing products in the intersection of their supports. Those families are actual indistinguishable beginnings after multiplying margins by eight. For the nine blocked classes the omission tests exclude every first product, and scaling counts defeats exact counting. For every positive class the checker verifies the hypotheses of direct crossing or the two-probe argument. Exit 0 with the Python standard library alone.

To repeat the search and native tests, run here. Python 3.12.14, z3-solver 4.13.4.0 installed in an isolated directory, and B built as in [REPLAY](../REPLAY.md). Local exits 0. The two native tables together passed 11 judgments and each individual reversal failed. The evaluator checks supplied tables. Python rechecks their columns from the two laws.

```sh
tmp=$(mktemp -d)
python3 -m pip install --target "$tmp" z3-solver==4.13.4.0
PYTHONPATH="$tmp" python3 -B learning.py
PYTHONPATH=.. python3 -B repeat.py
python3 -B ../occurrence/cases.py "$tmp"
```

[export.py](export.py) can regenerate the optional integer witnesses from the output with the same solver available. The choice of witnesses may vary. [Output](learning.log) gives the hex mask with bit y−1 for probe y, size of Y, orbit size, number of forced products, number of initially locked probes, classification, indicators for a yes u with Y disjoint from u+Y and a nonzero translation preserving Y, then one feasible L or a dash. For the first indicator the affine support P(u) is attainable by taking a large positive margin at u, +1 at each other yes y and −1 at its translate u+y, and zero elsewhere. Safe repeats on that support cannot detect adding one copy of every product there. For a translation period v, use unit positive margins on Y and zero elsewhere, then set the margin at v to −|Y|/2 for a second case. Every product hitting v then has cut zero since it hits exactly half of Y. The remaining products reinforce the no at v. These two quick obstructions alone miss cases such as mask 001f.
