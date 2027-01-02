# A sign inside an ordinary four-product program

## What is being computed

Use the historical J8 comparison rows in ordinary bank masks

$$22,41,73,134,97,146,148,104.$$

Start with the eight coordinate ports. Mark everything obtainable by positive production, which gives $u+v$ when $B(u,v)=1$. Exclude the failure value zero. For an arbitrary fused grade $x$, ask whether it is in that panel. This is an ordinary finite F15 query about available operands. It uses neither signed literals nor a choice of later word.

Let $J$ be the comparison matrix. In original port coordinates the answer is

$$Q(x)=\sum_i x_i+\sum_{i<j}J_{ij}x_i x_j.$$

Indeed its polarization is $B$, so it remains one under every successful production from ones. Conversely the [native closure](native.py) tests every one of the 7,140 unordered distinct pairs in the eventual panel. The sizes are 8, 20, 68, 120, then stable. Comparing all 256 masks gives exactly the displayed predicate. This last equality is a finite J8 fact, not a general assertion about all panels. The port words with signs in the older studies play no part here.

Use the mutually positive **frame** with bank masks $(1,2,5,34,63,69,185,209)$. In frame coordinates the matrix has ones off diagonal and zeros on it, hence is nonsingular. Now $Q(x)=|x|+\binom{|x|}{2}$ modulo two. In what follows $x$ uses frame coordinates. The raw grade stays available.

## Rigidity of all cheapest circuits

Use free F7 XORs, F9 binary products counted once each with arbitrary DAG sharing, raw grade readings and zero. We first exclude a supplied constant one. Pin order below means the two argument positions of a product. The relevant part of an XOR feeding a pin is its expansion in original inputs and earlier product values.

**Theorem.** A quadratic predicate with nonsingular polar form on $2r$ binary variables costs at least $r$ products. At equality, even with arbitrary nesting allowed, every product uses two linear forms alone after cancelling redundant XORs. All $2r$ forms are independent and every product enters the answer. Thus the program computes

$$Q(x)=\ell(x)+\sum_{j=1}^r a_j(x)b_j(x).$$

**Proof.** In topological order write the two arguments of each product as raw linear forms plus linear combinations of earlier products. If a direction annihilates all the raw forms, every product value is invariant along it by induction. The final output difference would be constant, impossible for any nonzero direction by nonsingularity. This gives the lower bound and independence at equality. Use those forms as new input coordinates. Only the last product sees its two fresh coordinates $u,v$. It must occur in the output, or these two directions have constant derivatives. Write that product as $(u+P)(v+R)$ with $P,R$ sums of earlier products. The coefficients of $u$ and $v$ apart from $uv$ and constants in the output force $R,P$ to have degree at most one. Any nonempty XOR of earlier products has degree at least two, since the latest selected gate contributes its unique fresh pair. Thus $P=R=0$. Remove this product. The remaining polynomial on the earlier coordinates has nonsingular polarization, since the removed block is isolated and nonsingular. Induct. With a supplied constant one the same argument allows affine pins. The linear parts still form a basis.

J8 attains four. A specific change to gate coordinates, given by its columns on the positive frame in decimal, is

$$110,109,112,135,87,184,192,191.$$

Read adjacent low-to-high bits as $(a_1,b_1,\ldots,a_4,b_4)$. The XOR of their four products is precisely the panel predicate, with $\ell=0$. Check the eight values and 28 pair polarizations or all 256 inputs. Thus the joint minimum of product count and direct linear input dependence in the final XOR is $(4,0)$. The second objective is explicit. F9 alone permits a free linear bypass.

## What the originally specified output forgets

For an update from $x$ to $x+h$, refresh the first arguments of the four products, then the second. The intermediate XOR of products is

$$M(x,h)=\sum_j a_j(x+h)b_j(x).$$

The actual comparison of the old product XOR to that intermediate XOR is

$$D(x,h)=\sum_j b_j(x)a_j(h).$$

This is an F7 disagreement of ordinary F9 evaluations. A linear bypass can be held unchanged during this phase. Define the **first phase count modulo two** by XORing this bit over the updates, starting at zero. It is a parity of changed product outputs in that phase. It is not the F9 count of constructed gates, a measurement of dissipated work or a native guarantee of asynchronous hardware. A schedule and a requested observation of its effect are extra F12 data.

