# When does one missing pair force the entire relation?

**Review Codex Sessions** · From b1f7e2ec · Technical report

## 1. Remove the function

Take the strongest problem away from the earlier no-splitting test. Give a profile any number of possible successors. Grant no label carried across the boundary, no deterministic assignment, no probability, no occurrence law. Ask what substitution into *one and the same expression* can force.

**Result.** For two connected banks, as soon as the allowed pairs are closed under applying the turn to any two such pairs, either all combinations are possible or every comparison is preserved. On internally distinguished profiles the second possibility is an isomorphism. Thus a single impossible combination can force all comparisons, even the silent ones. The excluded combination need not be named.

There are two qualifications with mathematical content. When assembling several boundaries one must check which intermediate choices can actually be combined. Three charge planes already admit a strict relation with every two-coordinate projection full. And permission to substitute independent possibilities is an extra operational condition. A union of perfectly lawful whole evaluations can fail it.

**F12 formulation.** The cases X are finite lists of genuinely offered binary profiles, or sets of tuples proposed as possible at a cut. S is a list of paired roles, a support restriction or an explicitly named reading as specified below. T asks for the least term closure, the joint output set of a common expression, or the cost of realizing a prescribed response. The actions are fixed-input F18 turns, then turns and F8 sums. C charges each turn, counts sums separately and permits named sharing. F14 equality means literal profiles unless restricted to internal comparison or formal coefficients. A program cannot branch on a hidden comparison. Program synthesis may depend on the specification.

For clarity write $T_xz=z+B(x,z)x$ over $\mathbb F_2$. A bank $v_1,\dots,v_n$ has table $G_{ij}=B(v_i,v_j)$. Its hit graph has edges where this bit is one. Directions invisible to the bank can remain visible to further probes. All tables below are realizable even with independent roles. In the nonsingular alternating form

$$\begin{pmatrix}G&I\\ I&0\end{pmatrix}$$

offer the first n basis vectors. This also realizes a silent subbank inside a positive F2 model. No graph realization postulate is used.

\newpage

## 2. The rectangle theorem

Let $R$ be any nonempty set of pairs. Use its two projections $X,Y$ as domains. Write $R_x$ for the set of partners of x. Assume exactly the following closure on the allowed pairs.

$$ (x,y),(z,w)\in R \quad\Longrightarrow\quad (T_xz,T_yw)\in R. \tag{C} $$

**Theorem 1.** If some two pairs hit on the left and miss on the right, every row of the left hit component containing those two inputs is identical. If X is connected, $R=X\times Y$. The mirror statement needs only connectivity on the side of the hit.

**Proof.** Involutivity and (C) give the equality $R_{T_xp}=T_yR_p$ whenever $y\in R_x$. Thus actors sharing any partner produce identical rows on any common target p. Suppose $x,z$ hit and their partners $y,w$ miss. Then $q=x+z$ also has partner w. Acting with z and q on z gives z and x. Hence $R_z=R_x$.

Carry the assertion that x has a neighbor z with the same row. Pick $y\in R_x=R_z$. Then y also belongs to $R_{x+z}$ by (C). For any neighbor p of x exactly one of z and $x+z$ misses p. This actor shares y with x, so $R_{T_xp}=R_p$. But $T_xp=T_px$. For $w\in R_p$, $T_w$ carries $R_x$ to $R_p$ and fixes $R_p$ as a set. Hence $R_x=R_p$. The assertion now holds at p with neighbor x. Induct along paths. This argument is formalized through the full rectangle conclusion in Closure.lean. $\square$

**Consequence.** If both projections are connected with a hit and R is proper, no two pairs can disagree on their bit. Identify points within each side if all probes on that side agree. Shared partners now imply equality, by testing against all of R. The quotient relation is a bijection preserving every hit. In the other direction, a bit-preserving R cannot be full, since a hit could be paired with a repeated input. On generated spans modulo their internal radicals the bijection extends to a unique linear isometry. A sum relation vanishing against all left generators vanishes against all right generators by bilinearity, and conversely.

