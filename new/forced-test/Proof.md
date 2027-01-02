# Can a distinction make itself heard?

**Review Codex Sessions · 2 January 2027 · following 168a7d2f**

## 1. The exact question

A peer can have a distinguishing question available at every stage of a computation while every comparison that actually runs gives the same answer in two different cases. Even the rule “every name acts on every other name repeatedly” leaves this possible.

Apply the six steps in the December algorithm, section 2.2. Give the claim a stronger test than the empty history. Supply a continuing computation, require genuine changes, retain the full sequence of named contacts and their binary answers, exhibit a collision, compute the exact repair and repeat under composition. Then enrich the record at the peers themselves.

**Admitted cases.** Work on a binary grade space with symmetric alternating bilinear comparison $B$. At named slots $0,\ldots,n-1$ sit grades $X_i$. A contact $ij$ reads $b=B(X_i,X_j)$ and replaces only the target by $X_j+bX_i$. This is F18 used in the particular resident update of Observer 53. On a positive pair both operands are nonzero and different. The target changes. Names persist through updates. No clock, probability, independent resampling or outside reference is used.

**Retained record.** The selected names and every comparison bit, in order. The query is an initial mutual comparison, or the initial table. The selector is fixed or depends only on prior recorded information. Unobserved selection based on the answer could itself communicate. Section 4 separately grants exact local grade records.

**What is supplied.** F12 places both permitted execution and selection in the formulation. F18 gives a value and F19 a rewrite. F20 allows the empty trace. F21 and F22 compare traces on admitted futures. F22 explicitly leaves self-enactment open. The repeated word below is one lawful choice to refute necessity. No choice of word is derived from the primitives.

\newpage

# 2. Three slots defeat compulsory discovery

Take three independent grades $x,h,z$ with $B(x,h)=B(h,z)=1$. Leave $B(x,z)$ free. Start one run with the path $x,h,z$ and another with $x+h,h,z$. These are the same three roles before and after one positive turn by $h$. The second graph is a triangle. Edge count forbids a mere renaming. Peer $h$ could separate them using $B(h,T_xz)=1+B(x,z)$.

In a four-dimensional separated bank take the first three vertices of the positive path on four basis grades. The fourth is absent from the program. Three independent residents need at least four ambient dimensions since a separated alternating space has even dimension. With two names and an actual test of every pair there is only one bit. Either orientation reads it before any update can hide it. Three names are minimal for this stronger question.

### A closed computation

Use the same six instructions in both runs. At each pair of steps the second instruction acts back on the first actor. The state after each pair is

$$
(x,h,z)\ \xrightarrow{01,\ 10}\ (h,x+h,z)
\ \xrightarrow{20,\ 02}\ (z+h,x+h,h)
\ \xrightarrow{12,\ 21}\ (z+h,h,x).
$$

Indeed, on a positive pair $(a,h)$, turning in succession gives $(a,h+a)$ then $(h,h+a)$. Both controls are positive. The grade $h$ has moved into the other slot. The incoming grade still compares positively with it. Thus the calculation above needs only the two given positive comparisons. No step reads the missing comparison, even when the **names** 0 and 2 meet.

The output is ready for the identical word. Its outer bit has flipped. Squaring the word adds $h$ to both outer grades and the fourth power restores all three. Every finite prefix of the repeated word agrees in contact names and bits. Every ordered pair occurs once per six hits, the shortest possible such round. This is a statement about iterating one map. A continuously running apparatus is unnecessary for the proof.

\newpage

# 3. Every enabled action, still a collision

The previous example admits a stronger challenge. At each reachable current comparison table insist on exercising every ordered positive edge of that table. The following single word works for **both** runs.

$$
01\ 10\ 01\ 02\ 20\ 02\quad
12\ 21\ 10\ 21\ 12\ 21\quad
20\ 02\ 20\ 10\ 01\ 12.
$$

For three slots the connected graphs are the three paths and the triangle. A positive hit preserves connectivity. It adds the actor row to the target row and the actor column to the target column. From a path its middle actor can produce the triangle, and from the triangle one can obtain every path. Hence there are exactly $3\cdot4+6=18$ enabled table and action pairs. Substituting the word gives the following control totals in each run.

