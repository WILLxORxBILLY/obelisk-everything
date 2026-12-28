# Recover the boundary using one comparison

[Interactive reconstruction](index.html#order) · [Kernel checks](strict.txt) · [Lean](FirstRecord.lean) · [Independent checks](checks.txt)

## The input

On one meridian take every strict exterior cell and strict interior partner in the common two-lift range on a linearly ordered menu of at least two positive depths at most 1. This can be a finite selection or the entire interval. Only the field roles and this one cross-field bit are retained

$$C(p,q)=[q.r<p.r\ \land\ q.h<p.h],$$

where $p$ is exterior and $q$ interior. It uses only coordinate order in [the native model](../../../core/Obelisk/Primitives.lean). There is no issued answer. Erase the boundary points, coordinates, projections and pairing between the fields. The comparison is a relation definable before erasure. One cannot recover it from two arbitrary disjoint sets with a third set called their boundary. Independent permutations of the two sets preserve that bare description.

**Result.** The bit table determines the whole ordered menu up to reversal and the pair represented by every site. On the entire native positive interval the upper endpoint is the only extremal mark, so even the reversal ambiguity disappears once the convention of a greatest mark is fixed. Numerical depths remain free up to increasing reparametrization. Recovering endpoints gives the two projection maps, with their names interchanged under order reversal.

For the proof alone name the marks $a<b$, $c<d$. The two sites have coordinates $(b,1-a)$ and $(c,1-d)$ in the meridian. Thus $C$ means $a<d$ and $c<b$. Call the corresponding ordered endpoint pairs intervals. Overlap here means sharing a **nondegenerate subinterval**. It works on discrete orders even when there is no mark strictly between two consecutive marks. The formula is `strict_bit`.

## Recover inclusion and the forgotten pairing

Order rows by inclusion of their sets of positive columns, and do the same on the other side. This is exactly interval inclusion. If $I=[a,b]$ fails to lie inside $J=[c,d]$, either $a<c$ or $b>d$. In the first case the witness $[a,\min(b,c)]$ overlaps $I$ and misses $J$. In the second use $[\max(a,d),b]$. The other implication follows from containment. See `split_witness` and `compare_rows`.

A column contains the interval of a given row precisely when it meets **every row below it**, meaning every subrow of the given row, including itself. The same witness proves the converse (`compare_fields`). The least such column is its unique partner. This establishes the pairing without presupposing an identification of the two lists.

## A direct finite decoder

In a finite $n$-mark menu the minimal rows are the $g=n-1$ gaps between consecutive marks. Two minimal rows are neighbors exactly when a row contains just those two minimal rows. This is a path. Walk it in either direction and add one endpoint at each end. If there is just one gap, give it its two ends. Every site is determined by the run of gaps below it. Its first and last cuts are its marks.

This gives an explicit transition graph from the two fields. It needs the full menu. On the entire dense interval no smallest gaps exist. A finite resolution is an added choice, and the following construction avoids that choice.

## A decoder also valid for the continuum

Use the pairing to write both roles as one set of intervals. Recover shared endpoints by two tests.

* For $I\subseteq J$, the set of intervals between them is a chain iff they share an endpoint. If both ends have room, expanding only the left and expanding only the right give incomparable intervals. If one end agrees, all intermediate intervals are ordered by their free end. This includes equality.
* For intervals with no strict overlap, they share an endpoint iff the union of their two neighborhoods is itself the neighborhood of a row. If they touch, take the spanning interval. If they leave a gap, any representing interval would contain both and hence overlap that gap, contradicting the claimed union.

This complete criterion is `decode_ends` in Lean, using `nested_end` and `union_end`. It recovers the [shared-setpoint relation](Reconstruction.md). For any menu of at least five marks its maximal complete rectangles with at least four rows and columns recover all marks. For distinct marks $a,b,c$, the mark $b$ lies between $a,c$ exactly when the site on $a,b$ is contained in the site on $a,c$. Betweenness determines order up to reversal. Choose the direction of one pair, sort other marks by which of the three regions of that pair they occupy, then use betweenness with a fixed endpoint to compare within each region. This also handles orders with gaps or no endpoints.

On $(0,1]$ the unique mark that lies between no two others is 1. It is already singled out by the comparison. Every other mark can be moved by an increasing bijection fixing 1, for example a piecewise linear map taking one chosen interior mark to another. This is a **structurally identifiable endpoint** without a memory or clock. There is no identifiable least positive interval.

### Why these two erased descriptions differ

Equality of shared setpoints forgets order. Every permutation of marks preserves it. The strict comparison retains order up to reversal. With five marks both tables have 70 positive entries out of 100. Only the ordered table contains the four minimal gaps. At four marks the ordered table still gives a path even though the shared-setpoint table has 30 minimum explanations. These are distinct restrictions of the same native data.

Replacing both strict inequalities by weak inequalities merges $[1,3]$ and $[2,3]$ on a finite menu indexed $1,\ldots,n$ with $n\ge3$. Every column has upper index at least two. At five marks this leaves five distinct rows among ten. The strict table has all ten. The [kernel receipts](strict.txt) use the same 20 actual sites for both. The [independent decoder](check.py) starts from separately permuted tables at every size from two through twelve and verifies both the path algorithm and the chain and union criteria.

## What kind of classical record is forced?

Now add the quantum implementation choice. One field prepares states $\rho_I$ and the other supplies effects $F_J$ on one complex space. Use $p_{IJ}=\operatorname{tr}(\rho_I F_J)$. Require positive probability exactly on $C$, and certainty on matched inputs. The path of gaps is already reconstructed.

1. **Perfect distinctions.** On gaps the acceptance matrix is the identity. Each matched effect acts as identity on its preparation support and annihilates the other gap supports. These supports are mutually orthogonal in any dimension. Thus a single measurement distinguishing all gap alternatives exists, whether or not performed. The least dimension is at least $g$. On a dense interval arbitrarily long lists of disjoint gaps between selected marks exclude any finite dimension for this exact task.
2. **At dimension $g$.** The gap states and tests are exactly a rank-one orthogonal basis and its projectors. For a longer interval both its state and its effect live inside its run of gaps, since all other gap tests and inputs give zero. Every constituent gap has positive diagonal weight on each.
3. **Reciprocity forces coherence.** Impose only $p_{iI}=p_{Ii}$ for gaps $i$ and all intervals $I$. Then $\operatorname{tr}F_I=\sum_i p_{iI}=\sum_i p_{Ii}=1$. Matched certainty makes $F_I$ equal to the identity on the support of $\rho_I$. Consequently both are the same pure projector. Every gap amplitude in that interval is nonzero. In particular the interval spanning two neighboring gaps must contain their relative phase. Its projector fails to commute with either gap projector. This is forced even for unequal amplitudes. A device diagonal in the gap basis cannot do this at dimension $g$ when $g\ge2$.
4. **Attainment and a rival.** Write $s(I)$ for the number of gaps in $I$ and $h(I,J)$ for the size of their shared run. Use equal positive amplitudes on the run and test the same ray. This attains $g$ with $p_{IJ}=h(I,J)^2/(s(I)s(J))$. A diagonal rival prepares a uniform mixture and tests membership in the run. Its law $h(I,J)/s(I)$ has the same support and matched certainty. For AB against AC and the reverse, the reciprocal device gives $1/2,1/2$ and the diagonal one gives $1,1/2$. Both are [native computations](strict.txt). Field exchange is an available symmetry. Requiring the probabilities to respect it is an extra physical condition.

A weaker condition than pointwise reciprocity suffices. The total of all interval-test acceptances on all gap inputs is $\sum_I\operatorname{tr}F_I\ge\binom n2$. At the minimum every trace is one and the same purity argument applies. The reciprocal construction attains the minimum. Thus one can also derive reciprocity from the stated aggregate optimization.

## When exact future answers rule out a classical copy

In the calibrated minimum-dimensional reciprocal model, an exact constraint on the first record follows even when tested only on this preparation table. Take any family of longer intervals whose tests are to stay available, together with all gap tests. Join the gaps of each required interval into a connected group. Merge groups when they overlap. Isolated gaps are singleton groups.

**Exact statement.** Suppose a quantum instrument with classical flags and finite quantum memory encodes the input before the required test is chosen. The decoder sees only this output. It must reproduce the original probabilities on the gap preparations and each chosen test’s own matched preparation. Then the sharpest possible classical label is the connected group. The least quantum dimension per flag, with enough labels, is the largest group size. This statement compares a record with the future tests it preserves. It never requires that a flag be issued in nature.

**Proof.** Pull each decoded effect back to the original input space. Its trace is already fixed by the sum of its probabilities on the orthogonal gap inputs, hence is one by reciprocity. Its acceptance of its own pure preparation is one. Positivity forces the pulled-back effect to be the original rank-one projector. These finitely many numbers therefore certify exactness on arbitrary quantum inputs. There is no additional tomography assumption.

Let $K_{fa}$ be the encoder Kraus operators for classical flag $f$ and let $Q_f$ be the decoder effect for a given projector $P$. The equality $\sum_{fa} K_{fa}^*Q_f K_{fa}=P$ implies $Q_f K_{fa}=K_{fa}P$. Indeed the complementary positive terms vanish on the range of $P$, and the positive terms themselves vanish on its kernel. Thus each flag effect $E_f=\sum_a K_{fa}^*K_{fa}$ commutes with $P$. This is the [instrument argument](../record-future/Instrument.md) applied after the finite probability test above.

Commutation with all gap projectors makes $E_f$ diagonal. For a protected ray with amplitudes $z_i$, commutation reads

$$
((E_f)_{ii}-(E_f)_{jj})z_i\overline{z_j}=0.
$$

Every gap in its run has nonzero amplitude. Hence every flag has equal probability throughout each connected group. The label distribution can depend only on the group, even on superposed inputs. Any flag used on one member is used on the entire group, whose gap alternatives must have orthogonal output supports in that flag. This proves the dimension bound. Conversely project onto groups, store the group name, and preserve each group isometrically. This keeps every required test exactly and attains both claims.

If every neighboring two-gap test is required, **no classical flag can contain any information about the input**. Even a random flag produced from an ancillary device has input-independent probabilities. The original $g$ quantum dimensions are necessary. Equivalently, the product of one gap projector, a neighboring interval projector and the other gap projector is a nonzero scalar times their matrix unit. Products along the path give all matrix units. The [native calculation](strict.txt) recovers all sixteen at four gaps using equal amplitudes. One longer test covering all gaps suffices for the same obstruction.

[Toggle the protected intervals](index.html#protect). For four gaps there are six longer intervals and 64 choices. The [independent check](checks.txt) computes the dimension of all diagonal operators commuting with each chosen family, compares it with the group count, and verifies that erasing inter-group coherences preserves every selected projector. In 49 cases there is just one group. Only one choice gives two groups of size two. These results concern exact future access in the reciprocal implementation. For the diagonal rival an exact gap copy already preserves its entire table.

## How much survives a record?

Retain perfect access to the $g$ gap alternatives after an arbitrary quantum instrument. Its output is a classical flag and at most **two quantum levels per flag**, with no other accessible system. On another use ask for a phase-sensitive swap between the two gaps of any minimal larger interval. Such a swap is the off-diagonal part of its reciprocal projector, divided by the magnitude of that off-diagonal entry. The path and the existence of that entry follow from the ordered table and the device assumptions. Taking the normalized swap as the question and choosing two levels are additional operational choices.

The earlier [two-level memory result](../record-future/Instrument.md) now gives, for $g\ge2$,

$$
V=\frac{1}{2\cos(\pi/(g+1))}=\frac{1}{2\cos(\pi/n)} .
$$

Here is a direct proof. Let $p_{fi}$ be the probability of flag $f$ given gap $i$. Exact gap recovery makes nonzero output supports for distinct inputs orthogonal in each flag. Hence at most two inputs use a flag. The absolute response of any decoded contraction to an off-diagonal matrix unit $|i\rangle\langle j|$ is bounded by $\sum_f\sqrt{p_{fi}p_{fj}}$. Indeed take a Kraus representation per flag, apply the contraction between the two output vectors for each Kraus operator, and use Cauchy–Schwarz over Kraus indices.

Let $u_i=\sin(i\pi/(g+1))$ for $1\le i\le g$ and put $u_0=u_{g+1}=0$. Then $u_{i-1}+u_{i+1}=\lambda u_i$ for $\lambda=2\cos(\pi/(g+1))$. Weight each required overlap by $u_i u_{i+1}$. A flag contributes at most half its weighted squared mass $\sum_i u_i^2 p_{fi}/2$ because it serves at most one edge. The total edge weight is $\lambda\sum_i u_i^2/2$. Thus the common contrast is at most $1/\lambda$.

Attain it with one flag per edge $ij$ and probabilities $p_{ij,i}=u_j/(\lambda u_i)$ at its first endpoint and $p_{ij,j}=u_i/(\lambda u_j)$ at its second. One Kraus operator per flag sends these inputs to orthogonal qubit states weighted by the positive square roots of their probabilities. Their squared weights sum to one at each input. Decode the requested swap with its prescribed phase on its flag and zero elsewhere. Every edge retains exactly $1/\lambda$. Fewer than $g-1$ flags force a missed edge and zero worst contrast.

At five marks there are four gaps. Write $v=(\sqrt5-1)/2$. The three flags have probability rows $(1,v^2,0,0)$, $(0,v,v,0)$, $(0,0,v^2,1)$. Each gap is retained perfectly. All three interference contrasts are $v$ because $v^2+v=1$. [Exact arithmetic](checks.txt). A perfect additional classical copy of the exact gap in each branch would remove all of this contrast. Neither the ability to distinguish gap states nor the optimal instrument forces that copying event to occur.
