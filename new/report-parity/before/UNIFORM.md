# Can a query depend on how the table is enlarged?

Fix an original comparison table $D$ on names $A$. A larger table must retain every old entry, be symmetric, and be silent on its diagonal. It may freely specify how new names compare with old ones and each other. F2 positivity is inherited. These are mathematical alternatives, with no requirement that the system grow.

In each larger table give a Boolean answer at every probe. Ask two questions.

1. In that table can some F4 expression give the answers? It may depend on the table and use the new names.
2. If one larger table sits inside another fixing $A$ and preserving all comparisons, do the replies on the smaller table stay the same? This includes renaming the extra probes.

[Uniform.uniform](Uniform.lean) proves that **both hold exactly when one finite XOR expression in the original names gives every answer in every table**. There is no finiteness assumption on the sets of names. The test includes extensions of arbitrary size. Agreement is tested on values alone. The theorem does not require identical traces. The second question is a hypothesis about a family of proposed answers, never a rule imposed on expressions.

## Proof

A new probe with old column $p$ sits in its own one-probe extension. By restriction its answer in any table is therefore some $f(p)$. Old probes obey the same formula. Make a copy of an old probe with exactly its old comparisons. The copy and original have identical columns in that extension, including their comparisons with each other. Every expression gives them equal answers. Restricting back identifies the old value with $f(p)$.

Now adjoin one new probe for every possible column $p:A\to\{0,1\}$, with all new probes mutually silent. This single test table is allowed by F2. Take its finite witnessing expression. On all new probes every new name in the expression answers zero, so replace those leaves by $a+a$ using any old name. The resulting expression uses only old names and agrees with $f$ on every possible column. The converse is direct evaluation. Two witnessing old expressions agree on every column by the singleton extensions, so their odd supports agree.

## What was known and what changed

[The archived Future proof](../../../3-studies/otherness/Otherness-Discoveries-2006/input/Future/Future.lean) proves the fresh-column construction and, for a finite list covering all names, the parity criterion for two **fixed** expressions. [The earlier presence study](../../../3-studies/otherness/Obelisk-Independent-Realization/presence/README.md) examines preservation of an existing representative. Here the quantifiers allow a different formula, using extra names, for each table before producing a single old formula. This also differs from [Step 77](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/checks/Invariants.lean#L191-L238), which assumes equivariance under turns in a fixed symplectic space.

Without compatibility, separate formulas can give contradictory answers on shared probes. Without the F4 expressibility condition, a product of two old input bits gives a consistent family of answers, yet an XOR formula may fail. The unrestricted F4 grammar used here permits silent inputs. The theorem by itself says nothing about whether its uniform formula is reached by positive products.
