# What must survive to act again?

[Reading copy](Participation.pdf) · [December 21 report](../README.md) · [Proof status and replay](Replay.md) · [Source audit](sources/README.md)

A distinction has to survive if erasing it would change an answer the system can still be asked to give. Sometimes the answer is an action. Two histories can give exactly the same change on **every** target and still disagree the first time a former participant is called back.

**A small experiment.** Three mutually silent pairs act on a binary space. The shortest descriptions of their joint turn have six positions. There are 9,720 of them. Even after every algebraic crossing is allowed, four different ways of assembling the participants survive. On four representative histories a single reuse exposes which assembly was used.

**A sharp change.** The same total action also has a seven-position description. Crossings of that single description expose every one of the 63 nonzero actors. If only actors preserving the return's quadratic charge are admitted, the first such description for the 36 charged actors has length eight.

**What becomes equal?** The crossings force any additive charge attached to an actor and conserved under rewriting to be constant on those actors. Charging only when the comparison is positive instead forces zero. No event frequency is involved in either result.

The central difference for the entropy question is between keeping a distinction available, charging for that capacity, and counting how often it is used. The proofs below isolate where each inference needs a further test.

## The algorithm decides what can be forgotten

Start with the [formulation and algorithm](sources/README.md). Specify attainable inputs, permitted actions and the answer owed. On a retained fibre, an answer is forced if constant and free if both bits occur. A record covers the question exactly when no two cases with that record require different answers. Derivation supplies the decoder. An independence test concerns attainable answer combinations. None of these steps requires a probability.

For exact repeated use, give each past a row of its answers to **every admitted future request**, including observable refusals. Two pasts can share a record precisely when their rows agree. Necessity follows by asking a differing question. Sufficiency follows by looking up the common answer. After a command, the new row is the old row restricted to requests with that prefix. This gives an update on the quotient itself. With old record $R$ still available, the smallest supplemental alphabet has size

$$
\max_r \#\{\text{different future rows in }R^{-1}(r)\}.
$$

Take the largest fibre for the lower bound and reuse indices independently across fibres for the construction. Binary storage takes the ceiling of the base-two logarithm. If only some successful action is owed, a common viable choice can suffice even with unequal rows.

### Exact binary setting

Use [F8](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md) on binary profiles with alternating bilinear comparison $B$. Write $+$ for XOR, and use the [F18](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) turn

$$
T_a x=x+B(a,x)a.
$$

The change is gated by the comparison. Each turn preserves $B$ and squares to the identity by expansion. We name the menu each time. A sum defined as a profile need not be available as an actor. A legal algebraic replacement need not be a command.

## Two ways a distinction returns

**The old distinction is the target.** Fix available actors and comparison sensors, with total turns and free observations after each step. To tell $x$ from $y$, start at $\delta=x+y$. Look for a chain of positive comparisons from $\delta$ through allowed actors to any sensor. The minimum number of intermediate actors is the first possible detection time $m$, infinite if no chain exists.

Indeed the discrepancy at a probe $s$ changes by the discrepancy at the actor times $B(a,s)$. Expanding a word counts its chain subsequences modulo two. Success requires a chain. A shortest chain succeeds since no proper subsequence contributes. This uses permission to shorten the word. A forced prefix can include two identical turns that cancel. The [full proof](reach/README.md) treats this obstruction.

**The old distinction becomes the actor.** On attainable targets $x$ and future probe rows $\ell$ the change made by $z$ is

$$
\ell(T_zx)+\ell(x)=B(z,x)\ell(z).
$$

Thus the exact record is the product table of the two lists $a_z=(B(z,x))_x$ and $b_z=(\ell(z))_\ell$. All zero tables merge. Otherwise one entry equal to one exposes both lists in its row and column. Two nonzero tables agree exactly when both lists agree. See [Lean](Survival.lean). This assumes common requests and no extra firing signal. Include such a signal as its own answer when observed.

With full separating probes a single active target determines the actor from the before and after values. With all targets in a nondegenerate space every nonzero actor is active somewhere. So the whole profile must survive if it may act on any target. Keeping only its earlier output is sufficient exactly when the resulting fibre already fixes this table.

## A geometry of access, with an exact price

Let $U_i$ be the span of the sensor rows and actor rows within $i$ positive edges of the sensors, following only allowed actors. A row of $a$ is $B(a,-)$. Put $r_i=\dim U_i$. The chain theorem gives

$$
m(x,y)>i\quad\Longleftrightarrow\quad x+y\in U_i^\perp.
$$

On the full input space the minimal horizon record therefore has $2^{r_i}$ values. The classes nest. Agreement between two pairs through a horizon implies agreement of the third pair through it. Hence $2^{-m}$ is an ultrametric on the ultimate quotient. Any strictly decreasing positive scale tending to zero also works.

**Sharp cost on one moving target.** If the task is to recover its entire initial future class, the exact number of commands needed in the worst case is

$$
\sum_{i\ge1} i(r_i-r_{i-1}).
$$

