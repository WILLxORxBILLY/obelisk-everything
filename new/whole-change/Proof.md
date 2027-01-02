# Can a whole change have a proper part?

**Review Codex Sessions · 2 January 2027 · assignment 11**

## 1. Remove even the space of parts

The preceding result at a40b91fe removed elementary letters and then supplied regions or cuts to test localization. Remove both here. Grant a pair of different profiles $u,v$ as a proposed change. This grants the endpoints for a question. It does not derive physical occurrence. No path, component, interval, carrier of smaller events or order between events is in the data.

**Answer.** No existence or incidence of a proper physical part follows. A stronger statement about observable changes does follow. Any third profile necessarily disturbs a comparison left alone by the whole. Thus no third profile can do only a strict portion of this change while preserving all the whole's silences. The result is compatible with arbitrarily long implementations. An implementation may introduce and later cancel extra distinctions.

Three tests answer different questions.

* **Serial factor.** Can a candidate be composed with something to produce the whole? For reversible net actions this relation is universal. It gives no strict order.
* **Contained response.** Does the candidate leave alone every reading left alone by the whole? This test is expressible from the available comparisons. It forces either no change or the entire change at each individual input.
* **Physical participation.** Did a particular implementation occur inside a reported change? This needs incidence evidence. The same static answers and terminal action admit opposite completions.

We use the Obelisk algorithm. F12 separates cases, record, target, permitted operations and cost. F14 specifies whether equality concerns answers, actions or realizations. F15 asks which targets factor through the chosen record, F16 tests the actual fibre, and F17 closes the available Boolean record under its stated assumptions. We then change the observation contract explicitly and repeat the test. The contained-response criterion is the operational question examined here. We do not stipulate it as a universal definition of physical parthood.

\newpage

## 2. The smallest countermodel and its surprise

F2 forces two distinct original items $a,b$ with comparison one. The two profiles on those columns are independent. In the smallest model F7 gives $V=\{0,a,b,c\}$ with $c=a+b$. F8 gives the alternating binary form $B$, and F18 gives $T_h(x)=x+B(h,x)h$. Every two distinct nonzero grades compare positively.

Take the change $a$ to $b$. The whole turn is $T_c$. It swaps $a,b$ and fixes $0,c$. Try $w=c$ as a putative half. Both $a$ to $c$ and $c$ to $b$ are positive changes. The readings are

| Probe | Start $a$ | Candidate $c$ | End $b$ |
|---|---:|---:|---:|
| $a$ | 0 | 1 | 1 |
| $b$ | 1 | 1 | 0 |
| $c=a+b$ | 1 | 0 | 1 |

The first two rows make the proposed half look exact. In the third row the first move loses a distinction the second move must restore. This row is just **other** of the first two. It costs no extra raw read if both are already retained. The experiment is Third.obl. The intermediate grade and its two positive changes are supplied candidates for a test.

**Physical incidence.** Take instead whole $T_a$ on $b$. One realization can be left undivided, with no proper part at all. Another may be presented with the factors $T_c,T_c,T_a$ in order. The recipients in the latter presentation are $b,a,b,c$. Every step hits. The two presentations have exactly the same action on every grade by involution. The offered part $T_c$ differs from the whole. Only the second presentation places it inside. A separate eightfold $R_c$ prefix likewise cancels under the parent's order-eight signed lift.

Whole.obl tests the F16 collision. The decomposition label belongs only to these rival expansions. Neither a trace nor a hidden decision variable is needed to describe the unsplit static action. Two ports and four generated grades are minimal by positivity. Two plane turns acting as a single nonidentity turn are impossible since two transpositions have even parity. Three suffice. For the weaker endpoint-only test the table above already suffices with two.

\newpage

## 3. A comparison that must change

Let $D_p$ be binary queries separating the profiles. Require that the other of any two queries is available, as in F7 and F8. For a proposed change define its response on each probe by

