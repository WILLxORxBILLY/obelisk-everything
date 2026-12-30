# What an optimal finite cap would force

[December 21 G00557](../../PROVENANCE.md#what-the-transfer-actually-says) · [Profile](../CAP.md) · [One-bit lists](../LISTS.md) · [Program semantics](../../ALGORITHM.md)

**Conditional theorem on the actual CNF promise.** Suppose the *minimum* ambiguity cap is finite and $c>1$. One fixed joint panel on two independently supplied formula blocks then has a striking property. There is an infinite sequence of levels, each containing formulas for $c$ prescribed different answers. Between two levels, in either input order, the record distinguishes **all choices at the earlier level and none at the later level**. This implies a cost obstruction even when the raw output width is unrestricted.

The levels are mathematical witnesses. There is no bound on how long their encodings must be and no requirement that the panel receive their level indices. No new observation or transition rule is assumed.

## 2. From arbitrary suffix lengths to a uniform list panel

Fix a width $k$ with $2^k>c$. By [the profile theorem](../CAP.md), some panel $Q$ has at most $c$ answers per record at width $k$. Write $w$ for its number of Boolean outputs. The following fixed panel $P$ acts on an ordered tuple of **$c$ independent one-bit formulas**.

1. Increase each declared variable count to the maximum within **that tuple**, with the additional suffix variables unused. This preserves every old assignment and contributes $2^{u-l}$ extensions when the suffix grows from $l$ to $u$. In particular it preserves the unique extendible first bit.
2. Conjoin the resulting copies on disjoint variables, moving their $c$ distinguished bits first. Repetitions of a formula receive disjoint copies as well.
3. Apply the fixed [recodings](../Wrap.lean) to that prefix for every map from $c$ bits to $k$ bits, and collect all $Q$ replies. If $c+1$ different words shared one tuple record, some map would be injective on them. This contradicts the bound on $Q$.

For a list of $m$ independent formulas take $D$ to be all $m^c$ ordered tuple readings of $P$, with repetition. If $c+1$ answer vectors survived on one record, at most $c$ columns would distinguish them, by [Separate.project](../Separate.lean). Padding with repeated positions gives a violating tuple. Thus **the same panel bounds all positive list lengths**. Even the set of vectors whose every tuple belongs to the corresponding local answer support has size at most $c$, by exactly the same column argument. This latter set may overestimate the true support. The argument is a cardinality bound.

[Independent.lean](Independent.lean) proves the assignment, padding and unrestricted-list statements. In particular it removes the earlier common suffix-size condition. Computing a single maximum over the entire list and passing it to all tuples could leak information between disjoint groups, so the scope of the maximum matters.

## 3. Saturation with every finite collection of contexts

Fix $b$ with $2^b\ge c$ and choose any distinct $b$-bit words $v_1,\ldots,v_c$. For two width-$b$ promised inputs $x,y$, project each into $b$ separate one-bit formulas as in [LISTS](../LISTS.md), and apply $D$ to their concatenation. Call the resulting fixed finite panel $H(x,y)$. The answer vector is exactly $(Y(x),Y(y))$. One record can contain at most $c$ such pairs. The same proof works for **any** polynomial-time finite panel on such pairs with this cap.

For every finite set $S$ of old formulas the following is a single finite panel on a new formula $z$:

$$
  (H(a,z),H(z,a))_{a\in S}.
$$

The old encodings are constants. At fixed $S$ this is polynomial time in the new input. By the prescribed-list theorem, some record admits $c$ choices of $z$, one for each $v_j$. Thus the choices agree on *all* these tests. One can include any further fixed finite observations, including checks against a finite list of short encodings. In that way witnesses may be required to escape any given length bound. They need not have equal lengths.

Start with no old formulas and repeat using all earlier levels as $S$. Write $X_{ij}$ for choice $j$ at level $i$. For $i<t$ and fixed $j$, the $c$ records $H(X_{ij},X_{tu})$ coincide as $u$ varies. They already account for the distinct pairs $(v_j,v_u)$, exhausting the cap. Changing $j$ must therefore change the record. In symbols,

$$
 H(X_{ij},X_{tu})=H(X_{ih},X_{tv})\quad\Longleftrightarrow\quad j=h .
$$

Interchanging the argument slots gives the same rule. This does not assert that records coincide across different pairs of levels. Each finite set of anchors is simultaneously defeated at a later level. No single finite set of constants selected in advance is privileged.

[Order.lean](Order.lean) proves `step`, `sequence`, `earlier` and `triangle`. [Bridge.lean](Bridge.lean) proves `unpack`, `tight` and `obstruction` for the actual constructed panel. As in the earlier Lean files, positive word and tuple sizes are indexed by their predecessor. The exact hypothesis `Allows` says that the displayed sections belong to the class. The finite-composition argument for ordinary polynomial time is by hand. The two slot orders follow by the same theorem applied to the transpose.

## 4. The triangular matrix and shared cost

Fix two distinct choices $a,d$, and put $x_i=X_{2i,a}$, $x'_i=X_{2i,d}$ and $y_j=X_{2j+1,a}$. Then

$$
 [H(x_i,y_j)\ne H(x'_i,y_j)]=[i\le j].
$$

The matrix uses the **whole** record comparison. For the raw Boolean questions, at every diagonal entry at least one bit differs. Some one fixed bit witnesses infinitely many diagonal entries. On the corresponding subsequence its row differences are triangular with nonzero diagonal, since all bits agree below the diagonal. Therefore some single question has arbitrarily high matrix rank over every field. The entries at issue are ordinary zero and one, so the same subsequence works over all fields. The bit extraction and rank deduction are by hand.

Here is a direct charge in the original shared-product model. On the first $N$ rows and columns, start with raw wires whose XOR difference between any two columns is constant down the rows. This includes separate encodings in two independently padded slots and even arbitrary features computed on each side separately. Any mixing prior to the bank must be accounted for. Choose one reference row. For each column record the two gate inputs at the reference row before each of $s$ paid changes.

* If two columns have the same $2s$ bits, at each gate both factors agree down the two columns. Indeed their XOR differences were constant down the rows by induction, and zero at the reference row. The new product agrees everywhere. Free affine combinations continue to have row-independent differences. Therefore the final columns induce the **same equality partition of rows**, even if offset by different output masks.
* The triangle requires $N$ different such row partitions. Hence producing the actual transcript wires requires $N\le 2^{2s}$, with **no width term**.
* If $H$ is instead obtained through an arbitrary free decoder of $w'$ exposed wires, also record those $w'$ values at the reference row. Now matching summaries imply identical whole columns before decoding. Thus $N\le2^{2s+w'}$. The stronger bound above cannot be applied to decoded answers. Revealing the raw slots and decoding by a finite table always works at zero changes if width is allowed to grow sufficiently.

[Messages.lean](Messages.lean) proves `summaries`, `exposed`, `messages` and `price` directly from `Can`. The first bound uses actual wire equality, so any injective relabelling of the transcript works. These are necessary costs on the displayed grids. The size of the longest inputs required for an $N$-grid is uncontrolled. In particular even a simple comparison of ordinary lengths can carry an order of arbitrary size.

## 5. Sizes and uniformity

Use the [atlas encoding](scale/README.md). For any CNF let $V,k,C,L$ denote its variable count, prefix width, clause count and literal count. Let $\ell_j$ be its clause lengths. Its exact bit size is
$$
 g(V)+g(k)+g(C+1)+\sum_j g(\ell_j+1)+L(1+\lceil\log_2 V\rceil),
 \qquad g(u)=2\lfloor\log_2 u\rfloor+1 .
$$
Use the self-delimiting fields consecutively for fixed-size tuples. A variable-length list can start with $g(m)$ bits for $m$. Its total bit size is that header plus the sum of the component sizes.

* Projecting a width-$b$ input by [Wrap](../Wrap.lean) gives each one-bit copy $V+1$ variables, $C+2^b$ clauses and $L+(b+1)2^b$ literals. Each extra clause has length $b+1$. Here $b$ is fixed. The formula with the exponential chart from the width theorem is never needed for this inference.
* For a tuple of one-bit inputs with suffix sizes $l_i$, take $u=\max_i l_i$. The packed formula has $c(1+u)$ variables. The recoded input to $Q$ has $V'=k+c(1+u)$, $C'=\sum C_i+k2^c$, $L'=\sum L_i+(c+1)k2^c$. Keep all old clause lengths and append $k2^c$ lengths of $c+1$. The bit formula above gives the exact new cost, including changes in index width. Declared unused positions require no scan of the domain of indices.
* The number of maps is $M=2^{k2^c}$. The raw tuple reply has $Mw$ bits. The uncompressed list transcript has $m^cMw$ bits. As $m$ varies this is a polynomial with fixed exponent $c$ once the witnessing panel, $c$ and $k$ are fixed. The family of finite context tests in section 3 grows with its constants. Its members are polynomial separately. The proof supplies no uniform bound for finding the next level and no efficient synthesis of an optimal panel.
* For an actual fixed input layout, if a particular implementation of the $j$-th panel invocation uses $s_j$ products, copying those invocations gives an upper bound of $\sum_j s_j$ plus any charged parsing and transformation costs. When the layouts and all index rewrites are fixed, the raw transformed signs are copies or constants. Variable-length selection and parsing do not come for free. Sharing can reduce the sum. Neither the number of queries nor the runtime exponent specifies an exact minimum shared cost.

The optimality premise is essential to the saturation proof. A panel with a loose bound $C>c$ need not exhaust its capacity on the $c$ witnesses. For $c=1$ the record determines its word and a fixed lookup suffices at fixed width. For $c>1$ no deterministic decoder of the same saturated record can choose the true word on all its inputs. An additional finite collection of fixed polynomial-time tests, including a fixed adaptive polynomial computation returning finitely many bits, is itself another panel in the prescribed-list argument. What remains open is the existence of such an intermediate optimum on the actual promise.