For each boundary $h$, initial readings inside it plus one firing bit for each layer-$h$ command simulate the inner transcript. The missing $r_\infty-r_{h-1}$ dimensions require at least that many such commands, even on a fixed adaptive branch. Conversely extend a basis layer by layer. Send each new row down a shortest path. Previously learned rows correct every earlier disturbance. The [derivation](reach/README.md) gives the matching construction without resets.

This geometry is relative to a menu. Every finite simple graph occurs as an array of detection times. Attach a private leaf to each vertex, use the vertices as actors and probe a vertex. A difference supported on a private leaf enters at its own vertex. The pairing matrix with blocks $(D,I;I,0)$ is nonsingular for every graph matrix $D$. Graph distance to the sensor is exactly the delay. A universal spatial dimension cannot be inferred this way.

## Geometry recovered from the total turn

Now keep a complete total action $G$ and ask for its possible participants. Work on a nondegenerate binary space of dimension $2k$ and assume

$$
G^2+G+I=0,\qquad B(Gx,Gy)=B(x,y).
$$

This is a test on the action. For example, if $B(a,b)=1$, $T_aT_b$ sends $a$ to $b$, $b$ to $a+b$, then back. Products on mutually silent planes satisfy the test on their sum. For any order-three isometry with fixed directions, restrict to $\operatorname{im}(I+G)$. The projector $I+G+G^2$ splits off the fixed space, orthogonal to that image.

### The extra coordinate is a second comparison

Let $\omega x=Gx$. Since $t^2+t+1$ is irreducible over the binary field, this turns the space into a vector space of dimension $k$ over the four-element field. Define

$$
h(x,y)=B(x,Gy)+\omega B(x,y),\qquad q(x)=h(x,x)=B(x,Gx).
$$

These are readings of the original turn. Substitution gives $h(Gx,y)=\omega h(x,y)$ and $h(y,x)=h(x,y)^2$. Thus $h$ is Hermitian, linear in the first variable. Its radical is zero since the second coefficient already tests $B$. Also $q(x+y)=q(x)+q(y)+B(x,y)$. We call $q=1$ charged throughout this calculation. This identifies the quadratic form for this $G$ only.

Some vector has norm one, since otherwise polarization would give $B=0$. Split off its line and repeat on the nondegenerate complement. Each unit line has three nonzero vectors $a,Ga,G^2a$ and is precisely an active binary triangle. Two such triangles are mutually silent exactly when their lines are orthogonal for $h$. The return supplies this geometry without a metric chosen on a drawing.

## Every shortest word can be tested

Write a word as $T_{u_1}\cdots T_{u_n}$, with the rightmost turn applied first. For target $x$, let $\lambda_i$ be the bit that tells whether position $i$ fired after the suffix had acted. For a word giving $G$,

$$
(I+G)x=\sum_i\lambda_i u_i.
$$

Since $I+G$ is invertible, the actors span, so $n\ge2k$. An orthonormal basis for $h$ attains $2k$ by using $a,Ga$ on each line. Here and below a claim about every possible word ranges over possible presentations. A restricted roster can remove presentations.

**Criterion.** A list of $2k$ actors gives $G$ exactly when it is a binary basis with

$$
B(u_i,Gu_j)=
\begin{cases}1&i=j,\\0&i>j\end{cases}
$$

and no condition on entries above the diagonal beyond the given comparison. Indeed on $Gu_j$ the displacement is $u_j$, so independence forces exactly slot $j$ to fire. Conversely the lower entries make the suffix silent and slot $j$ takes the input to $G^2u_j$. The prefix is silent since $B(u_i,G^2u_j)=B(u_j,Gu_i)$. These inputs span. [Formal proof of both directions](slot/README.md).

**A measure of capacity requiring no weights.** For any such word, $x\mapsto(\lambda_i)_i$ is a bijection because it gives the coordinates of $(I+G)x$. Every subset of $s$ slots has exactly $2^s$ attainable firing patterns, also after fixing all remaining bits. Exact preservation of those answers costs $s$ bits. The product table and this register answer different questions. Normalizing by $2k$ gives the additive capacity $s/(2k)$. This unit follows from the decoder requirement. The bijection places no constraint on how often a pattern occurs.

## One window can require the entire history

Here is a way to make the record obligation arise from the crossing algorithm itself. A known word acts on an unknown target. A device must answer whether a turn fires at one of a fixed set $S$ of visible positions, after any requested sequence of at most $h$ adjacent forward crossings. Count one crossing as one command. The question concerns the same input to the rewritten word. Rewrites conserve the total action. No repeated traversal of a list is prescribed.

**Window theorem.** Write $d_i=\min_{j\in S}|i-j|$. The exact minimal record is the original firing pattern restricted to positions with $d_i\le h$, up to reversible recoding on attainable inputs. With no horizon bound even one visible position requires the entire firing pattern. This applies to arbitrary known words, including dependent actors. No need to admit backward crossings.

**Proof.** If adjacent actors $x,y$ carry firing bits $r,s$ in written order, the crossing to $T_x y,x$ changes these two bits to

$$
(s,\ r\mathbin{\mathrm{xor}} B(x,y)s).
$$

The suffix has not changed. The prefix sees the same input by F19. At the two positions use preservation of $B$ by $T_x$ and bilinearity. See [formal register and crossing identities](slot/Return.lean).