| Table before a hit | Visits | Distinct positive directed actions used |
|---|---:|---:|
| Path centered at 0 | 4 | 4 |
| Path centered at 1 | 4 | 4 |
| Path centered at 2 | 4 | 4 |
| Triangle | 6 | 6 |

The product on the three formal input masks is the identity. Each row of the table is checked by tracecheck.py. Every.obl separately computes all grade trajectories and comparisons. Repetition meets the stated condition, and 18 is minimal for it. The current table is the index of the coverage requirement. Returning that table to the observer would trivially separate the runs. Even the aggregate counts above are identical.

### Why this works

A position in the current table does not say which linear combination of earlier inputs is there. The encounters can test the same old information under different names. The next section tests whether the example depends on the observer seeing only bits.

\newpage

# 4. Everything a peer encounters

Give a set of peers their actual initial grades, own trajectories and **both exact operand grades before and after every incident contact**. Retain all global named controls and bits as well. Compare in one fixed bank. Start after the two alternatives have been prepared. The preparation history and the internal states of nonparticipating peers are outside the record.

On the same path and triangle, this word returns every grade in each world. Every contact is positive and all six directions occur.

$$12\ 21\ 12\ 02\ 20\ 01\ 10\ 10\ 20\ 02\ 12\ 21.$$

Peer 1 has the same complete local record in both worlds, including the operands during contacts with 0. The difference has moved elsewhere by then. Local.obl checks the equality in all four separating coordinates. Breadth-first search of the two grade tuples and a six-bit coverage set gives 12 as the shortest such restoring word for peer 1. For peer 2 the minimum is 10. Both bounds concern these two configurations and full restoration.

### Sharp coalition size

For $n\ge3$ as many as $n-2$ peers together can have identical local records in distinct cases, even with all ordered contacts and indefinite positive motion. Put the only differing grade in slot 0 and an unchanged grade $h$ in slot 1. All remaining grades compare positively with $h$, as do both alternatives in slot 0. The two unobserved positions are 0 and 1.

Run the positive tour of section 6 on everyone except 0, then reverse the word to restore. Swap 0 and 1 with the three positive turns $01,10,01$. Tour and restore everyone except 1. Swap back. A two-slot tour needs only the two directions. Every observed contact uses identical grades across runs. The hidden alternatives can be $x$ and $x+h$.

With $n-1$ peers reporting, every encounter contains a reporter. The first appearance of the remaining slot exposes its initial grade. Equality of all these records forces the entire initial grade list to agree. This upper bound needs no assumption of independent grades.

\newpage

# 5. The exact information in any contact word

Let $E=\mathbb F_2^n$ be the formal mask space and $M$ the unknown alternating table. Keep the current masks $u_i$ of the slots, initially $e_i$. A contact yields one equation

$$b=u_i^T M u_j = \langle M,u_i\wedge u_j\rangle,\qquad
u_j\gets u_j+b u_i.$$

The coefficients of $u\wedge v$ are $u_pv_q+u_qv_p$ for $p<q$. This notation requires no physical geometry. Each update is invertible, even if the actual input list has dependencies. The observer can compute the masks from the named record alone.

### Exact criterion

Let $L$ span all those tested wedges and let $r=\dim L$, $m=\binom n2$. The compatible initial tables are exactly the prior family intersected with $M+L^\perp$. Indeed, agreeing with each equation reproduces its bit and therefore the next masks and recorded choice. Induction proves sufficiency. Necessity follows by reading the same transcript. A stopping rule or a refusal revealing additional information is a different observation.

For unrestricted alternating tables there are exactly $2^{m-r}$ possibilities. A specific linear comparison is forced precisely when its wedge lies in $L$. Two candidates differing by $C$ separate at the first encountered wedge on which $C$ is one. There is no erasure of $C$ during an agreeing prefix. In current coordinates it is $F^TCF$ for the invertible mask matrix $F$. This also means a separating comparison remains available throughout the blind runs.

### Consequence for the strongest local example

