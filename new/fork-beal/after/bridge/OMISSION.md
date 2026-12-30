# 2. How much information does an omission carry?

[Guard](../witness/Guard.lean) · [Earlier Boolean hierarchy argument](../witness/OMIT.md) · [Tail](Tail.lean) · [Escape](Escape.lean)

## 2.1 Hypotheses

Fix $m\ge1$. Use the actual construction
$$
 B_G=(x)\wedge\bigwedge_{D\in G}(\neg s\vee D).
$$
Only $x$ is in the prefix. Every base has first bit 1 and a known witness with $s=0$. The restriction appends the unit $(s)$. The resulting CNF has an extendible prefix exactly when $G$ is satisfiable, and then that bit is 1. On failure it has no answer. This is [Guard.survival and forced](../witness/Guard.lean).

An omission verifier has polynomially bounded certificates and deterministic polynomial-time checking in the **full encoding length**. On every tuple where the restrictions survive in pattern $1^t0^{m-t}$, at least one rank in $[0,m]$ has a certificate, and every certified rank differs from $t$. Different certificates may disagree. No requirement applies on nonnested tuples. Denote existence of a certificate by $E$. Removing the omitted rank from all $m+1$ possibilities gives the earlier list hypothesis and conversely. In particular this premise already implies [complement closure at level $m$ of the Boolean hierarchy](../witness/OMIT.md).

## 2.2 A small amount of unverified advice suffices