$$d_{uv}(p)=D_p(u)+D_p(v)$$

with binary addition. Say $u$ to $w$ stays within the response of $u$ to $v$ if $d_{uw}d_{uv}=d_{uw}$ pointwise. Equivalently every zero of the whole is a zero of the candidate. This can be checked with F9 change or by asking F16 for the value of the candidate on the zero fibre of the whole. It is a one-sided implication. F15 coverage alone also requires constancy on the one fibre.

**Theorem.** The exact possibilities are $w=u$ and $w=v$.

**Proof.** If $w$ differs from both ends, choose $p$ distinguishing $w,u$ and $q$ distinguishing $w,v$. A chosen probe agreeing on the endpoints already works. Otherwise both disagree across the endpoints. Being binary, $p$ agrees at $w,v$ and $q$ at $w,u$. Their XOR is equal at the ends and different at $w$. Either endpoint itself passes the test. This proves both directions. The argument is formalized by fresh and exactChoice in Whole.lean.

The theorem uses neither linearity of a proposed dynamics nor a finite set of profiles. It works with just point separation and closure under other. For the generated profiles separation is their extensional equality rule. For unreduced labels the conclusion is up to profile equivalence. Removing separation hides duplicate labels. Removing XOR closure permits the two-row appearance of section 2.

**Exact abundance.** At finite binary profile rank $r$, fix $a=u+v\ne0$. The new witness conditions on a grade $z$ are

$$ B(z,a)=0,\qquad B(z,u+w)=1.$$

For a third $w$ these two functionals are independent by nondegeneracy. Exactly $2^{r-2}$ grades work. The witness costs at most two suitable existing comparisons and one XOR to form the probe, once their identities are known. Locating those comparisons or observing $w$ is a separate expense.

\newpage

## 4. What the original ports can conceal

Read a basis of $r$ independent comparison probes. Represent the endpoint difference by its response mask $d$ and the candidate by $s$. These are arbitrary binary strings by separation and equal dimension. Write $t$ for the weight of $d\ne0$.

The raw readings give an apparent proper part precisely when $s$ is a nonempty proper subset of the support of $d$. There are $2^t-2$ such masks per endpoint difference. Summed over $d\ne0$ the count is $3^r-2^{r+1}+1$. It is 6,050 out of 65,280 ordered difference pairs in the rank-eight chart, with both trivial endpoint choices included in the denominator. These counts concern arbitrary candidate grades, without requiring a positive path.

**Sharp test menu.** With the raw rows kept, add pairwise XOR probes. Across the whole, only pairs with equal endpoint-change bits are silent. On the $t$ active coordinates a silent XOR tests equality of the two candidate bits. The complete test succeeds exactly when the chosen edges connect those coordinates. With $k$ connected components exactly $2^k-2$ misleading masks remain. The inactive coordinates are already forced zero. This proves the result and gives $t-1$ additional pair tests, attained by a tree. Even arbitrary additional linear probes require $t-1$ silent equations by rank. For a single fixed pair menu serving all possible differences every pair is necessary by testing differences of weight two. All $\binom r2$ suffice.

These numbers price a fixed list of derived comparison tests. With the raw data present, there is no extra measurement cost. If the candidate is known, a single suitable XOR across its selected and omitted positions witnesses failure. If arbitrary nonlinear postprocessing is allowed, simply test equality to either entire endpoint record.

**Historical example.** The independent bank grades $1,2$ have dual masks $22,41$. Their XOR grade $3$ has mask $63$. The path $1,3,2$ is positive and all three grades are charged. The raw first displacement is $41$ and the whole is $63$. The synthesized probe $3$ gives exactly the third row of section 2. No coordinate or elementary-site interpretation of these masks is needed.

\newpage

## 5. A universal detector for two positive moves

Suppose $B(u,v)=1$ and both legs through $w$ are positive. The whole actor $a=u+v$ then satisfies

$$B(a,u)=B(a,v)=1,\qquad B(a,w)=0.$$

