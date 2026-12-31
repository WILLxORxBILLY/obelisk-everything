# What the scalar proof certifies

[Report 17](REPORT.md) · [Lean script](Split.lean) · [Dependency log](Split.log) · [Compiler](acquire.py)

`ScalarSplit` works in a finite Boolean ring represented in its orthonormal atom basis. Coordinates in the proof are a mathematical description of a candidate. Only public linear operations and scalar probes enter the compiler. The logic is conditional on a single candidate product agreeing with the replies.

| Lean results | Scope |
|---|---|
| `start`, `experiment` | A nonempty rank starts with the unit. With fewer blocks than atoms there exists a nonzero annihilator $z$ and a unit pairing $g(x,z)=1$. The existence proof uses pigeonhole. |
| `localize`, `search`, `step` | On any list of length at most $2^k$ with successful total, the recursion performs one scalar test per level and returns a successful block in $k$ levels. Extra levels on a singleton test an empty half. The executable stops on that singleton. |
| `advance`, `independent`, `terminal` | Splitting with the true product preserves a partition and increases its cardinality by one. Block rows are independent. At full rank, blocks correspond bijectively to singleton atoms. |
| `dual`, `actual`, `all_odd`, `even` | For $s$ blocks the compulsory row set has rank $s+2$ when all blocks are odd and $s+1$ when $z$ is a chosen even block. The even block succeeds directly. |
| `complete`, `certificate`, `minimal` | Any separating reader menu can complete the rows. A trial word satisfying `Equations` is uniquely forced with exactly the rank deficit in additional scalar rows. Fewer leave a rival **word** for that linear system, even conditioning on the realized rows. A rival product need not exist. |

The proof of completion uses finite counting to establish existence. The concrete Gaussian elimination, total clock bound, transfer between coordinates, frame classification and physical provenance are outside this module. The Lean proof never interprets agreement of computed values as a source receipt.

~~~sh
lean -j2 -DwarningAsError=true Split.lean | diff -u Split.log -
~~~

Use Lean 4.36.0 and the mathlib environment in the [replay index](README.md).

## Four-frame parity

[Four.lean](Four.lean) and [Four.log](Four.log) prove the following equivalence for arbitrary finite families $A,B,C,D$ in a symmetric binary table $g$. The table separates labels. Each family $F$ has $g(a,b)=[a=b]$ on $F$ and resolves the table, $\sum_{a\in F} g(x,a)g(y,a)=g(x,y)$ for every $x,y$. An orthonormal basis has this property by expansion in its coordinates. The label set can even be restricted to the union of the families, since its readers contain a basis.

Define $M_F(v,x,y,z)=\sum_{a\in F}g(v,a)g(x,a)g(y,a)g(z,a)$. Then

$$
 M_A+M_B+M_C+M_D=0
 \quad\Longleftrightarrow\quad
 1_A+1_B+1_C+1_D=0.
$$

All sums are in $\mathbb F_2$. The fourth moments are compared as functions on four labels. This is `FourFrames.four_iff`. In particular every binary weight function has cancelling total across these four families (`all_weights`).

The proof localizes at any label with odd incidence. An absent label of norm one must hit at least two atoms of a resolving family (`Frame.outside`). The triple-incidence case falls by two orthogonal hits. In the single-incidence case the three hit sets would obey the triangle law. The comparison on $(a,c,d)$ and $(a,v,d)$ forbids a hit $a$ seeing all of the third set while some member $c$ of that set sees all of the second (`Local.no_chain`). A missed pair then forces another triangle with two misses. Complete cross-contact already violates the same comparison. The proof permits overlap between families. It requires no separate odd-cardinality hypothesis.

~~~sh
lean -j2 -DwarningAsError=true Four.lean | diff -u Four.log -
~~~

The theorem does not construct the four moment tables or certify source binding.