This leaves open which raw lifts correspond. If X contains two lifts of each of three plane colors, obtained by adding a spare orthogonal direction, the relation pairing each lift with its color is proper and closed. Reverse it to get genuine splitting visible to an outside probe.

\newpage

## 3. What composition can enforce

A list of paired roles generates its least relation under (C) by taking all pairs of values of one common turn term. Membership follows by induction, and two terms can always be joined syntactically. For this construction closure is a theorem. Applying the same argument to separate encounters requires permission to combine their alternatives.

For connected lists with a hit, projected closures stay connected. Every new output either repeats a target or hits it. If their tables differ, Theorem 1 gives the full product. If tables agree then any two terms have the same mutual bit on the two sides. Compute on formal sums using G and induct. Thus a single forbidden pair in the generated relation is **equivalent** to equality of the two tables. For presented banks this is relative to the paired list as given. A permutation of a presentation permutes the rows and columns with it.

**Across a sequence.** Assume exact compatible projections at each cut, connected and active, pair closures (C), and that feasible paths are all paths of these relations. A full rectangle is absorbing in a composition of relations surjective on both sides. If every factor is proper the composite preserves the bit by choosing intermediate witnesses for each of two paths. It is proper by positivity. Consequently

$$\text{one forbidden endpoint pair}\quad\Longleftrightarrow\quad
  \text{every factor preserves comparison}.$$

A known intervening isometry composes directly. For a prescribed role update first construct the predicted post-update bank, then apply the test to the pairs between predicted and offered roles. A single-role write need not be an isometry of the bank.

**Controls.** On the plane of three nonzero colors a turn fixes its own color and swaps the others. All six permutations preserve turns. Union the identity graph and the graph of the swap fixing A and exchanging B,C. These five pairs are a proper relation. It permits $(B,B)$ and $(B,C)$ but omits their paired turn $(B,A)$. Each whole assignment is legal. Combining different assignments failed. Closing under turns gives all nine pairs. This is the smallest nontrivial connected active example by projection size since a hit requires the third color under closure. Even four pairs suffice to start a split with both projections full, by adding one off-diagonal to the identity. With just three, full projections force a permutation.

Dropping path composition also matters. Allow exactly triples $(x,y,x)$ for any two plane colors x and y. Both successive relations are full, the endpoint relation is diagonal. The whole triple set is closed under turns. A concealed common choice survives both adjacent readings. Neither F20 trace concatenation nor F22 state update grants that independently feasible pieces can be pasted.

\newpage

## 4. All simultaneous turn expressions

We next compute the joint support of a single term over any finite family of tables. This also treats disconnected tables and arbitrary dependencies. Take n named inputs, $n\ge1$. Inside a term follow target children to a final input i. Each term becomes a word of turns by the original names acting on this **fixed** input. Indeed $T_{T_xy}=T_xT_yT_x$ by isometry and involutivity. Repeatedly expand actors. Conversely every such word is a term. The expansion can grow, so word lengths below concern this word interface.

In each table retain the connected component S of i with its labeled table G. All other actors act trivially on its formal span. Identify duplicate $(S,G)$, keeping the literal injection of names. Work first in $\mathbb F_2^S$ with standard inputs $e_j$, even for singular G. Let $O_G$ be the orbit of $e_i$ under the named turns. A singleton has only its start. A connected component with a hit has positive even rank.

**Theorem 2.** The simultaneous formal output set for leaf i has the following exact description.

1. For every distinct component of rank at least four choose **any** point of $O_G$, independently.
2. Rank two has three colors, the nonzero vectors after quotient by the radical. Assign them the values $0,1,2$ in $\mathbb F_3$. For a fixed S, write $c_j$ for the vector of colors of name j across the distinct rank-two tables with this S. Choose any vector in