Thus a difference travels at most one position per command. Conversely take a differing bit nearest the window. If it travels left across a matching bit, it moves unchanged. Traveling right it acquires an XOR with a matching bit and still differs. Move it straight toward a closest visible position. Every position ahead on that path initially agreed and has not yet been touched. This proves exact first detection in $d_i$ steps. The record criterion follows in both directions.

For the shortest words studied here all patterns are attainable. Hence the exact bit requirement is $\#\{i:d_i\le h\}$. The number of bits rises with the requests that must remain possible, even though the total action never changes.

## Reading everything on one evolving word

Take a shortest word as above, with $n=2k$ independent positions. Read all visible firing bits initially and after each requested crossing. What is the minimum number of crossings to learn the entire old pattern, if we can choose which adjacent positions to cross? The word itself may keep changing. No reset is allowed or needed.

**Exact cost, even with adaptive choices**

$$
C(S)=\sum_{i=1}^n d_i .
$$

For each level $l\ge1$, grant the initial bits at distance below $l$. A crossing on the boundary between levels $l$ and $l-1$ imports at most one new bit. Knowing those imported bits suffices to simulate the whole inner history. Crossings outside have no effect inside. On a fixed branch, all these bits are linear forms in the initial pattern. If fewer than $\#\{i:d_i\ge l\}$ boundary crossings occur, a nonzero undetected difference preserves the transcript and every adaptive decision on that branch. It is attainable by the register bijection. The boundaries use disjoint commands. Summing yields the lower bound.

For equality, visit positions in increasing distance. Move the next original bit along a shortest path to a sensor. Its own position has never been touched. Each nearer bit on that path is computable from previously learned values and known crossings. Subtract any XOR masks at the sensor. This takes exactly $d_i$ commands.

For one window at written position $j$, the cost is $\binom j2+\binom{n-j+1}2$. For six positions the two middle windows need nine commands and an end needs fifteen. A single most distant bit can appear much sooner. The [independent search](slot/ports.py) recomputes all actual turns after each crossing for all nonsingular comparison matrices in two and four positions.

The premise is the right to request these crossings and read these firing answers. If only total actions are visible, every crossing is invisible. No firing record is then required by the rewriting task.


## The first ambiguity that crossing cannot erase

Call an orthonormal basis with the choices of vectors and order forgotten a frame of $G$. A unit vector has an odd number of nonzero coordinates since every nonzero scalar has norm one. In dimension $j$ over the four-element field there are

$$
N_j=\frac{4^j-(-2)^j}{2}
$$

unit vectors, by expanding $(1+3)^j$ and $(1-3)^j$. Successive perpendicular choices give $\prod_{j=1}^k N_j$ ordered bases and $\prod_{j=1}^k N_j/(3^k k!)$ frames. For $k=1,2,3,4,5$ the frame counts are $1,1,4,40,1408$.

### Why all shortest words split into pairs through three

Take the first actor $e$ as the first unit coordinate. Every later actor has first component zero or $Ge$, by the triangular test. If the second case occurs alone on its support, this is the partner of $e$. A mixed actor using $Ge$ needs at least two other coordinates. This already settles $k\le2$ by independence and induction.

At $k=3$ a mixed actor, if present, can be brought to position two unchanged by successive inverse [F19 crossings](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md) past intervening slots. Scale the other coordinates so the first two actors become $(1,0,0)$ and $(\omega,1,1)$.

There would have to be four more independent unit actors, each silent to the $G$-images of these two. The next page gives the complete obstruction. It takes only six candidates and uses ordinary comparison, without a statistical choice of history.

## Six candidates rule out a mixed second actor

Encode a triple as $d_1+4d_2+16d_3$ using digits $0,1,2,3$ for $0,1,\omega,\omega^2$. Applying the two silence tests and odd support leaves

$$
8,\ 26,\ 32,\ 38,\ 46,\ 58 .
$$

For each possible third actor $u$, the following are **all** remaining candidates silent to $Gu$, in that order.

$$
(32,46),\ (32,38),\ (8,58),\ (8,26),\ (38,58),\ (26,46).
$$

The table can be checked by pairing unequal nonzero digits as one and taking parity. No choice has the three successors required. Thus the first line occurs as a pair with no other contact. The remaining basis is in its perpendicular complement and still satisfies the triangular test. This completes the induction.

In each frame we may interleave the $k$ ordered pairs arbitrarily while preserving their internal order. Each pair has three choices for its first written actor. F19 swaps silent neighbors and cycles the three presentations of an active pair. It cannot leave the frame, and these moves connect every interleaving and choice in it. Therefore each frame gives exactly

$$
3^k(2k)!/2^k
$$

shortest words in one crossing component. For three pairs this is $2,430$ words in each of four components. The [independent search](histories.log) tested every word against all 64 targets. It also confirms the first failure of the paired classification at four pairs.

This is a classification under algebraic crossings. If a formulation refuses some of them the components can split further. No claim here turns a rewrite into an executed interaction.

## How much of the past can be called back?

For three pairs the twelve unit lines fall into four disjoint frames. A line's complement has dimension two over the four-element field, with a unique frame. Thus **one named former actor determines the whole unordered frame**, while the total action alone leaves all four possible.

