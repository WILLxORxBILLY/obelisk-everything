# What can be erased together?

The user's proposal is that the boundary of reducibility is the invariant. This note gives it a precise form for one operational model. It supplements [the fourth collection](../Otherness-Foundations-2148/Foundations.md) without changing the frozen volumes.

Fix the full binary space $V=\mathbb F_2^n$ and a response $g:V\to Y$. A response may be a single bit or a whole family of answers. Call a difference $v$ invisible when it changes no response at any starting point. Put

$$K_g=\{v:\forall x,\ g(x+v)=g(x)\}.$$

Two invisible shifts applied in succession still leave every answer unchanged. Zero is invisible and each shift is its own inverse. Thus $K_g$ is a subspace. It contains **every** direction that can be erased uniformly. The required differences are derived from the response as $W_g=V\setminus K_g$.

## The same optimum in two experiments

1. Require a linear record capable of recovering $g(x)$. Its kernel must be contained in $K_g$. Otherwise two inputs with equal records have different answers. Conversely that containment suffices, by the Obelisk recovery theorem.
2. Allow any deterministic record. After storage, choose any $t\in V$ and ask for $g(x+t)$. The two complete response profiles at $x,y$ agree exactly when $x-y\in K_g$, by substituting $z=y+t$. Each record must therefore identify the coset. Recording the coset suffices.

Both optima use exactly $2^{n-\dim K_g}$ distinct records. Any record optimal in the second experiment is the coset record up to relabeling. The **partition** retains which inputs agree. Its cardinality alone loses this information. On two bits, keeping the first bit and keeping the second bit both cost one bit but erase different directions.

For $g(x)=[x=0]$, choose $t=y$ to distinguish any $x\ne y$. Thus one yes-or-no question with a deferred reference requires all $2^n$ records. With a single fixed reference known before encoding, its answer alone fits in one bit with an unrestricted encoder.

## Boundary

The full input space and the choice of operations matter. For arbitrary required differences $W$, the individually safe directions need not form a subspace. If $W=\{11\}$, either $01$ or $10$ can be eliminated alone. Eliminating both also kills $11$. The [more general cover problem](../minimum-recovery/critical-cover/README.md) optimizes over admissible kernels. A requirement that the response be available after all XOR translations supplies a reason the safe directions close here. Otherness alone has yet to select that requirement.

## Verification

[Invariant.lean](Invariant.lean) imports the v6 recovery theorem. The 11 named theorems cover the two models, their common bound and attainment, and the equality test. [Kernel replay](verify.log) passed with standard Lean dependencies. Run **bash verify.sh** with the built v6 checkout at ~/Developer/obelisk-v6 or set V6. The replay driver is in the previous collection.

[check.py](check.py) independently checks both directions of the equality of cosets and response profiles for each Boolean response through four coordinates. The [counts](finite.log) enumerate functions, without assigning any distribution to physical observations.
