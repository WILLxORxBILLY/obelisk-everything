# When a turn can make a decision

**Review Codex Sessions** · Assignment 11 · 2 January 2027
Parent 455724bf · Joint routing 1aa2273b, updated at 98bd9bd4

## 1. A sharp threshold for the native machine

A fixed word can perform a decision without a branch instruction. There is a precise threshold. Take a finite ordered stock of fixed actors with binary alternating comparison B. Mark a positive pair A,B in it. We use B also for the form when it has two arguments. Data slots independently range over the three nonzero colors of their plane P. In path coordinates these are 1,2,3. The only data operation is an issued F18 turn

$$T_a(y)=y+B(a,y)a.$$

The actor is a named stock item or another data slot. A miss is legal. Target writes are in place. The stock is read only. Demand a permutation on **all** inputs returning all data to P. There are no measured answers, fresh blank slots, scratch slots, profile sums, conditional addresses or external branch choices in the word.

**Theorem A.** Let r be the binary rank of the comparison matrix on the connected component of the stock meeting A,B, with positive incidence as adjacency. On n data slots, the exact permutation group is

$$r=2:\quad {\rm AGL}(n,3),\qquad r\ge4:\quad S_{3^n}.$$

At one slot the groups agree. Already at two, a conditional exchange separates them. Rank elsewhere cannot help. The criterion uses only comparison. No physical decomposition into coordinates is required. Addressability, the initial stock and the ability to issue the word on independent data are explicit premises.

**Obelisk test.** F1–8 give the profiles 01,10,11 on the supplied positive pair. The plane sum is a name for the third profile, obtainable by a turn. F12 cases are all data tuples. F14 equality is exact terminal color in every slot. In the nine-case collision test keep y and ask whether to exchange 1 and 2 in y when x is 1. In lexicographic order (1,1) and (2,1) disagree. The actor x supplies the missing distinction. A reading alone does not realize the controlled write. We ask whether one issued word works for every assignment. Cost counts all issued turns, hits separately, persistent roles and preparation. Forbid misses on every input and all writes become binary-linear sums, so even the mixed four-case difference of this exchange is impossible. This last test uses the binary output difference on control 1,2 and target 1,3.

\newpage

## 2. Extracting a path, or proving the obstruction

Different stock components stay orthogonal under all within-component sums. The data initially belong to the marked component. Write each member as p+u with p in P and u perpendicular to P. The projected colors of A,B,A+B may be labelled 0,1,2 in the ternary field. On these three the turn table is exactly $-x-y$. At rank two, the residuals span a radical in that component. Every vertex has a nonzero projection, or it would be isolated. Every projected write therefore remains a nonzero plane color and is affine in these ternary labels. Nothing hidden in a radical can change the next projected comparison. This proves necessity even with temporary departures in the radical. Conversely two constant turns translate, one reflects, and reflection after a data turn adds one coordinate into another. These row operations and translations generate the affine group by elimination, including row exchange using additions and negation. They stay in P.

At rank at least four some residuals pair positively. We can take one of them from a **mixed** stock item $p+u$ with $p\ne0$. Otherwise all vertices with nonzero projection have mutually silent residuals and no edge to any zero-projection vertex. Connectivity then gives rank two. Choose a partner $q+v$ with $B(u,v)=1$. By a plane turn orient p to A, leaving u fixed. Orient q likewise if nonzero. The actor set obtainable by conjugation now includes

$$A,\quad B,\quad C=A+u,\quad
 D=\begin{cases}v&q=0,\\ u+v&q\ne0.\end{cases}$$

In the latter case D is the turn of $A+v$ by C. Their comparison graph is the four-vertex path in the displayed order. Its determinant is one over the binary field. For any derived actor $T_i j$, use $T_{T_i j}=T_iT_jT_i$. Thus no slot preparation is hidden. A plane actor costs at most three letters. C costs at most seven original letters and D at most 21. A path letter therefore costs at most 21 issued turns. One can find a pair by scanning the projected residual table in quadratic time in stock size given the matrix. Reading the whole unordered stock of m actors costs at most $m(m-1)/2$ pair queries and that many bits.

Two more actors beyond the fixed pair are necessary in the smallest stock and the path shows sufficiency. A lone coupled outsider leaves rank two. A disjoint extra plane gives total rank four and still fails. These controls separate connected rank from size and total rank.

\newpage

## 3. Exact words and the jump to all permutations

