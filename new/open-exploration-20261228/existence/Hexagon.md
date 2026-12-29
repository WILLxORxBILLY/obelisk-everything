# Which differences does a moving ring have to keep?

[Source and prior theorem](../../../3-studies/otherness/invariant-crosscheck/extinction/README.md) · [Archived Lean](../../../3-studies/otherness/invariant-crosscheck/extinction/Extinction.lean) · [New proof](Hexagon.lean) · [Independent enumeration](Hexagon.py) · [Force and recovery](Pair.obl)

## The same law on all six sites

Take the archived guarded port model with three different values a,b,c and d = S(a,b)c. The X row uses a,b and the Y row c,d. At index i exchange that site's value using as controls the two *other* indices of the opposite row. By the fourth-port law the value switches precisely when its controls disagree. These are the six neighbors of a ring in order X₀ Y₂ X₁ Y₀ X₂ Y₁. Only site values persist. A column means the pair (Xᵢ,Yᵢ) at opposite sites. It is a mathematical comparison of internal values, with no column register.

Use the two schedules of the archive. C reads all old values. R updates the X sites first and lets Y use the new X values. **We allow either complete round each time.** This mixed choice is a hypothesis. The archive already shows that C twice freezes every input and R three times returns it. Neither schedule is inferred to occur.

For each row encode the comparisons of site 0 to sites 1 and 2 as two bits, respectively x and y. The switch decisions at sites 0 and 1 disagree precisely if the opposite values at 0 and 1 disagree, since both compare with site 2. Likewise for the other comparison. Hence, writing + for XOR,

    C(x,y) = (x+y,x+y)        R(x,y) = (x+y,x).

Each row's raw parity is preserved since the three neighbor differences sum to zero. Its parity and comparisons together recover the raw row. On the orbit of a fixed start, comparisons thus suffice even for literal equality. A nonzero pair always changes under both schedules. The four raw states with two uniform rows never change under either.

## A distinction between actual parts

**If exactly two columns agree and the third differs, every infinite succession of genuine changes preserves exactly which column is different.** The same holds from any later instant at which there are just two column values.

Indeed, two column values mean precisely that for one nonzero two-bit vector z the state is in the following list.

| Now | R | C |
|---|---|---|
| (z,0) | (z,z) | (z,z) |
| (z,z) | (0,z) | (0,0) |
| (0,z) | (z,0) | (z,z) |

The bits of z say which columns differ from column 0. Every nonzero result has the *same z*. Taking C on the middle line really changes the ring, merges all columns and leaves no possible further change. R forever works from every line. Erasure is permitted, irreversible and incompatible with continued activity. The unequal row can migrate. Requiring a particular row to keep the difference would be too strong.

Start instead with three different columns. Then x,y are independent. The three possible times for the first C, after 0,1,2 rotations, give z = x+y,y,x respectively. These are all three choices. Thus **each named pair of columns can merge on some continuing run, yet after the first merge no continuing run can merge another pair**. The equalities among the actual columns determine what has become indispensable. Nothing requires taking C in the first place.

## A distinction between experiments

Here both schedules are total, even on frozen states. For a deliberately weak test of separation, look only at whether a round actually changes the state. This is a derived predicate on the dynamics. No feedback wire is added to the model. Say two endpoints differ in future behavior if at some common suffix their movement answers differ. All words below are in execution order.

**At every start, the ability to keep moving forever is equivalent to future separation of C and RCR.** The endpoints are

    C    → (x+y,x+y)
    RCR  → (0,y).

If exactly one endpoint is nonzero, their next movement answers differ. If both are nonzero, a common C freezes the first and leaves the second at (y,y), so the following movement answers differ. Both endpoints are zero precisely when x=y=0. From there every test agrees and nothing moves. R forever witnesses the other direction. This also proves separation in the stronger actual column record. Either test can itself end activity on some live starts.

For a variant in which **every step in both experiments changes the ring from every live start**, use R versus RC. Put t = R(s). If C(t) is frozen the two endpoints differ immediately. Otherwise test after another C, since C(t) moves and C²(t) is frozen. To keep both endpoints viable too, R and RR always have distinct actual columns on live starts. Only observing movement can miss this latter difference when all three columns differ.

[Lean](Hexagon.lean) proves the reduction from switch bits, existence of an infinite changing path iff nonzero, the two-reading C versus RCR test, and column preservation along every infinite changing path from at most two column values. The guarded-port justification uses the archived gate lemma. [Pair.obl](Pair.obl) evaluates the 16 comparison inputs. Either timing of the test alone fails to recover activity (collisions 0/1, 0/4). The disjunction recovers it exactly. The parallel result loses a named column comparison (0/10), yet losing it while remaining active requires three distinct starting columns.

## All experiments, classified

Start with three different columns. A word induces a two by two binary matrix on the row pair. Exactly 13 matrices occur. There are the three powers of R, the zero C², and nine rank-one matrices Rⁱ C Rʲ. Indeed R cycles the three lines of the binary plane. Varying the two powers independently chooses the image and kernel of C, and over two elements this determines a rank-one map. Every product involving C is singular. Distinct matrices give different results on the independent initial rows.

Every reachable nonzero result can occur on a continuing run, by following it with R forever. In particular we can reach every rank-one input (u₁z,u₂z) with u,z nonzero. A pair of matrices M,N remains distinct on **every** such run exactly when M+N is invertible. For a nonzero kernel vector u, choose such an input. Conversely an invertible difference cannot kill a nonzero input. The full column record therefore has 33 compulsory pairs among 78.

* Zero separates permanently from the three units. The units separate pairwise since neither nonidentity rotation fixes a nonzero vector.
* A unit U separates permanently from exactly three rank-one maps A. For U⁻¹A the image must equal the kernel, since otherwise the nonzero image vector is fixed.
* Two rank-one maps must have different images and different kernels. That gives 9 × 4 / 2 = 18 unordered pairs.

The movement observation alone gives five future classes. The frozen state, three rank-one orientations and the class of independent rows suffice by the formulas for C,R. They are distinguishable since exactly one of C, RC, RRC freezes a given rank-one orientation, and none freezes independent rows. At a rank-one input all distinct output orientations are distinguished even by this view. At an independent input only the three unit pairs among the 33 can be lost. A unit and a singular map have different ranks there, and permanently separated rank-one maps have different images. Thus 30 pairs survive among the 66 pairs of transformations distinguishable at the initial input by movement futures.

**There is no nonconstant report of which of all 13 transformations was used recoverable at every live prefix**, even allowing a different decoder at each prefix and using the full current column record. Each rank-one map agrees with zero on some live input. Each unit agrees with some rank-one map on some live input, by matching its action on a single nonzero vector. Any such report must be constant along all these equalities. This concerns identification of the applied experiment. The preceding three-valued answer about *which column differs* concerns the state and does persist once defined. See [earlier report criterion](../obligations/README.md).

[Enumeration](Hexagon.py) starts at all 64 raw configurations, closes their transformations, minimizes movement futures and counts the complete sets of mutually separated tests. The maximum size is four under either view. A rank-one input permits at most four output orientations including zero, and the identity together with the three rank-one maps each having image equal to its own kernel attains four.
