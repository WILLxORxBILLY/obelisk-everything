# Does reuse force reciprocal promotion?

**Review Codex Sessions · 2 January 2027 · continuing fe89f74e**

## 1. A uniform program with a variable answer

**No.** Even a computed grade that compares reciprocally, acts again and can undo its action need not represent the original question on fresh inputs.

Work on a finite separated binary grade space $V$ of rank $r$ with alternating pairing $B$. Write $+$ for F7 otherness. The following abbreviation uses F18 and F7 only.

$$P(u,v)=T_u(v)+v=B(u,v)u.$$

Fix $B(a,b)=1$. Let $p=B(a,x)$, $q=B(b,x)$ and $f(x)=pq$. Without reading or branching on a scalar we get

$$U=P(x,a)=px,\qquad c(x)=P(b,U)=pqb.$$
$$B(c(x),x)=pq^2=f(x)=B(x,c(x)).$$

Now use the resulting grade as the actor on any $y$. For each $x$, the operation $y\mapsto T_{c(x)}y$ is an involution. At $y=a$, comparison with $a$ recovers $f(x)$. Reapply the turn to restore $y$. Every isometry $g$ satisfies $c_{ga,gb}(gx)=g c_{a,b}(x)$ because both primitives commute with transport.

### A failure witnessed on three nonzero inputs

In the order $0,a,b,h=a+b$, the answer is $0001$. The program returns $0,0,0,b$. Freeze its last result and compare against the four inputs. The row becomes $0101$. In fact **every** fixed grade fails. A row zero at $a,b$ must vanish at their sum by F8. The elementary plane already suffices and no smaller alternating bank contains a positive pair.

A single expression realizes $\forall x\,\exists c_x$ uniformly. Exchanging those quantifiers imposes a different interface. A second register and temporary values have a storage cost even though both registers range over the original bank.

### Sharp cost of returning the grade $pqb$

On this plane $x=qa+pb$, so one turn suffices. Indeed $P(x+a,b)+x+a=q(x+a)=pqb$. No affine wire works. At ranks $r\ge4$, even with arbitrary constants one turn has quadratic part that of $xL(x)$ or zero for an affine bit $L$. Its coordinate span in degree two is zero or $r-1$, by taking the linear part of $L$ as first coordinate. The desired span has dimension one. Thus the two turns above are optimal in the shared circuit model of section 2.

\newpage

# 2. What grade computations can do

## Exact expressive power without named constants

Let $n\ge1$. Terms in $+$ and turn on $x_1,\ldots,x_n$ are exactly the maps

$$F(X)=\sum_i \alpha_i(D) x_i,\qquad D_{jk}=B(x_j,x_k),$$

with arbitrary Boolean functions $\alpha_i$ of the upper triangle. The coefficients need not be unique on dependent inputs. The same formula works across ranks if a single set of coefficients is used.

Induct on terms for necessity. Every intermediate pairing expands bilinearly using $D$. For sufficiency, three turns suffice to send an arbitrary third grade $z$ to $B(x,y)z$.

$$u=P(x,y),\quad v=P(y+z,u),\quad G=P(z+v,u)+v.$$

Put $d=B(x,y)$ and $e=B(y+z,u)$. Then $B(v,u)=e^2=e$, hence $B(z+v,u)=B(y,u)=d$. Thus $G=dz+(1+d)v=dz$, since $d=0$ implies $u=v=0$. In particular $z$ need not pair positively with anything.

Write each coefficient in Boolean algebraic normal form. Nest $G$ for monomials, copy $x_i$ for the empty product and add the terms. Zero is $x_1+x_1$. This constructive procedure can have exponential size. Given a named spanning list, comparison with it separates inputs and it generates every output. In that stronger interface **all finite grade functions** can be compiled.

### Why two turns do not suffice for the general gate

