# The smallest fully symmetric table that fails to carry

**Nine states suffice.** There are three meanings and three answers per meaning. Every pair of different meanings generates the full table. Either maker can be recovered and reversing the makers always changes the answer. Every permutation of meanings lifts. Even cyclic return and transitivity on ordered active pairs can hold while **no actual turn on either side carries the products**.

## Scope

On the bare pair write $i,j,k$ for its three nonzero meanings. Two different meanings fire to the third. The reading of an active product $x*y$ is determined by the two readings. Given the product and either input we can recover the other input. Thus each of the six ordered operations is a Latin square. In fact the finite fibre sizes already have to agree by the injections obtained from firing with a fixed partner in either direction. We require $x*y\ne y*x$ whenever the meanings differ. We count just active tables. A silent turn keeps its target.

A symmetry preserves active products and permutes the meanings, with an arbitrary bijection on each fibre. Full symmetry means that all six meaning permutations have lifts. A **split** action means that lifts can be chosen compatibly with composition. Neither requirement identifies a lift with a turn. An actual turn by $c$ is $R_c x=x*c$ or $L_c x=c*x$ when active, fixing the whole fibre of $c$. It carries if $T(x*y)=T(x)*T(y)$ for every active pair.

## A parity obstruction for a single actor

Every active cycle of a carrying turn has length divisible by four. Indeed, a turn interchanges the two outside fibres, so a cycle has length $2m$. If $m$ were odd, $x$ and $y=T^m x$ would have distinct meanings, and $T^m$ would interchange them. Their product lies in the actor's fibre, fixed pointwise. This would give $x*y=T^m(x*y)=y*x$.

Each cycle therefore uses an even number of states of each outside meaning. **An odd fibre size rules out even one carrying actor**, with no symmetry or generation assumption. The argument works for any product-preserving lift of the corresponding transposition fixing the third fibre pointwise.

Size one cannot distinguish order. At size two the [binary classification](../makers/Triad.lean) leaves eight labelled tables. The three bits for the cyclic products are either all equal or one differs. In the latter case exactly one meaning has right turns of order four, excluding full symmetry. In the former both sides carry, as also checked below. This proves the lower bound of nine states for the present problem.

## The nine-state example

Index the meanings by $i\in\mathbb F_3$. The indexing is just a cyclic ordering of the three nonzero meanings of the binary plane. Write a state as $(i,u)$ with a ternary answer $u$. For $i\ne j$ put $k=-i-j$ and $\epsilon=j-i=\pm1$. Use

$$(i,u)*(j,v)=(k,-u-v+\epsilon).$$

Both inputs have invertible coefficients and reversal changes $\epsilon$ to $-\epsilon$. The cyclic return $y*(x*y)=x$ holds. On the other hand $R_y^2 x$ adds $\epsilon$ to $u$ and $L_y^2 x$ subtracts it. Both turns have period six on every active input. The two possible partner meanings give different doubles, so cyclic return alone misses the unique opposite.

Every permutation $\sigma$ lifts by multiplying each answer by $\operatorname{sgn}(\sigma)$ while relabelling its meaning. Also one may shift answers independently by $t_i$ with $\sum t_i=0$. These 54 symmetries act sharply transitively on the 54 ordered active input pairs. In particular fixing an actor as a single state and interchanging the other two meanings is possible. The lift must move other states of the actor's own meaning.

For **every** order-sensitive ternary Latin table, two active starts generate all nine states. The two orders give two states of the third meaning. Pair each with the same first start in both orders. Each such pair of outputs omits just one of the three states in the second meaning. These omitted states are different, since the two disjoint permutations down a row leave a third permutation. Thus all states of the second meaning are reached. The Latin property now fills the other fibres. This also proves that the example has at most 54 automorphisms, since two generators determine an automorphism.

## Classification by hand

Every ternary Latin square is affine, $a u+b v+d$ with $a,b=\pm1$. These twelve distinct formulas exhaust the squares. The first row has six choices, the second is one of two derangements of it, and the third is forced. Compare the two orders keeping each input in its original coordinate. Their affine difference never vanishes, so it is a nonzero constant. For each output meaning separately, scale the answers to put the two offsets at $d_k+\epsilon$ and $d_k-\epsilon$ in cyclic and reverse order, with $\epsilon=1$ for a cyclic pair.

