# Report 12 · Reversible ordering of a group of prefixes

[Native source](Buckets.obl) · [Handwritten Lean](Route.lean) · [Exact data](fixtures.json) · [Rebuild and audits](verify.py) · [Log](verify.log) · [Report 11 criterion](../../pure/LEAKAGE.md)

## 1. Which colour is rare?

Write $a=m+1$. Use the literal restriction $C_x$ of Report 11 and an implementation $A$ of $D_m$ with normalized answers $g(x)=A(C_x)$. On legal restrictions it must omit a colour different from the common one. On a mixed restriction it can output anything. The leakage for unknown heavy colour $c$ is the set of prefixes where $g(x)=c$. We only assume the power-scale bounds from [L1](../../pure/LEAKAGE.md#l1-an-exact-condition-on-an-implementation). Choose a field coordinate $t$ of size $q$, retain the other coordinates as group index $y$, and set $e=\lfloor(q-2)/a\rfloor\ge1$. The choice of this grouping is an input to the following argument.

The naive idea of testing membership in the leakage before swapping two slots requires the unknown $c$. Instead compute the whole group of omissions, using $q$ calls on **original** restrictions. Assign each colour a public quota of $e$ dedicated target slots, disjoint across colours. For each colour, assign its first $e$ occurrences in input order to its dedicated slots in target order, using fewer when needed. Fill all remaining slots by matching unmatched inputs and outputs in order. This gives a permutation $\pi_y$ directly from the responses and treats all colours at once. Both the forward and inverse maps on prefixes preserve $y$, using the same recomputed list of original omissions. Replacing the circuit by a permuted program and asking $A$ again could change its behaviour on mixed inputs. No such invariance is assumed.

Put $N_{y,z}=|\{t:g(y,t)=z\}|$. Let $P_z$ be the product of the $e$ linear factors vanishing at the dedicated slots for $z$. For **each** colour $z$ the relocated occurrences violate $P_z(t)=0$ at exactly
$$
                       J_z=\sum_y\max(0,N_{y,z}-e)
$$
points. For this univariate test and fixed grouping this is optimal. A nonzero polynomial of degree at most $e$ has at most $e$ roots, hence in group $y$ no permutation can place more than $e$ occurrences of $z$ at roots. This even allows a different polynomial in each group, provided it remains nonzero in that group. The bound need not apply to a multivariate relation specializing to zero on some entire groups, or a permutation changing the group index.

Thus a polynomial bound $J_c\le J$ suffices for the missing-dimension criterion, with dictionary $1,t,\ldots,t^e$. The algorithm never needs to know which of the $a$ polynomials works. The $q$ evaluations per group are polynomial in true syntax length at fixed $q$. This result does not force a polynomial overflow or supply a suitable grouping for arbitrary disclosures.

## 2. Sharp cost of inspecting whole groups

Assume also a bound $B$ on the number of leaked prefixes. In the model revealing only all $q$ omissions of each chosen group, the exact number of distinct group inspections required in the worst case is the least $t$ with
$$
                         tq>a\min(B,te+J),
$$
assuming this many groups exist. An adversary can keep all colours possible through all available groups if no such $t$ exists. This statement concerns deterministic exclusion, under the sole numerical promises $|E|\le B$ and $J_c\le J$. Computing $t$ does not require iterating through a large $B$. It equals the smaller of $\lfloor aB/q\rfloor+1$ and $\lfloor aJ/(q-ae)\rfloor+1$.

Indeed, the number of occurrences of $c$ in any $t$ groups is at most both $B$ and $te+J$. Any colour exceeding the minimum is therefore safe to exclude, and at least one does so at the stated threshold. No permutation or full rank calculation is needed for this direct test. It also works with a loose $B=2^k-1$ when $J$ has a known polynomial bound.

Conversely respond to fresh groups with $q$ successive symbols in the cyclic word $0,1,\ldots,a-1,0,1,\ldots$ and repeat prior answers on revisits. In every complete group each colour occurs at least $\lfloor q/a\rfloor\ge e$ times. Thus overflow on the transcript for any one colour is its total count minus $te$. If the inequality has not been reached, each count is at most $\lceil tq/a\rceil\le\min(B,te+J)$. For any candidate heavy colour assign **all unvisited** groups a different omission, with zero further leakage for that candidate. Each proposed output can therefore be the heavy colour in some extension. This proves sharpness even for adaptive group selection.

There are circuit realizations of these transcripts. For polynomially many inspected groups use equality tests for their indices and a default on others to encode the desired omission map in a separate bank of retained but unused gates. Implement a source of constant heavy colour $c$ except for the all-zero suffix of each prefix whose intended omission equals $c$. There emit the next colour cyclically. Use constant enable. When $B<2^k$ and $d\ge k+2$, this is an almost-unanimous source and mixed blocks remain illegal. Put copies of the intended omission bits on a fixed number of final dead wires, implemented e.g. by conjunction with one. A uniform wrapper can read them by evaluating the all-zero suffix. Whenever the actual tape is enabled and the proposed omitted code is valid and different from the actual colour, return that code. Otherwise use any given original implementation. The wrapper respects every legal query because the inspected enabled tape must have its common colour. On the disclosed examples it always produces the intended map. Literal restriction retains the unused gates. For fixed alphabet the extra bank uses $O((1+tq)n)$ ordinary gates by conjunction of matching literals and disjunction, with $O((1+tq)n\log((1+tq)n+2))$ bits. This illustrates the access bound. Full syntax can expose the answer directly in the same family.

## 3. A four-slot native check

The [native model](Buckets.obl) contains every four-bit omission row $a,b,c,d$. These letters locally denote slots in order. On a pair $x,y$, compute the switch $w=x(1\oplus y)$. Output $x\oplus w,y\oplus w$. The two outputs are $xy,x\lor y$. The switch also sends a slot bit $i$ to $i\oplus w$, its own inverse for fixed $w$. With zero as the leaked colour the high position is clear exactly when at least one input is one. If both positions leak this operation cannot clear it. Interchanging the labels gives the other case.

Sorted values lose information about the switch. Inputs $01$ and $10$ both yield $01$ and have opposite switches. The model refutes coverage of the switch by the sorted values. The inverse used here recomputes the switches from the original queries.

Use five comparators at index pairs $(0,1),(2,3),(0,2),(1,3),(1,2)$, computing each switch on its current pair. This sorts the omissions. Reversing the order and using the same switch transcript inverts the permutation. The designated slots for $q=4,a=2,e=1$ are 0 for zero and 3 for one. The middle two entries are clear of any colour occurring at most once. Both colours overflow when each occurs twice. The native model checks order, loss of routing information, the tied case and the infeasible joint case of a tie and a three-to-one split. [Route.lean](Route.lean) checks the pair theorem for arbitrary indexed gates, the four-slot stage equations, and the count implication used for exclusion. [verify.py](verify.py) checks slot permutations and both directions on every row. It tests exact whole-group capacity on 216 parameter triples at $a=2,q=4,e=1$ by exhausting all count sequences through four groups.

### The exact shared-product price of the four sorted values

Use [the original bank](../../../Algorithm.lean) with four input coordinates and one, XOR free, each product charged once. Let
$$
 p=a\oplus((a\oplus b)(a\oplus c)),\qquad h=d(a\oplus b\oplus c).
$$
Then $L=a\oplus b\oplus c\oplus d$, $M=p\oplus h$, $U=ph$ are the three bits of the population count from low to high. A fourth product gives $Z=LM$. The sorted values are $U,Z\oplus U,M\oplus U,L\oplus M\oplus Z\oplus U$. These identities use the fact that population is at most four. The equivalence with the comparator circuit is checked in the native language and Lean.

Four products are necessary for these simultaneous values. Their affine span together with inputs contains $M,Z,U$. These are the elementary symmetric functions of degrees two, three and four, respectively, as can be checked at each population by reducing binomial coefficients modulo two. Their distinct degrees give independence modulo affine functions. A three-product bank would have to yield exactly these three dimensions modulo affine functions, so its first product must be non-affine and, by degree at most two, equal to $M$ plus an affine function. But the six quadratic coefficients in a product of affine forms are the pairwise determinants of the four two-bit columns of their linear parts. They cannot all be one, since that would require four distinct nonzero columns in a three-element set. This determinant fact is [checked in Lean](Route.lean), the native single-product build for $M$ is refuted, and the Python check independently enumerates the 1,152 Boolean functions available with at most one product. This proves the claimed minimum for sorted values. Routing the origins, evaluating $A$ and constructing ordinary serialized circuits are separate tasks. The four-output minimum does not pay for a stored switch history.

## 4. Disclosed source controls

Use $n=10,k=3$ at the square-root scale and $\mathbb F_4$ prefix coordinates $(ab,uv)$ followed by six suffix bits. The 64 suffixes of each prefix form one restriction. A hole puts colour one at suffix $000000$ only, and all other tapes emit colour zero. A wrapper reads the first enabled tape at the all-zero suffix and excludes its opposite, falling back to an original solver when this tape is blank. Thus every hole causes a leak of zero and every other block gives a legal exclusion of one. No general solver needs to be supplied to run these always-enabled examples.

* Single. A hole has $u=ab$ using Boolean product and $v=b$. There is one per group.
* Double. For $b=1$ put $u=a,v=1$. For $b=0$ put $a=u=0$ and allow both $v$ values. Two holes share group 00 and there are none in group 10.

Each circuit has four exceptional tapes among 1,024. Single moves every leak to slot 00. Double leaves one in slot 01. This is a counterexample for zero allowed exceptions at this fixed grouping, with no claim that all feature tests or other groupings fail. Both sets have four points, and these finite examples by themselves do not defeat a general polynomial exception allowance.

| Case | AND | NOT | Source bits | Variables | Clauses | CNF bits |
|---|---:|---:|---:|---:|---:|---:|
| Single | 14 | 16 | 332 | 43 | 79 | 1473 |
| Single restriction | 14 | 16 | 330 | 39 | 79 | 1473 |
| Double | 14 | 17 | 339 | 44 | 81 | 1507 |
| Double restriction | 14 | 17 | 337 | 40 | 81 | 1507 |

The [source data](fixtures.json) include both gate streams, all 32 literal restrictions, their tagged CNFs, every complete gate model and both routing permutations. The [original encoder](../../replace/examples.py) is used with its actual answer wire substituted in the stream and both equivalence clauses. The checker parses both streams, checks every gate evaluation and rejects every model with only its prefix flipped. As the topological equations uniquely fix the gate values, the counts are exact. Mixed restrictions have 63 models at prefix zero and one at prefix one. Their mathematical Force is free even if their prevalence is clear. Pure restrictions have 64 models at prefix zero.

## 5. Rebuild and scope

From this directory use the [pinned CLI and kernel](../../../native/README.md#reproduction-and-limits), Lean 4.36.0 and the [StandardReplay dependencies](../../../standard/README.md#unedited-native-certificates) on the outer Lean path.

~~~sh
set -eo pipefail
python3 -IB verify.py /path/to/obelisk-lang --kernel /path/to/isolated/dictionary | diff -u verify.log -
~~~

The [log](verify.log) includes source and binary hashes. The [shared driver](../../../native/replay.py) checks 44 native judgments and all 44 individual reversals. Isolated certification exits 2 for the absent unused StandardComplexity import. Removing only that import gives the [isolated proof](Buckets.cert.lean). The outer replay checks the [unedited export](Buckets.raw.lean) at exit 0 with [44 dependency reports](Buckets.lean.log). The ten [handwritten dependency reports](Route.lean.log) are separate. The quota, complexity, cost lower bound and protocol arguments are written deductions as described above. No change to the language or its rules is required.