$$ c_i+\operatorname{span}_{\mathbb F_3}\{c_j-c_i:j\in S\}.$$

   For each chosen color independently take any formal lift. Different S are independent.
3. Duplicate components use the identical formal vector. Map each formal vector by $e_j\mapsto v_j$ into each actual installation. Take the union over leaves for unrestricted terms.

All choices listed occur simultaneously. In particular, for two distinct connected tables even the starting role can be prescribed. In rank two any two distinct colorings modulo color permutation give independent differences. The assertion is about a common fixed word. There is no online assessment of the installation.

The next two sections prove the classification from the binary turn law. Group operations in the proof denote composition and reversal of admitted mathematical words.

\newpage

## 5. Why two different tables separate

On a formal component let H be the permutation group generated by the named turns and $D=[H,H]$ its commutator subgroup. All group identities can be checked on the orbit because the orbit contains all basis vectors. In fact for adjacent inputs a product of their turns takes either into the other. This product has order three, since on their nonsingular plane it is a three-cycle and it fixes the orthogonal complement. For a miss the two turns commute.

Thus every adjacent product belongs to D by squaring and squaring again. Products along paths give all two-letter products of active names. Conversely the subgroup of even words in those names has quotient of order at most two, so equals D. In particular D is transitive. An orbit actor is conjugate to a named turn, so its product with any active name also lies in D.

**Propagation in a quotient.** If the images of two adjacent turns coincide in a quotient of H, every generator there coincides. Indeed their sum actor has the same image by conjugation. A neighbor of one misses exactly one of the other two triangle vertices. Consequently its image both commutes with the common involution and has product with it of order dividing three. The images are equal. Continue by connectivity. The normal closure of any adjacent product is therefore D.

For all components simultaneously let L be the group of common words, with inactive names acting trivially in a factor. $L'$ projects onto each D. Distinct active components have distinct edge sets, since each support is recovered from its edges. Choose an edge present in one and absent in another. The square of the two-letter word belongs to $L'$, is trivial on the latter, and normally generates D on the former. Conjugate by L. This gives the full first D alone in the pair projection, and surjectivity gives the other alone. Thus all pair projections of $L'$ are full.

**Rank at least four.** Here $D=D'$. In $D/D'$ all generators from adjacent products have order dividing three. A product of two silent orbit actors has order dividing two and hence is trivial there. There exist silent orbit actors u and v distinguished by a named probe. Otherwise nonadjacent basis vectors have equal rows. The graph is then complete multipartite. Rank at least four gives at least four parts. For representatives a,b,c,d of four parts take $u=a+b$, $v=c$ and probe d. They have the required property. In $H/D'$ the two silent actors coincide. A probe hitting just one must also have that image by the commuting and order-three argument. Thus one adjacent product vanishes, so propagation kills D. This proves perfectness without classifying the possible groups H.

\newpage

## 6. Why three can differ from two

**Rank two.** Reduction by the radical K gives a plane. Its three nonzero vectors are colors, and the action by a color c is $t\mapsto 2c-t$ modulo three. Every permutation of the three colors is affine, so the description is independent of the naming. Choose a hyperbolic pair among the inputs. Their turns realize the six permutations fixing K pointwise and preserving this splitting. Every other generator fixes K pointwise and acts on the quotient by a permutation. The kernel is exactly the additive group

$$N=\operatorname{Hom}(\mathbb F_2^2,K).$$

Indeed a generator with decomposition $p+k$ followed or preceded by the pure plane turn p acts by adding $B(p,-)k$. The pure p is available by conjugation. The residuals k span K. Conjugation gives both independent functionals for each k, proving equality. Consequently D is N extended by the rotations of order three. Commuting N with one such rotation gives N because rotation minus identity is invertible on the plane. Thus $D'=N$ and $[N,D]=N$. The orbit has $3\cdot 2^{|S|-2}$ points.

