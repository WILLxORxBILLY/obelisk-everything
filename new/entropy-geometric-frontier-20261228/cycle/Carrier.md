# Exact costs of a fixed F18 realization

[Report 23](README.md) · [Code](carrier.py) · [Six lists of actors](actors.json) · [Log](carrier.log) · [One live pair](native/Native.md)

## 1. Three resources

Count one address at a time. Keep the original public affine star, the sign comparison and the three address parities. In the generalization, the address kernel has dimension $k$ and the parity is nonzero on it. Supply arbitrary F4 sums of the granted actors, F18 turns in the full space, and listener access. The full private space is an orthogonal summand relative to the public space, with its own alternating comparison. Listener coefficients are zero at reading boundaries. Their availability during a word is charged separately as an access assumption. No intermediate result has to be a packet word. A starting phase and its corresponding private preparation are supplied. Repetition of a fixed word uses no new input and no date parameter.

Prescribe a fair trace of least period $2^k$ with binary shift rank $r$. Realize it on a single orbit of span **exactly $r$**. This forces the state continuation map of Orders section 1 to be an isomorphism. In particular the state also returns after $2^k$ dates. Use the difference coordinates $v_i$ there and index their coordinate vectors $e_0,\ldots,e_{r-1}$ from zero. Write $U=I+J$, $Je_i=e_{i-1}$ with $Je_0=0$. The first coordinate $\lambda$ is the binary sign. The last one $c$ is constantly one on the orbit. These are independent even at order one.

Write $q$ for the rank of the alternating form on the **full orbit span**, $h$ for dimension of the span of **private projections** at boundaries, and $m$ for number of F18 turns in the word. Dimensions of reset listeners, F4 synthesis costs, profile support sizes, initialization cost, and entropy in bits are distinct quantities. In particular private span $h$ need not mean $h$ independent random bits.

**Theorem.** Every even $0\le q\le r$ is attainable. At fixed $q$ the simultaneous minima, with the menu just specified, are
$$
 \boxed{m=2(r-1)-\max(q-1,0)},\qquad
 \boxed{h=
 \begin{cases}
 r-k+1&q=0,\\
 \max(q,r-k)&0<q<r,\\
 r-2&q=r .
 \end{cases}}
$$
The final case needs even $r$. For $q=0$ the orbit is totally isotropic. For $q>0$ one may choose a private form of rank $q$ if $q<r$, or $r-2$ if $q=r$. At $q=0$ the private rank is two.

## 2. A lower bound in the register

Let $A$ be the orbit span, $D=JA$ its displacement, $H$ its comparison form and $V$ the span of the actors in the fixed word. The radical of $H$ is $U$-invariant. Every $J$-invariant subspace is an initial segment of the basis, since repeated application to a vector of highest occupied index $i$ spans the first $i+1$ basis vectors. Thus the radical is precisely the first $r-q$ dimensions and $D$ is the first $r-1$. The image of $D$ under pairing with $A$ has dimension $\max(0,q-1)$.

Each step adds a multiple of its actor, so $D\subset V$. Every vector of $A$ orthogonal to $V$ is fixed throughout the word, hence lies in the one-dimensional fixed space. Thus pairing $V$ against $A$ has rank at least $r-1$. Its kernel contains the part of $D$ silent against $A$. Adding these dimensions gives
$$
 m\ge\dim V\ge (r-1)+(r-1)-\max(q-1,0).
$$
This uses the actual transvection rule, including the silent case. There is no assumption about an abstract optimal gate.

For a fixed sign period $2^k$, allowing a larger orbit of that same period cannot reduce the unrestricted minimum turn count. Its span $s\ge r$ still carries a single unipotent block by cyclicity. The preceding bound minimized over the even ranks gives $s-1$ at even $s$, $s$ at odd $s$, a nondecreasing function. Even allowing a longer state period cannot save turns for a prescribed trace. If $m<r-1$ then its actor span cannot cover the observable displacement of dimension $r-1$. In the only remaining case $r$ odd and $m=r-1$, the full displacement has dimension exactly $r-1$ and the cyclic span has dimension at most $r$ since a single generator and the displacement span it. The observation map is then an isomorphism, reducing to the excluded case.

