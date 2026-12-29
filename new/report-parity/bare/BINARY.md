# When two readings per meaning force carrying

**On the bare pair, recovery and transitivity on the three meanings imply carrying from both sides.** Reversing the makers may give the same answer. If all six states must be reachable from the two seeds, reversal necessarily changes every active product.

## Exact scope

Choose independent names 0 and 1 in the fibres over $X,Y,Z$. For $i\ne j$, the product $i_p*j_q$ has the third meaning and a bit $f_{ij}(p,q)$ determined by its two inputs. Either maker can be recovered from the other maker and the product. Its meaning is already determined, so this requires just injectivity along each row and each column. A silent turn holds its target. No value of the product on equal meanings is tested.

A lift of a permutation of the meanings is a bijection of the six states carrying each fibre onto its permuted fibre and preserving all active products. Lifts may use arbitrary independent changes of bit names. They need not preserve the two seeds or be chosen compatibly with composition.

Under these assumptions [Binary.lean](Binary.lean) proves the equivalence of the following conditions.

* The lifted permutations act transitively on meanings.
* The cycle $X\mapsto Y\mapsto Z\mapsto X$ lifts.
* All six meaning permutations lift.
* Every right turn carries active products.
* Every left turn carries active products.
* There are two bits $u,v$ such that

$$
 f_{ij}(p,q)=p\oplus q\oplus
 \begin{cases}
 u & ij\in\{XY,YZ,ZX\},\\
 v & ij\in\{YX,ZY,XZ\}.
 \end{cases}
$$

See `transitive_iff`, `rotation_iff`, `all_iff`, `carry_iff` and `both`. The four named choices of $(u,v)$ all occur by `examples`. Switching names in one fibre toggles both constants, leaving two classes.

## How the implication works

Row and column recovery force $f_{ij}(p,q)=p\oplus q\oplus c_{ij}$ by the two-by-two truth table. A lift of the cycle changes the three fibre names by bits $s_X,s_Y,s_Z$. Each active product involves all three meanings exactly once, so every constant changes by the same bit $k=s_X\oplus s_Y\oplus s_Z$. Three applications return to the original ordered pair of meanings. This gives $k\oplus k\oplus k=0$, hence $k=0$. The two orientation constants follow.

For either placement of an actor, the turn exchanges the two outside meanings. It holds the actor's fibre and adds the actor's bit plus $u$ on one outside fibre and the actor's bit plus $v$ on the other. The three changes sum to $u\oplus v$, exactly the change of product constant under that exchange. Hence it carries every active product. The proof checks the transport equation directly on the four normal tables and transfers it to any rule agreeing on the active inputs.

Conversely a carrying side supplies a lift of each transposition through its own turns. Products of these lifts give every permutation. Even transitivity alone supplies the cycle. Among lifts taking $X$ to $Y$ and $X$ to $Z$, either one projects to a cycle or both project to distinct transpositions. In the latter case their product projects to a cycle.

## Which readings are generated?

Start at $X_p,Y_q$ and close under active products only. If $u=v$, the reachable set is exactly

$$\{X_p,\ Y_q,\ Z_{p\oplus q\oplus u}\}.$$

If $u\ne v$, reversing the first product gives both readings of $Z$. Firing them with each seed gives both readings of the other two meanings by recovery. In fact this second argument needs only distinct outputs on that first pair and recovery. See `three_reached`, `six_reached` and `reached_iff`.

Thus the symmetric, order-blind case is possible on a supplied two-reading table. Its restriction to the actual generated states has only one reading per meaning. The [nine-state example](CENSUS.md) shows why the binary assumption matters. In any finite lossless reading the fibre sizes agree, by firing with a fixed state of the third meaning to obtain injections in each direction. A one-state fibre gives the ordinary unsigned turn. When recovery and transitivity apply to the reached table itself, nine is therefore the minimum number of reached states for failure of carrying, even without assuming an order distinction.

## Relation to the earlier proofs

[Step 104][s104] already classifies the additive rules up to a common change of names, using the cycle alone. [Step 106][s106] derives addition from recovery. [Step 108][s108] distinguishes an arbitrary lifted renaming from turning by the actual product on larger frames. [Steps 110–114][s110] study how much a reading can retain **assuming** carrying. The earlier [three-meaning table calculation](../makers/Triad.lean) assumes that reversal changes every active answer. Here the relation in both directions is checked on the active tables, including the order-blind branch and the distinction between available and generated states. No premise selects the number of readings or the next firing.

[Lean proof](Binary.lean) · [Dependency reports](logs/Binary.log). Use Lean 4.15.0 and run `lean -j2 -DwarningAsError=true Binary.lean` in this directory. The file uses Lean core only.

[s104]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/checks/ReadByARule.lean#L73
[s106]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/checks/OrderEverywhere.lean#L8
[s108]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/CHAIN.md#L525
[s110]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/CHAIN.md#L539
