# One orbit and equal fibres

[Orbit.lean](Orbit.lean) proves the orbit and uniform-count portion of [the geometry argument](GEOMETRY.md). In a connected start, every attainable parity lies in one orbit under turns by the **starting positions alone**. If two attainable parities differ by a radical vector, that same difference works at every attainable parity.

These statements concern the parity of starting occurrences. A translation of parities makes no assertion about equal trees, equally many trees, the order of acts or a choice of observation.

## Assumptions

`Form` supplies associative and commutative addition with zero and $x+x=0$, together with a symmetric alternating Boolean pairing $B$ additive in its first argument. Additivity in the other argument follows by symmetry. The seed map $e:A\to V$ need not be injective. No finiteness assumption is made.

`S` is the inductive closure of the seeds under $x+y$ **only when** $B(x,y)=1$. A turn adds its actor on that branch and holds the input otherwise. A word applies turns in list order. Words are a mathematical way of tracing this set. They prescribe no run.

## What the words prove

* `involution`, `additive`, `preserves` and `conjugate` verify the turn identities. In particular $\tau_{\tau_a b}=\tau_a\tau_b\tau_a$.
* For an attainable actor, `generated` constructs one word of starting turns that acts like that actor on **every** input. Induction on a positive product uses conjugation. Conversely a starting turn preserves attainability. Thus `union_orbits` holds for any start.
* `Connected` asks for finite positive paths between all starting positions. Along an edge from $a$ to $b$, the word $b,a$ sends $a$ to $b$. This gives `one_orbit` and `transitive`. Each step of a word either holds or crosses a positive edge, giving `graph` on the attainable set itself.
* With a positive starting edge as well, `remade` gives a positive product representative even for a seed. Then `not_radical` excludes a silent attainable parity. The edge hypothesis matters for a single isolated seed.

## One witness determines every fibre

Write $R$ for the radical of $B$ and $H$ for the radical translations preserving $S$. Theorems `translation` and `fixed` prove that any word commutes with translation by $r\in R$ and fixes $r$ itself. For connected starts, take $s\in S$. The theorem `stabilizer` says

$$r\in H \iff r\in R\ \text{and}\ s+r\in S.$$

Indeed move $s$ to any $t\in S$ by a word. The same word moves $s+r$ to $t+r$. Each translation is its own inverse. The theorem `loops` specializes this test to any one seed and words starting there. Theorem `subspace` verifies that $H$ contains zero and is closed under addition.

For every $K\subseteq R$, the theorem `fibre` gives

$$S\cap(s+K)=s+(K\cap H).$$

It needs no closure assumption on $K$. The theorem `uniform` turns this into an exact finite count by mapping an exhaustive duplicate-free list through the involution $t\mapsto s+t$.

`Spans` means every vector is a sum of a finite list of seeds. Under this assumption, `profile_iff` identifies equal starting rows with differences in $R$. Theorems `profile_fibre` and `profile_count` now give exactly $|H|$ attainable parities per attained row when the count is finite.

## What uses charge

The preceding results need no quadratic form. `Charge` supplies a Boolean function $q$ taking value one on all seeds with polar form $B$. The formal parity space in [GEOMETRY.md](GEOMETRY.md) has the displayed example there. The Lean module takes the two defining laws as hypotheses. It proves uniqueness under spanning.

`charged` proves $q=1$ throughout $S$. As soon as $S$ is inhabited, `neutral` places $H$ inside $R_0=\{r\in R:q(r)=0\}$. With spanning, `charged_count` gives exactly $|R_0|$ charged parities per attained row. Theorems `charge_descends` and `toggle` give the criterion for charge to be determined by the starting row and the effect of an odd radical vector. The later index bound and exceptional geometry in [GEOMETRY.md](GEOMETRY.md) are outside this module.

## Check

Lean 4.36.0, `Init` only. From this directory run `lean -j2 -DwarningAsError=true Orbit.lean`. It exited 0. All [31 axiom reports](logs/Orbit.log) are empty or list only `propext` and/or `Quot.sound`.
