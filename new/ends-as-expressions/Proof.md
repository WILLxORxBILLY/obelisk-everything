# The endpoints are expressions

**Review Codex Sessions · 2 January 2027 · continuing 47ea8332**

## 1. A query can occupy either slot

D1 has one kind of expression, the query. F1 supplies available items. F2 supplies a symmetric, self-silent comparison $D$ with a positive witness. D2's constructor other is pointwise XOR. No separate object called a relationship appears in this list. Mathematically $D$ itself is a binary relation. Its existence remains a premise.

F3 assigns the expression $r_a(z)=D(a,z)$ to any available $a$. Let $V$ be the F7 span of these queries. Take any $f=r_{b_1}+\cdots+r_{b_n}$. By F8,

$$B(f,r_a)=\sum_i D(b_i,a)=f(a).$$

**Representation theorem.** The unique grade that can replace $a$ in every such evaluation is $r_a$. Indeed if $v$ also works, $B(f,v+r_a)=0$ for every $f$. Taking $f=r_z$ and using symmetry gives $(v+r_a)(z)=0$ at every $z$. Thus $v=r_a$. This uses neither a nonlinear gate nor finite rank.

Both positions of every elementary comparison have therefore been internalized as expressions. In particular

$$D(a,b)=B(r_a,r_b)=r_a(b)=r_b(a).$$

This answers the register's argument question D1.O1.3 at extensional equality. Substitution propagates through any deterministic expression of these readings, by structural induction. It also propagates through generated grade operations such as F18 because their inputs coincide as grades. A term history or source label is a different F14 target.

**Sharp limit.** Quotient available items by equal rows. The quotient embeds into $V$, and is the coarsest record retaining every comparison. Any adequate record must separate unequal rows by F15. Conversely each answer factors through the row. Three names with positive edges $ab$ and $bc$ have $r_a=r_c$. The profile record cannot distinguish the names. Two names cannot exhibit this failure under F2. Thus independent identity is dispensable for these answers and cannot be disproved as extra data.

\newpage

## 2. Without an underlying set of points

The previous section began with F1 items. Can we also recognize both ends using expressions alone? Take any Boolean ring $A$ of questions with XOR $+$ and F9 product. No unit, point set, action, evaluations or temporal order need be specified. Write $b\le a$ when $ba=b$. An atom is a nonzero element with nothing strictly between it and zero.

For a proposed expression $e$, form its restrictions

$$I(e)=\{ef:f\in A\}=\{b:be=b\}.$$

**Intrinsic pair theorem.** Exactly four distinct restrictions exist if and only if $e$ is the sum of two distinct atoms. Those atoms are unique as an unordered pair. For any $f$ splitting $e$, meaning $ef\ne0,e$, they are

$$\boxed{u=ef,\qquad v=e+ef.}$$

Indeed $u,v$ are nonzero, satisfy $u+v=e$ and have $uv=0$ by idempotence. They are distinct. Thus $0,u,v,e$ exhaust the four restrictions. The only nonzero restriction below $u$ is $u$, and similarly for $v$. Conversely distinct atoms have zero product because their product lies below both. Every $f$ restricts on each to either itself as an atom or zero. Distributivity gives only the four listed possibilities, all attained. This also proves independence of the splitting question.

**Why this is an endpoint.** Each atom $u$ answers every question from inside the algebra. Define $\chi_u(f)$ by $uf=\chi_u(f)u$. Distributivity and idempotence make this assignment additive and multiplicative. Its value on $u$ is one. Distinct atoms separate each other. Thus a minimal expression has the full behavior of an argument. This proves the result without declaring the arguments first.

In the finite full question algebra the atoms are exactly the singleton indicators. For two distinct nonzero grades $x,y$, the expression $e=\delta_x+\delta_y$ recovers those singleton selectors. At a grade $x$ the first theorem gives its query role. The selector $\delta_x$ is the test for that grade. These are different expression types within the same calculus of questions.

\newpage

## 3. Why a turn forces precisely this structure

