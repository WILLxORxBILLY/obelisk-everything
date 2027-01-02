# Exact online compilation from partial linear information

**Update.** [Dimension theorem](DIMENSION.md) closes the descending checkpoint gap at every width and gives a sharp rank-dependent stabilization theorem for the general public menu. The earlier sufficient conditions below remain valid.

[One hidden bit](PATTERN.md) · [Historical application](PATTERN-BANK.md) · [Public solver](pattern.py) · [Menu solver](hidden.py) · [Actor compiler](lift_policy.py)

**Theorem.** Fix m≥1, a finite public menu of binary relation patterns for m ordered questions and their fixed sensor, and a common calendar of disclosures. The exact deterministic minimax turn price and a winning policy can be computed in 2^O(m²) times a polynomial in the menu input size and ambient dimension n. For every n≥2m the price is the same, assuming all templates fit. A budget of 2C turns can be tested in at most C+1 dimensions for every relevant C≥m+1. If every pattern is non-affine, C dimensions suffice. These are upper bounds on the dimension needed to solve the game. Physical execution still uses the given bank.

## Public information

A template is a list of abstract nonzero rows a₀,…,aₘ with a₀ the sensor. Append aₘ₊₁=a₀. Assume neighboring rows differ, including endpoints. Nonconsecutive repetitions are allowed. A legal realization is any injective linear placement of their span into the n-bit row space taking a₀ to b, the known sensor. Thus a template fixes exactly the XOR dependencies, including their absence. The controller sees the actual row masks at their release slots and is promised membership in the menu. It learns neither a template name nor any hidden input value. Release is no later than the corresponding deadline. If a single template is public, [pattern.py](pattern.py) also allows announcement of arbitrary linear combinations from its span provided each due row is inferable by then.

Actions are deterministic functions of revealed public information. Each deadline requires a clean frame F with bᵀF the due row, on the entire input cube, and the final frame must be I. Same contract as [ORDER](ORDER.md). The adversary can postpone choosing the placement because every retained partial placement extends. A controller's deterministic play therefore has a fixed legal witness for its worst case. In the menu game only templates consistent with the entire public history survive. A revelation giving a dependent row selects its exact coefficient vector on the earlier independent disclosures. A new independent row selects the common next generator for every surviving template in which the row is new. These cases are distinguishable and exhaustive.

There are k=m+1 changes. The frame metric gives the cost of a change F→G as 2 rank(G−F). A rank budget C is therefore half a turn budget. Separate trips give C≤2m. Moves attempted before a disclosure with no intervening required read can be deferred until after it, preserving every boundary and never raising cost by the triangle inequality. Even if intermediate work leaves the clean plane, its rank lower bound still applies between the required frames.

## A finite state from pairings

For a transition with nonzero row difference d, write its rank-c change as

    Δ = v dᵀ + Σⱼ wⱼ eⱼᵀ,       b·v=1,   b·wⱼ=0.

Choose v and c−1 other columns as a basis of the image adapted to b. Then d and the extra rows eⱼ are independent as well. Conversely every such paired list gives precisely rank c. The rows eⱼ represent paid changes that do not directly change the sensor's question.

Store an ordered basis X of the span of b, disclosed rows and extra rows so far. Store an ordered basis Y of all update columns so far. Use matrix conventions X with x rows and Y with y columns. Store only

* P=XY, the x-by-y evaluation table,
* the y-by-x matrix H such that the current frame is I+YHX,
* K, coordinates in X of the greedily selected independent disclosure basis, starting with b,
* the public history class, slot and remaining budget.

An update appends independent basis elements as needed and adds outer products of their coordinates to H, padding prior coefficients with zeros. Invertibility is equivalent to invertibility of I+HP on the update span since the induced map on its quotient is identity. Rank to return home is exactly rank H.

**Realization lemma.** Such an ordered row-column pair with table P exists exactly when

    x + y − rank P ≤ n.

The row map X is onto and its kernel has dimension n−x. The y-dimensional column space meets that kernel in y−rank P dimensions. This proves necessity. Conversely fix X as the first x coordinate functionals, put P in the first x rows of Y and complete Y to column rank y using the remaining coordinates. Moreover, any two pairs with the same table and dimensions differ by an invertible change of ambient coordinates. Match the labeled columns first. This identifies their intersections with the kernels of X. Extend by bases of the two kernels, then match lifts of a basis complementary to the column evaluations in the x-bit output space. The resulting change of basis preserves all labels. Thus every feasible extension of a table lifts over **any** particular existing realization.