This one comparison catches **every** positive two-leg detour. It is the only grade probe with this property in the full profile space. Indeed the possible $w$ form the affine space $a+\langle u,v\rangle^\perp$. A probe constant there lies in $\langle u,v\rangle$ in finite rank, or by the direct splitting of this nondegenerate plane in any rank. Requiring equal endpoint values leaves only $0,a$. Zero cannot detect a change. No such conclusion is inferred from a terminal observation without access to the candidate.

**Three hits defeat that detector.** Take a second actor $b$ independent of $a$, silent to $a$ and positive on $u$. It exists at rank at least four by taking $a$ plus a nonzero vector in the plane's perpendicular. The word $b,a,b$ has full action $T_a$. It hits throughout and visits four distinct grades. The actor $a$ stays positive at every stage. Thus the single test is exactly sensitive to the two-leg promise. At rank two the only hot pair for $a$ consists of the two endpoints.

**Arbitrary detours.** In a fixed menu of silent grade probes tested on every supplied intermediate grade, the criterion for catching every third grade is that their span equal $a^\perp$. This costs exactly $r-1$ independent scalar comparisons per inspected grade. A deficient span misses some displacement $b$ outside $\langle a\rangle$. If needed replace $b$ by $b+a$ so that it hits $u$. The implementation $b,b,a$ escapes all those tests and has the correct entire net map. A spanning menu leaves only the two endpoints by nondegeneracy. The lower bound thus holds even for positive implementations with unrestricted actors. If the starting and ending grades are revisited without a third grade these tests cannot count occurrences. A supplied sampled stage is an extra premise throughout.

\newpage

## 6. Which actions can restrict a whole response?

For functions $H,G:V\to V$ require the response of $x$ to $H(x)$ to stay within that of $x$ to $G(x)$ for every possible input $x$. Section 3 gives the exact characterization

$$H(x)\in\{x,G(x)\}\quad\text{for every }x.$$

No set of parts was given. The comparison implication has recovered a choice over inputs. It gives no subdivision of a single changed input.

**Reversibility.** If $G$ is a bijection, $H$ is a bijection exactly when the choice is constant on each nontrivial orbit of $G$. A moved point followed by a fixed point would collide there. A fixed point followed by a moved point would leave the latter without a preimage. Conversely selecting whole orbits gives a permutation with the inverse choice on the same orbits. This includes infinite cycles. For finite $G$ with $m$ nontrivial cycles, the interval of bijective responses has $2^m$ members. The complement and selected restrictions commute, and their composite equals $G$.

**Additive rigidity.** If $H,G$ are additive there are only two choices globally, identity or $G$. Otherwise take $x$ moved by $H$ and $y$ fixed by $H$ but moved by $G$. Then $H(x+y)=Gx+y$ differs from both $x+y$ and $Gx+Gy$. Equivalently two proper kernels cannot cover the whole space. Any map preserving $B$ and onto is additive, since pairing the additivity defect against its whole image gives zero. All F18 products are linear isometries. No such product can restrict another one properly under this test.

**Opposite failure of serial factors.** In the group of reversible products, for arbitrary $H,G$ one has $G=(GH^{-1})H$. Every allowed element divides every other. Even distinctness fails to define an order. On the minimal plane all six net maps divide all six. Keeping instead an offered list of factors supplies additional evidence. F19 already distinguishes equal products from equal syntax.

These are three different conclusions about the same transformations. The response order within isometries has only trivial restrictions. The order within permutations is a Boolean algebra of cycles. Unrestricted group divisibility is indiscriminate.

\newpage

## 7. Boolean change really does have subqueries

In the register **change** also names F9 pointwise AND. For a binary signal $p$, its subqueries are exactly $m$ satisfying $mp=m$. On a finite case set with all Boolean functions available this gives the subsets of its truth set. Zero and a singleton truth set have no strict nonzero subquery. If $p=B(a,-)$, any independent $b$ gives a proper split over all grades by $q=B(b,-)$:

