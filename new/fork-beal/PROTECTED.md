# A shared program pays for the protected answers and the private bias

[Protected.lean](Protected.lean) is new work. The [December 21 screen text](../../recovery-20261228/reports/Codex-verbatim-load-bearing-excerpts.md#L546-L699) names `Shared.protectedCost` and gives its mathematical statement and proof outline. It displays the type of `Shared.optimal`. The [later entropy study](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b7458275595b6956e32bb0b4364c5dfbfaa71db4/new/entropy-geometric-frontier-20261228/history/proofs.md#cost-of-specified-rows) already gives a paper proof for conjunction rows. Here we verify the program-to-averages implication directly, without postulating a tree of splits.

## Setting and conclusion

The [bit dictionary](../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md#L34-L65) gives `other` as free XOR and `change` as paid AND. `Can A n O` starts with available wires `A`. Free wires are finite expressions in available wires, bits and XOR. Each paid step adjoins one AND of two free wires to the bank, keeping every previous result. All outputs must be free in the final bank. This models arbitrary shared straight-line computation in this cost convention. The hypothetical splits below are proof devices only.

Fix a protected input space $X$ with bank $A$ and required bits $F(X)$. Suppose every program computing that family from $A$ pays at least $r$. Introduce independent private bits $Z$ ranging uniformly over a full binary cube, initially available together with $A$. Fix **one** $x$. If a further required bit $G$ has

$$
\mathbb E_Z[(-1)^{G(x,Z)}]=(2u+1)/2^p
$$

with integer $u$ and natural $p$, then every shared program computing $(F,G)$ pays at least $r+p$. The protected outputs must work on **all** inputs. The bias assumption only concerns the chosen slice. Zero bias does not meet the odd numerator condition.

`ForkBeal.protectedCost` proves this with denominators cleared. `Pool` permits an unnormalized additive summation invariant under translation with positive integral mass. On a cube take pointwise XOR, sum over every word once and mass $2^{|Z|}$. `Mix` admits additive functions of $Z$ XOR free protected terms. Ordinary coordinate reads are included. Every additive Boolean functional on a finite binary cube is the XOR of its values on selected unit vectors, so these reads give the same affine bank.

## The verified argument

1. Restricting a shared program to a fixed private word gives the protected outputs at the original gate count (`slice`).
2. If a program costs at most $r+d$, then $2^d$ times the signed mean is integral (`denominator`). With no gates a nonconstant affine sign cancels against a translation, while a constant sign has integral mean.
3. If both operands of the first paid gate are independent of the private bits, add their product to the protected bank. The remaining protected lower bound is at least $r-1$ truncated at zero. The same $d$ suffices.
4. Otherwise choose a translation $v$ toggling one operand $a$. To force that operand to $b$, translate $z$ by $v$ precisely when $a(x,z)\ne b$. Every other private affine wire changes by zero or the free bit $a(x,z)\oplus b$ (`stable`). The paid product becomes zero or the other operand (`dropGate`). Propagate the substitution through every later gate. The protected outputs are unchanged.
5. The two substituted signs at each $z$ are the original signs at $z$ and $z+v$ in some order. Their sums add to twice the original sum (`joined`). Each substituted program costs one less, so $d\ge1$ by the protected lower bound. Induction with $d-1$ and averaging prove the claim.
6. An odd numerator at denominator $2^p$ forces $p\le d$ (`price`). Take $d=n-r$.

## Deduction for rows on paper

For disjoint blocks, write the requested rows as XORs of the block decisions. Fix all singleton blocks to constants for the lower bound, since their charge is zero and a nonconstant one would mask the bias. Empty blocks contribute constants. In each remaining block $j$ of size $m_j\ge2$ let the number $w_j$ of accepting inputs be odd. When adding a row, vary only the private blocks it uses for the first time. All previous rows are protected. At fixed other inputs the new row has bias

$$
\pm\prod_{j\ \text{new}}(2^{m_j-1}-w_j)/2^{m_j-1}.
$$

All numerators are odd and the empty product is one. Applying the theorem by induction charges each used block once, giving the reported `oddLower` bound $\sum_{j\ \mathrm{used}}(m_j-1)_+$. This requires XOR rows. The cost of implementing the outputs can differ from that of exposing a record with decoding left uncharged.

Each positive-length conjunction has weight one. Compute each used conjunction once at its individual cost, starting with the first bit and adjoining each subsequent bit by AND. Read singletons directly and empty conjunctions as true. Requested rows are then free XORs. Repeated and empty rows change nothing. This attains the bound, proving the mathematical `IsLeast` statement including zero rows and zero blocks.

## Rebuild

With Lean 4.36.0 on PATH run `lean -j2 -DwarningAsError=true Protected.lean` and compare stdout with [the dependency log](logs/Protected.log). The new theorem names are in `ForkBeal`. The original namespace and predicate `Shared.Solves` have not been recovered through this argument. No claim about unrestricted complexity classes is used or follows.