* To identify the frame, four supplemental values suffice and are necessary. Without supplied historical labels, the frame can be computed from a shortest word by grouping its positive pairs. Alternatively ask which unit lines represented by their three actors were present. These are questions about former participants.
* To reuse the leftmost actor on arbitrary targets requires 36 values. Any two different actors have different action tables. Every unit vector can start a basis.
* To call any specified position of the six later, with the choice made after storage, requires 9,720 values. Distinct words disagree somewhere. The exact numbers for retaining the first $0$ through $6$ written actors are $1,36,252,1296,4536,9720,9720$, by [enumeration](histories.py). If only the total output is requested, one value suffices given $G$.

**One direct experiment.** Write the coordinate pairs as $(a,b),(c,d),(e,f)$ with $Ga=b,Gc=d,Ge=f$. Take one representative history per frame with leftmost actor respectively

$$
a,\quad a+c+e,\quad a+c+f,\quad a+c+e+f .
$$

Each belongs to a different frame since the last three lines have different phase sums modulo three in coordinates $(1,\omega^i,\omega^j)$, and none is a coordinate line. Indeed two distinct such lines are orthogonal exactly when their exponent differences are $1,2$ in either order. Let that actor turn $b$. Comparing the result to $e,f$ gives $00,01,10,11$ respectively. [Native readback](Again.obl) and [same-action check](Triad.obl). This single probe separates these representatives. The general 36-value claim allows all targets.

## What can a crossing conserve?

Fix a menu of words closed under the crossings being tested. Consider a single real number $w(a)$ for each actor, independent of position and neighbors. Require the sum over **commanded positions** to survive a crossing. This tests the possibility of a common additive reading of the total action. It does not postulate the values or require any particular physical interpretation.

For an active pair $x,y$, put $z=x+y$. Crossing cycles through $(x,y),(z,x),(y,z)$. The unaffected slots cancel and give

$$
w(x)+w(y)=w(z)+w(x)=w(y)+w(z).
$$

All three values are equal. Silent crossings give no equation. The complete solution is one free constant per connected component of the graph joining actors in those active triples. This is both necessary and sufficient. Normalization can fix a scale.

### If the charge is paid only when the turn fires

Let $r,s$ be the comparisons of $x,y$ with the incoming target. Both bits range independently on the full space, since the pair is active. An invertible suffix leaves all such targets attainable. The prefix receives identical inputs on the two sides. Writing $X=w(x),Y=w(y),Z=w(z)$ gives the necessary condition

$$
(r\mathbin{\mathrm{xor}}s)X+sY=sZ+rX.
$$

The inputs $01,11$ give $X+Y=Z$ and $Y=Z+X$. Hence $X=0$ and $Y=Z$. Apply the next crossing to get $Z=0$. All three vanish. See [Lean](Survival.lean) and the parity change in [Seven.obl](Seven.obl).

A nonzero count of actual firings therefore depends on the presentation or the chosen input restrictions. For an exact total action, preserving the ability to answer each firing question and preserving the number of positive answers are distinct demands.

## Three tools for finding all the actors

Within one complete F19 orbit, three facts make the equality graph accessible.

**1. Bring two positions together.** Either member of a crossing can be kept unchanged by choosing the appropriate direction. Move one chosen position across the intervening positions until it meets the other. An active pair anywhere in a word therefore forces equality. Moreover each newly made name has the charge of a parent. A starting word with connected comparison graph gives a single charge throughout its orbit.

**2. Contract a tree.** If a subset of positions has a comparison graph that is a tree, its XOR occurs somewhere in the orbit. Gather the selected subsequence unchanged by moving each selected position left past ignored ones. A leaf can pass every selected position up to its neighbor silently. Cross that edge, retain the sum among the selected positions and ignore the spare output. Its comparisons to the remaining vertices are just those of the old neighbor, by bilinearity. Repeat until one position remains. This uses only positive fusions and silent exchanges. Nothing is deleted from the actual word.

**3. Rotate the names.** Move the rightmost actor left to the front by forward crossings. Each step conjugates the moving actor by the turn it passes. Its final value is $G$ applied to the original actor, because its own turn fixes it. The other names stay unchanged. Doing this for the length of the word applies $G$ to every name.

We now use these facts to answer an exact admission question. How short can a single presentation of the same $G$ be if its crossings are to expose and connect **all** eligible actors? In the next two cases the construction starts with specified words, and the entire repertoire follows from crossings. An initial roster of mutually silent pairs by itself cannot make a mixed actor by positive firing.

## Three pairs, seven positions, all 63 actors

Write $e_i$ for the three unit coordinates and $f_i=Ge_i$. The usual six-position word uses the three $e_i$ followed by the three $f_i$. Replace the first three positions with

$$
e_1+e_2,\quad e_1+e_3,\quad e_2+e_3,\quad e_1+e_2+e_3 .
$$

The seven nonzero vectors in the span of the $e_i$ are mutually silent. The product of **all seven** of their turns is the identity. Its displacement is the sum of $B(a,x)a$ over those vectors. Each diagonal coordinate coefficient occurs four times and each off-diagonal coefficient twice. Thus the complementary products of three and four turns agree. The complete word now has length seven and still acts as $G$. [Native check](Seven.obl).