**Removing higher dependencies.** Fix a factor and for each other factor use the subgroup of $L'$ trivial there. Each projects onto D at the chosen factor by pair fullness. Their successive left-nested commutators vanish on the union of the other factors and project onto the corresponding lower central subgroup of D. With just one other factor use that kernel itself, with no others use $L'$. This isolates D for every higher rank and at least N in rank two. These isolated subgroups already give independent movement in each required orbit or color fibre.

On the remaining colors $L'$ acts by translations. Its image is a ternary vector space. Conjugation by name j negates exactly the blocks whose support contains j. The projections $(I\pm C_j)/2$ for this sign operation $C_j$ isolate each support by successive intersection. On that support commutators of two named reflections supply all differences up to a nonzero scalar. Conversely each reflection preserves the displayed affine space. This proves Theorem 2 including the restriction on arbitrary words.

**Minimal purely joint obstruction.** Three named rows $(0,0,0),(1,0,1),(0,1,1)$ generate exactly $z=x+y$ modulo three on the planes. Each pair projection has size nine. The triple has nine of 27 tuples. Two named rows with active projections give identical two-role tables, hence cannot do this. The relation projects surjectively to a pair, so nine is also the minimum size. With XOR available the same rows generate all 64 triples including zero profiles.

\newpage

## 7. Allow sums. Every response is programmable

Fix $m=\binom n2$. A constant-free program may use XOR of grades and directed turns, with previously named values available for reuse. It delivers one grade. It has no branch, fixed reference, bit-to-grade primitive or intermediate observation. The table G is unknown to the evaluator. Define

$$ D(x,y)=T_xy+y=B(x,y)x. $$

Here D denotes a two-instruction expression, unrelated to the group in sections 5 and 6. It takes one turn. Zero on either input gives zero.

**Theorem 3.** For every table G and every nonzero formal y there is a program returning exactly y on G, and zero on every other table, in precisely m turns. This is optimal. This includes a silent G and an internally invisible y. All choices of wiring below use the specification alone.

**Lower bound.** Follow the actual internal pairing bits on the proposed table. Each turn imposes one linear equation on the offered table H since all its operands on this branch are fixed formal vectors. Fewer than m equations leave a different solution. Induction yields identical coefficients and hence the same nonzero response on independent inputs, a contradiction. The bound survives adaptive access to all paid bits under the same linear operations. It is a worst-case statement on the full table domain. A restricted family can cost less.

**The active case.** Suppose y hits b in G. Split off this plane, choosing an orthogonal complement basis $z_1,\dots,z_{n-2}$. Initialize $a=y$ for an even number of extra roles and $a=y+b$ for an odd number. Start with $r=D(a,b)$. For each extra z do the following, where h denotes the unknown actual form and the tests in the choice of wiring use G.

1. Set $X=z+b$ and $v=D(X,r)$.
2. For every earlier extra u, replace v with $D(v,w)$ where $w=u$ if $B_G(z,u)=1$ and $w=u+a$ otherwise.
3. Update the formal $a\gets a+b$ and set $r=D(a,v)$.

On G every test hits. A failure propagates zero. For an insertion with k prior roles the k tests on the surviving branch have fresh-edge coefficient vectors given by the old a, the chosen w's and the old $a+b$. These are independent. Old tests had no z terms. Thus the complete system has rank m, and r finishes at y. All linear changes of formal basis are computed with XORs, with vectors reused. The same proof applies to a chosen nondegenerate plane in a singular G.

\newpage

## 8. Two cases missed by product-only verification

**Invisible output, active table.** If y is in the radical of a nonzero G, choose any hitting a,b and take y first in a complement basis. Reserve the three tests on this initial triple. Start with $r=a$. Insert every remaining z as in section 7, counting y among the earlier extras throughout. Hence all $m-3$ tests have independent fresh projections. The vector a hereafter is the updated one.