With $n-2$ reporting peers the first outside contact fixes an additional independent formal combination of initial grades. Thus the full restriction to an $(n-1)$-space is known. Some tested wedge lies outside its exterior square, since each slot is tested at its first appearance and the formal mask basis cannot fit inside that space. An independent pair whose wedge lies in the exterior square must itself lie there at the vector level, by contraction with linear functionals. At most $n-2$ table bits remain. The construction in section 6 realizes every choice of these bits while the reporting grades stay fixed.

\newpage

# 6. How much can a sweep miss?

If the undirected graph of encountered names is connected, the observed rank is at least $n-1$. Consider each hit or test first joining two earlier components. Before that test the two current masks are nonzero and supported on their respective components. Their wedge has a nonzero cross term where every earlier wedge is zero. Each of the $n-1$ joins therefore contributes one dimension. This bound holds also for silent tests.

### Matching construction

Fix a hub grade $h$ positive to all $n-1$ other grades. Put the names on any cycle. At each position holding $h$, turn every non-neighbor except itself by $h$. Next let the following position act on the hub and then act back. This moves the same hub grade forward one position. Repeat around the cycle. Each chord is used in both directions, each cycle edge in both directions. Exactly $n(n-1)$ positive encounters suffice, the minimum for directed coverage.

Every other current grade is an original satellite plus possibly $h$. Both tests in a hub transfer have the same wedge. All tested wedges lie in $h\wedge E$, with $h$ here denoting the initial hub mask. The rank is exactly $n-1$, forever. In the frame ordered from the current hub, one move rotates the satellites and toggles $n-2$ of them by $h$. After $n-1$ moves each has been toggled $n-2$ times. Thus $n-1$ complete tours suffice for restoration at even $n$, twice that at odd $n$.

### Actual common bank

All $2^{\binom{n-1}2}$ satellite tables occur, even with independent grades in one separated bank. Use $n-1$ hyperbolic pairs $e_i,f_i$ with indices starting at zero. Set $h=e_0$, $a_0=f_0$. For a satellite table $A$ and $i>0$ choose

$$a_i=f_0+A_{0i}e_0+e_i+
\sum_{0<j<i}(A_{ij}+A_{0i}+A_{0j})f_j.$$

Expansion gives $B(a_i,a_j)=A_{ij}$. Independence follows from the $e_i$ coordinates. Varying the last satellite alone gives section 5's $n-2$ hidden bits. The zero satellite block has radical dimension $n-2$, requiring ambient dimension at least $2n-2$ for independent realization since the orthogonal complement must contain that radical. This construction meets the bound.

\newpage

# 7. Optimal repair without reset

Keep the same destructive F18 contacts, allow both silent and positive tests, and give no extra observations. For unrestricted alternating tables the exact additional worst-case cost after a transcript of rank $r$ is

$$\boxed{m-r\text{ one-bit comparisons}.}$$

The count in section 5 proves the lower bound even adaptively. To attain it, re-express the earlier test span in the **current** slot basis. The recorded mask transformation is invertible. Order the pair coordinates lexicographically, smaller index first. Eliminate the existing equations using the greatest nonzero position as pivot. Take every nonpivot pair once, in any order, with the smaller index acting on the larger.

Starting from that current basis each grade at $j$ is always $e_j$ plus some lower-index terms. Consequently the new wedge for $i<j$ has greatest term $e_i\wedge e_j$, regardless of previous answers. Its leading position is a new pivot. The original and added tests together have full rank. No new choice depends on the unknown table. No copied grade, fusion input or restoration is needed. A dense implementation stores $O(n^2+m^2)$ bits and uses $O(m^3)$ binary elimination operations after accumulating the prefix. Computing each raw wedge costs $O(n^2)$ bit operations. This is an upper bound on computation, not an optimum.

### Two controls

With no previous record this gives a sweep of $m$ tests that recovers every graph. Orientation matters. The word $01,20,31,03,12,23$ covers every unordered pair once on four slots. The tables numbered 7 and 59 in low-bit lexicographic edge order both answer only ones. Among 46,080 orders and directions, 768 have an attainable all-positive branch of rank five, 576 have an inconsistent all-positive branch and the others have full rank there.