**Exhaustion.** Abbreviate a sum of $e_i$ by its support. The comparison graph between these four sums and the $f_i$ is their incidence graph, which is connected. Single positions and a simultaneous rotation supply every singleton. A pair sum with any subset of its two incident $f_i$ is a tree. Its sum has coordinates $1$ or $\omega^2$ on that support. Global rotation supplies any two colors from $1,\omega,\omega^2$. The full triple and its incident $f_i$ give the same result on three coordinates.

For the remaining three-color case contract the path

$$
12\;-\; f_2\;-\;23\;-\; f_3 .
$$

Its sum is $(1,\omega,\omega^2)$. Permuting the indices supplies all arrangements. Every nonzero profile occurs and all carry one value under any conserved additive slot reading.

Six cannot do this. Every shortest word consists of disjoint pairs and each orbit stays in one frame. Thus **seven is minimal**. These sums are admissible profiles in the unrestricted experiment. A more restrictive charge rule changes the answer.

## Three pairs, eight positions, all 36 charged actors

Use only $a$ with $q(a)=1$. For a nonzero $a$ this is equivalent to preserving $q$ under $T_a$, by polarization. Retain the six usual actors and append two copies of $s=e_1+e_2+e_3$. Their turns cancel. The starting comparison graph is connected through $s$ and the $f_i$. Singletons and all triples with at most two colors occur as before. The tree

$$
e_1\;-\; f_1\;-\;s\;-\; f_2
$$

has sum $(\omega,\omega^2,1)$. This completes all charged actors since they have odd support. Crossings preserve that charge.

**Why seven cannot work here.** For a charge-preserving isometry $H$ write $D=I+H$ and $F=\ker D$. Then $\operatorname{im}D=F^\perp$ by isometry and dimension. Left multiplication by a charged turn changes the rank of $D$ by exactly one.

* If $a$ lies outside the image, the new kernel is $F\cap a^\perp$, of codimension one in $F$.
* Otherwise write $a=Dv$. Then $B(a,Hv)=B(v,Hv)=q(a)=1$, using $q(Hv)=q(v)$. The new kernel contains $F$ and also $v$ outside it. The update has rank at most one, so nullity increases by exactly one.

Rank parity therefore equals word-length parity, starting at the identity. Here $I+G$ has rank six. A charged seven-position word is impossible, even if no restriction is placed on crossings. The six-position obstruction and the eight-position construction are sharp.

The paired word with $s,s$ requires an available mixed actor. If none can be produced or supplied, the word is absent. The [generation theorem](charged/README.md) specifies exactly when positive firing supplies all charged labels from local active pairs and charged joining items.

## Four pairs need no extra positions

In four coordinates take the four $e_i$ followed by the four actors

$$
b_i=\omega\sum_{j\ne i}e_j.
$$

Each block is mutually silent. In the second block the change of binary coordinates has zeros on the diagonal and ones elsewhere. Its transpose times itself is the identity in characteristic two, since column weights are three and overlaps are two. Expanding the four commuting displacements shows the same product as for the $f_i$. The word gives $G$ and is shortest. Its comparison graph is a cube, with $e_j$ joined to $b_i$ exactly for $j\ne i$.

Every charged actor occurs in this one crossing orbit. Singletons are present up to rotation. Each $b_i$ with any subset of its three neighbors supplies all triples with at most two colors up to rotation. The path $e_2,b_3,e_1,b_2$ has sum $(1,\omega^2,\omega,0)$. Relabel the four coordinates to finish. A single connected word therefore forces a common slot value on all 120 charged actors.

### All larger ranks

If tests apply to **all** shortest presentations of a fixed $G$ with $k\ge4$, put this four-coordinate construction on any four lines of any frame and use ordinary pairs elsewhere. Any two orthogonal unit lines extend to a frame. Hence their actors carry the same value. Any two nonorthogonal distinct unit lines have a common perpendicular unit line. Indeed their plane has Hermitian rank one and a one-dimensional radical, so its perpendicular has rank $k-3\ge1$. A Hermitian space of positive rank has a unit vector by splitting off the radical and polarizing as above.

Thus every unit actor has the same value. If a shortest word has total one it must be $1/(2k)$ per slot. This proves uniqueness even with only crossing tests within words and a common value for a name across uses. The proof for $k>4$ uses multiple presentations, without claiming that a single orbit reaches all of them.

## Can the same total determine a measure?

There are several different domains on which to ask this question.

**One budget per shortest word.** Suppose one actor value is used everywhere and every shortest word of the same $G$ sums to one. At three pairs, F19 fixes the value on each of twelve lines. Sum the two equal slot values within a line to get its share. The only remaining conditions are four separate triples of shares, each summing to one. There are eight independent freedoms. At four or more pairs the preceding argument forces the unique normalized value. At two there is one free split and at one the solution is unique.

