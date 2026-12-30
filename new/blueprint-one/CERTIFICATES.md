# 05D · What a verifier can promise

## 1. Three objects to distinguish

[CAPACITY §§3.1–3.3 at 35dd6684](https://github.com/WILLxORxBILLY/obelisk-everything/blob/35dd66849f303464364d5025ab595e9f7a8d2b83/new/fork-beal/after/sensitivity/CAPACITY.md) and [Arms.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/35dd66849f303464364d5025ab595e9f7a8d2b83/new/fork-beal/after/sensitivity/Arms.lean) separate a least vector from witnesses accepted by an existential threshold test. Their strongly connected example has $d+1$ labels and **$2d$ fresh letters**. With $x\le1$, each $y_i$ can be either one or two, independently. The peer Lean file proves the bijection and cardinality. Its example is distinct from the following two-letter construction and the hardness reduction.

For any feasible instance min closure gives a unique least vector. If a feasible vector minimizes total copies, decreasing any coordinate by taking the meet with another feasible vector cannot be possible. It therefore equals the least vector. In contrast, several vectors can minimize the *bit* objective, and a threshold verifier may additionally accept witnesses above even that width.

## 2. Binary ambiguity even at optimal packed width

For $d\ge1$ use anchors $X_0,\ldots,X_{2d-1}$ and arms $Y_0,\ldots,Y_{d-1}$. Set $a_i=i\bmod2$. These are all the edges.

* For $0\le i<2d-1$, on letter $a_i$, both $X_i$ and $X_{i+1}$ enter $X_i$.
* On 1 send $X_0$ to $Y_0$.
* Send $Y_j$ to $X_{d+j}$ on $1-a_{d+j}$. If $j+1<d$, send $Y_j$ to $Y_{j+1}$ on $a_{d+j}$.

The alternating colors ensure at most one edge per source per actual letter. There is a directed cycle visiting all labels, via the entire arm chain and back down the anchors. On the distinguished threshold $x_0\le1$, positive integrality and $x_i+x_{i+1}\le 2x_i$ force **all** anchors to one. The incoming arm rows imply $y_j\le2$ independently. The arm-chain constraints require only $1\le2y_0$ and $y_j\le2y_{j+1}$, automatic for these choices. Thus there are exactly $2^d$ accepted vectors, one for each binary word. All ones is the unique minimum in copies. Radix one is impossible already at the first anchor.

If $d$ is a power of two, every such vector has total between $3d$ and $4d$ and hence exactly $\log_2(4d)$ packed bits, globally optimal. The controls have fibre size at most two, so computing the least vector itself is trivial. This separates certificate multiplicity from hardness. With $d=2$ [Arms.obl](native/Arms.obl) executes all 46 legal source-copy and letter combinations over the four choices. [Rust](tests/guards.rs) reconstructs the graph, calls the interval dispatcher and reverses all of them. The two allocation flags name different compiled allocations and are never additional letters. The digit restores a distinction lost by the destination alone. The name Arms here refers to this new native control. The peer proof is pinned separately.

## 3. Total near-optimality certificates would collapse NP and coNP

Fix $C\ge0$. Suppose a polynomial-time verifier with polynomial-length certificates has both properties on every output of the **always-feasible** [05A reduction](GAP.md).

1. At least one certificate is accepted.
2. Every accepted certificate specifies a width $b$ satisfying $b^*\le b\le b^*+C$.

Then the complement of 3-SAT is in NP. Construct the controller and accept iff a supplied certificate passes and reports $b>u+C$. On unsatisfiable instances an accepted certificate exists and every reported width must clear the cutoff. On satisfiable instances no accepted certificate can clear it. Thus NP = coNP. The proof also works for the hub bit width alone by using the hub thresholds of 05A. It strengthens the exact-coordinate implication of the peer §3.3 to constant additive bit error.

This leaves ordinary one-sided feasibility certificates intact. A proposed allocation may be verified by row sums and an upper budget. The [guard verifier](audit.py) can additionally price its specific guaranteed gap from a dual lower bound. Nothing ensures every instance has such a short certificate with gap at most one. If the bound is wider, the result reports that width. A failed lower-bound test alone cannot prove that a better allocation is impossible.
