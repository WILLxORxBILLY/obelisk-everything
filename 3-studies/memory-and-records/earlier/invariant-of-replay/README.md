# The invariant of a pair of histories

[Start with the parity cube](cut.html) · [Move two histories](index.html) · [Return test](root.html) · [Four-question test](depth.html) · [Calibration](calibration.html) · [Hidden answers](lift.html)

**Count each question modulo two. Remove every combination of parity differences that equal observable futures already force you to ignore. What remains is exactly what persistent binary comparisons can distinguish.**

This construction works even in an instrument that can never return. It gives a precise answer to the earlier question about return. **Repeating every word from every reachable point restores the entire observable future if and only if these persistent binary comparisons separate all different observable futures.** Neither result bounds the number of questions or states. Neither assumes reversible updates.

### What is being compared

A deterministic instrument starts in a specified condition. Each named question reads one bit and changes the internal state. A history is a finite word of questions. Concatenation is written $uv$ and the empty history is $\varepsilon$. Write $u\sim v$ if every common continuation produces exactly the same record of adjacent answer changes starting after $u$ and after $v$. This compares changes wholly inside the continuation. The single change across the cut is treated separately below.

The initial condition, ordering, ability to apply common continuations and a well-defined response to each word are inputs. No prior physical identity of two preparations is established here. A single pooled probability is a different observation.

| Condition used | What it gives |
|---|---|
| Arbitrary instrument | Exact classification of persistent observable differences between two binary labels |
| Repeating each word works from the original start | The same classification captures every observable pair invariant under common continuations |
| Repeating each word works after every history | The classification loses no observable futures |
| Four-corner identity after every history | Additive evolution of the adjacent-change table |
| The two earlier replay laws | A compact matrix formula, the exact cost of learning it and sharp raw-state costs |

The distinctions in this table matter. Some of the implications are strict. The proof examples below show where.

## The Persistent Difference Theorem