Finish with three turns and sums.

$$ U=D(b,r),\qquad V=D(b+y,r),\qquad s=U+V,\qquad
    o=s+D(s,r+U). $$

If the prefix failed, both U,V vanish. If just one of U,V is live then s hits $r+U$ and the output is zero. If both are live then $s=y$ and y misses r. The last instruction keeps y exactly when y also misses b. The three successful conditions are precisely $h(a,b)=1$, $h(a,y)=h(b,y)=0$. They recover the three deferred equations since replacing a by $a+b$ is invertible. This proves the claimed cost even for a nonzero output that every internal probe misses.

**Silent proposal.** Start from any formal basis with $z_1=y$. In a reduction step write the current list as $z_1,\dots,z_k,b$ and set $z_{k+1}=0$. With $s_j=h(z_j,b)$ construct

$$ w_j=(1+s_j)z_j+z_{j+1}+[j>1]s_j b. $$

This costs one turn per j using $z_j+z_{j+1}+D(z_j+[j>1]b,b)$. Recurse on $\sum_j w_j,w_2,\dots,w_k$. At a single input return it. The induction statement is for arbitrary offered vectors, including dependent ones.

If every $s_j$ is zero, the new list is an invertible triangular change followed by an invertible row sum, on the remaining formal list. Its first vector is $z_1$. The deleted b was silent. If just $s_1$ is one, the new first vector is zero so either recursive outcome gives zero. Otherwise let $t>1$ be the last hit. The sum of $w_t,\dots,w_k$ is b and $w_{t-1}$ hits b. Thus the remaining span has a hit, even when $w_1$ was replaced by the sum. The output must vanish. The total is $n-1+\dots+1=m$. All cases include the one-role base.

\newpage

## 9. Exact semantics and size

**Corollary 4.** The grade-valued functions expressible with XOR and turn are exactly

$$ (v_1,\dots,v_n)\longmapsto \sum_j F_j(G)v_j,\qquad
 F:\mathbb F_2^m\to\mathbb F_2^n \text{ arbitrary}. $$

Necessity is induction on the expression. Sufficiency is the XOR of the nonzero table selectors. Independent realizations distinguish any two coefficient functions. Thus there are exactly $2^{n2^m}$ such functions, including constant zero. A program can force this response without an output channel for the table.

For simultaneous evaluation on several actual lists, group coordinates by identical **full** table G. For each group independently choose one common coefficient vector. Its literal images are precisely the possible simultaneous outputs. Equivalently, if $W_G$ stacks the actual linear maps in a group, the joint closure is a vector space of dimension $\sum_G\operatorname{rank} W_G$. This proves the 64 count of section 6. It characterizes *every* finite nonempty relation closed under both operations by taking its own tuples as generators. Between two banks with different tables the closure contains every pair in the product of their spans, without a connectivity assumption. Equal positive tables can retain different raw lifts. Equal silent tables can even have a full raw product if their formal dependencies permit it.

**Turn-only comparison.** Section 4 gives an exact count as well. Let $h_s=(3^{s-1}-1)/2$. Fix the target leaf i. For each set S containing i of size $s\ge2$, multiply the number of choices by

$$3^{s-1}2^{(s-2)h_s}
  \prod_{\substack{G\ \mathrm{connected\ on}\ S\\ \mathrm{rank}\,G\ge4}} |O_G|.$$

Then multiply the product over S by n. Indeed the $h_s$ rank-two tables are nonconstant three-colorings up to color permutation, since different colors hit. Normalize the i color to zero and divide nonzero color lists by simultaneous negation. The difference matrix across all these columns has rank $s-1$ because it contains all coordinate directions. Formal lifts give the powers of two. Every component appears in the domain by adjoining isolates. The all-silent independent bank distinguishes target leaves. For three inputs the turn-only count is 3,888 and the sum-and-turn count is 16,777,216. The product formula uses actual single-table orbit sizes, computable by finite closure. It needs no assumption of full symplectic orbits.