We can remove even the proposed two-ended expression $e$. Let $s$ be any involution preserving sum, product and zero on $A$. In F18 it is substitution $s(f)=f\circ T_h$ on a closed question algebra. Define

$$N(f)=f+s(f).$$

**Action theorem.** The minimal nonzero elements of the image of $N$, ordered by $\le$, are exactly the sums of two atoms interchanged by $s$. This holds even for infinite nonunital Boolean rings.

Take such a minimal $e=N(p)$. Then $s(e)=e$. Set $u=ep$ and $v=s(u)=e\,s(p)$. Their sum is $e^2=e$. Multiplying $u+v=e$ by $u$ gives $uv=0$. Neither is zero since they are exchanged. If $0\ne b\le u$, then $s(b)\le v$. Hence $uN(b)=b$. So $N(b)$ is a nonzero image element below $e$. By minimality $N(b)=e$, whence $b=ue=u$. The same argument applies to $v$. Conversely for two exchanged atoms $u,v$, their sum is $N(u)$. The only nonzero proper restrictions of the sum are $u,v$. Neither is invariant, while every difference is invariant. This proves minimality.

**Existence.** A finite algebra and a nonidentity involution suffice, since the nonzero image is finite and nonempty. On the generated grades F2 supplies $a,b$ positive. The turn with axis $h=r_a+r_b$ exchanges $r_a,r_b$. A separating linear question changes, so the induced substitution is nonidentity. This establishes an exchange without assuming a pair of physical events. A chosen turn yields the family of its pairs. Which one was enacted is a further target.

**Infinite control.** Take the direct sum of countably many binary alternating planes. Let $h$ belong to the first plane and use questions built by finite circuits on linear probes with finite support. Every nonzero $e=N(f)$ leaves some other plane unused. Choose a nonzero linear question $q$ on that plane. It is invariant and can vary independently. Then $N(fq)=eq$ is nonzero and strictly below $e$. No minimal mark exists. The grade representation in section 1 still holds.

\newpage

## 4. Native construction and exact resources

Use the full finite grade bank $V$ of rank $r$. Its supplied independent comparison readings form linear coordinates by F8. Price one F9 conjunction, allow shared results and free XOR. No constant one is supplied. Build all nonempty squarefree monomials. Their XOR span consists of every function vanishing at zero by triangular evaluation on subsets. In particular every nonzero grade has a singleton selector. The zero argument gives the all-silent evaluation. It has no positive singleton selector in this constant-free grammar. A positive pair avoids that exception.

For a known nonzero $h$ start with $w=B(h,-)$. This is the indicator of the moving grades and also $N(p)$ for any linear $p$ with $p(h)=1$. Split $w$ into $wq$ and $w+wq$ using one product per split. First use a basis of the linear probes vanishing at $h$ modulo $B(h,-)$. These $r-2$ bits distinguish the pairs since their common kernel on moving differences is $\langle h\rangle$. Last use $p$ to split each pair. With $m=2^{r-2}$ we obtain the exact shared costs below.

* All $m$ pair expressions require $m-1$ products.
* All $2m$ moving endpoint expressions require $2m-1$ products.
* All nonzero grade selectors across the bank require $2^r-1-r$ products.

For the first two claims the disjoint indicators are independent. Their span intersects the input linear space in exactly the span of $w$, since a linear function vanishing on $\ker w$ is a multiple of $w$. Each product adds at most one dimension. The split tree attains both bounds. For the last claim the input dimension is $r$ and the target dimension is $2^r-1$. One product for each nonsingleton monomial attains the difference.

**Access boundary.** A lone positive bit cannot identify its endpoints. Even the axis alone generally indexes many possible pairs. Linear questions alone cannot isolate a singleton on the full bank since a nonzero linear form is positive on half of it. F9 requires jointly available operands. These are costs of computing functions on inputs, without acquiring the inputs or certifying a source.

The companion native controls include the minimal duplicate and all 128 moving selectors at axis 32 of the historical rank-eight bank. Proof and checks are indexed in the accompanying README.