Every local renaming on three answers is affine. Between normalized tables a relabelling over $\sigma$ must have multiplier $\operatorname{sgn}(\sigma)$ on every fibre, by the difference of the opposite products. Therefore it only permutes the six input coefficients indexed by input meaning and output meaning. Full symmetry makes them all equal to $A\in\{1,-1\}$. We obtain

$$(i,u)*(j,v)=(k,A(u+v)+d_k+\epsilon),\qquad \epsilon=j-i.$$

For a renaming $u\mapsto\operatorname{sgn}(\sigma)u+t_i$ the new centres satisfy
$$d'_{\sigma k}=\operatorname{sgn}(\sigma)d_k+t_k-A(t_i+t_j).$$

* For $A=1$ the translation matrix $2I-J$, with $J$ the all-ones matrix, is invertible over $\mathbb F_3$ since $J^2=0$. Normalize to $d=0$.
* For $A=-1$ translations shift all centres equally. Lifting cyclic rotation therefore requires $d_{k+1}-d_k=\Delta$ independent of $k$. Normalize to $d_k=\Delta k$. Every permutation has the form $\sigma k=\operatorname{sgn}(\sigma)k+c$, so it lifts by taking $\sum t_i=\Delta c$. Different $\Delta$ stay distinct. When $\Delta\ne0$, every lift of $k\mapsto k+1$ cubes to translation by $\Delta$ on each fibre. A split action is impossible in those two classes.

For $A=1$ the return adds $-v-\epsilon$ and both doubles add $-v$. For $A=-1$ the return adds $\Delta\epsilon$ and the two doubles add $(\Delta+1)\epsilon$ and $(\Delta-1)\epsilon$, respectively. In particular the example above is the **only fully symmetric ternary class with cyclic return everywhere**.

## Independent finite check

[`census.py`](census.py) enumerates Latin squares directly from rows, pairs them with each possible disjoint reverse, then takes orbits under every local renaming and meaning permutation. It uses the four formulas only to name the resulting fully symmetric orbits. Run `python3 -IB census.py` here to reproduce [the log](logs/census.txt).

Of $24^3=13{,}824$ labelled ternary tables there are 38 classes. The induced permutation groups of sizes 1, 2, 3 and 6 occur in 21, 12, 1 and 4 classes. All 288 fully symmetric labelled tables occur in the following four classes. Round successes are out of 54 ordered pairs. Carry failures on each side are out of $54\cdot9=486$ ordered pairs with an actor.

| $A$ | $\Delta$ | Labelled | Automorphisms | Split | Round successes | Active periods R / L | Carry failures R / L |
|---|---|---:|---:|---|---:|---|---|
| $1$ | — | 216 | 6 | yes | 18 | 2 or 6 / 2 or 6 | 270 / 270 |
| $-1$ | 0 | 24 | 54 | yes | 54 | 6 / 6 | 324 / 324 |
| $-1$ | 1 | 24 | 54 | no | 0 | 6 / 2 | 324 / 324 |
| $-1$ | 2 | 24 | 54 | no | 0 | 2 / 6 | 324 / 324 |

The log also counts, for each input, the number of distinct doubles as the active partner varies. Its reversal test asks whether $T_c^2(x*y)=y*x$ for every active $x,y$ and every $c$ active on their output. The two classes with an identity double on one side fail every such reversal test on that side.

## Relation to the original claims

At [`7c929b8e`, steps 104–106](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/CHAIN.md#L496-L523) the binary answer and the freedom of renaming have separate roles. Our ternary tables vary the answer size. [Steps 108–110](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/CHAIN.md#L525-L550) distinguish freely chosen lifts from the actual turn, and step 110 already gives counting by threes when carrying is removed. The example here also distinguishes both orders at every firing, lifts the full group, and returns cyclically.

[Steps 112–114](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/CHAIN.md#L552-L573) use carrying on **both** sides to deduce the return and a single opposite. Our example fails carrying on each side. These are conditional tests on possible readings. The parity argument and classification above are hand proofs, and the four-class enumeration is Python. [Fourth powers](FOURTH.md) treats the stronger period restriction separately.