## 3. Private coordinates

At a fixed address all public rows lie in a space $P$ of dimension at most $k+1$. It includes $c,\lambda$. On $A$ the public comparison is $\beta=c\wedge\lambda$, where $f\wedge g$ denotes $f(x)g(y)+g(x)f(y)$. This follows by expanding the star with mutually silent leaves. The private pullback must therefore be $G=H+\beta$. The row space $K$ of the private projection must contain the image of $G$ in $A^*$. Also $K+P=A^*$, since the joint state determines the coordinates. These are necessary conditions even for nonlinear choices of initial phases because projections of the orbit span itself are linear.

* If $q=0$, $G$ has image $\langle c,\lambda\rangle\subset P$. Therefore $h\ge r-k+1$.
* If $0<q<r$, the first basis vector is radical, so $G(e_0,\cdot)=c$. The last $q$ coordinates restrict $G$ to the same nonsingular form as $H$. Its other rows are zero or $c$, with only the row at index zero potentially nonzero. Eliminating that row and its column leaves rank $q$ since an alternating nondegenerate block has alternating inverse. Equivalently, pair $c$ against that block to obtain a vector $w$ representing $c$, so $c(w)=0$ and $e_0+w$ is radical. Thus $h\ge q$, and at least one row is common with $P$, giving $h\ge r-k$.
* If $q=r$, invariance and $Ue_0=e_0$ give $H(e_0,D)=0$. Nondegeneracy forces $H(e_0,\cdot)=c$. Then $e_0$ is radical for $G$. Alternation and the rank-two change force $\operatorname{rank}G=r-2$. Its image together with $c,\lambda$ spans $A^*$ because their sum contains the image of $H$.

To attain the bounds, use the $k$ successive sign bits as free public coordinates, with the first equal to total parity. At a fixed address this identifies each of the $2^k$ words exactly once. In the original packet the other eight free bits are $w_0,\ldots,w_5,w_{10},w_{11}$. Recover leaves 6, 7, 8 from the address and leaf 9 from parity. Include the address offsets multiplied by $c$ for a linear embedding. The public row space is
$$
 P=\langle c,e_0^*,\ldots,e_{k-1}^*\rangle
$$
by the triangular change between shifts and differences.

Take a basis of $\operatorname{im}G$ and add exactly enough independent private rows to complete $P$ to $A^*$. When $0<q<r$ put $t=r-q$. The image of $G$ consists of the tail covectors (indices $t$ through $r-1$), each extended by a uniquely determined coordinate at index zero. It has no other earlier coordinates. Its intersection with $P$ therefore has dimension $1+\max(0,k-t)$. This gives $h=\max(q,r-k)$. The other two cases follow immediately from the preceding image descriptions. If $K_0$ is the resulting surjective private coordinate map, its kernel is in the radical of $G$. Define the private comparison by descent, $B_p(K_0 x,K_0 y)=G(x,y)$. This realizes the pullback and the private ranks claimed above. These alternating tables can equally be expressed as comparison pairs and silent directions by elementary elimination. No new operation is required.

## 4. The nonsingular part costs exactly $q-1$ turns

Here is a fixed F18 word giving one unipotent block in every positive even dimension $q$. Start with one vertex. Repeat the following until there are $q-1$ vertices. Attach two new leaves to the most recently added vertex. Then attach a final auxiliary vertex to the last vertex. The binary comparison is adjacency of this tree, with zero diagonal. Use all but the auxiliary vertex as actors once each, in order of creation.

The resulting $q$-vertex form is nonsingular. The tree has exactly one perfect matching. The auxiliary vertex pairs with the last, the latter's sibling must then pair with its parent, and continuing towards the root forces the remainder. For $q=2$ there is just one edge. In the binary determinant only matchings contribute, since there are no loops or longer directed cycles. The first $q-1$ actors are independent. A fixed vector of the product must be orthogonal to every actor since each is added at most once. Its fixed space thus has dimension one.