Here is an exact threshold for a broader class. On each gate $j$ count the change of its output on updating the first pin with binary weight $u_j$ and on updating the second with weight $v_j$. Keep the weights constant in time. Either fixed order per gate is allowed. If $u_j=v_j$, its contribution telescopes to an endpoint function. Otherwise it sees one of the two pin changes. Indeed the sum of both changes equals the total product difference. Relative to the first contribution, counting only the second therefore changes just an endpoint function. Updating the other pin first changes the first contribution by $a_j(h)b_j(h)$, a term depending only on the letter.

With $P$ the accumulated answer, compare words $hk$ and $kh$ from any common starting point. Their final grades agree. Their $P$ difference is

$$K(h,k)=\sum_{j:u_j\ne v_j}(a_j(h)b_j(k)+a_j(k)b_j(h)).$$

This has rank **twice the number of unequal weight pairs**, by independence. All other terms cancel. The letter alphabet may be just the frame, since any nonzero bilinear form is witnessed on some pair of its basis vectors.

* A surviving distinction exists iff **some** pair of weights differs. If all agree, endpoint alone suffices. Otherwise one exchange pair differs and every common suffix preserves its difference because grades then agree. This is exactly the distinction needed by [VII](../local/FINITE.md), even through its 2,048-letter suffix. No special suffix has to be requested.
* The full exchange form is $B$ iff **every** pair differs. In the uniform two-phase family, exactly one phase must be counted. Reversing the entire choice preserves the swap law. There is no need to measure order directly. The four possible uniform weight choices reduce to two cases.
* With grade exposed, any nonempty imbalance costs exactly 512 reachable records. Append the same suffix after a disputed pair to reach each grade with both answers. Conversely $(x,P)$ suffices. An endpoint-only program needs 256. A minimum for a partial imbalance need not have the full exchange law.

The essential gap is therefore measurable on the program's own intermediate outputs. If only the ordinary final answer is owed, an atomic and a serial implementation have identical visible futures. F13 permits trace distinctions and F14 requires selecting an equality. Neither requires this phase observation.

## Frame substitutions follow on the resulting quotient

Take uniform first-phase parity. Concatenating words with records $(x,p),(y,t)$ gives

$$(x+y,p+t+D(x,y)).$$

The cross term follows by translating each prefix of the second word by $x$ and summing. Bilinearity gives associativity. The central flip is $z=(0,1)$. Every word squares to $(0,Q(x)+\ell(x))$. The commutator is $B$ by the preceding result. Letters and their products generate the whole group, since opposite orders produce the central flip. At zero bypass the frame letters have square $z$ and each pair anticommutes up to $z$. This recovers the signed quotient without a stipulated substitution action or doubled inputs.

For an actor $e_j$ keep $j$, and replace each $i\ne j$ by either $ij$ or $ji$ with one fixed choice per pair. The images have the correct squares exactly when $\ell(e_j)=0$. Indeed $Q(e_i+e_j)=Q(e_i)=1$, and the linear term changes by $\ell(e_j)$. The commutators agree since the grades transform by the F18 isometry. Sorting by the commutator and square relations gives at most $2^9$ normal forms, all reached, so the relations suffice. Hence each compatible substitution defines a homomorphism fixing $z$. Its kernel projects to zero under an invertible grade map, and it fixes the two central elements. It is an automorphism. Conversely a descended substitution must preserve $z$ by evaluating an exchanged pair, hence must preserve squares.

Thus **all** shortest frame changes descend iff the bypass vanishes. At zero bypass applying the change twice inserts $jj$ beside each other letter, adding $B(e_j,x)$ to the answer. This gives the four-step lift of VII. It proves a computational ability on records. F18 does not command a re-expression of a physical history.

**Exact countermodel to free selection of the lift.** Replace the first pair $(a,b)$ by $(a,b+a)$ and include $a$ in the final XOR. This still costs four products and gives precisely the same panel answer. Its square differs by $a(x)$. Every frame actor with $a(e_j)=1$ now fails the substitution test. If a fixed orientation is reversed for one product, $D$ changes by an alternating symmetric form and the square remains the same. More generally any two bilinear splits of the same diagonal differ by a symmetric zero-diagonal form, the polarization of a quadratic. This changes only an endpoint convention and a sum of letter terms, so it gives the same equality of frame words (letter counts modulo two are their grade).

## What is intrinsic

The panel and the lower bound refer to a specified finite bank and circuit cost. The exchange form appears in **every** minimum circuit under the stated asymmetric observation. The frame action is a derived capability at the zero-bypass optimum. A physical record retaining that distinction still requires an outcome sensitive to it. No assignment of spin, spectral state, probability or causal hardware follows from this proof.