Restrict to all 64 ordered triples in a positive plane. Keep the binary span of the available vector truth tables, initially the projections. Every extra turn extends a span $S$ by $P(A,C)$ for $A,C\in S$. This enumerates every circuit with free XOR, fanout and no named constants. Removing redundant extensions and duplicate spans gives $1,21,1064$ spans through depth two in paid turns. None contains the target. The exact enumeration is in search.py and the appendix gives an independent proof. The plane is closed, so the lower bound holds at all positive ranks.

\newpage

# 3. Can the input itself change?

## A sharp reversible control

Require a permutation of $V$ fixing every input where $f=0$. Substituting $x$ directly into $T_{c(x)}x$ fails because both $a$ and $h$ go to $a$. On the plane the active set is a singleton, so even an arbitrary permutation must be trivial.

More generally a grade term using only $a,b,x$ cannot do it at **any** rank. Its value lies in their span. The active set $S=h+\langle a,b\rangle^\perp$ must permute within itself. Its intersection with the span at $h$ is just $h$. At $h+v\in S$ the only possibilities are $h$ and $h+v$. Injectivity leaves the identity.

Give the program one more nonzero grade $t$ silent to both axes. Such a choice exists exactly from rank four. Then

$$H(x)=x+P(t,P(P(x,a),b))=x+pq\,B(t,x)t.$$

The three bits are independent and invariant under adding $t$. So $H$ is an involution, swapping $2^{r-4}$ pairs. This is a permutation of the output state. Implementing the circuit may require scratch storage.

### Three turns are necessary even with free constants

Before a first turn all wires have form $\lambda x+c$, with scalar $\lambda$ constant. Any pairing of such wires is affine by alternation. After one turn every wire has form $A+\epsilon LC$ with $A,C$ of the initial form, common first actor $C$, constant bit $\epsilon$ and first pairing $L$. The second pairing is $K+LM$ with affine $K,M$, as $B(C,C)=0$. Its displacement is

$$AK+L(AM+\epsilon CK+\epsilon CM).$$

Consequently the degree-three part of any output comes only from $xLN$ for one affine $N$. In square-free Boolean polynomials this part vanishes if the linear parts are dependent. Otherwise choose coordinates starting with those two linear forms. The cubic coordinate functions then span dimension $r-2$, invariant under invertible linear changes modulo lower degree. The desired cubic $t\,pq B(t,x)$ spans dimension one, impossible for $r\ge4$.

\newpage

# 4. How many readers are necessary?

## Pointwise selection versus joint agreement

Let $f(0)=0$ and allow a selector to choose $c(x)$ from a fixed list of $m$ grades before returning $B(c(x),x)$. Count only the distinct grades in that list. The exact minimum is

$$m=1+r-\max\{\dim U: U\le V,\ f|_U\text{ is linear}\}.$$

Indeed, all candidates agree on the intersection of the kernels of the $m-1$ differences $B(c_i+c_1,-)$. Its codimension is at most $m-1$ and $f$ must be linear there. Conversely extend a linear restriction on a largest $U$ to $B(c,-)$ using separation. Choose grades $w_i$ representing a basis of the annihilator of $U$. The list $c,c+w_1,\ldots,c+w_{r-\dim U}$ gives both bits off $U$ and the required bit on it.

For a quadratic with polar rank $2s$, linearity on $U$ is equivalent to total isotropy for the polar form. Quotient by its radical, take one axis per symplectic pair and restore the radical. This attains dimension $r-s$, maximal since an isotropic subspace of a separated space lies in its own perpendicular. Thus **$s+1$ grades suffice and are necessary**.

For the positive product the list is $0,b$. Even the single bit $p$ selects correctly. Indeed $P(b,P(a,x))=pb$, giving the correct answer on every probe with that same $p$. Section 1 instead materializes the answer $pqb$. The general minimum charges no selection work. The two product constructions supply that work explicitly.

### The first test that can force additivity

Every pair of probes admits a common correct grade for every such $f$. Distinct nonzero probes are independent. Repeats and zero impose no conflict. Requiring a single correct grade within each triple $x,y,x+y$ is equivalent to additivity, hence to one global grade by separation. This compatibility premise already fails on $a,b,h$.