$$ m_1=pq,\qquad m_0=p+pq.$$

A positive partner $b$ exists for every nonzero $a$. Over the generated space there are $2^{r-2}$ points in each half. One paid F9 AND suffices for both and is necessary in the XOR and AND model with the raw linear readings, since $pq$ is nonaffine. The subqueries need not themselves be grades. On $a,b,a+b$ with $B(a,b)=1$, the product reads $0,0,1$, violating additivity.

**Lift to an action.** Set $H_f(x)=x+f(x)a$ for $f\le p$. The hot domain $p=1$ consists of $m=2^{r-2}$ unordered pairs $\{x,x+a\}$. Every contained map has this form. There are $2^{2m}$ masks, $2^m$ reversible choices, and two isometries. The reversible choices keep $f$ constant on both ends of each pair. The first proper reversible split occurs at rank four.

When $B(a,b)=1$, each of the two masks above chooses one direction of each hot pair. Each resulting map sends the pair to one end. Either composition of the two maps gives the last map, since it forces its own endpoint. Their pointwise displacements XOR to that of the original turn. Their sequential composition cannot do so on the same space. Exactly one saved bit $q(x)$ suffices to recover an input from either fold. The cold grades stay cold and unchanged. A hot output has two possible predecessors with opposite bits. That collision forces the bit for exact recovery.

When $B(a,b)=0$ and $b$ is independent, the same formulas select complementary collections of pairs, so they implement a reversible split. The extra direction is a supplied choice if the only parameter is $a$. Preserving $B$ would exclude both proper restrictions.

\newpage

## 8. Intrinsic selection and native cost

Can a particular proper reversible restriction be chosen from $B$ and $a$ alone? The answer is no under covariance. Write $u$ for a hot input and $K=\langle a,u\rangle^\perp$. Every hot pair has representative $u+s$ for unique $s\in K$. The isometries fixing $a$ act transitively on these pairs. Indeed for distinct pairs choose representatives $x,y$ pairing positively, replacing $y$ by $y+a$ if necessary. The turn by $x+y$ fixes $a$ and sends $x$ to $y$. The turn by $a$ itself exchanges the ends. Thus even a proper directed selector cannot be invariant. The family of possibilities is intrinsic.

If a hot input $u$ is given, its pair becomes distinguished. An equality test on the full grade can select it. But a term with only $a,u,x$ and other, produce, turn has coefficients depending only on the Gram bits of those inputs. This follows inductively from bilinearity, as in the observable-act lane. For $x=u$ and $x=u+s$ with nonzero $s\in K$ those bits coincide. **This alone does not preclude different outputs on dependent inputs.** Instead require the term to fix every $u+s$ for nonzero $s$. Independence of $a,u,u+s$ forces its coefficients to be $0,0,1$. Substituting $x=u$ forces it to fix $u$ too. Selecting that pair requires a stronger interface.

**Exact uniform profile DAG costs.** Abbreviate produce by $P$ and write $p=B(a,x),q=B(b,x)$. For $B(a,b)=0$ compute

$$H_{m_0}(x)=T_{T_{P(b,x)}(a)}(x),\qquad H_{m_1}=T_a\circ H_{m_0}.$$

For $B(a,b)=1$ the high branch in four calls is

$$H_{m_1}(x)=T_{a+P(b,a+x)}(x).$$

Its complement follows by another $T_a$. To check the first formula, when $q=0$ the inner product profile is zero, and when $q=1$ the last turn fixes $x$ for both values of $p$. In the positive-partner formula the product vanishes when $q=1$ and otherwise the outer actor is $b+x$ which is silent to $x$.

\newpage

## 9. Prices and the quadratic reader

**Minimality for section 8.** The silent pair of outputs costs four calls together, the positive-partner pair five. Count binary profile nodes with sharing over $a,b,x$ only. For the silent case the low and high individual minima are three and four. In the positive case both individual minima are four. The other four-call witness is $H_{m_0}(x)=T_{P(T_bx,a+x)}(x)$.

