# When can two returned arms be separated again?

[Lean proofs](Recombine.lean) · [Finite checker](check.py) · [Replay](verify.sh) · [Report 44](../../REPORT-44.md)

The first test uses only exchange of **inputs**, equality of answers and one observable dark symbol. The second asks for compatibility with addition across independently prepared inputs. The third asks what a single-path alternatives model can explain. None presupposes a signed cover of the Obelisk comparison space.

## 1 · A finite obstruction even for nonlinear receivers

Let $F(x,y)=(P(x,y),R(x,y))$ be injective on ordered pairs. Suppose $P(x,y)=P(y,x)$ and $R(x,x)=0$ for every $x$. The letters may mean arbitrary distinct observable alternatives. There is no addition, inverse sign, probability, length or external name in these hypotheses.

**Odd row theorem.** Fix any $p=P(d,d)$. If the set of attainable $R$ letters at $P=p$ is finite, it has odd cardinality. Indeed, the unique preimage of $(p,0)$ is $(d,d)$. Every other letter in that row has a unique preimage $(x,y)$ with $x\ne y$. Exchanging them yields a different letter in the same row. Exchanging again recovers the original letter. These pairs exhaust the row except for zero. The proof also works on a swap-closed subset of inputs containing the diagonal in question.

For $n$ input letters and $n$ letters on each of two output channels, injectivity on all $n^2$ ordered pairs fills the entire product. Thus $n$ must be odd. This is sharp. For odd $n$, sum and difference modulo $n$ give a bijection since doubling has an inverse. This criterion excludes 256 even if the code is nonlinear, the implementation complex and its wires inaccessible, provided the **projected two answers** still have to suffice. The theorem need only be applied to one coverable diagonal row. In a thin service admitting only correlated pairs or a subset of demanded outputs, recompute that row before claiming a contradiction.