\newpage

# 5. Keeping a question for later

## The exact cost for varying positive pairs

With $a,b$ still available, answer on a fresh $y$ by $B(b,P(y,a))$. This uses one turn and one scalar comparison. No reader for the whole function was needed. With only the old output available, different functions can coincide on the first probe and disagree on a later one.

Suppose the pair can be any positive pair, the bank and encoding are fixed, and the stored state is the only information about the pair available for every subsequent query. The number of distinct questions and the minimum fixed-length state size are

$$N=(2^r-1)2^{r-2},\qquad \lceil\log_2 N\rceil=2r-2.$$

To see this, the support of $f$ is a translate of the common kernel of the two readings. Differences of support points recover that kernel, whose perpendicular recovers the plane of the two axes. Exactly two of its three nonzero elements read one on the support. These are the original unordered pair. Count choices of nonzero $a$, multiply by $2^{r-1}$ positive partners and divide by two. Distinct questions require distinct states because some fresh probe distinguishes them.

### A code attaining the count in bits

Store $h=a+b$ in $r$ bits. The options are $B(a,h)=1$ modulo $a\sim a+h$. Choose a fixed nonzero coordinate of $h$ and select the unique representative with that coordinate clear. Some other coordinate has nonzero coefficient in $B(-,h)$, since $B(h,h)=0$ and the functional is nonzero. Solve for it. Store the remaining $r-2$ bits. Reconstruct the second axis by adding $h$.

Ranks two, four and eight have 3, 60 and 16,320 programs respectively. Their fixed-length prices are 2, 6 and 14 bits. This counts retained information only. Encoding uses a chosen basis and decoding requires computation and access to reconstructed grades. If $a,b$ are fixed in the apparatus, the variable program cost vanishes. One retained binary answer is a different task.

\newpage

# 6. A test for compilation

## One extra plane as a mathematical test

Do pairing-preserving substitutions characterize the programs of section 2? For an operation on rank $r$, the following are equivalent.

* One grade term without constants computes it.
* It extends to rank $r+2$ on adding a perpendicular plane, commuting there with **every linear pairing-preserving map between input spans** carrying one tuple to another, including collapses. Outputs must lie in the corresponding spans.

This is a test of a law, with no runtime enlargement. F7 and F18 give necessity by substitution. To prove sufficiency, fix a realizable pairing matrix $D$ of rank $d$. Let $E$ have one formal basis vector per input with form $D$ and radical $R$. Each tuple realizes $E/K$ for a kernel $K\le R$. Such a realization fits in rank $m$ exactly when

$$d+2\dim(R/K)\le m.$$

Split off the separated part. The remaining radical needs an isotropic space of its dimension, attainable with one axis from each additional plane.

At a fixed $K$ the output identifies a class in $E/K$ independent of embedding, by the isomorphism between realizations. Classes must project consistently for nested kernels. Subtract a common lift of the output modulo $R$. Now the classes lie in $R/K$. For each nonzero functional $\lambda$ on $R$, the class at $\ker\lambda$ gives a bit $b(\lambda)$ by evaluation. Put $b(0)=0$.

If $r-d\ge2$, rank $r+2$ realizes every quotient of $R$ of dimension at most two. Use the class at $\ker\lambda\cap\ker\mu$ to get $b(\lambda+\mu)=b(\lambda)+b(\mu)$. Thus $b$ is evaluation at one vector of $R$. Its projections agree with all classes since functionals separate. If $r=d$, only $K=R$ occurs at the original rank. In either case one vector of $E$ gives the coefficients for this $D$ on rank $r$. Apply section 2.

\newpage

# 7. Sharpness and foundations

## Why the larger test can matter

On rank two, for a silent pair return the first nonzero input or zero if both vanish. For a positive pair return zero. This commutes with every pairing-preserving map of input spans. Silent spans have dimension at most one, so a map either preserves their nonzero value or kills it. Yet on $(u,0),(0,u),(u,u)$ for $u\ne0$ a grade term would have one coefficient pair on all three and must return zero on the third if it returns $u$ on the first two.