It remains to verify unipotence. In the actor span let $L$ be the strictly lower triangular part of the adjacency matrix in actor order. On applying the word, the coordinate $i$ uses already updated lower coordinates and old higher ones. Hence the restriction has matrix $(I+L)^{-1}(I+L^t)$. Its characteristic polynomial is
$$
 \det\big((X+1)I+XL+L^t\big).
$$
Again only matchings contribute. Unmatched vertices give $X+1$ and matched edges give $X$. The two most recently added sibling leaves have identical neighbours in the actor tree. Matchings using one of their edges cancel in pairs, so deleting both leaves contributes a factor $(X+1)^2$. Induction gives $(X+1)^{q-1}$. The auxiliary quotient is fixed. Together with the fixed-space argument this gives one block of size $q$.

For an explicit change of basis, let $F$ be the product, $w$ the auxiliary vertex. The image of $F-I$ is the full actor span, hence excludes $w$. The reversed chain $((F-I)^{q-1}w,\ldots,w)$ is a basis. In this basis the product adds each next coordinate into its predecessor. Transport the alternating comparison and each actor through the same change of basis. This constructs the tail of $H$ used in section 3 and realizes the desired shift in $q-1$ pulses.

## 5. The radical and the full word

For $q>0$, act first on the $r-q$ leading coordinates, in increasing order, adding the following coordinate into each. For $q=0$ use just the first $r-1$ additions. For each target $i$ take $a$ to be its embedded coordinate vector, radical on the orbit. Use a listener sum $b$ whose comparison on $A$ is coordinate $i+1$. Such a sum exists because the public parity, other free bits and private rows span the dual together with the constant. When needed the constant is read by a leaf against the hub. At positive head length $c$ is also a private row combination. The source has zero coefficient on the target, so $B(a,b)=0$.

Apply $T_b$ followed by $T_{a+b}$. On $A$ the result is $x+B(b,x)a$. [Boost.obl](native/Boost.obl) checks this local identity and the effect outside the silent-target subspace. At the end of the head updates apply the transported tail word of section 4. This completes the desired transformation with exactly the lower-bound number of turns.

All displacement actors have last coordinate zero, so their public realizations are independent of the address. The listener sums ignore the address offsets. Thus one fixed list works for all eight addresses simultaneously. No position of the cycle is tested to decide what command to run. An initial phase is still part of the preparation.

## 6. Reproduction and cost frontier

[carrier.py](carrier.py) computes a basis of private rows, descends the form, changes the tree basis and emits the actual actor masks for five ranks at nine signs, including two distinct encodings at rank two. Each mask in [actors.json](actors.json) uses the twelve public leaves in bits 0–11, the public hub at 12, then $h$ private coordinates. The next $13+h$ positions are corresponding listeners with the hub's listener position unused. The private block is given by the hexadecimal columns of `privateForm`. Each active address has its own listed start. These are descriptions of enlarged comparison spaces. The arithmetic rank $q$ excludes listener directions with zero boundary coefficients.

The replay checks all desired linear images on a basis, the tree and private Gram matrices, independence of all actors, every intermediate actor's activity on some input, the 512 steps and inverses, and all eight offsets. Since the suffix is invertible, deleting any single active turn gives a wrong result somewhere. The [independent local construction](native/Native.md) realizes the two smallest ranks with its own actor lists and explicit inert flats.

At nine the private dimension minimum is 256. It allows $q=256$, hence a 273-turn implementation. The shortest word overall uses $q=264$ and 265 turns, with 264 private dimensions. If the projected private comparison is restricted to one live pair, $q\le2$ here and the sharp cost is 527. With every boundary pair silent the cost is 528. The optimal binary orbit span remains 265 in each experiment. The different private spans never add arithmetically to the public span without accounting for common rows.