**One budget per frame of $G$.** Suppose instead only the mutually silent triangle decompositions are compared. A share is attached to a line, independent of its neighbors. Then uniqueness first returns at **five** pairs. At four, the missing constraints are supplied precisely by allowing interactions such as the cube. The next page proves this different threshold.

**One budget across all decompositions of the comparison space.** If every nondegenerate binary plane may participate and the total turn may vary, three pairs already suffice. If all planes must be charged for one fixed $q$, five suffice and four fail. These equations ask whether any one additive share can be reused in all permitted contexts. They require no prior on contexts.

**One budget for all descriptions, regardless of length.** If arbitrary doubled turns can be inserted and the same actor charges must give the same sum even then, $2w(a)=0$ for every insertable $a$. A positive normalized budget fails. For three pairs even the six- and seven-position descriptions alone are incompatible with a single normalized sum if the whole seven-position orbit is admitted.

The operational record size already gives an additive capacity on the shortest words. The larger classes of conservation laws here test what else is possible. F15 alone asks whether an answer is recoverable. It supplies no obligation to spend a fixed numerical budget on every description.

## Keeping the turn fixed, five lines suffice

For fixed $G$, join perpendicular unit lines. Let $A$ be this adjacency matrix, $M$ the zero-one matrix of frames against lines. In dimension $j$ there are $L_j=N_j/3$ lines of norm one. A line has degree $d=L_{j-1}$. Every line occurs in the same number of frames by taking frames of its complement, and likewise for perpendicular pairs. Therefore

$$
M^\top M=c\left(\frac{d}{j-1}I+A\right),\qquad c>0
$$

for $j\ge2$, by counting ordered neighbors inside frames. A deviation $x$ from equal shares is legal exactly when $Ax=-d x/(j-1)$. Its sum is zero.

For perpendicular lines the common neighbor count is $L_{j-2}$. For distinct nonorthogonal lines their perpendicular has radical dimension one over the four-element field, so the count is $4L_{j-3}$ by lifting each unit vector from the quotient. With $J$ all ones, this gives

$$
\begin{aligned}
j=4:\quad & A^2=8I-2A+4J,\quad d=12,\\
j=5:\quad & A^2=32I+4A+8J,\quad d=40 .
\end{aligned}
$$

At four, the centered eigenvalues are $2,-4$. The trace and 40 lines give multiplicity 15 at $-4$. Mark one line and put $h=9$ there, $-3$ on neighbors and $1$ elsewhere. The counts give $Ah=-4h$. Both $1/4+h/12$ and $1/4-h/36$ are legal nonnegative shares attaining one and zero at the mark.

At five, the required eigenvalue $-10$ fails the quadratic. For larger frames, freeze all but any five lines. The subtotal on their span is fixed. Subtract one fifth of that subtotal and apply the same zero-sum proof. Every pair of members is equal. No positivity or division by an unknown subtotal is needed. [Algebra](Rigidity.lean) · [Counts](frames.log).

## Letting all active triangles participate

Allow any binary plane with an active pair, independent of $G$ or $q$. Make one real assignment per plane whose sum on every orthogonal decomposition is one. For two planes there are ten independent complementary pairs among 20 planes, hence ten free splits. For three there are **336 planes and 1,120 decompositions, with a unique solution**. Again freezing proves the result for all larger sizes.

**Proof at three.** Let $A$ join perpendicular planes in dimension six. There are $(2^{2j}-1)2^{2j-1}/6$ planes in dimension $2j$, by choosing ordered active pairs. Thus $A$ has degree 20. Each neighbor pair extends to exactly one triple. For centered deviations $f$ from $1/3$, summing the ten zero-sum triples through a plane gives $Af=-10f$.

Let $R$ be the incidence matrix of nonzero points against planes, and $C_{xy}=(-1)^{B(x,y)}$ on the 63 points. Then $C^2=64I-J$ by character cancellation. Also $RA=CR+J$ with the last matrix rectangular. Indeed a point in $P^\perp$ is in four planes of that complement and one outside it is in none of those planes. Summing the character over the three nonzero points of $P$ gives $3$ or $-1$ respectively. Thus $Rf$ would be a centered $-10$ eigenvector of $C$, impossible unless $Rf=0$.

For planes $P,Q$ put $s$ equal to the number of common nonzero points and $r$ equal to the number of nonzero points of $P$ perpendicular to $Q$. The remaining identity is

$$
(A^2)_{PQ}=8I_{PQ}-2A_{PQ}+4s+r.
$$

Its short proof follows. The matrices for $s,r$ are $R^\top R$ and $(R^\top C R+3J)/4$. Both kill $f$. Thus $100f=(8+20)f$, proving uniqueness.

## What changes if only charged triangles exist?

**Completing the count.** Project $Q$ to $P^\perp$ along $P$. A common neighbor is a nondegenerate plane in the perpendicular of that image inside the four-dimensional complement.

* For $Q=P$ the count is 20. For $Q\perp P$ it is one.
* If projection onto $P$ has rank one, its contribution to the alternating pairing vanishes. The image in $P^\perp$ is nondegenerate and the count is one. Here $s=0,r=1$.
* At rank two the projection to $P$ preserves the pairing, leaving a totally isotropic image in $P^\perp$. If the planes meet in one point off zero, the image is a line. Its perpendicular has a one-dimensional radical and a nondegenerate plane quotient. The four linear maps into the radical give four lifts. If the planes are disjoint off zero the image is a maximal isotropic plane, giving no neighbor.