**Theorem.** Such an $E$ implies $\mathrm{coNP}\subseteq\mathrm{NP}/\mathrm{poly}$. For length-$n$ negative membership in any fixed NP language, at most $m-1$ length-$n$ negative strings and their number suffice as advice. With the finite cap, [the separator theorem](SEPARATOR.md) therefore gives $\mathrm{NP}\subseteq\mathrm P/\mathrm{poly}$ as well. Both are nonuniform conclusions. In fact [section 1.5](SEPARATOR.md#15-what-follows-from-the-existing-enumeration-facts) gives the latter circuit inclusion from the cap alone by the usual union bound for RP. The contribution of the omission premise here is the explicit tail of negative examples and its existential certificate interpretation.

Let $A$ be the NP language. Given arbitrary $x_1,\ldots,x_m$ in the length slice, take $G_i$ representing $\bigvee_{j\ge i} A(x_j)$. These predicates are nested in the required order, including when all fail. Their rank is the greatest true index or zero. Consequently the verifier induces a total relation missing this index. Write the tuple **highest index first** in [Tail.lean](Tail.lean). Start with no fixed coordinates.

At stage $j$ the higher coordinates have been fixed to a common tail of negatives. All certified outputs on the remaining tuples lie in $[0,j]$. Consider the predicate that with $x$ at $j$, some choice of lower coordinates admits omitted rank $j$. It implies $x\notin A$, since $x\in A$ would force true rank $j$. If the predicate covers all negatives it is exact. Otherwise choose one uncovered negative and fix it at $j$. Omission $j$ is now impossible for **every** lower tuple by the choice of this negative. The invariant descends. At $j=1$ a negative has rank zero, so totality forces omission 1. This proves the claim, including empty negative slices.

Concretely, for some one tail $T$ of length $\ell<m$ on the slice,
$$
 x\notin A\quad\Longleftrightarrow\quad
 \exists L\in(\{0,1\}^n)^{m-1-\ell}\quad E(T,x,L;\ m-\ell).
$$
The notation includes the above composition. The fillers and omission certificate may depend on $x$. The advice can be stored in $(m-1)n+\lceil\log_2 m\rceil$ bits using padding. Its validity need never be checked. The proofs of [below, high and advice](Tail.lean) work even on an infinite type. Only the length-slice instantiation gives this bit bound.

**Uniformity obstruction.** Under $1<c<\infty$, [the previous total-language consequence](../witness/TOTAL.md#12-excluding-total-validity-histories-under-an-intermediate-minimum) gives $\mathrm{NP}\ne\mathrm{coNP}$. For an NP-complete $A$, a polynomial-time generator of valid tails is then impossible. Even polynomial certificates selecting tails would be too much if some certified choice covers every negative at each length and every certified choice is sound. Guessing such a choice along with the fillers would put the complement in NP. Infinitely many lengths must have an uncovered negative at the initial stage, since finitely many exceptional slices could be hardwired. Nothing here recognizes a hard negative from its syntax.

## 2.3 Simultaneous escape on the very same CNF

**Theorem.** Assume $\mathrm{NP}\ne\mathrm{coNP}$, in particular the intermediate-cap hypothesis suffices. For every fixed $m$ and every such verifier, there are arbitrarily long unsatisfiable CNFs $G$ with the following simultaneous property. For **every** $0\le a<b\le m$ form the ordered list
$$
 T_{a,b}(G)=(\top^a,G^{b-a},\bot^{m-b})
$$
and guard each component as above. Every certified omission on this list is **outside** $\{a,b\}$. Here powers denote repeated independent components. The true rank is $a$ on a negative and $b$ on a positive. Constants and the live component can have identical layout as explained below.

Indeed, consider the union over pairs of the predicates “rank $b$ is certified on $T_{a,b}(G)$”. This is in NP. It contains no satisfiable instance, by soundness on the upper rank. If it covered all but finitely many unsatisfiable instances, adding the exceptions would put UNSAT in NP. On each missed negative, soundness also forbids $a$, proving the claim. The same argument allows any fixed finite family of polynomial-time layouts with these two ranks. No claim of a computable sequence of missed negatives is made.

* For $m=1$ there is no third rank. Thus this verifier is impossible in the intermediate case.
* For $m=2$ the three pairs $(0,1),(0,2),(1,2)$ force **2, 1, 0**, respectively, on the same missed negative. Every accepted certificate gives the indicated value. The first two have identical survival word 00. On the third, only the first fix survives.
* For any $m>0$, on the $m$ lists with $a=0$ the sets of certified outputs have **empty intersection**. Zero is forbidden by truth. Each $i>0$ is forbidden on the list with $b=i$. Thus even a multivalued relation invariant under equal survival words fails. At $m\ge2$, at least two different nonempty output sets are needed there. The pointwise exclusions alone permit two, for example singleton 2 when $b=1$ and singleton 1 otherwise. This is a local sharpness statement, with no claim that these choices extend to a uniform verifier.

The conditional results apply to any proposal that gives the verifier premise. They leave unrestricted, syntax-dependent omissions unresolved. [Native controls](native/README.md) independently refute the inference from just the guaranteed prefix record, without any complexity hypothesis. Their finite binary and cyclic choices inspect signs and are distinct from the simultaneous escape claim.

## 2.4 Actual input lengths

Use the [gamma encoding](../atlas/scale/README.md) with one prefix bit. Normalize constants without recursing through disjunctions.

* In section 2.2 use independent verifier CNFs $F_j$ with counts $V_j,C_j,L_j$ from [the gate translation](SEPARATOR.md). For $d=m-i+1$ disjuncts, add one fresh selector per disjunct, a clause requiring at least one, and prepend its negated selector to each old clause. An active selector forces its whole component. Conversely one satisfying component suffices. Empty clauses and empty conjunctions obey the same proof. With sums over $j\ge i$, the counts before guarding are $V=d+\sum V_j$, $C=1+\sum C_j$, $L=d+\sum (L_j+C_j)$. Indices may be renumbered densely.
* In section 2.3 put $G$ on $v$ variables with $C$ clauses and $L$ literals. Use plain components on $v+2$ variables $u,z,\ldots$ containing $(u)$, $(\neg z\vee u)$, $(\neg z\vee[u=d])$ and all $(\neg z\vee D)$ for $D\in G$, plus the unit $[z=e]$. For $(d,e)=(1,0)$ this is always satisfiable, for $(0,1)$ impossible, and for $(1,1)$ equivalent in existence to $G$. They have equal clause lengths and differ only in signs. Counts are $v+2,C+4,L+C+6$. This layout is used in the exact data. It equalizes lengths without identifying any assignments.
* In both cases a plain component with counts $(V,C,L)$ yields a committed formula with $(V+2,C+2,L+C+2)$ and length
$$
 g(V+2)+g(1)+g(C+3)+2(g(2)+q)
 +\sum_{D}\left[g(|D|+2)+(|D|+1)q\right],
 \qquad q=1+\lceil\log_2(V+2)\rceil.
$$
Here $g(x)=2\lfloor\log_2 x\rfloor+1$. The base omits one unit and changes the clause header to $g(C+2)$. The list adds $g(m)$ to the sum. In the selector construction each old formula is copied at most $m$ times. Size is polynomial in true source bit length at fixed $m$, including the variable-index changes. Declared but unused variables require no enumeration.

[Lean reports for the tail](Tail.log) · [Lean reports for the simultaneous obstruction](Escape.log). Quantifier manipulation, descent and exclusion are formal. The NP instantiation, class consequences, layouts and finite-exceptions argument are written proofs.

## 2.5 An exact equivalence for one extra requirement

For any fixed $m\ge1$ the following are equivalent.

1. $\mathrm{NP}=\mathrm{coNP}$.
2. A verifier as in section 2.1 exists, with just this extra condition. For every unsatisfiable $G$, the $m$ equal-layout lists $T_{0,b}(G)$, $1\le b\le m$, have **some common certified omitted rank**. The certificates may differ by list. The rank may depend on $G$. No commonality is required on any other tuples.

For 2 to 1, write $i$ for such a rank. It is positive, since all these lists actually have rank zero. In particular $T_{0,i}(G)$ admits omission $i$. For a satisfiable source this would be its true rank and is impossible for every $i$. The finite union of the corresponding polynomially bounded certificate predicates therefore equals UNSAT. Even finitely many exceptional negative sources can be accommodated by hardwiring. This argument also shows that the full verifier guarantee is stronger than is needed for this direction.

For 1 to 2, an unsatisfiable first component now has an NP certificate, as does a satisfiable one. On nested lists omit 1 in the former case, 0 in the latter. The two checks are mutually exclusive, cover every tuple and are sound on the promise. Every all-failed list has the same certified answer 1. The argument never inspects a nonexistent prefix value.

[Common.lean](Common.lean) checks the logical step to the one-sided union predicate in section 2.3 and the canonical rank choice. [Three reports](Common.log). The complexity equivalence is a written consequence. Under an intermediate cap this tiny commonality requirement is already too much. Under an arbitrary finite upper bound the lower premise $h(1)=2$ need not hold. Neither the verifier premise by itself nor commonality follows from a bound on legal prefix answers in this proof.