At disclosure enumerate earlier row combinations and one new independent row for each feasible vector of evaluations on Y. Retain precisely the announcements compatible with the earlier independent disclosures and live templates. At an action do the same for columns and any extra rows, with the two independence checks and sensor conditions above. Recurse universally over announcement choices and existentially over controller choices. End by charging rank H. This is a finite game on public information. The realization lemma proves both directions of the recurrence by induction. No restriction to a special family of actors or policies is required. [lift_policy.py](lift_policy.py) solves the table equations for the actual bank, chooses independent representatives and invokes the exact frame factorization to emit F18 actors.

## Why large banks stop affecting the answer

Let r be the template rank and ρ the rank of its cyclic difference rows. Their span is the space of even sums of the rows, so δ=r−ρ is zero or one. The value one occurs precisely when a common hitting direction exists. Write δ* for the largest δ in the menu.

On any completed path, concatenate the rank factorizations above into a column matrix V and row matrix D with c≤C total terms. Exact return implies VD=0 and hence rank V+rank D≤c. Every disclosed question lies in the span of b and rows of D by telescoping. Every announced linear combination does too. When δ=0 even b belongs to the span of D. Thus at the end, and by monotonicity throughout,

    x+y ≤ C+δ ≤ C+δ* = L.

A controller exceeding L cannot win. A controller staying within L can realize all its table choices in dimension L. Care is needed on the opponent's turn. If x+y<L, all one-row extensions occur in dimension L. If x+y=L and y>0 then rank P≥1 because the first update includes a column hitting b. So even an independent announcement that would exceed the bound is physically realizable in dimension L by the realization lemma. Such a branch loses immediately in both games. If y=0 no updates have occurred and X consists of public rows only. A fresh independent announcement at x=L is then impossible because every template has rank at most k≤C. This proves the cap without silently removing any adversary move.

Only budgets C=k,…,2m−1 require a test, since 2m is always feasible by separate trips. Hence the value stabilizes for n≥2m. This does not claim 2m is sharp. The matrix and coordinate data have O(m²) bits. At most O(m) appended objects per move each use O(m) choices of bits. Surviving sets of templates are blocks of the partition by the observed sequence of coefficient labels. At each event there are at most as many such blocks as templates. Processing the menu and storing these blocks adds polynomial factors. This gives the stated time bound including exact Gaussian elimination, with memoization. It is **not** an assertion of polynomial compilation for unbounded m.

## Two inexpensive lower bounds

For a single public template let tᵢ be the first slot in which the revealed span contains aᵢ. Let B be a maximum number of disjoint [tᵢ,i]. Then C≥ρ+B. Indeed the [disclosure proof](CAUSAL.md) still forces B independent image directions. At each selected slot choose the newly inferable row itself as the first new basis element of that disclosure increment. If j selected intervals have ended, the remaining B−j selected innovations are independent modulo the earlier disclosed span, because their first inferability times are strictly increasing. The prior span has dimension at most r−(B−j), and its evaluations on prior columns already have rank ≥j unless the goal was reached. Its intersection with their annihilator therefore has dimension ≤r−B. The adversary can assign the selected row outside that span while killing the previous image columns whenever their rank is below B. Complete the rest of the announced basis arbitrarily. Closure then charges both ranks. Together with the boundary lower bound this gives max(k,ρ+B). This argument uses the *effective* times, including predictions from announced combinations.

A different obstruction appears at C=k. Form the matrix of difference columns d₀,…,dₖ₋₁. Closure forces each coordinate sequence of physical directions to lie in its kernel. Evaluate a kernel basis at the consecutive positions. Mark each position whose evaluation vector is independent of its predecessors. From a marked position until the next mark, every subsequent direction is fixed once that marked update has been selected, since its evaluation is a linear combination of earlier ones. The first position is marked because all ones is a kernel vector.

All questions served in such a segment must be inferable by the segment's first decision. Otherwise take the first still hidden one. Its entering frame F and update direction v are already fixed. The necessary right label F⁻¹v hits the preceding known row. The annihilator of this label contains a vector outside the revealed span, since that span is proper and contains a row hitting the label. Map the unknown question to this vector and extend the embedding. The update becomes singular. Thus a timing violation forces at least two extra turns. This is a necessary test. The dyadic bank's positive result also needs a construction.

## Running it

    python3 pattern.py 3 1 2 3 4
    python3 hidden.py
    python3 lift_policy.py

The first argument to pattern.py is n. The remaining integers are abstract masks starting with the sensor. Optionally append `--release 0 0 1` for the three-request example. Code uses zero-based slots. The current game interface assumes adjacent distinct obligations. In a public template merge equal adjacent observations only if the original disclosure times and individual observation obligations are preserved. In a menu, keep the common event model. The finite solver is intended for modest patterns. The six-prime policies use a separate exact upper certificate to avoid enumerating a large general game tree.