The exhaustive certificate in study.py keeps sets of available signatures. Each signature consists of four coefficient triples, on input rows $00,01,10,11$ for $p,q$. Every diagram with fixed $B(a,b)$ is realized on independent triples in rank six by adjoining three fresh duals to triangularly chosen coefficients. Hence unequal signatures distinguish uniform terms. Every extra node takes two available signatures and applies other, produce or turn row by row. Duplicate or zero intermediates cannot shorten either nonzero target, since substituting a zero into these operations gives zero or an existing value. At depths one to three the two searches generate respectively $9,112,1619$ and $9,112,1657$ distinct useful sets. These lower bounds concern uniform terms with the stated leaves. The price of a physical application is separate.

**Supplying a fixed quadratic reader.** Let $Q$ polarize to $B$ and $Q(a)=1$. Then $Q(x+a)=Q(x)$ on the hot domain. The two values distinguish exactly the two orbits of hot pairs under the isometries preserving $Q$ and fixing $a$, at rank at least four. In the transitivity proof of section 8 the actor $x+y$ is charged for equal values of $Q$, so the turn preserves $Q$. Both classes are present because the restriction of $Q$ on $u+K$ has nonzero polar form. If $Q(a)=0$ the two ends have different charges and preserving $Q$ allows no nontrivial restriction.

On the historical bank $Q$ is fixed by requiring all eight elementary basis grades to be charged. The split has 28 and 36 pairs per charged actor. It preserves $Q$ pointwise but changes $B$ for mixed pairs. With a transported reader, comparison of two transported grades under their transported pairing agrees by definition. The defect experiment in section 10 uses the **fixed** pairing. The fixed reader and acquisition interface are premises.

\newpage

## 10. Exact comparison defect

The fixed reader compares two outputs of the same stable proposed restriction. Its defect on input pair $x,y$ is

$$D_f(x,y)=B(H_f x,H_f y)+B(x,y)=f(x)p(y)+f(y)p(x).$$

This follows by bilinearity and self-silence. A proper restriction has both selected and omitted hot inputs. Its defect is exactly a complete bipartite graph across these two sets. Cold rows vanish. Its binary matrix has rank two, since the two nonzero row types have disjoint nonempty supports. If $k$ out of $2m$ hot inputs are selected, precisely $k(2m-k)$ unordered comparisons change.

**Reconstruction.** From the full nonzero defect recover the hot domain as the nonzero rows, then recover $a$ uniquely by separation. A single hot row gives the mask up to complementation on that domain. The two possible maps are $H_f$ and $T_a\circ H_f$. Their defect is identical. One known hot input's movement bit selects between them and is necessary. A zero defect leaves identity and the whole indistinguishable for known $a$. With unknown $a$ no such recovery is claimed for zero.

**Query price for known actor.** Charge one defect bit on any chosen input pair. The initial comparison is known or separately charged. To certify an unsplit response against arbitrary reversible masks requires exactly $m-1$ tests in the worst case. The same price recovers an arbitrary cut up to complement. A tree on the $m$ pairs attains it. On a shorter all-zero adaptive path the tested graph is disconnected, so flipping one component survives. With one anchor, a further movement bit orients it. At rank eight these prices are 63 and one. For mask restrictions on arbitrary directed hot inputs the same proof gives $2m-1$.

These are acquisition costs under a **promised restriction** of one known turn. The tests by themselves do not prove stability or the promise. With a separate output for each call this service uses two evaluations of the candidate per defect. Reuse of a stored reference output reduces the number of applications for a star to $m$, with its own preservation obligation. If each baseline comparison must also be acquired, add one comparison per distinct tested pair.

\newpage

## 11. Two tests under the quadratic promise