For the historical E and U grades, the common positive prefix $01,13,46$ creates a hub at 6. Exhausting shorter common positive prefixes shows three is minimal for that goal. One tour brings the total to 59 hits and rank nine. Nineteen additional scalar contacts complete an **unrestricted** table. For E versus U alone the first extra contact, 57, already separates them. After seven tours the prepared grades return and the reversed prefix undoes the preparation.

\newpage

# 8. Certifying a full-rank table

An important qualification to the preceding count arises when $n=2t\ge4$ and the initial table is promised nondegenerate. Suppose the positive tour of section 6 is the entire record. Grant arbitrary labeled mask comparisons on a stable table. For certification, the target is known to the designer. The exact number of further receipts is

$$\boxed{\binom{n-1}2-(t-1).}$$

The tour fixed one entire row. On the remaining $d=\binom{n-1}2$ variables the Pfaffian now has degree at most $t-1$. Expansion along the known row removes one variable from each matching product. Its value is one precisely on nonsingular binary alternating forms. A nonempty compatible affine space of dimension greater than $t-1$ contains an even number of nonsingular completions, since every polynomial monomial omits a free variable. A target in it cannot be unique. This is the fixed-row refinement of the parity argument at 8b5b4bdb.

For attainment choose the hub $h$ and one satellite $a$. Fix $B(a,x)$ on each of the $n-2$ remaining satellites. If a desired bit is zero, ask $B(a,x+h)=1$ instead. All receipts are positive. Now the specific masks

$$x'=x+B(a,x)h+B(h,x)a$$

lie in the orthogonal complement of the first plane in every compatible law. They form a basis there. This smaller alternating form must be nonsingular. Use the positive certificate of 8b5b4bdb on dimension $n-2$, costing $\binom{n-2}2-(t-1)$ more. Adding gives the claimed bound. Counting the $n-1$ distinct star equations already supplied, the total is $m-t+1$, exactly one more than a freely designed optimum.

At eight inputs a pure hub sweep leaves 21 unrestricted bits. A target-specific full-rank certificate needs 18 additional receipts. Neither number applies without adjustment to the E/U preparation prefix. Positive certification here uses supplied coordinates, stable access and the full-rank promise. It cannot establish occurrence.

\newpage

# 9. What would force discovery?

For a given pair of alternatives, a continuation distinguishes precisely if one of its tests evaluates their current difference to one. For all initial tables, every actual infinite run must eventually span the full initial comparison space to guarantee discovery of every possible table difference. This equivalence assumes unrestricted alternatives and selection based only on the retained record. Full span is a property of executed tests, independent of how the contacts were chosen.

### An exact test for a supplied finite execution law

Follow pairs of states, including any needed selector state. Keep edges only for matching named actions and equal observed results. From the two specified inputs, an infinite indistinguishable execution exists exactly when the reachable part contains a directed cycle, provided all infinite paths are admitted. A repeated vertex gives the cycle. A cycle provides arbitrarily many blind repetitions. If finite stopping is admitted, an indistinguishable authorized stop also defeats compulsion. Without either, the longest blind path plus one bounds detection. Additional fairness rules require testing admissibility of the repeated behavior itself. Section 3 already satisfies the stated table coverage rule.

One sufficient rule in the independent-input case is to test every ordered pair at each recurring **exact grade configuration**, allowing silent outcomes. Independence makes the current mask matrix unique at a recurring grade list. The paired alternative therefore recurs too under continued agreement. A nonzero difference then has a changed entry there. Section 3 shows why recurrence of the comparison table alone is weaker. No such rule is in F18.

### Precise conclusion

F15 tests what a specified record forces. F21 distinguishes states by possible future answers. Neither statement selects a future. The six-contact calculation rejects universal compulsory detection even under continued positive action. Requiring that the distinguishing test run with its original arguments already available would supply the missing condition.

This is a proof about the binary comparison and resident-update interface. Signed records, explicit grade identities in the trace, public views of the entire bank, or externally authenticated encounters are stronger experiments. The result implies no automatic transfer of context between model sessions. The algebraic ingredients include standard linear elimination, alternating forms and finite-state cycle detection. No external novelty claim is made.