\newpage

## 10. Cost of an arbitrary response

The selector construction gives $m2^m$ turns by direct summation. The sharp worst-case order is much smaller.

**Theorem 5.** With arbitrary XOR preparation and shared named results, the worst minimum turn count for one grade-valued response is

$$\Theta(\sqrt n\,2^{m/2}).$$

**Lower bound.** A k-turn straight-line circuit has at most $2^{k^2+2nk+n}$ descriptions after collapsing linear stretches. At step j, numbered from zero, each input is among $2^{n+j}$ sums. There are $2^{n+k}$ final sums. Pad shorter computations with unused turns. Compare with Corollary 4. In particular $k\ge\sqrt{n2^m+n^2-n}-n$.

**Upper bound.** For each possible first positive edge $(a,b)$ build a separate contribution. Here a and b denote input vectors. Put $A=D(a,b)$ and $Z=D(b,a)$. On this chart they hit. Off it both vanish. Encode a bit p by $pA$. A product of two encoded bits is $D(pA,D(Z,qA))$. XOR gives addition. To obtain the encoded edge $B(i,j)A$ use the sum of

$$D(A,D(i,j)),\quad D(A,D(i+Z,j)),\quad
 \mathrm{product}\big(A+D(A,i),D(A,D(Z,j))\big).$$

On the chart put $r=B(A,i)$, $p=B(i,j)$ and $q=B(Z,j)$. The encoded sum is $rp+(r+1)(p+q)+(1+r)q=p$. Off it every result is zero. To deliver $pj$ from $pA$ put $w=D(j+Z,pA)$ and use $D(j,pA)+w+D(Z,D(A,w))$. Expansion proves this even for internally invisible j.

If d bits follow this edge, split them into l and $d-l$ with $l$ the nearest integer to $(d+\log_2 n)/2$ clipped to $[0,d]$. Decode each half into equality indicators by successive splitting, with one product per split. Include the earlier-edge silence guard at the left root. For each output coordinate and right value, sum the left indicators selected by the prescribed truth table and multiply by the right indicator. XOR the contributions. Use coefficients $F(H)+F(0)$ and add $F(0)$ on the original inputs once. The zero case therefore needs no reference.

Per chart the turn cost is $O(m+n+2^l+n2^{d-l})$. Sum geometrically over $d=0,\ldots,m-1$ to obtain the bound. The compiler scans $O(n2^m)$ truth entries and can use that many binary XORs plus polynomial overhead. No efficient learning claim follows. The counted resource is internal turns, separately from F9 Boolean changes or physical releases.

\newpage

## 11. What remains physical

The operational result depends on the domain of the quantifier in (C). If two operands come from one substitutable expression, the paired term can be formed by F11 and F18. If they come from different possible encounters, even when each encounter is internally faithful, the union of the two need not be stable under this substitution. The small example in section 3 shows exactly what would be smuggled in. Conversely the entire Cartesian product is itself closed. Thus even granting unrestricted substitution leaves a model with no transmitted distinction.

For a continuation service one can now ask two separate, falsifiable questions. Are arbitrary paired substitutions lawful across this boundary? Does even one joint outcome remain impossible on the actual connected projections? Under the first condition the second is necessary and sufficient for complete internal preservation. Neither is an unconditional occurrence theorem. A recorded failure to see a pair does not prove its impossibility.

**F15–F17 checks.** Mix.obl uses the three-color counterexample. Holding the first reading fixed leaves two answers, and retaining the varying actor comparison repairs the displayed two cases at cost one bit. Any repair separating their answers needs at least that bit. The all-size obligations are logical restrictions on a support, as distinct from a one-bit measurement cost. The selector proofs count all internal comparisons and the interpreter tests read all external basis comparisons only for verification.

