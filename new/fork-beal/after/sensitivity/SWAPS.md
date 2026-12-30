# 5. Symmetry of completions limits small families

[Orbit.lean](Orbit.lean) · [Reports](Orbit.log) · [Exact examples](atlas.json) · [Interactive swaps](atlas.html#swaps)

**Scope.** This is an unconditional obstruction to one specified invariance requirement. No invariance under renaming is imposed on the [original polynomial-time panels](../CAP.md). They can inspect the whole ordered input. This section concerns the set of completions of a single formula, not how many different forced prefix words occur together at a panel record.

## 5.1 The actual family

For $d\ge1$, order the variables $x,u_1,\ldots,u_d,v_1,\ldots,v_d$. Only $x$ belongs to the prefix. Use the unit $(x)$ followed by all the positive binary clauses $(u_i\lor v_i)$ and then all the negative clauses $(\neg u_i\lor\neg v_i)$. The model set consists of $(1,a,\neg a)$ for the $2^d$ binary words $a$. Only the first bit is forced. The sizes are $V=2d+1$, $C=2d+1$, $L=4d+1$ and
$$
 H=g(2d+1)+g(1)+g(2d+2)+g(2)+q+2d(g(3)+2q),
 \qquad q=1+\lceil\log_2(2d+1)\rceil .
$$
Here $g$ is the gamma length from [section 1](FIBRE.md#13-cost-decoding-and-bit-lengths). These are polynomial-length formulas, with complete $2d+1$-bit witnesses. Direct checking takes one unit and $2d$ binary clause checks. Lean checks the ordered CNF and a unique index for every model.

Swapping $u_i,v_i$ wherever a mask $h$ has ones acts by $a\mapsto a\oplus h$. For any $a,b$, the mask $a\oplus b$ sends $a$ to $b$. These are symmetries of the full satisfying assignment relation. They need not preserve the literal-order byte string.

## 5.2 Sharp bound

A nonempty subset of models invariant under every such swap contains the whole orbit, hence all $2^d$ models. In particular, any equivariant single-valued choice from the semantic relation would have to be fixed by every swap. There is no fixed model when $d>0$.

More generally let $\mathcal F$ be a family of subsets of the model set, called traces here. It is enough that one nonempty trace $S$ with $|S|\le k$ has **every one of its translates** in the family. They need not remain individually fixed. Every model belongs to some translated trace by transitivity. The distinct translates all have size at most $k$. Therefore
$$
 |\mathcal F|\,k\ge 2^d.
$$
The bound includes families with arbitrary other large members. For $k=2^s$ with $0\le s\le d$ it is tight. The set of words with the first $d-s$ bits zero has exactly $2^{d-s}$ distinct translates, which partition the model set. The singleton case needs all $2^d$ singleton traces. Even polynomial family size times a polynomial bound on one such nonempty trace cannot keep up with $2^d$ since $H=O(d\log(d+1))$.

This statement is about **distinct induced subsets**. An implicit description of exponentially many subsets is not an explicit list of polynomially many subsets. Duplicate certificates for one subset do not enlarge the family. Reversing either hypothesis breaks the inference. An empty trace has no orbit covering the witnesses. Dropping closure permits one distinguished singleton. The latter is exactly the latitude retained by the ordered encoding.

The [Lean proof](Orbit.lean) formalizes transitivity on the indices, `entire`, `singletons` and `trade`. The connection from variable swaps to XOR is the direct coordinate calculation above, as is sharpness by cosets. The controls inspect all 510 models for $1\le d\le8$, independently enumerate the full assignment space through $d=6$, and check each of the 44 indicated power-of-two cases. They have no dependency on a conjectural cap.