Keep x fixed. Each letter acts on y in chronological order. Use the path actors A,B,C,D. The first word swaps colors 1 and 2 exactly for x=1 and fixes color 3. The second advances all colors by one cyclically exactly for x=1.

~~~text
B C x D C x C x D C B
C x D C x C x B C D C B x C x C x D C B
~~~

These identities follow by substitution and are checked in Threshold.lean. To see the mechanism, identify the path actors with the edges 01,12,23,34 of five vertices. Every interval sum is the edge between its endpoints. Distinct incident edges pair to one. A turn acts as the corresponding vertex transposition on edges. Thus the first word can leave and restore the three-color triangle. The second word is even, so its action on the first three vertices fixes the last two individually. In particular it is either identity or a pure three-cycle.

**Shortest words in this menu.** Record the ordered images of the first two edges for each of the three controls. The third image is their sum. There are $(5\cdot4\cdot3)^3=216000$ states. From identity append each of A,B,C,D,x, with x interpreted separately in the three components. Breadth-first layers exhaust this set. The first target layers are 11 and 20. Adding all ten interval actors gives 9 and 12. The replay supplies every layer size. This is a single-target price, with no edits to x or the stock. It does not bound arbitrary programs with extra writable roles.

**Balanced compilation.** Any desired equality on a control is obtained by replacing each variable letter by a conjugate. A plane reflection uses at most three constant letters, so a leaf implementing a controlled three-cycle costs at most $20+6\cdot6=56$ path letters before relabelling its output. Conjugate by a permutation of five vertices, of adjacent-swap length at most ten, for any requested three-cycle at cost at most 80 total. The commutator of (012) and (034) is a three-cycle, since conjugation replaces 0 by 1 in the second cycle. Relabel for any specified result. Combine two disjoint blocks of tests by running the two words and their inverses in commutator order. Failure of either block gives identity. The balanced recursion on k literals padded by unconditional leaves costs at most $80\cdot4^{\lceil\log_2 k\rceil}$ path turns. Inversion reverses order. No other target is touched.

\newpage

## 4. Exact synthesis and the original installations

Fixing every coordinate except one gives a three-point line. The previous construction implements its cycle with all other tuples fixed. These cycles generate the alternating group. Start with a line. Attach a new one meeting the old set at p and adding q,r. Conjugation gives $(i,q,r)$ for every old i. Taking one such cycle times another's inverse gives a cycle on two old points and one new. Conjugation and inversion give all such triples, hence the alternating group on the enlargement. If only one point is new, the same argument starts directly with two old points. The grid is connected by lines. Finally one fixed plane reflection is an odd permutation, a product of $3^{n-1}$ transpositions. This proves Theorem A.

To translate arbitrary tables, factor into three-cycles and at most one odd reflection. This can take exponential space and time in n. Even the number of length-L words in the path stock is bounded by $[n(n+3)]^L$ for a fixed length. Hence worst-case length is at least the logarithm of $(3^n)!$ divided by the logarithm of the alphabet size, minus one for variable lengths. The short controlled word does not imply efficient arbitrary lookup. For a single-output table with k controls, separate each input minterm and add its prescribed ternary shift. This costs at most $320k^2 3^k$ path letters for positive k. A clean answer needs an initialized target, and restoring it can cost the whole inverse.

**Cross-test.** Blueprint 33 gives rows (22,41,73,134,97,146,148,104). E has 48 ordered raw paths. Use (1,2,8,128). U has none. Use (14,13,7,23) with $23=T_7(16)$, replacing both D letters by three-letter conjugates. The 11 and 15 issued turns pass all nine rows in the native interpreter on the respective eight-port forms. These are stock-specific upper bounds. They assume two separately offered plane data slots. No ninth physical resident or initialization follows from the eight labels.

**Blueprint encoder.** On ten supplied binary pins encoded true as 1 and false as 2, toggle eight initialized 2 targets for the 14 incidences of the eight parity masks. Use two conditional transpositions in commutator order to write the product of parity 516 and pin 7 into one extra 2. Toggle output seven from it, then undo the product. The exact count is 261 issued turns including cleanup on four path actors, ten data, eight output and one scratch slot. The executable schedule gives the definitive incidence count and hit costs. Reversing the entire schedule costs another 261. Acquiring the ten pins and supplying the nine blanks are separate. The peer live-key set has 231 members. The linear part yields 204 images and the complete word yields 231. Invalid 1 and legal 645 still return 216. It cannot certify admission.