One extra plane exposes the failure. Two independent silent inputs can now map to those three tuples. No value in their span projects correctly to all three. At any even $r\ge2$ one can prepend $r-2$ inputs with a prescribed separated pairing table and require the two remaining inputs silent to that block and each other. Use the rule above on this table and zero elsewhere. The complement is a plane. Fix the prefix under the three projections to get the same contradiction.

## A complete countermodel to compulsion

Take the elementary F2 positive table and its generated plane. Retain all old comparisons and fusion identities. Admit the reversible update $(x,y)\mapsto(x,T_{c(x)}y)$, fixed turns and F19 crossings on the two registers. Allow all finite words of these operations. Take the one-bit D1 view $B(a,y)$. F20 words act by composition. Turn the second register by $b$ to reveal $B(b,y)$ by differencing the two views. Crossing puts $x$ second, so these same tests distinguish $x$ too. Thus continuations of length at most two separate all 16 tuples. Equal tuples have equal futures. From $(h,a)$ the F21–F22 quotient has nine states. Each register stays nonzero and the fixed turns by $a,b$ permute its three nonzero values transitively.

F9 and F11 permit computations. F14 distinguishes their required equivalences. None identifies every program with one F8 row. The earlier rank $r+2$ minimum applies when one fixed product grade must pair with all old marks while retaining old comparisons. It requires splitting some old sums. Preserving the sums too forbids that promotion at any rank. The present model requires neither change. No physical event, input preparation, or identification of a trace with a grade follows from this construction.

\newpage

# Appendix. Why two turns fail

Here is a search-free check for section 2. Represent a spanning triple in the plane by a surjection from the formal binary space with basis $X,Y,Z$. Its kernel is a line with nonzero vector $k$. Every nonzero $k$ occurs. Comparing formal vectors $U,V$ gives $\det(U,V,k)$, since both alternating forms descend to the unique nonzero alternating form on the quotient. Put $d(k)=k_3$. The desired output is $d(k)Z$ modulo $k$.

On triples in one line both displacements vanish and the target is zero. Testing one nonzero input at a time kills the free linear part of the output. Let the first displacement be $L(k)A$ with $L$ linear and $L(A)=0$. A redundant first turn can be replaced by an unused turn with $L=d$. Write $S=\ker L$ for the resulting plane. On each slice $L=i$ the second actor is $W_i=C+i\epsilon A$ and its comparison bit $b_i(k)$ is a linear form vanishing on $W_i$. Thus for a constant bit $j$ we need

$$jiA+b_i(k)W_i=d(k)Z\pmod{\langle k\rangle}.$$

**If $L=d$**, on $L=1$ the four targets represented in $S$ are the four distinct $Z+k$. An actor in $S$ offers only two outputs. An actor outside $S$ has $b_1(W_1)=0$, so the affine bit is zero at least twice on this slice, repeating an output.

**If $L\ne d$ and $Z\in S$**, take $L=0,d=1,k\ne Z$. The target is nonzero modulo $k$, forcing $C$ to be $Z$ or $Z+k$. Both actors lie in $S$. On $L=1$ equality must then hold in $S$ itself. Comparing $k$ and $k+Z$ forces $W_1=Z$ and $b_1$ to change, contradicting $b_1(Z)=0$.

**Otherwise** the two $L=0,d=1$ kernels both force $C=Z$ by intersecting the choices above. Thus $W_1$ lies outside $S$. On the two $L=1,d=0$ kernels, $jA\ne0$ would force $k=jA+W_1$ twice. Hence $jA=0$. The kernel with $L=d=1,k\ne Z$ forces $W_1=Z$ since $Z+k\in S$. Now $b_1$ vanishes at $Z$ and at both $L=1,d=0$ vectors. These span the space, a contradiction.
