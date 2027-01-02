# Which comparisons occur together?

The [composition theorem](../composition/README.md) eliminates a common argument. It determines the answer whenever two reports occur together. Which reports occur together is a separate question. For the four rules, it has an exact obstruction even with no time parameter, probability measure, observation order or physical evolution.

**Result.** Two collections of 96 simultaneous triples give identical tables for all three pairs of slots. One collection contains 10 of the 16 possible ordered inputs to the composition table. The other contains all 16. This remains true when every assignment using at most two labels is required to occur and occurrence is invariant under every renaming of the four rules. Under those two additional conditions, precisely one yes/no question is left about which inputs occur. Does any record contain three distinct rules?

## What the algebra determines

Write $R(a,b)=a\oplus b$ on the two-bit truth tables 00, 01, 10, 11. The reports in the same order are $0,X,Z,Y$. All 64 ordered triples are mathematical objects. For a triple $(a,b,c)$ write

$$
p=R(a,b),\qquad q=R(b,c),\qquad R(a,c)=p\oplus q.
$$

An occurrence model is a subset $S$ of triples. The question $J_S(p,q)$ asks whether **one triple in S** supplies both inputs. This is an existential question about a static set. It has no rule for producing triples. The relation, all its truth tables, and every one of its composition identities are identical across the models.

For each $p,q$ there is an abstract witness $(p,00,q)$. For any set $F$ of the 16 input pairs one can take all triples whose two input reports belong to $F$. Its occurring input pairs are exactly $F$. This proves that the equations alone impose no selection of the inputs. A nonempty physical sample would rule out the empty set. Declaring every mathematical witness to occur would supply the missing premise. [Lean proof of unrestricted occurrence](Family.lean)

## What stronger static tests buy

For a more demanding test, grant the following restrictions on $S$. They are stated here as extra conditions on competing descriptions. Neither follows from a truth table alone.

1. Every triple involving at most two distinct rules occurs.
2. Renaming the four rules by any permutation preserves occurrence.

For three slots the first condition follows, for example, from the second plus access to an unequal pair and the ability to reuse either member in any slot. It also guarantees every binary equality pattern and hence every comparison forest in the [existing sense](../../otherness/Admissible.lean). Both examples meet the conditions.

The first condition forces ten input pairs. There is $(0,0)$ and, for each nonzero $u$, there are $(0,u),(u,0),(u,u)$. The remaining six correspond exactly to triples with three different rules. Any ordered triple of three distinct rules is a renaming of any other. If even one such triple occurs, all six remaining input pairs occur. If none occurs, the ten above are exhaustive.

Thus the rule $X\oplus Z=Y$ holds in both cases. In the smaller collection the antecedent never occurs. The single bit classifies the **support of these joins**, independently of frequencies, orientations or any proposed dynamics. Without condition 2 the six cells can be included or excluded independently under condition 1 alone. [Lean classification](Family.lean) · [Enumeration](verify.log)

## Two static collections with the same pair data

A row is an ordered triple of simultaneously assigned rules. Repeated rows express integer multiplicities. They require no random sampling. For each specified triple put in the following number of copies.

| Pattern | Number of different ordered triples | Collection 1 | Collection 2 |
|---|---:|---:|---:|
| All equal | 4 | 6 | 9 |
| Exactly two equal | 36 | 2 | 1 |
| All distinct | 24 | 0 | 1 |
| Total rows, counting copies | | 96 | 96 |

Collection 1 can be built by taking each of the six unordered pairs, listing its eight triples, and duplicating each row. Collection 2 lists every triple once, with eight extra copies of each constant triple.

Look at any two slots. Fix equal labels there. The number of rows is $6+3\cdot 2=12$ in the first collection and $9+3\cdot 1=12$ in the second. Fix different labels. The number is $2\cdot2+2\cdot0=4$ versus $2\cdot1+2\cdot1=4$. This proves equality of all three pair tables, even retaining the actual labels and counts. It also gives 48 agreements and 16 occurrences of each nonzero report on each pair.

Keep the two reports **linked to the same row**. For $X$ on AB and $Z$ on BC the row has to be $(b\oplus X,b,b\oplus Z)$. For each of the four choices of $b$ this is an all-distinct triple. Collection 1 has zero such rows. Collection 2 has four. Linking is exactly the information lost when the pair tables are separated. This argument does not assert indistinguishability to a test that retains row identity.

