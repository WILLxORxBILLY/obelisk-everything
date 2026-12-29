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