Take a known actor and a promise of identity, whole, or one of the restrictions selected by an unknown fixed quadratic reader charging the actor. Include either orientation of each quadratic cut. For hot $u$ and $K$ as before choose $v,w\in K$ with $B(v,w)=1$. Then

$$ D_f(u,u+v)+D_f(u+w,u+w+v)=1 $$

on every quadratic cut, by polarization. An unsplit response gives two zeros. Thus **two scalar defects** suffice, without learning the reader. One cannot suffice. Any single edge can be made silent by adjusting the linear term of $Q$ while retaining $Q(a)=1$. For distinct hot pairs their difference is independent of $a$. Other tests are already silent. The construction works for all $r\ge4$. It needs four prepared inputs and two baseline values. The two translated pairs have the same displacement $v$.

If all queries must share one hot anchor, three tests are necessary and sufficient. Two independent directions admit a common zero assignment to their linear terms. Repeated directions supply no additional constraint. The three directions $v,w,v+w$ have odd total defect. To **identify** the quadratic cut or the unsplit class requires $r-1$ tests. There are $2^{r-2}$ different quadratic cuts, since varying the linear term gives every functional on $K$ and additive constants vanish from defects. Query a basis of $K$ at the anchor and add the translated check for one basis vector. The counting bound matches. A final movement bit orients each class.

**Selecting one pair.** Given a promised hot recipient and target pair, its membership takes exactly $r-2$ arbitrary grade comparisons. The all-target path must leave uncertainty of dimension at most one in an affine hyperplane of dimension $r-1$. A basis of $K$ attains this. With only historical elementary probes and the actor supplied, a chosen subset succeeds iff its span together with the actor contains $a^\perp$. The identical argument covers adaptation. Among the 120 charged actors 20 need six, the other 100 need seven. The test runs over all elementary subsets in the independent ten-position audit. It applies to stable supplied grades, with no physical elementary binding inferred.

**Conclusion.** The algebra forces a witness against every third grade posing as part of one response. It permits nontrivial restrictions across inputs. Neither result asserts the existence of an intervening act.

\newpage

## 12. Why the square becomes a tetrahedron

Plot the two raw readings as binary coordinates. Zero, the first port, the second port and their fusion have addresses $00,01,10,11$. A path from $01$ through $11$ to $10$ flips one bit at a time. In the raw Hamming metric it is shortest. Now append their other. The same grades have addresses

$$000,\quad011,\quad101,\quad110.$$

The old data can be recovered by deleting the last bit. The last bit is determined exactly by the old data. The two records cover one another in F15. Yet in these coordinates all six squared distances are two. The four profiles form a regular tetrahedron. A supposed halfway point now costs as much to reach as the end itself.

**General result.** In rank $r$ use every distinct generated linear probe once and omit the zero probe. There are $2^r$ profiles and $2^r-1$ coordinates. For each nonzero displacement exactly $2^{r-1}$ probes are positive by linearity and separation. Every pair of profiles therefore has Hamming distance $2^{r-1}$ and its Euclidean squared distance in this binary display equals the same number. This is the standard binary simplex code. Translated to one vertex, the Gram matrix of the other $2^r-1$ differences is $2^{r-2}(I+J)$ where $J$ is all ones. It is positive definite, so the representation has full affine dimension. A route through any third grade doubles the Hamming cost of the direct change.

**Which conclusions survive re-encoding?** The obstruction in section 3 uses the family of permitted questions, with no metric. Raw coordinate containment alone is not invariant under replacing a record by an equivalent generating list. Completing both records under the same available queries restores invariance. The regular simplex calculation counts each distinct linear probe equally. It is a visualization convention, not a claim of a physical metric or physical dimension. Adding redundant probes changes no static information and can change a coordinate cost. Recoverability, geometry of a chosen display, and participation in a realization require separate statements.

The STEP file encodes both presentations for the same four grades in separate panels. The third axis records a forced Boolean answer. No location, time or extra experimental channel has been inferred.