Both supports are closed under all 256 common unary functions on the four rules and all 27 ways to reindex or repeat the three slots. Their counts are invariant under every permutation of labels or slots. The counts need not be invariant under noninvertible functions. [Independent checks](verify.py)

[PairViews.lean](PairViews.lean) proves this obstruction for the set of all Boolean questions of the three unlinked pair tables. For any of the six distinct nonzero input pairs, occurrence lies outside that set's double orthogonal complement. The proof invokes the repository's [recovery criterion](../perp/Perp.lean) and checks the finite disagreement projection of [Cohen.lean](../../forcing/Cohen.lean). This makes no assumption that nature performs forcing or produces a random sequence.

### More slots do not repair pair data

For each $n\ge2$, list every word on every two-label subset with multiplicity $2^{n-2}$. Compare the list of all four-label words once plus $2^{2n-3}$ extra copies of each constant word. Each list has $3\cdot4^n/2$ rows. Fixing any two slots gives the same proportions as above, $1/8$ per equal ordered pair and $1/24$ per unequal ordered pair. Deleting one slot for $n\ge3$ gives four copies of the preceding list, since a two-label word has two extensions within a chosen pair and a four-label word has four extensions. Both lists are invariant under reordering their slots. The distinction in three-slot support survives at every size from three onward. This is a counting argument about finite lists. [Checks through seven slots](verify.log)

## Where a circular assumption would enter

Consider taking two rows that occur and using their coordinatewise XOR as a new row. The numerical result always exists. Requiring that result to **occur** would settle the question by assumption. If all two-label rows occur then for arbitrary $a,b,c$,

$$
(a,b,b)\oplus(00,00,b\oplus c)=(a,b,c).
$$

Each input uses at most two labels. Closure of occurrence under this operation is therefore equivalent to full three-slot support. [Formal equivalence](Family.lean) uses no renaming assumption. It is a test for an extra premise, not an axiom of the derivation.

## What measured pair counts could force

There is also a positive, testable conclusion. Suppose the three unlinked disagreement counts $d_{AB},d_{BC},d_{AC}$ come from the same $N$ rows. Write $T$ for their sum, $M$ for their maximum and $z$ for the number of all-distinct rows. The exact set allowed by these **three totals alone** is

$$
\max(0,T-2N)\le z\le T-2M,
\qquad z\equiv T\pmod 2.
$$

A row contributes 0, 2 or 3 disagreements. Conversely the number of constant rows is $(2N+z-T)/2$. The number with A alone different is $(T-2d_{BC}-z)/2$, with the other two given by permuting A, B and C. The inequalities and parity make all four counts nonnegative integers. Together with $z$ they give a list realizing the required totals by repeating representatives 000, 100, 010, 001, 012 (digits here denote distinct rules).

For feasible counts, **some three-way distinction is forced if and only if $T>2N$ or $T$ is odd**. For example, three counts of 72 among 96 rows force at least 24 all-distinct rows. Three counts of 48 give no such guarantee. These are conditional inferences from additional static observations. No measurement of nature was made. The conclusion concerns the rows under study. A finite sample with no witness cannot certify universal absence. [Lean proof](Bounds.lean)

## The alternative meaning of realized compositions

If realization means which simultaneous substitutions are available, even full triple support leaves a separate ambiguity. The even permutations and all permutations agree on what one pair can show, but only the latter can interchange X and Z while fixing Y. See the [classification and proof](Menus.md) and [exact subgroup search](menus.log).

## Replay

From this directory, using a built Obelisk v6 checkout with its Lean dependencies, run

~~~sh
bash check.sh /absolute/path/to/obelisk-v6
python3 -B verify.py
python3 -B menus.py
~~~

The [Lean log](check.log) records the revision and toolchain. The ten compiled modules include three new ones. The [static enumeration](verify.log) and [subgroup enumeration](menus.log) use only Python's standard library. The general counting extension to arbitrary slot counts and the substitution classification are written proofs. The examples establish non-identifiability within the stated tests. They do not claim both constructions are physically implemented.
