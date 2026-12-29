# Exactly when the direct answer comes back

Keep the original two leaves. For this result suppose that **each seed actor carries every active pair on the right**. Neither this hypothesis nor any recovery law follows from having the two starts. Work on the generated readings, with arbitrary loss. Write $Z$ for the third meaning. Use the [original right turn and `Alike`][source] and the names $A,B,C,D$ from [the two tests](README.md).

Each equality has an exact interpretation independent of the specific longer tree. For $A$ we have

$$
R(A)=R(C)\quad\Longleftrightarrow\quad
\text{a legal tree of depth greater than one reads as }R(A)
\quad\Longleftrightarrow\quad
\text{arbitrarily deep legal trees read as }R(A).
$$

The same holds for $B,D$. Depth counts construction layers. Seeing the very same tree retained in a later stage of a run does not count as a deeper representation.

There is also a test by a single column of the original reading. Write $s*x$ for using $s$ once against the original $x$. Then

$$
\text{global right carrying}\quad\Longleftrightarrow\quad
s\mapsto s*x\text{ is injective on the }Z\text{ fibre}.
$$

No separation is asked of this column on any other fibre or of any other column. This is an equivalence under the seed hypothesis. Injection is not imposed.

## Proof

For an answer $s$ of meaning $Z$, let $p(s)=T_x^4(s)$, where $T_x$ is the right turn by $x$. Else put $p(s)=s$. The four turns in this formula all fire and traverse the meanings $Z,Y,Z,Y,Z$.

1. By the [sixteen representatives](../bare/SEED-BOUND.md), readings under this hypothesis factor through fourteen ordinary tags and two exceptions. The exceptions represent exactly the trees $A,B$. On these tags the four turns replace the two exceptional answers by their ordinary counterparts. They fix every other answer over $Z$. Computing in the supplied reading itself makes $p$ well-defined even when tags coincide. In particular $p(R(A))=R(C)$ and $p(R(B))=R(D)$. The two replacements are the only possibly nontrivial ones. See [Reuse.lean](Reuse.lean).
2. Every other legal tree already has a fixed reading. Thus a deeper representative forces the equality. Conversely a fixed reading over $Z$ comes back after four active uses against $x$. Appending them repeatedly supplies arbitrarily deep representatives. This proves the first equivalence, and global right carrying is equivalent to recurrence at every $Z$ answer. See [ReturnTest.lean](ReturnTest.lean).
3. The two inputs to a product in the sixteen-state table contribute their ordinary tags. Hence $s$ and $p(s)$ have the same meaning and give literally equal active products against every partner on either side. For two $Z$ answers, equality after the one use against $x$ gives equality after four. Conversely equal projections give equality in every use. Therefore on $Z$ the source relation `Alike` is exactly the kernel of this single column and of $p$. Injectivity forces $p$ to fix all answers. Conversely, if $p$ fixes everything, equality after one use recovers equality before it. Apply the [two-test theorem](../bare/SeedClose.lean).

A discrepancy at the root is consequently invisible **after one actual firing** in either position. A silent turn can keep it indefinitely. A reader of the original tree or of the zero-step answer can still distinguish it.

## Finest right-carrying quotient

[Core.lean](Core.lean) proves that keeping precisely $p(R(w))$ for each tree $w$ gives a lasting reading. Its states are the fixed answers. Projecting the inputs before an active product leaves the exact product unchanged. Projecting the output thus computes the claimed observation recursively and preserves the meanings and legal pairs. The result factors through the fourteen ordinary tags, so the previous [universal theorem](../bare/Universal.lean) gives global right carrying.

Now let $T$ be any globally right-carrying reading determined by $R$ on legal trees. Replace a tree by the ordinary representative of its fourteen-state tag. This keeps its $T$ answer, by the same universal theorem. Its new $R$ answer is precisely the old projected answer. Therefore equal projected answers imply equal $T$ answers. Conversely any reading determined by the projection is already determined by $R$. This is the sense in which the projection is finest. Unused states, silent products and the choice of which view to keep are outside the claim.

[source]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/checks/TwoIsForced.lean#L233-L234

## Where can a carrying equation fail?

Write $T_c$ for the original right turn. For all legal trees $c,s,t$ with $s,t$ active, the two routes satisfy the exact formula

$$
T_c(s)*T_c(t)=p(T_c(s*t)).
$$

Operations in the display are on readings. The [Lean proof](Routes.lean) works even if the carrier has extra states, since the inputs here are trees. The fourteen ordinary tags agree on the two routes by global right carrying in that table. The right side of the ordinary carrying test, turning the inputs and then firing, is always a tree of depth at least two. Indeed at least one input must have fired with the actor. The projection therefore leaves that route unchanged.

In particular **the complete list of failures** on the original trees is as follows.

* The actor means $Z$, the two trees are literally $x,y$ in that order, and $R(A)\ne R(C)$.
* The actor means $Z$, the two trees are literally $y,x$ in that order, and $R(B)\ne R(D)$.

An active turn of the product would make a new tree of depth at least two. The only other case is that the actor holds the direct product fixed. These are exactly the listed failures. Once such a pair of differing results is used in an actual firing on either side against a common reached partner the results agree. The [native checks](native/REUSE.md) verify the formula on all 2,480 choices of actor and active pair in the eight direct examples.

## Why both leaves matter

[Leaves.lean](Leaves.lean) shows that if either original answer also comes from a made tree, substitute that tree for the leaf in each direct order. This makes both products deeper without changing their readings. The recurrence theorem gives both equalities. This sufficient condition need not hold when the equalities hold. For instance, keeping the leaf marker alone in the [native comparison](native/README.md) retains both leaves separately.

Thus a single failure duplicates the two positive seed labels and at least one signed $Z$ label. With the sign retained this raises the sharp single-failure minimum from [eight without the seed premises](SIGNED-MIN.md) to nine with them. Both failures cost ten either way. The signed modes of the native comparison attain both bounds even with carrying on both sides by each seed.

## Every finite sequence of right turns

For generated readings with the same two seed hypotheses, take any fixed finite list of reached actors. Apply their right turns in order to an answer of meaning $Z$. [Paths.lean](Paths.lean) gives exactly two possibilities.

* If every actor means $Z$, the sequence is silent and preserves the answer, including any direct distinction.
* Otherwise two starting answers have the same final reading exactly when their projections $p$ agree. **Every such sequence makes exactly the same distinctions** on the original $Z$ fibre. In particular any one of them is injective there precisely when global right carrying holds.

For the proof, four turns by any active partner on a made answer give its projection, by the sixteen-state calculation. The first actual firing from $Z$ supplies a representative of depth greater than one, as do all later actual firings. On answers with such a representative, every right turn has fourth power identity, including a silent turn. Thus any further fixed list acts injectively on those answers. At the first firing, equality implies equality after four turns by the same partner, and equal projections already imply equality by the single-use result.

This concerns the **same list** applied to both starting answers and compares the final reading. It does not compare different unknown lists, include the initial answer in the output, or claim that arbitrary left turns preserve the first leaf.
