# Results: statements, proofs and tests

The primitives of this collection are few. F1 gives a collection of items. F2 gives a yes-or-no comparison of two items. It is silent between an item and itself, it is the same in both directions, and it is *yes* for at least one pair. In standard terms this is a simple graph with at least one edge. It says nothing about acts, bearers, signs or measure.

The joint audit asks whether the primitives force four facts: that a next act happens (O1), that a reading which returns comes from the same bearer (O2), that a relative sign can be read (O3), and in what proportions things come to be (O4). In F1 and F2 alone none of the four can even be stated. So each theorem first names what is added. Then it shows that the fact is still open: two models keep the same rules, agree on what is observed, and differ in the fact. Theorems 1 to 4 do this with the additions of each source. Proposition 13 does it for all four facts in one class of models. Theorems 5 to 7 say what an order of acts does to the proportions. Propositions 8 to 11 and Theorem 12 give the signed acts in standard names.

**Status.** An AI agent wrote this page. **No human expert has reviewed it yet.** Each proof is complete here. Exact programs test every statement. Lean 4 with Mathlib [LEAN21, MATH20] checks the proofs of most statements for all cases, and the margin says which. A second AI agent tried to break the proofs. Its corrections are in, and [the review log](REVIEW.md) lists them. A statement marked *reported* has its proof elsewhere in the collection. It is not repeated here.

**Scope.** These are statements about small discrete models. They make no claim about physics.

## Words

| Word in the atlas | Standard term |
|---|---|
| comparison; other, silent | alternating form $\omega$ over $\mathbb F_2$; $\omega(a,b)=1$, $\omega(a,b)=0$ |
| thing | element of the set $\mathcal T$ of binary trees in Definition 4 |
| meaning | the vector $\mu(t)\in V\setminus\{0\}$ of a tree: the sum of its leaves |
| turn | symplectic transvection |
| run; fair run | linear extension of a down-closed part of the poset $\mathcal T\setminus S$, finite or of type $\omega$; one that lists all of $\mathcal T\setminus S$ |
| share | empirical frequency of a meaning among the things made so far |
| mixing family | every edge of the graph of other pairs lies in a complete graph on four vertices |
| twins | two vertices of that graph with the same neighbours |
| contact | unit vector $(\pm e_i\pm e_j)/\sqrt2$ in a real Clifford algebra |
| literal act; signed act | element of a group in $\mathrm{Pin}(n)$; its image in $\mathrm O(n)$ |
| forced | constant on the fibres of the observation (Definition 6) |
| supplied | an assumption that is added to the primitives |

## 1. Setting

The letters F1 to F22 name the findings of the collection's foundations file. Everything in this section that is not in them is marked as supplied.

### Definition 1 (comparison)

Let $U$ be a set and $D:U\times U\to\mathbb F_2$ a map with $D(a,a)=0$ and $D(a,b)=D(b,a)$ for all $a,b$, and $D(a,b)=1$ for at least one pair. Two elements are *other* if $D=1$ and *silent* if $D=0$. So $D$ is the adjacency relation of a simple graph with at least one edge.

**Source.** F1 and F2. In the words of F2: "Nothing is other to itself", "Otherness is reciprocal", "At least one distinction exists".

### Definition 2 (meaning)

The *profile* of $a$ is the row $D(a,\cdot)\in\mathbb F_2^U$. Let $V$ be the span of the rows, and let it be finite. Then $\omega\bigl(D(a,\cdot),D(b,\cdot)\bigr)=D(a,b)$ extends to a nondegenerate alternating bilinear form on $V$. So $(V,\omega)$ is a symplectic space over $\mathbb F_2$, of dimension $2m\ge2$.

**Proof.** If $\sum_i D(a_i,\cdot)=0$, then $\sum_i D(a_i,b)=0$ for every $b$, so the form is well defined in each argument. It is alternating, because $\sum_{i,j}D(a_i,a_j)=\sum_iD(a_i,a_i)+2\sum_{i<j}D(a_i,a_j)=0$. If $\omega(v,\cdot)=0$, then the row $v$ is zero at every $b\in U$, so $v=0$.

**Source.** F7 and F8.

### Definition 3 (turn)

For $a\in V\setminus\{0\}$ the *turn* is $T_a(x)=x+\omega(a,x)\,a$. This is the symplectic transvection. The *crossing* of an ordered pair is $(a,x)\mapsto(T_a(x),a)$.

**Source.** F18 and F19.

### Definition 4 (things, acts, runs)

Let $S$ be a finite set of *start things* with meanings $\mu:S\to V\setminus\{0\}$, at least two of them other. The set $\mathcal T$ of *things* is the smallest set that contains $S$ and contains the ordered tree $[s,t]$, with $\mu([s,t])=\mu(s)+\mu(t)$, whenever $s,t\in\mathcal T$ and $\omega(\mu(s),\mu(t))=1$. An *act* makes one thing $[s,t]$ from two things that are present. A *run* is a finite or infinite sequence of different elements of $\mathcal T\setminus S$ in which the two makers of each element are in $S$ or stand before it. A run is *fair* if it contains every element of $\mathcal T\setminus S$. A pair that is present, other, and has not acted is *ready*.

**Supplied.** That makers stay, that a new thing can act, that only other pairs act, and that each ordered pair acts once. The collection calls this Reading I with the once-only convention, or the growing register. Nothing in F1 to F22 forces it. F20 leaves open which acts may extend a trace.

**Source.** F13 and F20 for the traces.

### Definition 5 (closed family, mixing, twins)

A finite set $M\subset V\setminus\{0\}$ with at least three elements is a *closed family* if $u+v\in M$ whenever $u,v\in M$ are other, and if the graph on $M$ with the other pairs as edges is connected. Two members are *twins* if they have the same relation to every member of $M$. The family is *mixing* if every two members that are other lie in four members that are pairwise other. For a vector $x$ on $M$ put
$$Q(x)_w=\sum_{u\in M,\ \omega(u,w)=1}x_u\,x_{u+w}.$$
If $x$ counts the present things by meaning, then $Q(x)_w$ counts the ordered pairs of present things that make the meaning $w$. A start *generates* $M$ if the meanings of $\mathcal T$ are exactly $M$.

