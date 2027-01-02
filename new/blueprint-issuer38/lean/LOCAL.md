# Local proposals after a granted contact

[Local.lean](Local.lean) and [Path.lean](Path.lean) use Lean 4.36 and Std. Run from the Blueprint 38 study.

~~~sh
lean lean/Local.lean | diff - lean/local.log
lean lean/Path.lean | diff - lean/path.log
~~~

The [local log](local.log) has 21 axiom inspections and the [path log](path.log) has four. All report only standard Lean dependencies or no axioms.

## The experiment

In the [Blueprint 37 installation](../../blueprint-installed37/REPORT-37.md) all residents start at $x$. Grant one contact at $i$. Its block $M$ changes to $a_i$. At each station $j$ let $f_j$ be its proposal bit on a fresh block and $g_{ij}$ its proposal when the block has the tag of $i$. Write $s_i=g_{ii}$. Settings can differ by site. Within $M$ even perfect tag recognition is allowed. Outside $M$ the inputs do not change. The locality hypothesis is that the same site at the same tag has the same bit regardless of which other names share its block.

The proposal panel is
$$
P_{i,M}(j)=
\begin{cases}
g_{ij} & j\in M,\\
f_j & j\notin M.
\end{cases}
$$

Every $M$ containing $i$ arises as a block of some partition. We quantify over all such partitions and every possible granted first station. A proposal is a Boolean condition. Converting it into an actual successor requires a separate assumption of service.

## One proposal everywhere

For singleton blocks alone, suppose $m\ge3$. Two true fresh bits would survive together if a third station received the grant. Thus either all fresh bits vanish or precisely one, at $c$, is true. In the first case $s_i$ must be true for every $i$. In the second case $s_c$ must be true and all other $s_i$ false. Theorems `classify` and `finThird` prove both directions.

Now require exactly one proposal for every wiring. Compare the first blocks $\{i\}$ and $\{i,j\}$ for $j\ne i$. Only proposal $j$ can change. Its bit must stay fixed, so $g_{ij}=f_j$. Theorems `unchanged`, `offDiag`, `panelEq` and `full` prove this result and its converse. Singleton and two-member blocks already give a complete test.

On this first layer exactly $m+1$ response tables survive.

* **Self.** No station proposes at launch. After a grant at $i$ only $i$ proposes, in every wiring.
* **Fixed.** One particular $c$ always proposes, regardless of the granted site or the wiring. There are $m$ choices.

For $m=2$, `two` and `swap` give the extra possibility that both propose at launch and only the opposite station proposes after a grant. This table cannot select a unique first grant.

Blueprint 37 is silent on an immediate repeat. With $m\ge3$, every robust one-proposal table has a first grant for which the sole proposal is ineffective, by `trap` and `noProductive`. With no fresh proposal, `allRepeat` gives this for **every** grant. If every such proposal is served and the entire state used to decide the next proposal remains unchanged, `repeatTrace` proves that a continuing run stays there. Existence of the infinite run, its legality and the condition of no other state change are hypotheses.

## Rigidity for a whole shortlist

Suppose the policy has exactly $k$ simultaneous proposals. The same one-coordinate argument gives $g_{ij}=f_j$ off the diagonal. With $F=\sum_j f_j$, the singleton blocks give
$$
F+s_i=k+f_i.
$$
The difference $s_i-f_i$ is constant. If zero, the panel is the fixed $k$-subset indicated by $f$. If positive, every $f_i$ is zero and every $s_i$ one, so only the granted station proposes. If negative, every $f_i$ is one and every $s_i$ zero, so all stations except the granted one propose. Each description meets its specified count by substitution.

Theorems `weightEq`, `flip`, `bitEq`, `widthOff` and `widths` prove the one-coordinate identity and the trichotomy for an exhaustive list of stations without duplicates. The two nonconstant cases have $k=1$ and $k=m-1$ by counting their true entries. Thus for $2\le k\le m-2$ no fixed-width list can vary.

## What if the system starts itself?

Each block can store arbitrary state, including its local history. A station proposes using only that block. Suppose every performed step uses a currently proposing station and updates only its own block. An inactive block stays inactive. By induction the set of proposing blocks never grows, even if proposals within an active block change freely. An initially unique proposing station therefore confines all subsequent steps to its original block. Theorems `noSpread` and `confined` rule out reaching another block with those resources.

For a more general influence graph, assume that newly activating a station requires a directed edge from the station just served. Theorem `spread` places every future proposal in the directed reach of the initial proposals. A potential path alone guarantees neither transmission nor performance.

## A single directed predecessor input

[Path.lean](Path.lean) numbers the stations from zero. The symbol zero denotes launch and tag $k>0$ is the grade left by station $k-1$. Suppose station 0 may propose whenever hot. Every other station must be hot **and** receive its predecessor's self-marker. This is additional access to a neighbour's actual current input. The proof does not infer such access from local profile algebra.

After $k<m$ productive steps within the root block, sites below $k$ bear tag $k$. Each other site is fresh or bears that tag. At $k=0$ there is no self-marker, so only the root qualifies. At $k>0$ only station $k-1$ has its own tag. Its successor $k$ is hot on either allowed input. The root is cold. Theorem `uniqueNext` proves exact uniqueness on every such prefix. Theorems `wired` and `advance` verify the prefix invariant on any static partition and its preservation by a same-block write. Theorem `firstOutside` proves that, on a positive prefix, the successor reads launch exactly when it is outside the root block. These are results on the stated grade coding and service interface. There is no native scheduling rule in the proofs.