**Exact examples.** The inherited six- and eight-role installations are paired by their original names, in the archived order. Starting with the first role, admit one fresh application of a named actor at each step while retaining all original actors. Exhaustive closure gives

- E6 and U6 each have 36 points. All 1,296 pairs occur. The largest minimum word length is 12, attained at seven pairs.
- E8 and U8 each have 120 points. All 14,400 pairs occur. The largest minimum word length is 11, attained at two pairs.

Distances count fixed-actor words. Each supplied path is replayed independently. Every transition has a distance difference at most one, which proves optimality from the zero label at the origin. A named word is a request to use definite operands. It does not imply autonomous issuance, fixed-resident access, a transported sign or physical identity. Exponential truth-table size, charge color, graph connectivity, rank and entropy of weighted records are distinct quantities.

See LEDGER.md for precise source comparisons, Replay.md for verification scope, and Closure.lean for the central propagation proof. The remaining general theorems are written proofs with finite audits. No external priority claim is made.

\newpage

## 12. A structure theorem for whole histories

Let R be a nonempty finite set of histories on a fixed list of cuts. Assume coordinatewise turn closure (C) on whole histories. Each cut projects onto a connected active set, separated by its internal comparisons. Otherwise take internal quotients first and state the conclusion there. No adjacent-step factorization is assumed.

**Theorem 6.** Group together the cuts of rank at least four whose pair projections are proper. Each group consists of copies of one variable under fixed turn isomorphisms. Different groups vary freely. Independently, all rank-two cuts form a single affine subspace of a product of ternary planes of colors, with full projection at each position. These are exactly the possibilities.

**Proof.** Use the histories themselves as named rows in Theorem 2. In each projection their graph on row names is connected, since repeated names of the same color have a common neighbor. All supports are the same. Two columns have equal graphs exactly when their pair projection is proper, by Theorem 1 and full projection. The resulting isomorphism preserves turns by applying (C) and using uniqueness. Each higher rank orbit projects onto the entire cut because all named rows are reachable. Rank two has precisely three points after separation. The affine space is the affine hull of the supplied rows on these columns. Every combination described in Theorem 2 is realized already from one fixed row, and closure puts it in R. Conversely the listed systems are closed since color reflection has coefficients summing to one. $\square$

Thus **all pair projections determine the entire relation above rank two**. Rank two admits arbitrarily high hidden arity. For $k\ge3$ take the histories satisfying $\sum_j c_j=0$ in ternary colors. Every proper projection is full. This separates support from observed frequencies and from the different question of composing adjacent marginals.

**Exact inspection cost.** Let the independent higher rank groups have domain sizes $q_1,\dots,q_b$ and let the affine dimension be d. Given the support law, the minimum number of individual whole-cut readings to identify a history is $b+d$, even adaptively. Omit a group and its value remains arbitrary. Fewer than d coordinate readings of the affine part leave a nontrivial kernel on every feasible transcript. One representative per group and a pivot set of d coordinates suffice. With unrestricted joint binary questions instead, fixed-length cost is exactly

$$\left\lceil\log_2\left(3^d\prod_{j=1}^b q_j\right)\right\rceil$$

by counting and indexing. Neither readout model is granted by the algebra. With simultaneous XOR as well, the linear image formula in section 9 applies directly, including zeros and raw dependencies.

\newpage

## 13. A prepared destination versus a clean operation

Origin 83, published at 367df332, makes the destination a resident of its own. Here is the exact separation for a family with fixed named actors. Each case has an active connected component S containing names i and a that hit. Other names are silent on that component. The destination starts as a separate value equal to i. It can be written by any named actor. For each distinct labeled component table G specify a bit $f(G)$. The request is to apply $T_a$ if the bit is one, identity otherwise. A single word must serve all cases. No comparison result is exposed.

