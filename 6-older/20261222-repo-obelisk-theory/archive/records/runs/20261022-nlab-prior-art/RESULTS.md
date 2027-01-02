# Tracker #14: nLab prior art behind the open TC-020 questions (results)

```text
owner: skyfire    reviewer: starscream    lead: Claude Code lead session
branch: claude/nlab-prior-art (worktree .claude/worktrees/nlab-prior-art), base main 0a681a9
date: 2026-10-22
scope: nLab only (https://ncatlab.org/nlab/). No other source was opened. Pointers a page gives to
  other works are named, not followed.
status: prior art and vocabulary. Nothing here selects a drawing rule or answers D2, D4, D5, D8,
  D13 or D14. Prior art motivates; it never adopts.
errata: 2026-10-26, starscream review (review.md) F1-F4 applied, advisories as listed in
  errata-applied.md. Corrected passages are marked "corrected 2026-10-26".
```

## How this was done

Each page was read in full from its nLab "Source" view (`https://ncatlab.org/nlab/source/<page>`). That view gives the page's markdown exactly, so I quote from it rather than from a paraphrase. WebFetch was tried first on one page; it returns a model paraphrase, not the text, so I used curl on the Source and Show views instead. No search snippet is used as evidence. Discovery used nLab's own search (`/nlab/search?query=…`) and direct page names. Each page is pinned to the revision its "Cite" view names (`\href{https://ncatlab.org/nlab/revision/<page>/<n>}{Revision n}`). Each date is the "Revision on …" line of that revision URL, which I fetched to check that the URL resolves and that its date equals the live page's "Last revised" date. So the text I read is the text of the pinned revision. Times are as nLab prints them.

Quotes keep nLab's markdown and TeX, with these normalizations, stated here rather than reverted (found by the review, A5; corrected 2026-10-26). nLab's double quotation marks inside a quoted passage appear as single quotation marks. Bold markup is dropped in some quotes: descent § Idea has "**descent theory** studies", quoted in §2.4 without the bold. In §3.1 the page's "$[X,R]_{\mathbf{H}}$" is shortened to "$[X,R]$" inside the quotation marks. Source line breaks are not kept. A locator is the page's section heading, given as `§ Heading`. In each entry the three layers are kept apart and labelled **Says**, **Maps to** and **Judgment**.

Obelisk notation used below: K is the reference cone cut to the slab (base to apex), A is the apex, and p is a cell's point. W(p) is the region a union rule adds for one cell, so S(P) = K ∪ ⋃ W(p). The rules are shadow W(p) = conv(K ∪ {p}), Minkowski W(p) = ([A,p] + C) ∩ slab, and sector Sec(p) = directions in cone(K ∪ {p}) out to distance ‖p − A‖. These are as in `records/runs/20261022-what-occupies/evidence/envelope-rules-characterization.md` §4.

---

## Q1. The drawing rule for L3 (tracker #8, #10)

> Scope note (2026-10-26, review A7). This section covers the drawing-rule field as dated 2026-10-22: shadow, sector, Minkowski and fin. Later candidates, including the tent, are not covered. The tent is recorded as Will's stated preference, not a selection. Do not cite this section or the Q1 summary below as covering the present field.

### 1.1 convex set (target of the redirect "convex hull")

- Pinned: https://ncatlab.org/nlab/revision/convex+set/10, revision 10, 2025-07-01 09:09:27. "convex hull" and "convex hulls" are `[[!redirects]]` to this page.
- **Says.** § Definition: "A [[subset]] $S$ of a [[real number|real]] [[affine space]] $X$ is **convex** if for any two points $x,y \in S$, the straight line segment connecting $x$ with $y$ in $X$ is also contained in $S$." § Related notions: "The **convex hull** of a subset is the smallest convex subset containing it." § Properties: "Every convex set is [[star-shaped]] about each of its points".
- **Maps to.** The page gives only the textbook hull, "the smallest convex subset containing it". That is the dropped hull rule conv(K ∪ P) (D16) and also each shadow piece conv(K ∪ {p}).
- **Judgment.** Bears, but only as a definition. The page says nothing about monotonicity, nesting or unions of hulls. The one usable fact is that a convex set is star-shaped about each of its points (§1.2).

### 1.2 star domain (target of the redirect "star-shaped")