[Row.odd](Recombine.lean#L282) proves the general parity result by inductively removing exchanged pairs. [Finite.byte_no](Recombine.lean#L433) specializes the full-row contradiction. The following two repairs change distinct premises.

### Repair A · One more symbol on R

Retain $n$ labels for $P$ and allow $n+1$ for $R$, for even $n\ge 2$. Identify the input letters with $0,\ldots,n-1$. Use
$$
 t=(x-y)\bmod(n+1),\qquad R=t,\qquad
 P=\begin{cases}y&t\le n/2,\\x&t>n/2.\end{cases}
$$
Swap negates $t$ and preserves $P$. Only the diagonal is dark. In the first case $(x,y)=(P+t,P)$ modulo $n+1$, in the second $(x,y)=(P,P-t)$ modulo $n+1$. Each $(0,t)$ is attained, as is each $(p,0)$. There are $n$ unused cells in the whole product. Each of the first $n/2$ rows contains $n+1$ symbols. Each remaining row loses the two cells for which the decoded other letter would be $n$. So one extra symbol is necessary and sufficient for **injectivity** with unchanged $P$ capacity and no auxiliary output. This code pays with a nonadditive receiver and does not meet full independence of the two output coordinates. See [Byte.wide_properties, wide_return, wide_axis](Recombine.lean#L446).

### Repair B · One extra bit for rollback

Keep two $n$-symbol outputs and permit an additional legible record. A singleton record would give the impossible injection. Cyclic sum and difference modulo **even** $n$ attain exactly two preimages per reached pair. Differences of two preimages must have the form $(h,h)$ with $2h=0$, so $h=0$ or $n/2$. The bit $[x\ge n/2]$ suffices. See [Byte.cyclic_tag](Recombine.lean#L474). Half of the projected pairs are unattainable. The extra register can carry which-input information even when only the main outputs are displayed.

## 2 · What additivity forces before a signed cover

Use arbitrary commutative monoids $A,E,O$. Assume both readings preserve zero and joint addition from $A\times A$ into $E,O$. Assume the same two exchange and darkness laws as above. Faithfulness means the returned pair determines both ordered inputs. Ask only for the following pure second-channel preparations, in addition to the receiver's image on actual pairs.

$$
 \forall x\in A\quad \exists y,z\in A:\quad F(y,z)=(0,R(x,0)).
$$

**Representation theorem.** Such a faithful receiver with these preparations exists iff $A$ is an abelian group on which doubling is bijective. Requiring all output pairs to be attained gives the same existence criterion. Every such readout equals sum and difference followed by injective additive relabelings of its two channels. Under full attainment these relabelings are isomorphisms.

**Proof.** Put $f(x)=P(x,0),g(x)=R(x,0),h(x)=R(0,x)$. Additivity, symmetry and darkness give
$$
 P(x,y)=f(x+y),\quad R(x,y)=g(x)+h(y),\quad g(x)+h(x)=0.
$$
Hence $R(x,y)+R(y,x)=0$. If $f(x)=f(y)$ then the diagonal outputs at $x,y$ agree. If $g(x)=g(y)$ then $(x,y),(y,x)$ have the same first answer and both have second answer zero. These two tests prove the separate injections. Equality $2x=2y$ also identifies the diagonal outputs, so doubling is injective.

For a preimage $(y,z)$ of the required pure second-channel output, $f(y+z)=0$ implies $y+z=0$. Both $g(y)$ and $h(z)$ cancel $g(z)$ and so coincide by uniqueness of an additive inverse. Then $g(x)=g(2y)$ gives $x=2y$. The element $2z$ cancels $x$. This simultaneously forces additive inverses and halving. Finally $h(y)=g(-y)$ gives the normal form.

Conversely on a group take $H(x,y)=(x+y,x-y)$. Its square is componentwise doubling. Thus injectivity and surjectivity of $H$ separately correspond to those of doubling. With bijective doubling, apply $H$ to $(u/2,v/2)$ to recover both inputs. The preimage of $(u,0)$ is exactly $(u/2,u/2)$. The pure-output premise matters even in familiar algebra. Over integers, $H$ is injective but cannot produce $(0,1)$. The proof requires no positive norm, Hilbert geometry or choice of a quadratic refinement.

See [Readout](Recombine.lean#L35), [Payload.representation](Recombine.lean#L225) and [normal_form](Recombine.lean#L263). The pure-output premise is a statement about admissible inputs in this mathematical model. Physically establishing a particular preparation, inverse, association or reading remains additional.

### Exact cost under the original binary disagreement law

When $x+x=0$ every diagonal has both outputs zero in **any** additive receiver above, regardless of how large the output monoids are. Exact recovery must embed $A$ in the auxiliary data at that one output. For the 256 binary grades this costs at least 256 distinct auxiliary alternatives, eight bits. It suffices to output $P=R=x+y$ and retain $x$, recovering $y=x+(x+y)$. This is a reversible embedding into its image with a retained tag. It provides no pair of independent modes. The one-bit cyclic remedy in §1 changes the addition. It cannot be used as the price for the original binary law.

An input encoding that respects binary addition into any uniquely halved group is identically zero, since every image doubles to zero. The smallest nontrivial finite additive alternative has three letters. Over $\mathbb Z/3$, the input $(2,2)$ returns $(1,0)$ and $(2,1)$ returns $(0,1)$. The second arm has been replaced by its additive inverse. [Finite.trit_ok and trit_cut](Recombine.lean#L412) check exact reversibility and those two responses. Computing them on encoded letters introduces no physical authority to coherently expose both paths or to attach an unknown action to either.

## 3 · What a dark output alone tests

[Support](Recombine.lean#L365) makes the noncancellation assumption explicit. If every possible exposed solo return remains possible when the other path is opened, a nonempty solo response precludes complete darkness with both open. This implication works with arbitrary retained hidden degrees. It applies, for instance, to unions of exclusive alternatives. It fails for a deterministic XOR lamp, which gives one on each solo input and zero jointly. The lamp proves why agreement on this test alone is insufficient.

For relations $f,g$ with both composites equal to the corresponding identity relations, each input has exactly one output and each output exactly one input. Indeed take an edge $f(x,b)$ and choose a $g$-then-$f$ return at $b$. Its intermediate input must be $x$ by the other identity. So $g(b,x)$ holds. Any second $f(x,c)$ would force $b=c$. This also applies to supports of matrix products when zero products require a zero factor and sums cannot cancel nonzero terms. It rules out a reversible relation that sends one complete configuration to two distinct alternative configurations in that support model. It allows deterministic transformations of a **joint pair** of registers. Such a pair is a single configuration.

## Verification

Run `bash verify.sh` with Lean 4.36.0 and Python 3. The script checks 46 declarations in Lean Std with warnings as errors, prints their axiom dependencies and runs the independent integer checker. Only `propext`, `Classical.choice` and `Quot.sound` occur. The checker exhausts all pairs at powers of two from 2 through 256 and the odd sizes 3, 5, 255, 257. The general counting arguments and interpretation of physical hypotheses are written proofs. No unsigned primitive is assigned a sign by these checks.