**Prepared service.** On formal independent roles, higher ranks accept any f. At rank two on a common support normalize the i color to zero and the a color to one. The vector of desired bits, viewed over $\mathbb F_3$, must lie in the ternary span of the color rows of the names. These conditions are exact. The desired colors are $2f$, so the assertion follows directly from Theorem 2, including the freedom to choose the exact required lifts. For example choose two additional actors with colors x and y independently in $\{0,1\}$. Every name participates in all four cases, with repeated colors permitted. The product xy is outside the span of $1,x,y$ by the alternating difference on the four inputs.

**Clean service.** Now require the requested operator on every destination in the actor span. Let J consist of the distinct components with $H/D$ nontrivial. Then exactly the following functions work.

$$ f(G)=\sum_{j\in S(G)} p_j \pmod{2} \quad (G\in J) $$

Here p is one vector of name parities shared by all cases. Indeed every active letter has the same nonidentity image in this quotient, which has order two. Conversely execute the parity word first. In higher rank the remaining error belongs to D and can be corrected separately by the isolated subgroups in section 6. In rank two the quotient is always nontrivial. On each support the desired operator on colors and the parity word have the same reflection parity. Their difference is a translation in the span of the color differences. To see this, center at i. Each letter has offset twice its centered color and linear part minus one. The desired offset is likewise twice a named color or zero since f is constant on this support. Section 6 supplies these translations simultaneously. The remaining lift errors lie in the independent kernels N. Hence one correction word suffices.

Here H is the action on the formal span. The same test applies to internally separated banks with their actual H. For arbitrary raw dependent installations Theorem 2 remains an image statement. Name parities refer to occurrences of instructions, including misses.

\newpage

## 14. Why the actual six and eight separate

For an independent nonsingular table define the quadratic refinement

$$ Q(x)=\sum_i x_i+\sum_{i<j}G_{ij}x_ix_j. $$

Every letter preserves Q since $Q(e_i)=1$. For a product g, left multiplication by any such transvection flips the parity of $\operatorname{rank}(I+g)$. Here is a direct proof of the relevant Dickson invariant. Write $A=I+g$ and $\ell(v)=B(x,gv)$ for the letter x, so the new matrix is $A+x\ell$. Orthogonality gives $\operatorname{im} A=(\ker A)^\perp$ by inclusion and dimension. If x is outside this image then $\ell$ is nonzero on the kernel. The new kernel loses one dimension. If $x=Aw$ then $\ell$ vanishes on the old kernel and

$$ \ell(w)=B(w,gw)=Q(w+gw)=Q(x)=1. $$

The new kernel is the old one plus the independent direction w. Thus the word length parity is determined by the operator. This proves membership in J without a group order computation.

**Sharp native contrast.** The actual E6 and U6 are both nonsingular with identical actor support. So are E8 and U8. On each bank start the destination at name 0 and let the conditional actor be 2. Indices are zero-based and words below run left to right. Formal masks 1 and 5 mean $e_0$ and $e_0+e_2$.

- Rank six. Word 4,2,4 gives (5,1) on (E,U). Word 2,5,2,5 gives (1,5).
- Rank eight. Word 6,2,6 gives (5,1). Word 2,4,2,4 gives (1,5).

The joint word distances certify minimum lengths three and four. For both ranks no word can perform either unequal toggle on every starting input. The two desired operators have opposite parities. Native witnesses evaluate each minimal word also on the remaining basis inputs. By linearity that checks the full operators. This distinction already occurs on unsigned grades.

In Origin 83 the active control names vary with the input row. For a nonempty active subset, the prepared destination is a lift of its common control color. Inactive names act trivially. One rank-two case per support removes the ternary restriction. A destination lift differing by an orthogonal direction follows the same word with that difference unchanged. The empty row uses just the A parity, which can be set first since the other colors and lifts can be corrected by commutators. That recovers prepared expressibility on its positive-start rows. Its signed prices and restricted clean starting values require their own analysis.