**Examples.** All nonzero vectors of $V$. The pairs out of $n\ge3$ points, other when they share one point. They lie in the space of the even subsets of an odd number of points, with $\omega(a,b)=|a\cap b|$ modulo 2, and $u+v$ is the third side of the triangle. Closed families that span $V$ are classified [MCL69].

### Definition 6 (determined, forced, countermodel)

Let $\mathcal C$ be a class of models, $R$ an *observation* and $q$ a *fact*, both functions on $\mathcal C$. The observation *determines* the fact if $R(A)=R(B)$ implies $q(A)=q(B)$, that is, if $q=f\circ R$ for some $f$. A *countermodel* is a pair $A,B\in\mathcal C$ with $R(A)=R(B)$ and $q(A)\ne q(B)$. We say that a set of rules does not *fix* $q$, with respect to $R$, if there is a countermodel in the class of all models of these rules. Then the primitives do not *force* $q$ either, for they say less than the rules.

**Remark.** The statement depends on $R$. A finer observation can determine the same fact. So every theorem below names its $R$, and says which finer observation is enough.

**In the words of the source.** F15 is the definition of *determines*. F12 says what a well-posed question needs: cases, queries, outcomes, permitted constructions, and resources. Here the cases are the models, the queries are $R$, the outcome is $q$, and the permitted constructions are the moves of the models. The resources are not limited: no amount of work on the observation helps.

## 2. Four facts that are not fixed

### Theorem 1 (a next act is not forced)

**Added first.** Acts that make new things, and runs (Definition 4).

**Models.** All runs, finite and infinite, over one start.

**Observed.** The first $n$ acts, and with them everything that can be computed from these acts, such as the list of ready pairs.

**Fact.** There is an act number $n+1$.

**Statement.** For every $n$ and every run $h$ of $n$ acts, some run that begins with $h$ has an act number $n+1$, and some run that begins with $h$ does not.

**Proof.** The run $h$ itself has no act number $n+1$. For the other run: the set $\mathcal T$ is infinite, for if $s,t$ are other, then $s$ and $[s,t]$ are other again. So some element of $\mathcal T\setminus S$ is missing from $h$. Take a missing element with the least number of leaves. Its two makers have fewer leaves, so they are present, and the pair is ready. So $h$ followed by this act is a run.

**Testable rules do not help.** Call a rule testable if every run that breaks it has a finite initial segment such that no run that begins with this segment keeps the rule. If a run keeps a testable rule, then each of its finite initial segments, taken as a run, keeps it too. For suppose that the segment $h$ breaks the rule. Then it has an initial segment $g$ that no run keeping the rule begins with. But the whole run begins with $g$ and keeps the rule.

**In the words of the source.** F20 lists as "still open" which acts may extend a trace and which one is enacted. So the class of models contains the runs that stop.

**Known before.** This is the standard separation of safety from liveness [LAM77, AS85]. A testable rule is a safety property, and a next act is a liveness property.

**In the collection.** Framework step 274 proves more, in Lean: no evidence and no testable rule forces a next act (`Happen.no_evidence_forces_a_next`, record R36-10). The deep pass compiled it again. See also R18-01.

**Enough to decide it.** A progress obligation. It is supplied.

**Would be refuted by.** A primitive among F1 to F22 that excludes a run because it stops.