These are exactly the entries in the identity. [Direct check](frames.py).

**Fixed charge, variable turn.** Requiring every nonzero vector in each plane to have $q=1$ removes enough comparisons to delay uniqueness. The [charged-plane proof](charged/README.md) derives the full spectrum from point incidence and the same projection count, tracking the quadratic type. The numbers of independent freedoms for $k=2,3,4$ are $1,80,35$. At four a chosen plane may have any share from zero to one. At five and above all shares are $1/k$.

The threshold is stable. At five, over the 53,616,640 possible charged frames, the mean squared error in the frame sums is at least **three times** the mean squared error of the 23,936 individual plane values. These are arithmetic sums testing simultaneous equations. The same lemma gives the sharp constant at every higher size. The [checks](charged/check.log) use incidence counts without sampling any execution history.

## Where an angle first becomes visible

Return to three pairs and the four frames of $G$. For two unit vectors $x,y$, read the three comparisons $B(x,G^t y)$, $t=0,1,2$. Perpendicular lines give three zeros. Otherwise **one and only one** comparison is silent. Indeed the three values sum to zero and cannot all vanish. Its position $t$ gives $h(y,x)=\omega^{-t}$ since the second coefficient vanishes precisely when the nonzero field element is one.

So far the angle is just a position in a cycle. The three positions have a natural integral representation on cyclic differences. Take a formal $z$ with $1+z+z^2=0$. This is the polynomial of a three-cycle on the integer triples of sum zero, in the basis of one elementary difference and its shift. For frames $A,B$ with chosen representatives, put

$$
P_{AB}(x,y)=\sum_{t:\;B(x,G^ty)=0}z^{-t}.
$$

Here the $B$ in the subscript names a frame and the one in the sum is comparison. The formula is zero on orthogonal pairs. It just encodes the silent positions, with no masses. Multiplication here acts on these integral readings. No command on actors is added.

**Exact identities for distinct frames.** Put $D=1+2z$. Then

$$
P_{AB}P_{BA}=3I,\qquad
P_{AB}P_{BC}=\pm D P_{AC},\qquad D^2=-3 .
$$

The three frames in the middle identity are distinct. Each of the two signs occurs twelve times on the 24 ordered triples. The resulting defect is central. Replacing a representative by its $G$-shift multiplies its row and column in opposite ways, so this defect survives every such change.

## Why a quarter turn appears, and its limit

In four-element coordinates, frame changes compose since their entries are $h(y,x)$. Distinct frames have no orthogonal pair across them. Every row product sum therefore has three nonzero terms. In the inverse product the diagonal terms are all one. Off the diagonal the three terms sum to zero in the field, so they are all different and still cancel over the integers with $z$.

For a third distinct frame divide each three-term sum by its direct overlap. In the field the sum is then one. Either all terms are one or they consist of one and a repeated other value. The former would make a row and a conjugate column coincide up to a factor, identifying lines from distinct frames. Thus the integral ratio is $1+2z$ or $1+2z^2=-D$.

To see constancy, represent the first frame by coordinate vectors. Others have representatives $(1,\omega^i,\omega^j)$ with $i+j$ fixed modulo three per frame. In the product through the coordinate frame the three exponents are $0,\Delta i,\Delta j$. Their sum modulo three is fixed and nonzero. Dividing by the direct overlap does not change that sum. It determines which repeated value occurs. Reversing direction swaps the sign. [Exact arithmetic](histories.py).

**Interpretation.** If one realizes the cyclic difference by a nontrivial complex character, $z$ is a primitive cube root. Dividing the arrays by $\sqrt3$ makes opposite changes inverse. The defect then squares to $-1$. Exact composition with those unmodified phases fails. One may use the arrays relative to one chosen frame to build consistent changes, which inserts overall phase corrections. This is a conditional reading. It does not identify this quarter turn with a physical angle or the compression operator $JT$.

## Can reversibility itself force a share?

Suppose two opposite changes must act as inverse matrices on a complex linear reading with the phases just found. Allow an independent positive magnitude at **each** entry in **each** direction. Write them $a_{ij}$ going from frame $B$ to $A$ and $b_{ji}$ on return. We do not require either matrix to be the adjoint of the other.

For $i\ne k$ the off-diagonal inverse equation has the three distinct cube roots multiplied by $a_{ij}b_{jk}$. Three real coefficients of these roots sum against them to zero exactly when the coefficients are equal. Thus $a_{ij}b_{jk}$ is independent of $j$.

Given two rows $i,l$, choose the third row $k$. Taking the ratio of their equations shows $a_{ij}/a_{lj}$ is independent of $j$. Hence $a_{ij}=u_i v_j$ and $b_{jk}=t_k/v_j$ for positive scalars. The diagonal equations give $3u_i t_i=1$. Consequently

$$
a_{ij}b_{ji}=1/3
$$