- Pinned: https://ncatlab.org/nlab/revision/star+domain/7, revision 7, 2025-08-13 12:56:37.
- **Says.** § Definition: "For $X$ a [[real number|real]] [[affine space]], a **star domain** (or **star-convex** set) about a point $x\in X$ is an inhabited subset $U \subset X$ such that with $y \in X$, the straight line segment connecting $x$ with $y$ in $X$ is also contained in $U$." (The page says "$y \in X$". Read literally, that would force U = X, so it is presumably a slip for $y \in U$. I quote it as it stands.) Same section: "A [[convex set]] is the same as a set that is a star domain about each of its points." § Idea: "a basepoint that can be connected to every other point by a 'straight line in $U$'".
- **Maps to.** I first took this as the closest named notion to the tracker #10 property ("moving a cell straight toward a point of the cone cannot increase the gap"). It is not the property itself (corrected 2026-10-26, review F1; see Judgment). Here is the mapping, which is my own derivation and not on the page. The move goes from p to q = (1 − λ)p + λb with b ∈ K. For a union rule that is hereditary (q ∈ W(p) ⇒ W(q) ⊆ W(p), evidence Theorem 2.2), the gap cannot increase whenever the segment [p, b] lies in W(p) for every b ∈ K. That is, W(p) must contain every segment from p to K. The rules split as follows:
  - **Shadow.** W(p) = conv(K ∪ {p}) is convex, so by the page's last sentence it is a star domain about every one of its points, the points of K included. Because K is convex, conv(K ∪ {p}) is exactly the union of the segments [p, b] with b ∈ K. That union is the geometric join p ⋆ K of §1.3.
  - **Minkowski.** Take A as origin. Then (1 − λ)p ∈ [A, p] and λb ∈ C, so q ∈ [A, p] + C. Hence W(p) ⊇ p ⋆ K.
  - **Sector.** Sec(p) is a cone of directions from A cut at radius ‖p − A‖. It does not contain p ⋆ K. (Corrected 2026-10-26, review F1: Sec(p) = cone(K ∪ {p}) ∩ Ball(A, ‖p − A‖) ∩ slab is an intersection of three convex sets, so it is convex and, by the page's last sentence, star-shaped about every point it contains, including the points of K that lie in it. Star-shapedness therefore does not separate sector from shadow and Minkowski; containment of p ⋆ K does.) In the tracker #10 example, p = (1/4, 0, 7/8) lies 0.280 from A, and q = (5/8, 0, 7/16) = (p + B)/2 with B = (1, 0, 0) lies 0.841 from A. So q ∉ Sec(p), and Sec(q) is not inside Sec(p).
- **Judgment.** Bears, but as vocabulary, not as a named counterpart of the tracker #10 property (corrected 2026-10-26, review F1). The condition the derivation uses is heredity plus W(p) ⊇ p ⋆ K: every segment from the cell to the cone lies in the cell's region. That is weaker than star-shapedness about each point of K. Star-shapedness without heredity also does not suffice: in the review's example W(p) = conv(K ∪ Ball(p, r(p))) ∩ slab, with r growing as p approaches K, each W(p) is convex, yet moving a cell straight toward K enlarges its ball and the gap rises. Shadow and Minkowski are hereditary, and each cell's region contains the join p ⋆ K. The sector's region does not contain p ⋆ K: in the tracker #10 example the midpoint q is not in Sec(p). This is a sufficient condition. I have not shown it is necessary for the gap statement, which concerns volumes. nLab does not state either property, or any monotonicity result, for these regions.

### 1.3 join of topological spaces

- Pinned: https://ncatlab.org/nlab/revision/join+of+topological+spaces/16, revision 16, 2023-04-30 09:18:59.
- **Says.** § Idea: "The *join* $X \star Y$ of [[topological spaces]] $X$ and $Y$ consists of $X$, $Y$, and [[convex set|convex combinations]] of a point of $X$ and a point of $Y$". § Definition: "Intuitively, $X \star Y$ is the union of all line segments connecting $X$ to $Y$ when these are placed in general position in an ambient [[Euclidean space]]." § Examples: "The join of any topological space $X$ with the [[point]] is the [[cone]] on $X$: $X \star 1 = C X$".
- **Maps to.** In the geometric reading (segments in ambient space), the join of the point p with K is "the cone on K with apex p", and for convex K it equals the shadow piece conv(K ∪ {p}). The sector piece is a different cone: one with apex A, over a cap of directions, cut by a ball.
- **Judgment.** Bears as vocabulary. "Cone over K with apex at the cell" (shadow) and "cone at A over the cell's directions" (fan, sector) name the split in §1.2 cleanly. One caution: nLab's join is topological and asks for "general position". K and p in Obelisk are not in general position (p lies outside a solid K), so the geometric reading is my transfer, not the page's claim.

### 1.4 cone

- Pinned: https://ncatlab.org/nlab/revision/cone/31, revision 31, 2026-08-12 23:37:50.
- **Says.** Head note: "This entry is mostly about cones in [[homotopy theory]] and [[category theory]]. For more geometric cones see at _[[cone (Riemannian geometry)]]_." § Idea: "the _cone_ of a [[space]] $X$ is the space obtained by taking the $X$-shaped [[cylinder object|cylinder]] $X \times I$ … and squashing one end down to a point." § See also lists "[[convex cone]] (in a [[vector space]])".
- **Maps to.** The homotopy cone is the shape, up to homeomorphism, of every per-cell region above. It does not tell the rules apart.
- **Judgment.** Does not bear on the choice. I record it so that nobody reads "cone" on the nLab as the geometric conical hull.

### 1.5 convex cone

- Pinned: https://ncatlab.org/nlab/revision/convex+cone/1, revision 1, 2013-04-25 13:30:06.
- **Says.** Whole page: "A subset $C$ of a [[vector space]] $V$ is a **convex cone** if $a x + b y$ belongs to $C$, for any positive scalars $a, b$, and any $x, y$ in $C$. A convex cone is therefore a [[cone]] which is a [[convex space]]."
- **Maps to.** This is the object behind the conic hull cone(K ∪ P) of the fan rule (excluded by R6) and behind the direction cones Cdir used in the sector. nLab has no "conical hull" page; a search for "conical hull" returned nothing.
- **Judgment.** Bears weakly. It is a definition only. It also explains why the fan rule cannot register motion along a ray from A: a convex cone is closed under positive scaling, so a point and any positive multiple of it generate the same cone. That consequence is mine; the page does not state it.

### 1.6 Moore closure

- Pinned: https://ncatlab.org/nlab/revision/Moore+closure/21, revision 21, 2025-06-24 06:25:34.
- **Says.** § In terms of closure operators: "$Cl$ is a __closure operation__ if $Cl$ is isotone, extensive, and idempotent. That is, 1. $ A \subseteq B \;\Rightarrow\; Cl(A) \subseteq Cl(B) $, 1. $ A \subseteq Cl(A) $, and 1. $ Cl(Cl(A)) \subseteq Cl(A) $". The Proposition in the same section says closure operators and Moore collections ("every [[intersection]] of members of $\mathcal{C}$ belongs to $\mathcal{C}$") correspond inversely. § Examples: "a topological space can be *defined* as a set equipped with a Moore closure with either of these additional properties (which are equivalent): $Cl(\empty) = \empty$ and $Cl(A \cup B) = Cl(A) \cup Cl(B)$." Same section: "The subspaces of a [[vector space]] $V$ form a Moore collection".
- **Maps to.** Every remaining candidate, and the dropped hull, is a closure operation in this sense (evidence axioms (E), (Mon), (Id)). The page's dividing property, preserving binary unions, is exactly where the dropped hull and the union rules part. Union rules satisfy S(P ∪ P′) = S(P) ∪ S(P′). The hull does not, because the "bridge" of D16 is precisely the failure of Cl(A ∪ B) = Cl(A) ∪ Cl(B). One mismatch: in Obelisk Cl(∅) = K, not ∅. So the union rules are union-preserving closures relative to K, not topological closures in the page's sense.
- **Judgment.** Bears directly on the "behaviour under union" part of Q1, and on D2 (§2.1). D16 dropped the hull because it counts the bridge; in nLab terms the bridge is exactly the hull's failure of Cl(A ∪ B) = Cl(A) ∪ Cl(B). (Corrected 2026-10-26, review F3.) Among closures that do preserve unions (shadow, sector, Minkowski, fin), this page does not discriminate further.

### 1.7 specialization topology (target of the redirect "Alexandroff space")

- Pinned: https://ncatlab.org/nlab/revision/specialization+topology/30, revision 30, 2024-06-02 06:03:57.
- **Says.** § Definition: "Let $P$ be a [[preordered set]]. Declare a [[subset]] $A$ of $P$ to be an _[[open subset]]_ if it is upwards-closed. … (Equivalently, closed subsets are the downwards-closed subsets.)" § Alexandroff topological spaces: "An **Alexandroff space** is a [[topological space]] for which arbitrary (as opposed to just finite) [[intersections]] of [[open subsets]] are still open." Proposition: "Every Alexandroff space is obtained by equipping its [[specialization order]] with the Alexandroff topology." § Properties: "A [[function]] between preorders is order-preserving if and only if it is a [[continuous map]] with respect to the specialisation topology."
- **Maps to.** This is the nLab counterpart of evidence Theorem 2.2 (union rules correspond to dominance preorders, which the evidence attributes to Alexandroff 1937). A hereditary union rule is the down-closure for the preorder "q ≤ p iff q ∈ W(p)". The four candidates are four preorders on points:
  - Shadow: q ≤ p iff q ∈ conv(K ∪ {p}).
  - Sector: q ≤ p iff q's direction lies in cone(K ∪ {p}) and ‖q − A‖ ≤ ‖p − A‖. This is FINDINGS §11.4's ADom.
  - Minkowski: q ≤ p iff q ∈ [A, p] + C.
  - Fin: q ≤ p iff q lies in p's fin.

  One caveat (review A2, added 2026-10-26): as §1.6 notes, S(∅) = K. Union rules are therefore Alexandroff-type closures relative to K, not Alexandroff closures in the page's sense.

  The tracker #10 property is then a statement about each preorder: does "moving toward K" go down the order? It does for shadow and Minkowski, and not for sector.
- **Judgment.** Bears. It supplies the standard frame: choosing a union rule is choosing a preorder on cell positions, with closures taken relative to K (see the caveat above). It also suggests that a monotonicity question about cell moves should be stated as "the move is order-decreasing". The page has no geometry, so nothing in it favours one preorder.

### 1.8 convex space; conical space; closure operator (consulted, not load-bearing)

- convex space: https://ncatlab.org/nlab/revision/convex+space/41, revision 41, 2026-06-06 16:47:37. § Idea: "a **convex space** … is a [[set]] [[extra structure|equipped]] with a notion of taking weighted averages, or convex-[[linear combinations]], of its elements." It is used under Q3 (§3.2), not Q1.
- conical space: https://ncatlab.org/nlab/revision/conical+space/4, revision 4, 2017-10-31 13:26:24. § Idea: "a [[set]] equipped with a notion of taking [[real number|real]]-[[linear combinations]] with [[nonnegative number|nonnegative]] [[coefficients]] of its elements." It is algebraic only and does not bear on the rule choice.
- closure operator: https://ncatlab.org/nlab/revision/closure+operator/12, revision 12, 2019-02-11 12:53:41. § Idea: "A _closure operator_ is a [[monad]] on a [[poset]], typically a [[poset of subobjects]]". § Examples: "[[topological closure]], which is precisely a Moore closure that preserves finite joins (unions)". This repeats §1.6 at a higher level of generality and adds nothing to the choice.

### 1.9 Not found on the nLab

There is no page for "Minkowski sum" (the show URL does not exist, and site search returns only HomePage), none for "conical hull", and none for "topological cone" under that name. nLab has no page on the monotonicity of hulls under moving a point toward a set, and none on nesting of per-point hulls. No page I read names the tracker #10 property as such. It is not star-shapedness about the reference set (§1.2; corrected 2026-10-26, review F1). The sufficient condition used is heredity, which §1.7 frames as a preorder, plus containment of the join p ⋆ K (§1.3, in a geometric reading that is my transfer, not the page's claim).

---

## Q2. D2: must the drawn state space contain every cell?

### 2.1 Moore closure (again; §1.6)

- **Says.** "$Cl$ is a __closure operation__ if $Cl$ is isotone, extensive, and idempotent", with extensive given as "$ A \subseteq Cl(A) $" (§ In terms of closure operators).
- **Maps to.** A6 ("every cell ∈ S") is, word for word, the extensivity axiom applied to the configuration's point set.
- **Judgment.** Bears, and it is the most direct nLab hit for D2. It does not answer D2. What it shows is what a "no" to D2 would and would not change (corrected 2026-10-26, review F4). D2 asks whether the envelope must contain every cell. "No" means extensivity is no longer required; it does not mean the rule fails it. Shadow, sector, Minkowski and fin each contain every cell, since p ∈ W(p) for all four, so they remain closure operations whatever D2's answer. What would change is that the admissible field would widen to rules that are not extensive, and the Moore and Alexandroff characterizations (§1.6, §1.7, evidence Theorem 2.2) would not cover those new rules. The evidence report's characterization assumes (E), which includes P ⊆ S(P). This consequence is mine and is offered as motivation only.

### 2.2 sheaf

- Pinned: https://ncatlab.org/nlab/revision/sheaf/81, revision 81, 2025-01-10 05:25:06.
- **Says.** § Idea: "A [[presheaf]] on a [[site]] is a _sheaf_ if its value on any object of the site is given by its compatible values on any [[covering]] of that object." § General definition in components: for a covering family and a compatible family $(s_i)$, "there is a _unique_ element $s \in A(U)$ such that $A(p_i)(s) = s_i$ for all $i \in I$." The Remark that follows: "If in the above definition there is _at most_ one such $s$, we say that $A$ is a [[separated presheaf]]". § Characterizations over sites of opens: a sheaf "takes the [[colimit]] in $Op$ over $\mathcal{U} \hookrightarrow Op$ to a [[limit]]".
- **Maps to.** This is the brief's "global object determined by its restrictions": a sheaf gives existence and uniqueness of gluing, and a separated presheaf gives uniqueness only. In Obelisk, the analogous statement is that a union rule's region for a configuration is determined by its values on one-cell sub-configurations, S(P) = K ∪ ⋃ S({p}). The hull's region is not determined that way, because of the bridge.
- **Judgment.** Bears only by analogy, and the analogy should not be pushed. Obelisk's "local pieces" are sub-configurations, not opens of a site. The "is it determined by its parts" property there is union preservation (§1.6, §1.7), which is not a sheaf condition. The sheaf vocabulary is the right standard vocabulary for the distinction the brief names. But D2 itself, whether each cell lies in the drawn region, is a containment question and not a gluing question. Sharing the word "local" is not sharing a theory.

### 2.3 separated presheaf

- Pinned: https://ncatlab.org/nlab/revision/separated+presheaf/23, revision 23, 2025-10-08 21:39:44.
- **Says.** § Idea: "The condition that a [[presheaf]] be a [[sheaf]] may be seen as a condition of unique existence. A presheaf is separated if it satisfies the uniqueness part." § Definition, Remark: "if $a,b \in A(U)$ are such that for all $i$ we have $A(p_i)(a) = A(p_i)(b)$ then already $a = b$."
- **Maps to.** This is the standard name for "determined by restrictions, if it exists" as against "a global object with parts not determined locally": the latter is a non-separated presheaf, where two different global sections agree on every piece of a cover.
- **Judgment.** Bears as vocabulary for the brief's phrasing. As in §2.2, it does not touch containment.

### 2.4 descent; local-global principle (consulted)

- descent: https://ncatlab.org/nlab/revision/descent/55, revision 55, 2024-09-12 13:33:26. § Idea: "descent theory studies existence and (non)uniqueness of an object $u$ … In favourable cases, the nonuniqueness is parametrized by equipping the object $f^*(u)$ with additional 'gluing' data $\xi$." It is the higher-categorical generalization of §2.2. Judgment: it does not bear beyond §2.2. "Additional gluing data" is the general form of "parts not determined locally". Obelisk has no higher structure that would need it.
- local-global principle: https://ncatlab.org/nlab/revision/local-global+principle/5, revision 5, 2018-06-18 16:45:32. § Idea: "phenomena ('problems') are usefully decomposed into a 'local' and a 'global' aspect of rather different nature". Its main example is the Hasse principle, where the local solution "is a necessary but not a sufficient condition for the latter to exist". Judgment: it does not bear. The page is a short sketch with "(...)" placeholders and points to Mazur 1993 (not followed).

### 2.5 Not found

No nLab page exists named "sheaf condition" or "gluing"; both are handled inside "sheaf" and "descent § Descent in terms of gluing conditions". I found no page on "enclosing region must contain its generators" beyond the extensivity axiom.

---

## Q3. D5: is L2 supplied, or computed from cells by a declared aggregation?

### 3.1 intensive or extensive quantity (target of the redirect "extensive quantity")

- Pinned: https://ncatlab.org/nlab/revision/intensive+or+extensive+quantity/15, revision 15, 2020-03-04 20:15:27.
- **Says.** § Idea, In physics: "a system has a value of an intensive quantity if and only if all of its subsystems have a value of that quantity, and then all of these values are equal." Then: "For an intensive quantity $q$, $S_0$ has a value $q_0$ of $q$ if and only if $S_1$ and $S_2$ also have values of $q$, and then we have $q_1 = q_0$ and $q_2 = q_0$." And: "For an extensive quantity $Q$, all three systems have values of $Q$, and we have $Q_0 = Q_1 + Q_2$." § In geometry and algebra (attributed to Lawvere 1986): intensive quantities on $X$ are "the [[mapping space]] $[X,R]$", extensive ones are its "$R$-linear dual", and "the [[integration]] map is the canonical [[evaluation]] pairing".
- **Maps to.** D10 ("L2 is a degree … identical cells at activation x has L2 = x whatever their number") is the page's intensive clause applied to homogeneous systems. The page's definition gives a value to a composite only when the parts agree. So for a configuration whose cells have different activations, an intensive quantity in this sense has no value for the whole.
- **Judgment.** Bears directly, and it is the strongest nLab point for D5. On this page's definition, "L2 is a degree" settles the homogeneous case only. A degree for a mixed configuration is not given by intensiveness. It needs something added: either it is supplied, or it is computed by a declared rule. (Corrected 2026-10-26, review F2.) Under the evidence report's axioms, which include continuity (C) and strict monotonicity (M⁺), a declared aggregation must fix the weighting ν and also either the recalibration φ (Theorem 3 leaves φ free) or the additivity axiom (L) (Theorem 4, the plain ratio active amount ÷ capacity, needs (L)). Lawvere's integration pairing of a function with a dual element is the page's form of such a weighted rule. Without those axioms, unweighted computed rules also exist: the evidence report (§2, Max row; §6) records max and min, which use no weights, satisfy reflexivity and nesting, and fail only (C) and (M⁺). The page does not choose among these, and neither does this result.

### 3.2 distribution monad; algebra over a monad; convex space

- distribution monad: https://ncatlab.org/nlab/revision/distribution+monad/5, revision 5, 2020-05-17 00:32:33.
- algebra over a monad: https://ncatlab.org/nlab/revision/algebra+over+a+monad/22, revision 22, 2025-06-25 00:12:02.
- convex space: §1.8 pin.
- **Says.**
  - distribution monad, § Definition: $DX$ is the set of "functions $p:X\to[0,1]$ such that $p(x)\ne 0$ for only finitely many $x$, and $\sum_{x\in X} p(x)=1$". Its multiplication is "$E\xi(x) = \sum_{p\in D X} p(x) \, \xi(p)$". § Properties: "The [[algebra over a monad|algebras]] of $D$ are [[convex spaces]]."
  - algebra over a monad, § Definition: an algebra is "a [[morphism]] $a \colon T (A) \longrightarrow A$" satisfying a "Unit Property" ($a \circ \eta = \mathrm{id}$) and an "Action Property" ($a \circ T(a) = a \circ \mu$, "the _multiplication square_ or _algebra square_"). § Idea: "Algebras over a monad are usually objects equipped with extra [[structure]], not just [[properties]]."
  - convex space, § Idea: "the free convex space on 2 elements is the unit interval".
- **Maps to.** This is my mapping; the pages do not mention it. A size-weighted average of cell activations is the convex-space structure map of [0,1], a: D[0,1] → [0,1], applied to the normalized size weights pushed forward along activation. The two algebra laws match two axioms of the aggregation evidence. The Unit Property is (N) for a one-cell system: a lone cell's degree is its activation. The Action Property is (D), nesting: averaging sub-aggregates, each weighted by its total weight, equals averaging everything at once, which is the "algebra square".
- **Judgment.** Bears. In standard vocabulary, a weighted "computed from cells by a declared aggregation" rule has two parts. The degree scale [0,1] carries a convex-space structure, the usual averaging, but the monad laws do not single it out (last sentences below). The weights are a finite distribution over cells, and the cells do not supply them; in the evidence report's terms they are the declared size measure ν ("ν is never determined"). So, under the evidence report's axioms, what D5 would declare is the weighting ν and also either φ or (L); without those axioms, unweighted computed rules such as max and min also exist (§3.1). (Corrected 2026-10-26, review F2.) The monad laws give associativity and reflexivity only. They do not force linear averaging over other quasi-arithmetic means: those are algebras for the same monad only after recalibrating [0,1] by φ. I did not find nLab text on that point.

### 3.3 stuff, structure, property

- Pinned: https://ncatlab.org/nlab/revision/stuff%2C+structure%2C+property/58, revision 58, 2024-02-01 01:08:27.
- **Says.** § Definitions: "$F$ **forgets only properties** if $F$ is [[full and faithful functor|fully faithful]]; $F$ **forgets at most structure** if $F$ is [[faithful functor|faithful]]; $F$ **forgets at most stuff** regardless." § Idea gives the three cases: "objects enjoying 'extra properties'", "objects carrying 'extra [[structure]]'", "objects being equipped with 'extra stuff'".
- **Maps to.** D5 can be put in these terms; the framing is mine. Consider the forgetful map from "configurations with an L2 value" to "configurations". If L2 is computed by one declared rule, the forgetful map forgets nothing: it is an equivalence, and L2 adds nothing beyond the rule. (Corrected 2026-10-26, review A3: "forget nothing" is the review's report of the page's own term; my earlier "one-to-one on objects" is not the page's criterion. I did not re-read the page for this wording in the errata pass.) If L2 is supplied (S44), many L2 values sit over one configuration, and the map forgets structure.
- **Judgment.** Bears as vocabulary for the brief's "when is an aggregate determined by its parts and when is it extra structure". It is a framing, not a result: the page's definitions are for functors between groupoids or categories, and I have not built those categories for Obelisk.

### 3.4 colimit; commutative monoid (consulted)

- colimit: https://ncatlab.org/nlab/revision/colimit/27, revision 27, 2023-11-04 10:56:26. § Idea: "a colimit … defines an object obtained by sewing together the objects of the diagram"; "the notion of _[[weighted colimit]]_ generalizes the notion of _weighted (direct) sum_." Judgment: it does not bear. Its only link to aggregation is the weighted-sum analogy, which I did not follow to "weighted colimit".
- commutative monoid: https://ncatlab.org/nlab/revision/commutative+monoid/33, revision 33, 2025-01-11 02:33:56. § Definition: "A _commutative monoid_ is a [[monoid]] where the multiplication satisfies the commutative law". Judgment: it does not bear beyond the fact that extensive quantities add (§3.1).

---

## Q4. D4 / D15: what is an agent once cells are the units?

### 4.1 mereology

- Pinned: https://ncatlab.org/nlab/revision/mereology/7, revision 7, 2020-09-29 15:13:26.
- **Says.** § Idea: "The term **mereology** was coined by the logician Stanislaw Lesniewski … to designate the _study of the parthood relation_." Also: "These early approaches went hand in hand with systems of [[pointless topology]]." § Remark: Lawvere "has pointed out in the 1980s the relevance of [[co-Heyting algebra|co-Heyting and bi-Heyting structures]] to mereology". It points to Champollion–Krifka, Forrest, Lesniewski, Mormann, Noll, Scott and Stell–Worboys (not followed).
- **Maps to.** "Agent = cluster of cells" would be a parthood claim: cells are parts of agents. The page names the field and its route into topos theory.
- **Judgment.** A bibliographic route only. The page has no definitions or results. It does not distinguish "parts" from "graded membership".

### 4.2 subobject

- Pinned: https://ncatlab.org/nlab/revision/subobject/45, revision 45, 2025-02-06 11:03:59.
- **Says.** § Definition, As classes of monomorphisms: "A **subobject** of an [[object]] $c$ in a [[category]] $C$ is an [[isomorphism]] class of [[monomorphisms]] $i: a \hookrightarrow c$". Monos are "[[preorder|preordered]]", and "A subobject of $c$ may equivalently be defined as an element of the [[posetal reflection]] $Sub(c)$ of this preorder."
- **Maps to.** If an agent is a cluster of cells, then at a moment it is a subobject (a subset) of the configuration. The agents of a moment then sit in the poset Sub(config), which is where "agents may contain smaller agents" (S48, first sentence pending D4) would live.
- **Judgment.** Bears weakly. It gives the crisp-membership reading. Persistence across moments, which CURRENT-POSITION §2 says is empirical, is not addressed. A subobject is a subobject of one object.

### 4.3 fuzzy set

- Pinned: https://ncatlab.org/nlab/revision/fuzzy+set/2, revision 2, 2026-02-04 02:01:07.
- **Says.** § Idea is "(...)", an empty stub. The page lists only references: Zadeh 1965, Zimmermann 2010, and Barr 1986 "Fuzzy set theory and topos theory".
- **Maps to.** This would be the graded-predicate reading of "agent" (D15's "a graded predicate with faction as the noun").
- **Judgment.** Does not bear: there is no content. Barr 1986 is noted as a pointer, not followed.

### 4.4 Not found

No nLab page "agent" exists. I found no nLab treatment that sets "parts as subobjects" against "graded parthood" as alternatives. Not found does not mean it does not exist; I did not read "co-Heyting algebra" or "co-Heyting boundary", which mereology points to.

---

## Q5. D8 and D14: two cells at one point; cells with size or capacity

### 5.1 configuration space of points (target of "configuration space (mathematics)")

- Pinned: https://ncatlab.org/nlab/revision/configuration+space+of+points/163, revision 163, 2026-08-31 05:19:11. The disambiguation page "configuration space" (https://ncatlab.org/nlab/revision/configuration+space/2, revision 2, 2021-09-01 07:56:20) says "in mathematics 'the configuration space of a [[topological space]] $X$' is usually taken by default to refer very specifically to the space of pairwise distinct points".
- **Says.** § Idea: "the topological space of pairwise distinct [[element|points]] in $X$, also called _[[Fadell's configuration space]]_". § Definition: variants "differ in whether 1. points are linearly ordered or not; 1. points are labeled in some labelling space; 1. points vanish on some subspace or if their labels are in some subspace." § Ordered unlabeled points: "$(X)^n \setminus \mathbf{\Delta}^n_X$ for the [[complement]] of the [[fat diagonal]]". § Unordered unlabeled points: the quotient "by the evident [[action]] of the [[symmetric group]] $Sym(n)$".
- **Maps to.** In the standard mathematical sense, a "configuration" excludes two points at one place, since the fat diagonal is removed. TC-020 states D8's interim position as "Configurations are sets of labelled cells; the geometry treats coincident cells as one point". That is not this object. It is closer to a map from labels to positions, which may collide: the full product $X^n$, without the diagonal removed. The drawn geometry then sees only the image set.
- **Judgment.** Bears. In nLab usage "configuration space" defaults to distinct points, so if Obelisk keeps the word "configuration" while allowing coincidence (D8 open), the difference should be stated. One caution: nLab "labels" are values in a labelling space, not identities. Obelisk's labels are identities (D7), so they correspond to the ordering index {1,…,n}, not to nLab's labels.

### 5.2 Ran space

- Pinned: https://ncatlab.org/nlab/revision/Ran+space/17, revision 17, 2020-07-27 15:25:18.
- **Says.** § Idea: "The _Ran space_ $Ran X$ of a [[space]], $X$, is the space of all nonempty [[finite set|finite]] [[subsets]] of $X$, equipped with geometric structure that knows about several coincident points merging to a single point." § Constructions gives the colimit over "non-empty finite sets, with morphisms being surjective maps", where "The functor sends morphisms to the corresponding diagonal maps."
- **Maps to.** "The geometry treats coincident cells as one point" is the passage from labelled tuples to finite subsets: a collision of two labels is a surjection onto fewer points.
- **Judgment.** Bears as the standard name for the interim reading of D8. The Ran space is a topologized space of nonempty finite subsets. The interim reading only takes the image set, so the Ran space is a home for that reading, not a vindication of it (corrected 2026-10-26, review A4). It also excludes the empty configuration. It does not decide D8, because the multiset reading (§5.3) is equally standard.

### 5.3 multiset

- Pinned: https://ncatlab.org/nlab/revision/multiset/41, revision 41, 2025-07-04 19:13:03.
- **Says.** § Idea: "A multiset (also called a bag) is like a [[set]], just allowing that the elements have multiplicities." § Definitions: "a set $X$ (its __underlying set__) together with a function $\mu_X$ (giving each element its __multiplicity__) from $X$ to a class of nonzero [[cardinal numbers]]". Same section: "a __multisubset__ of $U$ is a function $f\colon B \to U$" up to bijection over $U$, and "A locally finite multisubset can also be described as a function from $U$ to the set of natural numbers; … allowing the value $0$ to be taken." § Operations: "The __sum__ of multisets … this has no analogue for ordinary sets."
- **Maps to.** If D8 is answered "two cells at one point count as two", positions form a multisubset of the space, f: cells → positions. If D14 gives cells a size, the natural generalization replaces the natural-number multiplicity with a positive real weight: a finite weighted point set, Σ w_i δ_{x_i} (§6.3, distribution monad §3.2).
- **Judgment.** Bears. The two readings of D8 have standard names: the Ran-type finite subset, which merges, and the multisubset, which keeps multiplicity. The page's "a function $f\colon B \to U$" (cells to positions) is the shape of a labelled cell placement before any merging. Weights beyond cardinals are not on this page; that step is mine.

### 5.4 symmetric product (consulted; redirect mismatch)

- "symmetric product" redirects to https://ncatlab.org/nlab/revision/symmetric+algebra/27 (revision 27, 2025-10-31 08:57:43). That page is about the symmetric algebra of a module, not the topological symmetric product $X^n/Sym(n)$. It does not bear. The topological notion appears inside §5.1 as the quotient by $Sym(n)$, and nLab may hold it under another name I did not try.

---

## Q6. D13: activation 0 and presence

### 6.1 support of a function (via the disambiguation page "support")

- Pinned: https://ncatlab.org/nlab/revision/support+of+a+function/2, revision 2, 2022-10-17 16:52:47. The disambiguation page is https://ncatlab.org/nlab/revision/support/13 (revision 13, 2022-10-17 05:07:14).
- **Says.** § Definition, In set theory: "Given a [[pointed set]] $A$ with specified [[element]] $0 \in A$, a [[set]] $X$, and a [[function]] $f \colon X \to A$, the _support_ of $f$ is the [[subset]] of $X$ on which $f$ is not equal to $0$." § In topology: "$Supp(f) = Cl(\{x \in X \vert f(x) \neq 0 \in A\})$".
- **Maps to.** Take activation as a function from the cells to [0,1], pointed at 0. Its support is the set of cells with nonzero activation. D13 asks whether presence means "in the configuration" (the domain) or "in the support".
- **Judgment.** Bears. It gives the standard pair of words: the domain of the function and its support. A cell with activation 0 is in the domain and not in the support. D13 is then the question of which of the two the drawing rule and L2 range over. The page does not say which should be used.

### 6.2 configuration space of points, vanishing labels (§5.1 pin)

- **Says.** § Unordered labeled points: "consider the [[n-sphere|k-sphere]] as a [[pointed topological space]], with the base point regarded as the 'vanishing label'." Definition "(unordered labeled configurations vanishing with vanishing label)": the quotient of the disjoint union "by the [[equivalence relation]] which regards points with vanishing label as absent." The definition just before it, $Conf_n(X, S^k)$, keeps all n points whatever their labels.
- **Maps to.** With activation as the label and 0 as the vanishing label, the "vanishing" construction is D13 = "absent". The plain labelled construction is D13 = "present with label 0". The viewer's gate (absent below 0.04) is a thresholded version of the first.
- **Judgment.** Bears, and it is the most specific Q6 hit. Both answers to D13 are standard constructions on the same page, side by side, so the nLab does not prefer either. One consequence to keep in view is mine, drawn from the evidence report §3.3, not from the nLab: if L2 is ever computed, "absent" removes a zero-activation cell from the denominator, while "present with label 0" keeps it there. So the D13 answer changes a computed L2. One caution (review A4, added 2026-10-26): the vanishing-label construction is built on Conf, which consists of pairwise-distinct points (§5.1), so as defined there it does not cover two cells at one point (D8 is open).

### 6.3 Dirac measure; tau-additive measure (support of a measure)

- Dirac measure: https://ncatlab.org/nlab/revision/Dirac+measure/3, revision 3, 2021-07-20 08:04:44. tau-additive measure: https://ncatlab.org/nlab/revision/tau-additive+measure/12, revision 12, 2025-08-19 14:43:47.
- **Says.** Dirac measure, § Idea: "A Dirac measure is a [[measure]] whose (unit) mass is concentrated on a single [[point]] $x$". tau-additive measure, § Null sets and support: "By $\tau$-additivity, the union of all null open sets is null. Its [[complement]], which is a closed set, is called the **[[support]]** of $\mu$." The distribution monad (§3.2) also defines finite distributions by "$p(x)\ne 0$ for only finitely many $x$".
- **Maps to.** My inference from that definition, moved here from Says (review A5, 2026-10-26): points of zero weight are outside a finite distribution's support. If a cell is encoded as a weighted point w·δ_x with weight equal to activation, then a weight of 0 gives the zero measure. "Present with zero weight" then cannot be told apart from "absent". If activation is a label on a point that is present (§6.2, first construction), presence is separate data.
- **Judgment.** Bears. In weighted or measured vocabulary, "present with zero weight" is not a stable notion: 0·δ_x = 0, and supports exclude null parts. So D13 = "present" requires that activation not be the cell's weight, and D13 = "absent" follows automatically if it is. This links D13 to D14 (size or weight) and to D12 (activation as intensity or as directedness). The link is mine.

### 6.4 zero section (consulted)

- Pinned: https://ncatlab.org/nlab/revision/zero+section/5, revision 5, 2021-01-24 14:33:05. § Definition: "For $E \to X$ [[vector bundle]], its **zero section** is the [[section]] $X \to E$ that sends every point to the 0-vector over it." Judgment: it does not bear. Obelisk's activation is not a section of a vector bundle, and the page has nothing on presence.

---

## What I searched and did not cover

Searched, by direct page name and by nLab site search, with results above:

- Q1: convex hull, convex set, star-shaped, join of topological spaces, cone, convex cone, conical space, convex space, closure operator, Moore closure, Alexandroff space. Minkowski sum, conical hull and topological cone have no page or no search hit.
- Q2: sheaf, separated presheaf, descent, local-global principle. "sheaf condition" and "gluing" have no page.
- Q3: intensive/extensive quantity, distribution monad, algebra over a monad, stuff/structure/property, colimit, commutative monoid.
- Q4: mereology, subobject, fuzzy set. "agent" has no page.
- Q5: configuration space, configuration space of points, Ran space, multiset, symmetric product.
- Q6: support, support of a function, Dirac measure, tau-additive measure, zero section.

Not covered, by budget or scope:

- cone (Riemannian geometry), the page nLab itself names for geometric cones.
- co-Heyting algebra and co-Heyting boundary, which mereology points to.
- configuration space (physics).
- weighted colimit, Giry monad and monads of probability, measures, and valuations; valuation (measure theory) support.
- Fadell's configuration space, polytope, Kuratowski closure, and any nLab page on support functions or Steiner formulas. I did not search "Steiner formula" or "mixed volume".
- nForum discussion threads and page histories before the pinned revision.
- Every external reference a page cites (Lawvere 1986, Mazur 1993, Barr 1986, Johnstone, the mereology references, Jacobs, Fritz). These are named as pointers only.

"Not found" above means not found by these searches on 2026-10-22. It does not mean the nLab lacks the notion under another name.

## Where this leaves the open questions (summary, not adoption)

- **Q1.** Scope: the field as dated 2026-10-22 (shadow, sector, Minkowski, fin); later candidates, including the tent, are not covered (scope note under Q1). The nLab has no ready-made result that selects a rule. It does give the standard frame. All candidates are Moore closures. D16 dropped the hull because it counts the bridge; in nLab terms the bridge is exactly the hull's failure of Cl(A ∪ B) = Cl(A) ∪ Cl(B). The remaining union rules are Alexandroff-type preorders on cell positions, relative to K (the empty configuration draws K, not the empty set). Shadow and Minkowski are hereditary, and each cell's region contains the join p ⋆ K. The sector's region does not contain p ⋆ K: in the tracker #10 example the midpoint q is not in Sec(p). Heredity plus containment of p ⋆ K is sufficient for the tracker #10 straight-line property, not shown necessary, and it is not star-shapedness about K. In a geometric reading that is my transfer, the join p ⋆ K is shadow's per-cell region; nLab's join is topological and assumes general position, and a cell outside a solid K is not in general position. (Corrected 2026-10-26, review F1, F3, A1, A2, A7.)
- **Q2.** A6 is the extensivity axiom of a closure operation. A "no" to D2 would stop requiring it; it would not make the four candidates fail it, since each contains every cell. The admissible field would widen to rules that are not extensive, which the Moore and Alexandroff characterizations do not cover. (Corrected 2026-10-26, review F4.) The sheaf and separated vocabulary fits "determined by parts" but not containment.
- **Q3.** On nLab's definition, an intensive degree has a value for a composite only when the parts agree. Under the evidence report's axioms, a declared aggregation must fix the weighting ν and also either φ or (L). Without those axioms, unweighted computed rules (max, min) also exist. The monad laws do not single out linear averaging. (Corrected 2026-10-26, review F2.)
- **Q4.** The nLab offers vocabulary (subobject, mereology as a route) and no prior art on agents.
- **Q5.** "Configuration" on the nLab defaults to distinct points. The interim D8 reading is the Ran-type merge. The alternative is a multisubset. Size or capacity is the move from multiplicity to weight.
- **Q6.** Domain against support. "Points with vanishing label regarded as absent" is a standard construction, and so is keeping them. In measure vocabulary, zero weight is the same as absence.
