# What defines the relation?

A distinction between two binary answers is forced once comparing an answer with itself gives zero, reversing the arguments changes nothing, and some comparison succeeds. Only the two off-diagonal positions are available. Both must give one. This is XOR. [The binary proof](../recursive-otherness/Terms.lean#L34)

What picks out the actual pairs of objects on which a comparison succeeds? The witness argument starts one step too late for this question. With $D(b,b)=0$, comparing $D(a,b)$ to $D(b,b)$ simply reads $D(a,b)$ again. The [base equation](../recursive-otherness/Terms.lean#L50) explicitly takes $D(a,b)$ as input. The [uniqueness proof](../recursive-otherness/Terms.lean#L102) concerns its extension to composed questions.

## 1. Can the relation define itself?

Give the proposed definition every possible probe, including the endpoints. Set

$$\Phi(D)(a,b)=1 \quad\Longleftrightarrow\quad \exists t,\ D(a,t)\ne D(b,t).$$

**The fixed points of this equation are exactly the inequalities between classes of a partition.** Group the names with identical rows. Applying $\Phi$ returns one precisely between different groups. Conversely, for any partition, two names in one class have identical rows in its between-class relation. Two names in different classes differ at the column of either name. This proves both directions and $\Phi^2=\Phi$. [Fixed.lean](Fixed.lean)

On two names the only fixed points are the zero table and XOR. The requirement that a distinction exists drops the first. A rule that is equally valid on every partition cannot itself pick the partition. Once objects are identified with their complete rows, distinguishability is inequality of the resulting objects. On a fixed set of already distinct objects this pins down every entry if we impose $D=\Phi(D)$.

Requiring a third probe in that same definition is stronger. Every negative pair must still have equal rows, because a difference at an endpoint would itself give a positive pair with an outside witness. For two different classes an outside witness has to belong to one of the two classes. Hence at most one class can be a singleton. With distinct rows this permits at most one object.

## 2. Why the distinction matters for the charges

Use the [completed algebra](../identity/Identity.lean#L55) for the rest of this section. The comparison $B$ is symmetric and zero on the diagonal. Equal full response profiles are identified. Questions can be composed by comparing answers on the same probe,

$$ B(x+y,t)=B(x,t)\oplus B(y,t). $$

The profile $x+x$ is silent. Call a profile active if some probe reads one on it. In a nontrivial algebra silence and activity are distinguishable even though their direct comparison is always zero.

**Among active profiles, direct positive comparison equals distinguishability exactly in a single four-profile cell.** Start with $B(a,b)=1$. The three profiles $a,b,a+b$ all compare positively in pairs. A fourth active profile $t$ would be distinguishable from each of them. For the proposed identification to hold it would have to compare positively with all three. Yet $B(a+b,t)=1\oplus1=0$ if it compares positively with the first two. Conversely the three active members of the cell do satisfy the identification. [OneCell.lean](OneCell.lean)

This gives a converse to the pattern in the v6 charge theorem *otherness_eq_chiB*. The converse uses the completed comparison algebra. It imposes no time evolution or probability law.

## 3. Hide one pair and recover it without either endpoint as a probe

Suppose the completed set is finite. Use each distinct profile once, including silence when it is outside the pair. For distinct $a,b$ discard columns $a,b$. Let $M$ count the remaining probes where the two rows agree, and $U$ those where they differ.

$$ M-U=\begin{cases}2 & B(a,b)=1,\\-2 & B(a,b)=0.\end{cases} $$

**Proof.** Distinct full profiles differ at some $w$. Translation $t\mapsto t+w$ is an involution. By symmetry and the composition rule it flips exactly one of the two readings at every probe. Thus agreement and disagreement are equal in number before the columns are removed. The omitted readings are $(0,B(a,b))$ and $(B(a,b),0)$. Removing them takes two from the same side. The sign of the remaining imbalance fixes the entry. A proof witness $w$ may itself be an endpoint. The count requires no choice of $w$ and never consults either omitted column. [Count.lean](Count.lean#L53)

**Control.** Take the path A–B–C–D. Compare it with the same path plus AC. Both have distinct, nonzero rows, zero diagonal and symmetry. Every entry outside AC and CA agrees. In particular B answers yes on both A and C, and D answers yes only on C. These observations permit either value of AC. [Decode.lean](Decode.lean#L18)

## 4. Retain only differences everywhere

A different experiment keeps $T_t(a,b)=D(t,a)\oplus D(t,b)$ for every probe $t$ outside the pair. This record can involve a target entry indirectly when one of its endpoints probes another pair. For a symmetric zero-diagonal table on at least two objects, two parity conditions are necessary and sufficient for a record to be realizable.

- At a common probe $t$ outside $a,b,c$, require $T_t(a,b)\oplus T_t(b,c)=T_t(a,c)$. Allow repetitions among $a,b,c$.
- At three distinct objects require $T_a(b,c)=T_b(a,c)\oplus T_c(a,b)$.

Choose $r\ne s$ and one bit $k$. Set $D(r,a)=k\oplus T_r(s,a)$ for $a\ne r$, then $D(a,b)=D(r,a)\oplus T_a(r,b)$ for $a\ne r$ and $b\ne a$. The two parity conditions guarantee symmetry and every prescribed contrast. Both values of $k$ work. They reverse all off-diagonal entries together, exhausting the possibilities. [Third.lean](Third.lean)

In the completion, $x+x$ supplies silence. A row constant on all other objects must be silent since it meets a silent object or is one. Thus the record singles out the unique silent profile $z$ by the vanishing of all its contrasts. For distinct active endpoints $B(a,b)=T_a(z,b)$. All diagonal and silent comparisons are zero. This works even for infinite algebras. [Decode.lean](Decode.lean#L45)

## Replay

Run **bash check.sh** from this directory with Lean 4.36.0 and Python 3. The [Lean log](check.log) covers five new modules and six dependencies. The [independent enumeration](verify.py) checks all symmetric zero-diagonal tables on two through six names. It builds the completions for all 1,098 labeled tables on two through five names and checks both recovery rules on 108,708 unordered pair instances, including repeats across presentations. [Counts](verify.log)