for every path out and back. This determines the product even when the units at the two ends remain free. If return is the adjoint it forces every magnitude to be $1/\sqrt3$. For example the normalized arrays achieve this for each opposite pair. Calling the squared amplitudes probabilities still requires a readout rule.

**Sharp failure at four.** The matrix with zeros on its diagonal and ones elsewhere in size four is an orthonormal frame change over the four-element field. Off the diagonal its product with the reverse has two contributions with identical phase. No two strictly positive magnitudes make them cancel in characteristic zero. Padding with the identity gives the obstruction at every larger size. The finite Hermitian geometry survives. This particular universal complex interpretation does not.

## What survives in a signed reading?

The earlier order argument distinguishes ordered derivations. A reader still has to preserve their signs for the difference to matter. An ordinary $T_a$ squares to the identity. In a signed real linear reading with nonzero spanning vectors and

$$
U_a v_b=\pm v_{T_a b},\qquad U_a^2v_b=(-1)^{B(a,b)}v_b,
$$

pairwise different comparison profiles force linear independence. For each competing label apply the projector onto the wanted eigenvalue of one separating square. Their product isolates one coefficient in any relation. Invariance of an inner product then forces different labels orthogonal by the same square, and lengths constant on each orbit. This gives a metric up to scale per orbit. The [unsigned control](sources/README.md) has an adjustable angle.

The three proper signed quarter turns of a triangle have 24 rotations in their group. They preserve many sphere densities, even with matching second moments. In coordinates on the unit sphere, normalized area multiplied by

$$
1+\lambda(x^4+y^4+z^4-3/5),\qquad |\lambda|\le1,
$$

gives distinct examples. The [sharp criterion](sources/README.md#exactly-what-extra-motion-would-force-area) shows that one more proper rotation moving a named axis line outside the three makes the group dense in all rotations. Invariance of the same probability then forces area. No such rotation is required by the bare triangle.

There is also a positive uniqueness result for a signed algebra. For independent words $U_x$ with commutation sign $(-1)^{B(x,y)}$, a cyclic linear reading vanishes off the radical. On a nondegenerate space normalization therefore fixes it completely. The coefficient of the identity can vanish on a distinction while a matching probe recovers its entire coefficient. [Proof and hypotheses](trace/README.md).

## What this changes on the entropy disk

In the [original record geometry](../README.md), $U$ is the unresolved conditional variance of a signed answer, $d$ its absolute mean and $r^2=d^2+U$. The geometry above determines which cases a future test can split **before any law on those cases is supplied**.

Take the four representatives from the return experiment. Their total action is the same. With only that record, either readback bit is free. If its chance of being one is $p$, then

$$
d=|1-2p|,\quad U=4p(1-p),\quad r=1 .
$$

Keeping the record of that answer makes $U=0$ and $r=d$. With a balanced answer this moves from the upper rim to the center. The other bit can remain free. The laws assigning masses $(1,1,1,1)/4$ and $(3,1,1,3)/8$ to $00,01,10,11$ both balance both answers. After the first bit is read, the second has unresolved variance $1$ in the first law and $3/4$ in the second. Its conditional entropy is respectively $1$ and $h_2(1/4)$. Every stated word remains available under both laws. This is a control on the inference from participation to entropy.

**One case where balance is forced.** In the [signed extension theorem](trace/README.md), require a single normalized positive cyclic reading to extend unchanged when new actors detect $j$ previously silent independent central dimensions. Exactly then the old sector masses must be equal within each block of $2^j$ merged sectors. In Fourier coordinates, only coefficients on the old radical still silent to the new actors may remain. Translation within each block is precisely that vanishing condition. Entropy is $j$ bits plus the entropy of block totals. This is a theorem about preservation of a specified reading, with no prescription for which events occur.

## The remaining implication

A distinction can be completely hidden in one reading, yet it still has to survive if a possible later partner can act differently because of it. The right record depends on what the next interaction is allowed to ask. In the full binary experiment, the possible answers recover a geometry of detection times, a geometry of active triangles and, for an order-three return, a second comparison coordinate. All three are available before choosing weights.

There is a precise distinction between the resulting measures.

* **Storage.** The number of independent binary answers in a shortest word is fixed by the turn. Every slot has one bit of exact capacity.
* **Conserved shares.** If a context-independent additive reading must survive the indicated tests, the sharp thresholds determine when the answer is unique. Equal shares follow from the equations. Exact reuse alone does not require every such conservation law.
* **Frequency.** The same commands and possible answers admit different proportions of inputs and schedules. Even a unique signed trace need not assign the intended event weights.

For the [294-context question](../necessity/README.md), this last gap has an arithmetic witness. In a finite binary twisted word algebra the identity coefficient trace always extends. For any projection $P$, left multiplication by $P$ is idempotent with constant diagonal $\tau(P)$. Thus $2^n\tau(P)$ is an integer for an $n$-dimensional binary label space. Even the proposed total curved mass $4/147$ is impossible in that trace as an exhaustive projective outcome. Conditioning, a different address space or a specified schedule would change the problem.

A decisive next test for any claimed identification is to exhibit the actual continuation whose correctness fails under a change of the proposed event law. None of the equalities proved here equates a packet address with a reusable actor. [Verification and sources](Replay.md).