**Picture.** [Twin worlds, O1](twins.html#O1)

### Theorem 2 (the same source is not forced)

**Added first.** Two bearers that are different from each other, two slots that hold them, and calls. If only the readings are real, the two models below are one model [BLA52]. So the theorem assumes that bearers are real.

**Models.** Two slots, left and right. Each holds a value, a nonzero vector of $V=\mathbb F_2^2$, and a bearer, $A$ or $B$. The two values $p,q$ are other. Three moves are admitted: $\lambda$ turns the left value by the right one, $\rho$ turns the right value by the left one, and $\varepsilon$ exchanges the two slots with their bearers. A *call* is one of two words: $\mathbf W=\lambda$ then $\rho$ (two turns), or $\mathbf R=\rho$ then $\varepsilon$ (the crossing of Definition 3). A model repeats one of them.

**Observed.** The two values, by slot, before each call and after the last one. What happens inside a call is not observed.

**Fact.** Bearer $A$ is in the slot where it began.

**Statement.** After three calls the two models have shown the same values at every boundary, and every slot has its first value again. In $\mathbf W^3$ each bearer is where it began. In $\mathbf R^3$ the two have changed places.

**Proof.** On other values $T_p(q)=p+q$. So $\mathbf W$ takes $(p,q)$ to $(p+q,q)$ and then to $(p+q,\,q+p+q)=(p+q,p)$. And $\mathbf R$ takes $(p,q)$ to $(p,p+q)$ and then to $(p+q,p)$. Both act on the values as $g(p,q)=(p+q,p)$, and $g^3=1$. The word $\mathbf W$ exchanges nothing. The word $\mathbf R$ exchanges the bearers once, so three times in $\mathbf R^3$.

**Moreover.** For any word in $\lambda,\rho,\varepsilon$, the value map and the parity of the number of turns together determine who is where, and the value map alone never does. Each of the three moves acts on the values as an involution of $\mathrm{GL}(2,2)\cong S_3$, hence as an odd permutation. So the sign of the value map is the parity of turns plus exchanges. Each of the six value maps occurs with both parities, for $\lambda\rho\lambda$ and $\varepsilon$ have the same value map.

**Known before.** A value that returns does not show that nothing happened: in shared memory this is the ABA problem [AW15]. A reading that an exchange leaves unchanged cannot name the bearer: this is the setting of the symmetrization postulate [MG64]. The exchange by three additions is the decomposition of SWAP into three CNOT gates [NC10]. The parity argument is elementary.

**In the collection.** The source-continuity lane (R45-02, R45-03). For a permanent replacement of the whole source see R16-12 and R18-33.

**Enough to decide it.** The values after every single move, for $\lambda,\rho,\varepsilon$ take $(p,q)$ to three different pairs. Or the parity of the number of turns. Or a mark that moves with the bearer. Each is one more observation, and it is supplied.

**Would be refuted by.** A value, at a boundary between calls, that differs in the two models.

**Picture.** [Twin worlds, O2](twins.html#O2)

### Theorem 3 (the relative sign is not forced)

**Added first.** A signed algebra over the marks, and one fixed lift for each contact.

**Models.** The products of contacts $L_{ij}=(e_i+e_j)/\sqrt2$ in the real Clifford algebra with generators $e_1,\dots,e_4$, $e_i^2=1$, $e_ie_j=-e_je_i$.

**Observed.** The action of a product $U$ on the marks: $\mathrm{Ad}_U(x)=UxU^{-1}$ for $x$ in the span of $e_1,\dots,e_4$.

**Fact.** Which element $U$ is.

**Statement.** $L_{12}L_{34}=-\,L_{34}L_{12}$, and the two products have the same action. In the group $G$ that all six contacts generate the action leaves exactly one bit open: $-1\in G$, and $\mathrm{Ad}_U=\mathrm{Ad}_{U'}$ if and only if $U'=\pm U$.

**Proof.** $L_{12}L_{34}=\tfrac12\sum_{i\in\{1,2\},\,j\in\{3,4\}}e_ie_j$, and each $e_ie_j=-e_je_i$. Each contact satisfies $L^2=1$, so $(L_{12}L_{34})^2=-L_{12}^2L_{34}^2=-1$, and $-1\in G$. Clearly $\mathrm{Ad}_{-U}=\mathrm{Ad}_U$. Conversely, if $\mathrm{Ad}_U=\mathrm{Ad}_{U'}$, then $U^{-1}U'$ commutes with every $e_i$. So it lies in the centre of the algebra, which consists of the real numbers, because the number of generators is even. Each contact is fixed by the reversal of products, so $UU^{\mathrm{rev}}=1$ for every product, and the real number is $1$ or $-1$.

**The signs of the lifts.** Each lift could carry the other sign. For every choice the two products above are opposite.

**Known before.** This is the double cover of an orthogonal group by a Pin group [ABS64] and, for permutations, Schur's double cover [SCH11, HH92]. The source [ABS64] takes $e_i^2=-1$ and a twisted action. The plain action used here covers $\mathrm O(n)$ for even $n$ only. That a global sign is unobservable without a reference is the theme of superselection rules and reference frames [WWW52, BRS07].

**In the collection.** The coherent-contact cover (M-73, M-75). The deep pass recomputed the cover with its own exact code.

**Enough to decide it.** A reference that carries the same act, so that the sum $\tfrac12(U+U')$ is $U$ or $0$ (M-72). It is supplied.

**Would be refuted by.** A mark that $L_{12}L_{34}$ and $L_{34}L_{12}$ move to different places.

**Picture.** [Twin worlds, O3](twins.html#O3), [The cover](algebra.html#e=cover)

### Theorem 4 (the proportions are not forced)

**Added first.** Things, acts and runs (Definition 4), and that things are counted one by one.

**Models.** All fair runs over one start that generates a closed family $M$.

**Observed.** The set of things that are made, and that every ready pair acts at some point, exactly once. This is the same for all fair runs.

**Fact.** The limit of the shares, if it exists. This is a fact about the order of the acts. If the order is not part of a model, then there are no shares to ask for.

**Statement.** For every probability vector $\pi$ on $M$ there is a fair run whose shares converge to $\pi$.

**Proof.** Write $c$ for the counts of present things by meaning. At most $c_w$ pairs that make $w$ have acted. So a pair is ready for $w$ whenever $Q(c)_w>c_w$, and $Q(c)_w\ge2(\min c)^2$, because the sum for $w$ has at least two terms.
*Warm-up.* Do complete rounds. By inequality (1) in the proof of Theorem 5, which uses Lemma 1 only, there is one constant $\kappa$ such that in every round after which all meanings are present the largest count is at most $\kappa$ times the least one. The counts grow without bound. Stop when the least count $m_0$ is at least $\kappa+3$.
*Blocks.* Put $\sigma_k=1^2+\dots+k^2\le k^3$. In block $k=1,2,\dots$ ask for each meaning $k$ times, and then for more meanings, so many that after block $k$ exactly $\lfloor\pi_v\sigma_k\rfloor$ of these further requests went to $v$. Serve each request with the pair that has been ready longest for that meaning. During block $k$ every count is at least $m_0+k(k-1)/2$ and at most $\kappa m_0+k(k+1)/2+\sigma_k$. So a pair is ready for each request if
$$2\Bigl(m_0+\tfrac{k(k-1)}2\Bigr)^2>\kappa m_0+\tfrac{k(k+1)}2+\sigma_k .$$
The left side minus the right side is at least $m_0(2m_0-\kappa)+2m_0k(k-1)+\tfrac12k^2(k-1)^2-k^2-k^3$. For $m_0\ge\kappa+3\ge4$ this is positive for every $k\ge1$.
*Shares.* After block $k$ there are $k^3/3+O(k^2)$ things, of which $\pi_vk^3/3+O(k^2)$ have meaning $v$, and block $k$ has $O(k^2)$ acts. So the shares converge to $\pi$.
*Fairness.* Every meaning is asked for infinitely often, and only finitely many pairs were ready before a given one. So each ready pair acts.
*The same beginning.* For any $n$ the warm-up can be so long that the runs for all $\pi$ agree on the first $n$ acts.

**Known before.** Without makers this is classical: a sequence in which each term occurs infinitely often can be rearranged to have any frequencies. See [KN74] for uniform distribution and [LOS19] for averages. An AI referee names Niederreiter, *Rearrangement theorems for sequences* (1975), as the source. We did not see that text. For densities in free magmas see [CAR25]. Here the order must respect the makers, and each act creates new ones.

**In the collection.** Entropy Report 37, appendix B.3 (R17-05). The construction is the one of that report, written out for every closed family.

**Enough to decide it.** An order of the acts. Theorem 5 gives one that leads to equal shares. It is supplied.

**Would be refuted by.** A request in the construction for which no pair is ready.

**Picture.** [Twin worlds, O4](twins.html#O4), [One act at a time](shares.html#single)

## 3. What an order of acts does to the shares

Different fair runs are different orders of the same acts. The equal vector is $\mathbf u=(1/|M|,\dots,1/|M|)$.

### Lemma 1 (the largest ratio cannot grow)

Let $M$ be a closed family and $x$ a positive vector on $M$. Put $K(x)=\max\{x_a/x_b: a,b\in M\text{ other}\}$. Then $K(Q(x))\le K(x)$.

**Proof.** Let $w,w'\in M$ be other, and let $A$ be the set of all $u\in M$ that are other to both. It is not empty: $w+w'\in A$. If $u$ is other to $w$, then so is $u+w$, and $\omega(u+w,w')=\omega(u,w')+1$. So each pair $\{u,u+w\}$ has exactly one member in $A$. Hence $Q(x)_w=2\sum_{u\in A}x_ux_{u+w}$, and in the same way $Q(x)_{w'}=2\sum_{u\in A}x_ux_{u+w'}$. For $u\in A$ the meanings $u+w$ and $u+w'$ are other, because $\omega(u+w,u+w')=\omega(u,w')+\omega(w,u)+\omega(w,w')=1$. So each term of the first sum is at most $K(x)$ times the matching term of the second.

### Lemma 2 (after two rounds it is smaller)

Let $M$ be mixing and $x$ a positive vector on $M$. Then $K(Q(Q(x)))<K(x)$ unless $K(x)=1$.

**Proof.** Let $K(Q(Q(x)))=K(x)=K$. By Lemma 1 also $K(Q(x))=K$. Choose other $z,z'$ with $Q(Q(x))_z=K\,Q(Q(x))_{z'}$, and $e,f\in M$ such that $z,z',e,f$ are pairwise other. Equality in the last step of Lemma 1 says: $Q(x)_{a+z}=K\,Q(x)_{a+z'}$ for every $a\in M$ that is other to $z$ and $z'$.
*Take $a=z+z'$.* This gives $Q(x)_{z'}=K\,Q(x)_z$. The same step, one round earlier, gives $x_{e+z'}=K\,x_{e+z}$, since $e$ is other to both.
*Take $a=f$.* This gives $Q(x)_{f+z}=K\,Q(x)_{f+z'}$. The meaning $e+f$ is other to $f+z$ and to $f+z'$. So $x_{e+z}=K\,x_{e+z'}$.
Together $x_{e+z}=K^2x_{e+z}$, and $K=1$.

### Lemma 3 (which families are mixing)

(a) A closed family with more than three members and without twins is mixing. (b) A closed family is not mixing exactly when its members fall into three classes of twins.

**Proof.** (a) Let $z,z'\in M$ be other, and let $A$ be the set of all members that are other to both. It contains $d=z+z'$. Suppose that no two members of $A$ are other.
*Each $a\in A$ is a twin of $d$.* Let $x\in M$. If $x$ is other to both $z,z'$, then $\omega(x,a)=0=\omega(x,d)$. If $x$ is other to $z$ only, then $x+z\in A$, so $\omega(x,a)=\omega(z,a)=1=\omega(x,d)$; in the same way for $z'$. If $x$ is silent to both, then $\omega(x,d)=0$; and if $x$ were other to $a$, then $x+a$ would be a member of $A$ that is other to $a$.
*So $A=\{d\}$.* Let $u\in M$ be other to $z$ and $u\ne d$. Then $u$ is silent to $z'$, so $u+z\in A$, and $u=z'$. In the same way $z$ and $d$ are the only neighbours of $z'$. A neighbour of $d=z+z'$ is other to exactly one of $z,z'$, so by the above it is $z'$ or $z$. The graph is connected, so $M=\{z,z',d\}$, against the assumption.
(b) Let $W$ be the span of $M$, and $R$ the set of the vectors of $W$ that are silent to all of $M$. Two members are twins exactly when their sum is in $R$. No member is in $R$, for the graph is connected. So the images of $M$ in $W/R$ form a closed family $M'$ without twins, with one member for each class. Members that are pairwise other lie in different classes. So $M$ is mixing if and only if $M'$ is. By (a) this fails only if $M'$ has three members, and then it does fail.

**Examples.** All nonzero vectors of $V$ are mixing for $2m\ge4$, for the form is nondegenerate, so there are no twins. The pairs out of $n\ge5$ points are mixing. The six pairs of four points are not: each pair and the opposite pair are twins. Three meanings are not.

**In the collection.** The condition of R17-01 is "connected, comparison-separated, more than three meanings". By (a) it implies *mixing*. There are mixing families with twins, so *mixing* is the wider condition.

### Theorem 5 (after complete rounds the shares become equal, exactly for mixing families)

Let the start, with counts $b$, generate a closed family $M$. In each round let every ready pair act, in any order. Then the counts after round $t$ are $x_0=b$, $x_{t+1}=b+Q(x_t)$. If $M$ is mixing, the shares after round $t$ converge to $\mathbf u$ for $t\to\infty$, from every start that generates $M$. If $M$ is not mixing, then for some start that generates $M$ the shares after round $t$ do not converge.

**Only after complete rounds.** Inside a round the order is free, and it can move the shares far. If one meaning is always made first, its share comes near to 1 in every late round, and at the end of the round it is back near $1/|M|$. Theorem 7 says more.

**Proof.** After round $t+1$ exactly the pairs of things that were present after round $t$ have acted. That is the recursion. After finitely many rounds every meaning is present, and from then on $\min x_{t+1}\ge2(\min x_t)^2$, and the counts grow faster than any exponential. So $\delta_t=\max_wb_w/Q(x_t)_w$ has a finite sum. By Lemma 1
$$K(x_{t+1})\le(1+\delta_t)\,K(x_t).\tag{1}$$
So $K(x_t)$ is bounded, and it converges to some $L\ge1$. The graph of $M$ is connected, so all ratios of counts are bounded, and every limit point $p$ of the shares is a positive vector. Take a sequence of rounds along which the shares converge to $p$. Two rounds later they converge to $Q(Q(p))$, divided by its sum. So $K(Q(Q(p)))=L=K(p)$.
*Mixing.* Lemma 2 gives $L=1$. Then all shares have the same limit.
*Not mixing.* By Lemma 3 there are three classes of twins. They have the same size, for $u\mapsto u+y$ maps one class into another. Let $X_t,Y_t,Z_t$ be the sums of the counts over the classes. They obey $X_{t+1}=X_0+2Y_tZ_t$, and so on round the three. So $\log(X_{t+1}/Y_{t+1})+\log(X_t/Y_t)$ is at most $\varepsilon_t=\max(X_0/Y_tZ_t,\,Y_0/X_tZ_t)$ in size: each round turns the ratio round, up to a small error. Take a start that generates $M$ with class sums $(k,\beta,\gamma)$, $\beta,\gamma\ge1$, and let $k$ grow. After round two the ratio $X/Y$ tends to $2\gamma$, and the later errors have a sum of order $k^{-3}$. So for large $k$ the ratio stays near $2\gamma\ge2$ at even rounds and near $1/(2\gamma)$ at odd rounds.

**Example.** Three meanings with the counts $(6,1,1)$. After round two they are $(344,209,209)$. At all later even rounds the first share is at least $3/7$, and at odd rounds at most $1/4$.

**Rate.** For all nonzero vectors, $N=2^{2m-1}$ and the matrix $A$ of the other pairs satisfies $A^2=2^{2m-2}(I+J)$. The derivative of the normalised map at $\mathbf u$ is $(2/N)A$ on vectors of sum zero. Its eigenvalues are $\pm2^{1-m}$. So near the end each round divides the distance by $2$ for 15 meanings and by $4$ for 63. For three meanings the factor is $1$, which is why those swing.

**Known before.** The normalised map is a quadratic rational map of a simplex. For quadratic maps of a simplex see [LYU92, GMR11]; for the growth of such counts see [AS73]; for the graph see [BVM22]. On three meanings the map is the standard quadratic involution $[1/x:1/y:1/z]$ of the projective plane. We found no published statement of this theorem; section 8 says how we looked.

**In the collection.** Entropy Report 37 (R17-01) states the convergence for connected families that the comparison tells apart, with more than three meanings. It also works with the ratios of other pairs over two rounds. The proof here is written out anew, and the converse is added. Framework steps 148 and 162 report the swing for three meanings.

**Would be refuted by.** One start that generates a mixing family, whose shares stay away from equal.

**If each two things act only once.** Here $[s,t]$ and $[t,s]$ are two acts. One can also let each two things act once, in one order only. Then $x_{t+1}=b+\tfrac12Q(x_t)$. For a mixing family the statement and its proof stay the same: $K$ does not see a common factor, and each meaning is made by at least two pairs, so the counts still grow faster than any exponential. The page [Worlds](worlds.html) counts in this way, so its numbers of things are smaller. We ran all its 202 starts in both ways, and each one has the same fate in both.

**Picture.** [After complete rounds](shares.html#rounds), [all small starts](worlds.html)

### Theorem 6 (level by level: every closed connected set through the equal point)

Let the start generate a mixing family $M$. Complete all things of depth $d$ before any of depth $d+1$. Within a level let the pairs of unequal depth act first. The set of limit points of the shares of such a run is closed, connected and contains $\mathbf u$. Conversely every closed connected set $C$ of probability vectors on $M$ with $\mathbf u\in C$ is the set of limit points of such a run.

**Proof.** *Necessity.* One act moves the shares by at most $2/n$ when there are $n$ things. So the set of limit points is connected [AA70]. It is closed. After each level the counts are those of Theorem 5, so it contains $\mathbf u$.
*The free acts.* Let $s_d$ be the number of things of depth at most $d$. Then $s_{d-1}=o(s_d)$. In level $d+1$ there are $O(s_ds_{d-1})=o(s_d^2)$ pairs of unequal depth. Their outputs are asymptotically equally divided, because both cohorts are, by Theorem 5. Let them act in turn for one meaning after the other. Then the shares stay within $o(1)$ of $\mathbf u$. Let $T$ be the number of things after that. All pairs of equal depth are now ready, and they can act in any order. They offer $f_w$ acts for the meaning $w$, with $f_w/s_d^2\to N/|M|^2$. Here $N$ is the number of meanings that are other to $w$; by the pairing in Lemma 1 it is the same for other $w,w'$, and so for all. So $f_w/T\to\infty$.
*Following a path.* If $n$ things have shares $p$, then $j$ more acts with outputs in the proportions $q$ give the shares $(np+jq)/(n+j)$, a point of the segment from $p$ to $q$. To move from $p$ to $p'$ inside the simplex choose $q$ on the boundary, beyond $p'$. This multiplies the number of things by $|q-p|/|q-p'|$. So a polygon $\gamma$ in the open simplex costs a fixed factor $\theta(\gamma)$, up to rounding that vanishes as $n$ grows. If the walk begins at $\mathbf u+o(1)$ and not at $\mathbf u$, it moves by $o(1)$.
*The run.* For $j=1,2,\dots$ choose a closed polygon $\gamma_j$ in the open simplex that begins and ends at $\mathbf u$, stays within $1/j$ of $C$ and comes within $1/j$ of each point of $C$. It exists, because $C$ is compact and connected: join the points of a fine finite net, and shrink the polygon slightly towards $\mathbf u$. Follow $\gamma_j$ in a level that is so late that $\theta(\gamma_j)T\le\min_wf_w/j$. Then finish the level in turn. In all other levels use an even order. The shares come within $o(1)$ of each point of $C$ again and again, and they stay within $o(1)$ of $C$. So the set of limit points is $C$.

**Known before.** That the limit points form a connected set when the steps vanish is classical [AA70]. For sequences without makers, an AI referee names van der Corput, *Verteilungsfunktionen* (1935 to 1936), for the converse. We did not see that text; the theory is in [KN74].

**In the collection.** The entropy lane proves it for its start of 512 readings and sixteen answers (R29-22); see also R17-06. The proof here follows the same plan, for every mixing family.

**Would be refuted by.** A level whose free acts do not suffice for a polygon, however late the level is.

**Picture.** [Inside the rounds](shares.html#levels/knot). A completed level is a completed round of Theorem 5. The pictures show the image of the shares under a linear map to four answers. A linear map takes the set of limit points to the set of limit points.

### Theorem 7 (a rule that looks back a fixed number of steps fails)

Let the start generate a mixing family $M$, and do rounds. The *shape* of a thing is its tree without the names of the start things and without the order of the two makers. The shape *cut after $k$ steps* is the top of that tree, $k$ steps down from the root, with the depth of each removed part written at its cut. Within each round let a rule rank the cut shapes. The acts with one cut shape form a group, one group acts after the other, and inside a group the order is free. Then for every probability vector $\pi$ some order that the rule allows has $\pi$ as a limit point of the shares. So for $\pi\ne\mathbf u$ the shares do not converge.

**Proof.** Let $F_{d,0}$ be the set of things of depth exactly $d$, and let $F_{d,k}$ be the set of all $[s,t]$ with $s,t\in F_{d-1,k-1}$. All elements of $F_{d,k}$ have the same cut shape: the full binary tree of height $k$, with depth $d-k$ at each cut. So they lie in one group. By Theorem 5, and because $s_{d-1}=o(s_d)$, the set $F_{d,0}$ contains all but a vanishing part of the things of each meaning. If this holds for $F_{d-1,k-1}$, then it holds for $F_{d,k}$, because $Q$ is monotone and homogeneous. So in round $d$ one group $G$ contains all but $o(s_d)$ of the acts. When $G$ begins there are $o(s_d)$ things. The group offers $(1+o(1))s_d/|M|$ acts for each meaning. Let the acts of $G$ come first in the proportions $\pi$, until one meaning is used up. This is after at least $(1+o(1))s_d/|M|$ acts. At that moment the shares are within $o(1)$ of $\pi$. This happens in every late round.

**To look back to the start is not enough.** Rank the whole shapes so that in each round the acts with the oldest partner come first. Then in each round all new things first meet the start things. For the start with five things that the pictures use, the share of one meaning then falls to less than half of $1/15$, in every round that we computed.

**In the collection.** Framework step 306 (R32-08); part of its proof is in Lean. It reports the sizes of the largest groups for three starts. We recomputed one start with exact integers. Of its 36 numbers, 34 agree with the log. Two are larger: 0.2568 and 0.0944, where the log has 0.2168 and 0.0617. The log keeps an order of the two makers that the rule does not see.

**Reported, not proved here.** One rule that reads the whole shape of each past keeps the shares near equal at every late moment. The framework lane shows this for five starts, with Lean and a script (R32-05, R36-22).

**Would be refuted by.** A rule with a fixed look-back whose largest group does not tend to the whole round.

**Picture.** [By a rule](shares.html#rule)

## 4. The signed acts

### Proposition 8 (when two contacts commute up to a sign)

Let $\mathcal A$ be the real algebra with basis $g_a$, $a\in\mathbb F_2^n$, where $g_ag_b=\pm g_{a+b}$ and $g_ag_b=(-1)^{\omega(a,b)}g_bg_a$, and let $\omega$ be nondegenerate. Let $x,y,z,w$ be four of the $\pm g_a$ with squares $1$ and independent labels, with $xy=-yx$ and $zw=-wz$. Put $U=(x+y)/\sqrt2$ and $V=(z+w)/\sqrt2$, and let $B$ be the $2\times2$ matrix of $\omega$ between $\{x,y\}$ and $\{z,w\}$. The following are equivalent: (i) $UV=\lambda VU$ for a real number $\lambda$; (ii) conjugation by $UV$ and by $VU$ agree on $\mathcal A$; (iii) all four entries of $B$ are equal. Then $\lambda=(-1)^{B}$.

**Proof.** $U^2=V^2=1$. We have $UV-\lambda VU=\tfrac12\sum\bigl(1-\lambda(-1)^{\omega(s,t)}\bigr)st$, where $s$ runs over $x,y$ and $t$ over $z,w$. The four products $st$ have different labels, so they are linearly independent. So (i) holds if and only if $\lambda=(-1)^{\omega(s,t)}$ for all four pairs, which is (iii). Conjugations by $UV$ and $VU$ agree if and only if $(VU)^{-1}UV$ is central. A central element $\sum c_ag_a$ commutes with every $g_b$, so $c_a=0$ unless $\omega(a,b)=0$ for all $b$, that is, unless $a=0$. So the centre is $\mathbb R$, and (ii) is equivalent to (i).

**Both premises are needed.** With dependent labels (i) can hold without (iii): take $z=x$ and $w=y$. If $\omega$ is degenerate, then (ii) can hold without (i): in the algebra of the four parents alone this happens for two of the sixteen matrices.

**In the collection.** The joint handoff (M-69); in Lean in both directions (R46-06, reported). The deep pass checked all 256 sign choices.

**Picture.** [Sixteen meetings](algebra.html#e=cross)

### Proposition 9 (the cover, in standard names)

Let $L_{ij}=(e_i+e_j)/\sqrt2$ as in Theorem 3. (a) The six contacts generate a group of order $384$ in $\mathrm{Pin}(4)$. Its image in $\mathrm O(4)$ consists of all signed permutation matrices with an even number of minus signs. This is the Weyl group $W(D_4)$, of order $192$. Its image on the marks is $S_4$. (b) The three contacts $L_{12},L_{23},L_{34}$ generate a group of order $48$ that is isomorphic to $\mathrm{GL}(2,3)$. It is one of Schur's two double covers of $S_4$. (c) Take the truncated octahedron, the Cayley graph of $S_4$ for the three neighbouring swaps. With the lifts above, going once round any of its 14 faces multiplies to $-1$. For the six faces with four sides this holds for every choice of signs of the lifts. For the eight faces with six sides the sign is minus the product of the signs of the two lifts.

**Proof.** (a) $\mathrm{Ad}_{L_{12}}$ exchanges $e_1$ and $e_2$ and changes the sign of $e_3$ and $e_4$. So the image consists of signed permutations with an even number of minus signs, and there are $4!\cdot2^3=192$ of these. All of them occur: $L_{12}L_{23}L_{12}=(e_1-e_3)/\sqrt2$, and $L_{13}(e_1-e_3)/\sqrt2=-e_1e_3$ changes the signs of $e_1$ and $e_3$ only. So every even change of signs occurs, and the swaps give the rest. By Theorem 3 the group is twice as large.
(b), (c) $L_{ij}^2=1$; $(L_{12}L_{34})^2=-1$ by Theorem 3; and $L_{12}L_{23}+L_{23}L_{12}=1$, which gives $(L_{12}L_{23})^3=-1$. A sign on a lift enters a four-sided face twice and a six-sided face three times. This is (c). With $t_1=L_{12}$, $t_2=-L_{23}$, $t_3=L_{34}$ we get $t_i^2=1$, $(t_1t_2)^3=(t_2t_3)^3=1$, $(t_1t_3)^2=-1$. This is Schur's presentation of the double cover in which transpositions lift to involutions. The relations allow at most $48$ elements, and $-1$ with the image $S_4$ gives at least $48$. For $S_4$ this cover is $\mathrm{GL}(2,3)$: it has 13 involutions, and the other cover, the binary octahedral group, has one.

**Known before.** [SCH11, HH92, ABS64]. With $e_i^2=-1$ the three contacts generate the binary octahedral group, and the six-sided faces multiply to $+1$.

**In the collection.** The coherent-contact cover gives the three orders 384, 192 and 24 (M-75). The standard names are added here.

**Picture.** [The cover](algebra.html#e=cover)

### Proposition 10 (one quarter turn or three)

Let $x,y$ generate a group in which $-1$ is central of order two, $x^2,y^2\in\{1,-1\}$ and $xy=-yx$. Then $(xy)^2=-x^2y^2$. So among $x,y,xy$ either exactly one or all three have square $-1$. In the first case the group is dihedral of order $8$. In the second it is the quaternion group. Of the four choices of $x^2,y^2$, three give the dihedral group and one gives the quaternion group.

**Proof.** $(xy)(xy)=-x\,x\,y\,y=-x^2y^2$. Write $x^2=(-1)^\alpha$, $y^2=(-1)^\beta$; then $(xy)^2=(-1)^{1+\alpha+\beta}$, and $\alpha+\beta+(1+\alpha+\beta)$ is odd. The group has the eight elements $\pm1,\pm x,\pm y,\pm xy$ and is not commutative. There are two such groups, and the number of elements of order four, two or six, tells them apart.

**Known before.** These are the two extraspecial groups of order $8$.

**In the collection.** R20-33 and R24-49. The comparison does not choose between the cases; the squares are supplied.

**Picture.** [Quarter turns](algebra.html#e=turns)

### Proposition 11 (the half twist)

Let $u=(\alpha e_1+\beta e_2)/\sqrt2$ and $v=(\gamma e_2+\delta e_3)/\sqrt2$ with signs $\alpha,\beta,\gamma,\delta=\pm1$, and put $s=\beta\gamma$. Then $uv+vu=s$ and $(uv)^3=-s$. In both cases every mark is home after the six contacts. The literal word is home exactly when the two contacts carry the shared mark with opposite signs.

**Proof.** In $uv+vu$ only the shared mark survives: $\tfrac12\beta\gamma(e_2e_2+e_2e_2)=s$. Since $u^2=v^2=1$, the element $r=uv$ satisfies $r^{-1}=vu$ and $r+r^{-1}=s$, so $r^2=sr-1$ and $r^3=sr^2-r=(s^2-1)r-s=-s$.

**What a sign of a lift can do.** With $-v$ in the place of $v$ the sign $s$ changes. So for two contacts that share a mark one of the two lifts has no half twist. For two contacts that share no mark $(uv)^2=-1$ for every choice, by Theorem 3. So on three marks the lifts $L_{12}$ and $-L_{23}$ obey the relations of the swaps themselves: they generate a copy of $S_3$, and the signs can be chosen away. On four marks no choice does this, because lifts of the swaps $12$ and $34$ never commute.

**Known before.** The Schur multiplier of $S_n$ is trivial for $n\le3$ and has order two for $n\ge4$ [SCH11, HH92].

**In the collection.** The mixed-contact study (M-77, M-78).

**Picture.** [The half twist](algebra.html#e=band)

### Theorem 12 (the odd ring)

Let the residents $r_1,\dots,r_n$, $n\ge3$, and a thing $x$ be elements $\pm g_a$ as in Proposition 8. Two of them are *other* if they anticommute. The residents stand on a ring. Neighbours are other, and all other pairs of residents commute. Let $\chi_i=1$ if $r_i$ is other to the thing at the start, and $\chi_i=0$ if it is silent. Each resident hits the thing once, $x\mapsto r_ix$. It may hit only while it is other to the thing, and each hit changes the relation of the thing to both neighbours. Call two orders of the hits the same if they differ by exchanges of commuting residents. (a) A lawful order exists if and only if $\chi\ne0$ and $\sum_i\chi_i$ is even. (b) Then there are exactly two, and each is the reverse of the other. (c) Their products differ by the sign $(-1)^n$.

**Proof.** Up to exchanges of commuting residents, an order is the same as a choice, for each pair of neighbours, of who hits first: an orientation of the ring that is not a directed circle. For if two orders give the same orientation, then no neighbour of the first resident of one stands before it in the other. Move it to the front, and repeat. Let $i$ have $p_i$ neighbours that hit before it. It may hit if and only if $\chi_i+p_i$ is odd. The $p_i$ add up to $n$, so $\sum_i(\chi_i+1)\equiv n$, and $\sum_i\chi_i$ is even. If two orientations give the same parities $p_i$, then at each resident the number of changed neighbour pairs is even, so either no pair or every pair is changed. If $\sum_i\chi_i$ is even, an orientation with the required parities exists: choose the first pair freely, and the others follow around the ring. So there are exactly two, each the reverse of the other. They are directed circles exactly when every $p_i=1$, that is, when $\chi=0$. To exchange two neighbours costs $-1$, and $n$ pairs are changed.

**Known before.** Orders up to exchanges of commuting letters are the traces of [CF69, DR95]. For the link to the balance of signed graphs see [HAR53, ZAS82].

**In the collection.** Framework and joint lane (R26-99, R24-33), and paper 14 for the condition on the start (R35-31). The signed lift, and that a thing keeps the order of its makers, are supplied.

**Would be refuted by.** A ring and a start with three lawful orders that are really different.

**Picture.** [The odd ring](algebra.html#e=ring)

## 5. One class of models for all four facts

Theorems 1 to 4 use three different settings. The next statement puts the four questions into one.

### Proposition 13 (one setting, four facts that are not fixed, and two additions that settle them)

**Added first.** Definition 4, a signed value for each start thing, and *answers*.

**Models.** Choose $n\ge1$. Fix a start $S$ that generates a mixing family, and for each start thing a value $\lambda(s)=\pm g_{\mu(s)}$ in the algebra of Proposition 8. Put $\lambda([s,t])=\lambda(s)\lambda(t)$. A model is a run of at least $n$ acts together with a finite list of at least one answer. Each answer is given by a thing that is present.

**Observed.** Observed is what the comparison can tell about the first $n$ acts: the meanings of the things, in the order in which they are made. Observed are also the meaning of each answer, and, for O4, that the run is fair.

**Fact.** (O1) After $n$ acts there is another one. (O2) The first and the last answer come from the same thing. (O3) The signed value of the $n$-th thing that is made. (O4) The limit of the shares. This is asked only of runs whose shares converge.

**Statement.** (a) None of the four facts is determined. (b) Add one observation, *the past*: the tree, with the start things named, of each of the first $n$ things that are made and of each thing that answers. And add one rule, *rounds*: in each round every ready pair acts, and another round always follows. The two together determine all four facts. (c) Neither of them alone does.

**Proof.** (a) O1 is Theorem 1. For O2, let $s,t$ be other. Then $[[s,t],t]$ has the meaning $\mu(s)+\mu(t)+\mu(t)=\mu(s)$, and it is not $s$. In one model $s$ gives both answers. In the other $s$ gives the first, and $[[s,t],t]$ the last. For O3, take a run in rounds whose $n$-th act makes $[p,q]$. Then $[q,p]$ is made in the same round. Exchange the two. They have the same meaning, so the meanings keep their places. They have opposite values, because $p,q$ are other. So the $n$-th value changes its sign. O4 is Theorem 4: two fair runs can agree on the first $n$ acts and have different limits.
(b) Two answers come from the same thing exactly when their trees are equal. The signed value is computed from the tree. Under the rule a next act always follows. After complete rounds the shares tend to $\mathbf u$ by Theorem 5. So if the shares converge, $\mathbf u$ is their limit.
(c) The past alone does not fix O1 and O4: the models of Theorems 1 and 4 agree on the trees of the first $n$ acts. The rounds alone do not fix O2 and O3: all things named in (a) are made in rounds, and inside a round the order is free.

**What it does not say.** It does not answer the open question of the audit (section 7). There a source must be told without reading its whole past, a sign must be read by a control that can be carried out, and the supplies must be the least ones. Here the past and the signed values are supplied, and we do not show that they are least.

**In the collection.** The idea that a kept record of the makers settles the sign is in the ledger lane (audit, section 1, O3). That all four questions fit one class of models, and that two additions settle them there, is added here.

**Would be refuted by.** Two models that keep the rounds, agree on all pasts, and differ in one of the four facts.

## 6. Reported, and not proved here

- **Chance.** If each act is drawn with equal chance from all ready pairs, all meanings end equally frequent, and it can take very long (framework step 140, R14-21: an argument on paper, its algebra in Lean). The process is of the kind treated by stochastic approximation [BEN99, PEM07]. The picture shows 1,000 simulated runs. They prove nothing.
- **The mixed-sign charts.** Of the 15,625 sign charts on four marks, exactly 15,472 have a two-element scalar kernel and 153 a trivial one (M-78). The deep pass reproduced both counts with its own code. The proof in the source says which charts have a trivial kernel: every two contacts share a mark, and have opposite signs there. Since there are only two signs, no three contacts meet at a mark. So the 153 are the empty chart, 24 charts with one contact, 96 with two contacts and 32 triangles. For $n$ marks the same count gives $1+4\binom n2+32\binom n3$ charts out of $5^{\binom n2}$; this formula is from the atlas. The page *Algebra* shows all 15,625.

## 7. Open

**The join.** For each of the four facts some addition decides it. Is there one contract, a finite list of additions to the primitives, that decides all four, and what is the least one? The audit finds single models in which supplies add and single models in which they do not. It finds no general rule. This is the open question of the joint audit. Proposition 13 gives one contract in one abstract class of models, without a claim that it is least. The page [The join](join.html) shows every trial on record to supply more than one thing at once.

## 8. Tests, formal proofs, limits and disclosure

- **Tests.** Every statement has a test in `tools/results.py`. It uses exact integers, and it is not part of the proof. The test covers the cases that its line names, and no others.
- **Formal proofs.** The folder `lean/` holds proofs in Lean 4.15.0 with Mathlib v4.15.0, without gaps and with the three standard axioms only. Not in Lean: Theorems 4, 6 and 7, Proposition 9, part (b) of Lemma 3, the testable rules of Theorem 1, most of Proposition 13, and of Theorem 5 the rate and the converse for families other than three meanings. For Theorem 5, Lean proves the statement about the recursion, and not that the recursion counts the things. Where Lean needs the centre of the algebra or the independence of four products, it is a hypothesis. The results page gives the limits for each statement. A reader must still check that each formal statement says what the words say.
- **Written by AI agents.** The proofs, the programs, the pictures and the texts are agent-written. The owner of the project set the questions and the rules of display.
- **No human expert has reviewed this page.** Tests, formal proofs and AI referees do not replace a referee.
- **The lanes are not independent.** Every two lanes of the collection share a past ([who read whom](lanes.html)). So their agreement is not evidence of independence.
- **Prior work.** We checked that each cited work exists. Two works that a referee named are not in the index that we used, and we say so where we name them. We searched for earlier forms of Theorems 4 to 7 in OpenAlex with about 20 keyword queries on 1 January 2027, and found none. That is not proof that there is none.
- **No claim about physics.** The signed acts are elements of a Clifford algebra. That an actual device realises them is not shown anywhere here.

## 9. Corrections

The first edition of this page (atlas 10, 1 January 2027) had two false statements. A second AI referee found them.

- **Proposition 13 (b), O4.** It said that in rounds the shares converge. That is true after complete rounds only. Inside a round the order is free, and one meaning that goes first can come near to all things. So the shares need not converge act by act. Now O4 is asked only of runs whose shares converge, and Theorem 5 says *after round $t$*.
- **Theorem 7, the word “shape”.** A shape must leave out the order of the two makers. With the trees of Definition 4 as they stand, the rule would see that order, and the numbers below the theorem would be others.

Five proofs had small gaps, and the limits of six Lean proofs were not all named. They are filled and named now. The list is in `REVIEW.md`, part F.