[3D cube](cut.html) · [One-way persistence](Persistence.lean#L13) · [Classification](Cut.lean#L20) · [Completeness](Invariant.lean#L81) · [Finite certificates](Span.lean#L58)

A comparison $D(u,v)$ has three properties.

1. It depends only on the observable future of each history.
2. It is a binary difference. For every triple, $D(u,v)\oplus D(v,w)=D(u,w)$. Equivalently it compares a bit assigned to each history. The labels themselves may be unknown.
3. A distinction survives. If $D(u,v)=1$, then $D(ut,vt)=1$ for every common continuation $t$.

The third condition only asks what happens when the histories already differ. If two histories agree, each differs from any witness on the other side. The witness remains different from both after a common continuation. With only two sides they must still agree. The constant comparison also works. Thus preservation in both directions follows.

Put $b(u)=D(\varepsilon,u)$. The triangle identity and this preservation give

$$b(uv)=b(v)\oplus D(v,uv)=b(v)\oplus b(u).$$

So a question either flips this bit everywhere or nowhere. The choice is recovered as $f(i)=D(\varepsilon,i)$. Every double occurrence cancels in $b$, however destructive the underlying operation might be. **We have derived cancellation in the comparison. We have made no claim yet that anything else comes back.**

Let $p(u)$ be the vector whose coordinates say which questions occurred an odd number of times. For infinitely many names each such vector has finite support. Form

$$L=\operatorname{span}_{\mathbb F_2}\{p(a)\oplus p(b):a\sim b\}.$$

Each generator comes from a collision of observable futures. The span contains zero and all finite XOR combinations. The complete relative invariant is

$$\boxed{\Delta(u,v)=[p(u)\oplus p(v)]\pmod L.}$$

A test chooses a mask $f$ with even overlap with each generator, then reads the parity of the selected coordinates of the relative pattern. This describes **all** persistent binary comparisons. Two pairs agree on all of them exactly when their values of $\Delta$ coincide.

**Why the converse holds.** Identify histories with the same future and allow a doubled block to be deleted when reasoning about a test. Close these identifications under taking common continuations and ordinary equivalence. In this derived relation every block cancels itself, so two blocks commute. The classes are exactly the parity vectors modulo $L$. If a difference survives, enlarge the relation while keeping that difference separate from zero. With a finite question list, process names one at a time. A name can be identified with zero unless it already belongs to the distinguished class. In the end there are exactly two classes. They supply a separating bit. For an arbitrary menu the [unbounded proof](Unbounded.lean#L150) uses classical choice to make this extension. It is an existence result and need not yield a computable detector.

The formal [span certificate](Span.lean#L58) compares parities against every mask. Testing individual coordinates recovers the ordinary vector formulation. It uses only finitely many equal-future pairs for any one forced identification. Demonstrating that two futures agree for all continuations can still be hard.

### See the four classes emerge

For the native shift on X, Z, Y, the three updates are the three distinct nonzero two-bit vectors. Their XOR is zero, and the four charge profiles have distinct futures. A word has zero effect exactly when its three question parities agree. Hence $L=\{000,111\}$. Eight parity patterns become four classes, paired by complementation. The native shift rule is used in this example. A general instrument need not give four.

[Rotate the class diagram](cut.html) · [Vector figure](prints/cut.svg) · [8K figure](prints/cut.png)

## The Unbounded Separation Theorem

[General equivalence](Unbounded.lean#L194) · [Finite construction](Separation.lean#L179) · [Forward implication](Cut.lean#L97)

$$\boxed{(\forall u,w,\ uww\sim u)\quad\Longleftrightarrow\quad
(\forall u,v,\ \Delta(u,v)=0\ \Rightarrow\ u\sim v).}$$

Every persistent binary test ignores a doubled word. If these tests distinguish all distinct futures, replay follows. Conversely, if the actual futures already satisfy replay everywhere, the cancellation imposed in deriving the invariant identifies no additional futures. The separation argument supplies a binary test for every unequal pair.

This makes the remaining load-bearing requirement explicit. If every observable distinction must be accessible through some persistent binary comparison, observable return is inevitable. Bare symmetric, irreflexive otherness does not imply this completeness requirement.

## The Irreversible Flag Theorem

[Proof](Flag.lean) · [See the remaining bit](prints/flag.svg)

Start with two bits off. X reads and flips the first bit. Z reads the second bit and sets it permanently. The change on ZZ reveals the old flag, and XZ then gives enough information across separate trials to recover the other bit. All four futures are distinct. No word after Z can restore the starting future.

Yet Z and ZZ have the same future. A persistent test must therefore ignore the parity of Z. The parity of X survives and is readable. **Exactly one independent bit remains.** This example separates existence of an invariant from existence of a return.

## The Three-Cycle Theorem

[Proof](Cycle.lean#L51)

One question rotates three states, reading 0, 0, 1 around the cycle. The three futures differ. Ordinary inequality of states survives every common continuation. Three ticks restore the start. A conserved comparison of binary labels cannot flip on a tick, because three flips would contradict that return. All such comparisons are constant. This isolates the binary triangle premise. Having a yes-or-no answer to “different?” alone is weaker.

## The Return Loop Theorem

[3D fork](root.html) · [All codomains](Root.lean#L126) · [Four-word criterion](Root.lean#L148) · [Binary reduction](Invariant.lean#L115)

Now assume only $ww\sim\varepsilon$ for every $w$. This can hold from the original start and fail after a prefix. Under this assumption, even an observable pair quantity with arbitrary values that survives common continuations must factor through $\Delta$. Two pairs $(u,v)$ and $(a,b)$ agree on all of them exactly when

$$\boxed{uvab\sim\varepsilon.}$$

For a pair reading $F$, append $u$ to both histories. Its value becomes $F(\varepsilon,vu)$. Equal-future substitutions and the doubled-word rule then apply inside the combined word. The [rotation argument](Root.lean#L94) shows that the resulting class agrees with the empty one exactly when the actual combined word returns. Checking this means checking the complete future, not just one output at the end.

## The Merge Criterion Theorem

[Equivalence and strict example](Root.lean#L175)

With replay at the original start, replay holds everywhere exactly when no common continuation merges two previously unequal futures. The fork in the viewer has a root and two branches. At the root an input enters its named branch. At either branch the next input returns to the root. Only the second branch answers 1. Every doubled word returns from the root. The two branch futures are distinct, yet one common question merges them. All conserved pair readings must forget which branch was occupied. Length parity remains.

## The Transition Certificate Theorem

[Proof](Edges.lean#L36) · [Finite extractor](extract.py) · [Examples](models.json)

For a supplied finite deterministic machine, first group reachable states by their full adjacent-change futures. Give each resulting vertex $t$ a representative history $r_t$. For every edge $t\xrightarrow{i}t'$ include the vector

$$p(r_t)\oplus e_i\oplus p(r_{t'}),$$

where $e_i$ toggles coordinate $i$. A mask is readable exactly when its overlap with each of these vectors is even. Necessity follows because $r_t i$ and $r_{t'}$ reach the same vertex. Sufficiency follows by adding the constraints along a path. Intermediate vertex labels cancel. Thus one row per edge suffices. Solving the binary linear equations yields a basis of persistent bits. If every vertex has a distinct code, replay holds everywhere.

The Lean theorem starts with an exact graph of observable futures. The finite program computes the graph by comparing all two-question change tables and refining by successor classes until stable. It is an implementation checked separately from the proof. This calculation works with an explicitly supplied model. It does not decide infinite-time equality for arbitrary programs.

## The Fourth Question Theorem

[Explore the four trials](depth.html) · [Exact rule](Local.lean#L70) · [Depth lower bound](Local.lean#L352)

Let $A_u(j,k)$ be the change in the next two answers after history $u$. Compare the last change in four trials from $u$ with respective suffixes $jk,ijk,tjk,tijk$. The four bits XOR to zero for all choices exactly when each input has a fixed additive effect on the entire $A$ table. This implies observable replay. The converse fails, as the AND example in the viewer shows.

Any depth-three tree of raw answers at a single prefix can be extended by a system satisfying this law everywhere. Four is therefore sharp for a criterion applied independently to the local answer tree at each history. The universal requirement still ranges over all histories.

## The Relative Future Theorem

[Move the histories](index.html) · [Two-question diagnostic](Factor.lean#L89) · [Shared effects](Factor.lean#L111) · [All pair invariants](Factor.lean#L125)

Specialize to the earlier two replay laws. After $u$, ask $i,j,i$. Let $A_u(i,j)$ and $C_u(i,j)$ be the first and second changes. Assume $E(i,j)=A_u(i,j)\oplus C_u(i,j)$ is independent of history and $C_u$ is a binary difference at every history. These conditions imply the four-corner identity. No assumption of symmetry is made on $E$.

For a history $w$ let $d_w$ be the XOR of the columns of $E$ named by $w$. Then

$$A_w(j,k)=A_\varepsilon(j,k)\oplus d_w(j)\oplus d_w(k).$$

Two histories have identical observable futures exactly when $d_w,d_v$ are equal or global complements. A single fixed anchor $k$ and all two-question comparisons $jk$ suffice to check equality. The complete pair invariant now has entries $A_w(j,k)\oplus A_v(j,k)$. Its value survives separate interventions $a,b$ exactly when $d_a,d_b$ agree up to a common flip.

**When is a shared question forced?** For individual inputs, precisely when no two distinct columns coincide or are complements. The native three active columns meet this test. In the complementary example, columns 010 and 101 are different and produce the identical effect. Distinct question names then preserve everything the common action preserves. This is a condition on interventions in the deterministic model, with no implication that two physical preparations share a measurement device.

## The Square Calibration Theorem

[Identify a future in 3D](calibration.html) · [General construction](Blocks.lean#L258) · [General decoding proof](Blocks.lean#L363) · [Lower bound](Lower.lean#L180)

For $n\ge 2$ distinct named questions, one fixed run of **exactly $n^2$ questions** suffices to determine all future disagreement records from the specified initial condition, under the two earlier replay laws. No shorter fixed run has this guarantee. Only the changes within that single run are retained. A singleton menu has only one allowed behavior and needs no data.

The [realization proof](Realize.lean#L67) shows that every zero-diagonal ordered table $E$ and every binary initial difference table $C$ occur together. The diagonal follows from the two laws. There are $n(n-1)$ independent bits of $E$ and $n-1$ of $C$. These are measurable in three-question experiments and determine all future changes through the update formula. Thus there are $2^{n^2-1}$ behaviors. A run of length $m\ge1$ supplies only $m-1$ change bits.

For the upper bound, begin with one name. When adding a fresh name $z$ to a word ending in $v$, append $z,v,z$. Take the remaining old names in the supplied list order after removing $v$. For each triple $a,b,c$ append $a,z,b,c,a,z$. With one leftover name append $a,z$. With two append $a,z,b,a$. This adds $2n+1$ letters when growing from $n$ to $n+1$. The proof takes the XOR of two proposed models. The first four-letter overlap identifies the new entries involving $v$. Each six-letter block forces the entries in both directions connecting the next three old names to $z$, with two shorter terminal cases. A zero difference record forces the two models to agree everywhere.

The [three-name decoder](Calibration.lean#L31) uses

$$X\ Z\ X\ Z\ Y\ Z\ Y\ X\ Y.$$

Number the eight changes $t_1,\ldots,t_8$. These are the recovered bits.

| Coordinate | Value | Coordinate | Value |
|---|---|---|---|
| $C(X,Z)$ | $t_2$ | $C(X,Y)$ | $t_2\oplus t_6$ |
| $E(X,Z)$ | $t_1\oplus t_2$ | $E(Z,X)$ | $t_2\oplus t_3$ |
| $E(X,Y)$ | $t_1\oplus t_5\oplus t_8$ | $E(Y,X)$ | $t_7\oplus t_8$ |
| $E(Z,Y)$ | $t_4\oplus t_5$ | $E(Y,Z)$ | $t_5\oplus t_6$ |

Independent enumeration found 60 successful words out of all $3^9=19,683$ labeled words of length nine. The earlier sequence XZYZYXYXZ gives 128 records for these 256 behaviors. Its original task used four prescribed records and a minimal four-state realization. Here a single run starts from one condition and the two replay laws are promised.

## The Saturation Theorem

[Every record is realized](Lower.lean#L194)

All $2^{n^2-1}$ possible change records of the square construction occur. The calibration has no unused bit with which to contradict its own assumptions. Additional tests can refute the laws. A finite successful test does not verify them after arbitrarily long histories.

## The Boundary Bit Theorem

[Boundary proof](Layer.lean#L41) · [Raw answer criterion](Layer.lean#L106)

The observable future excludes the change from the final past answer to the first future one. Keep that change and the last question matters. Put $K(i,j)=E(i,j)\oplus E(j,i)$. Immediately after $wi$, the change across the boundary to a new $j$ is

$$A_w(i,j)=C_{wi}(i,j)\oplus K(i,j).$$

Thus the current comparison profile and the last question suffice once $E$ is known. Identical internal future change records can coexist with different boundary changes. For example, in the native table the histories XX and ZZ both return to charge 0. Their last answers are both 0 if the start is 0. To see the distinction, start at X instead. Both words return to X. The last X answer is 0, the last Z answer is 1, and the next X reads 0 in both cases.

## The Hidden Answer Theorem

[See the 24 states](lift.html) · [Raw frames](Layer.lean) · [Attainability and matching lower bounds](Cost.lean) · [Independent minimization](verify.py)

Fix one nonempty question menu, the two replay laws, and an initial comparison behavior. How many internal states does a deterministic device need to produce raw answers with precisely those disagreements? The initial raw labels are free. This is an exact realization cost. Any given implementation may have additional unread memory.

For a finite menu let $H$ be the set of XOR sums of columns of $E$. Let $B$ be the number of distinct sums after identifying complements. Let $m$ be the number of rows of $K$ after identifying complements. Then

$$\boxed{N_{\min}=
\begin{cases}
|H| & \text{if } K \text{ is a binary difference},\\
2mB & \text{otherwise}.
\end{cases}}$$

To see the mechanism, anchor the comparison coordinates at $r$. Write $x(j)=C(j,r)$ and let $h(j)$ be the current raw answer to $j$ XOR $x(j)$. The pair $(x,h)$ determines the exact future of raw answers, and conversely that future determines the pair. Both coordinates have deterministic updates. Asking $i$ twice leaves $x$ alone and sends $h(j)$ to $h(i)\oplus K(i,j)$.

If $K$ has an odd triangle $i,j,k$, compare the words $ii$ and $iijjkkii$ after any prefix. The two words end with identical observable futures and complementary raw answers to every question. Appending any double letter then realizes both polarities of its row above that same future. All $2m$ possibilities are necessary. A compatible start realizes exactly these possibilities. When $K$ is a binary difference, the raw states instead follow the full column sums. [The frame identities](Cost.lean) establish the required subsets and an attaining realization. Counting the different pairs gives the displayed finite formula.

For example, use $E(X,Z)=E(Z,Y)=E(Y,X)=1$ and all other entries zero. There are four observable futures and six necessary raw profiles per future. With the native symmetric table there are again four observable futures, each requiring one state. The two examples have the same number of futures and different response laws.

| Observable futures | Minimum raw states | Number of ordered three-name tables |
|---:|---:|---:|
| 1 | 1 | 1 |
| 2 | 2 | 6 |
| 2 | 4 | 3 |
| 2 | 12 | 12 |
| 4 | 4 | 16 |
| 4 | 8 | 6 |
| 4 | 24 | 20 |

## Reproduce the checks

All local files are included. Run these commands in this directory with Lean 4.36.0 and Python 3.

~~~sh
./check.sh
python3 -B extract.py
python3 -B extract.py --model obelisk --json
~~~

The workspace version also accepts ./check.sh --workspace to compare the three earlier proof inputs with the adjacent return-from-otherness directory. [Lean and independent checks](check.log) · [Driver](check.sh) · [Finite certificates for the four models](certificates.json)

To analyze another instrument, give extract.py a file in the format of one entry in [models.json](models.json). Each state has a list of pairs giving the answer and successor, in question order. The extractor starts at the named state and discards unreachable states. Its independent self-test enumerates all 46,916 deterministic two-question machines on one to three labeled states with a designated start.

| Example | Observable futures | Independent persistent bits | Classes retained | Replay everywhere |
|---|---:|---:|---:|---|
| Native Obelisk | 4 | 2 | 4 | Yes |
| Irreversible flag | 4 | 1 | 2 | No |
| Fork | 3 | 1 | 2 | No |
| Three-cycle | 3 | 0 | 1 | No |

The independent signature enumeration checks all 64 tables, 256 signatures, 2,048 normalized starts and all length-nine words on three names. It also checks the general calibration construction by rank through 50 names. Those finite checks complement the proofs for arbitrary $n$.

The six HTML readers work offline. Use drag or the arrow keys to turn the 3D figures. [Browser verification](reader.log) uses [test-reader.cjs](test-reader.cjs) with Node, Playwright and Chromium. PW_PATH and CHROMIUM can override the default paths. ART=prints regenerates the exports. The input Lean files use the earlier definition of equality of futures. All proof dependencies in the audit are standard Lean axioms. The arbitrary-menu existence proof uses classical choice. The finite program is tested independently and its implementation is outside the Lean kernel.

| Experiment | 3D reader | Full page at 7,920 px | Vector figure |
|---|---|---|---|
| Persistent binary distinctions | [Open](cut.html) | [PNG](prints/cut-page.png) | [Obelisk](prints/cut.svg) · [Flag](prints/flag.svg) |
| Relative future | [Open](index.html) | [PNG](prints/index-page.png) | [Shared](prints/index.svg) · [Complementary](prints/complement.svg) |
| Return loop | [Open](root.html) | [PNG](prints/root-page.png) | [SVG](prints/root.svg) |
| Fourth question | [Open](depth.html) | [PNG](prints/depth-page.png) | [SVG](prints/depth.svg) |
| Square calibration | [Open](calibration.html) | [PNG](prints/calibration-page.png) | [SVG](prints/calibration.svg) |
| Hidden answers | [Open](lift.html) | [PNG](prints/lift-page.png) | [SVG](prints/lift.svg) |

The results concern deterministic question histories. They establish no quantum probability rule, ordinary complexity-class equality or physical reset mechanism. They do not turn comparisons sampled by row position into an exact fraction of distinct names.
