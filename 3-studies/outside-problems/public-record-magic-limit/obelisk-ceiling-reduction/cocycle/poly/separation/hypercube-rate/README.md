# Hypercube pair-shell rate

The sharp decay exponent remains unresolved. The earlier certificate gives the optimized upper bound G₂ ≤ (3/r)^(1/4). The product-state lower witness r^(-1/2)(1-1/r)^((r-1)/2) applies to the uniform incident-edge distribution only. It does not lower-bound G₂, because the minimum is over all distributions on the complete pair shell.

Probe.lean proves only the elementary finite probability mass bound. This implies G₂ ≥ 1/binom(n,2) by isolating a signed summand and averaging the other signs. For n = 2^(r+1) this lower bound is exponentially small in r, and does not establish a polynomial exponent. The signed-summand isolation argument is a written deduction and is not formalized in Probe.lean.

No claim of matching bounds is made. The canonical searches and Lean receipt are recorded locally.

## A uniform lower bound for optimized G₂

For r ≥ 2 the optimized value satisfies

    1/(12 sqrt(2r)) ≤ G₂ ≤ (3/r)^(1/4).

For any weights divide the shell into left-left, right-right and mixed classes, with masses a, b, c. In the explicit Pauli realization, the all-|0⟩ product state gives absolute expectation 1 on every left-left request. The all-|+⟩ product state does the same for every right-right request. For the third state give each qubit Bloch coordinates X = 1-1/r and Y = Z = 1/sqrt(2r). This Bloch vector has norm at most one. A mixed request has absolute expectation at least t = (1-1/r)^r/sqrt(2r), irrespective of whether it is a cube edge. For each state independently choose the signs to align expectations. The maximum over states and signs is at least the average of these three values, hence at least (a+b+tc)/3 ≥ t/3. The elementary inequality (1-1/r)^r ≥ 1/4 for integers r ≥ 2 gives the displayed bound. This argument is a written proof. The exact checker tests its elementary estimates for finite r. Lean Rate.lean checks only the final three-mass calculation under the stated expectation hypotheses. It does not yet formalize the Pauli state construction or the bound on (1-1/r)^r.

Thus any power-law exponent, if it exists, lies between 1/4 and 1/2. Matching bounds remain open.

## Improved constant via optimal choice of state

For any shell distribution let a, b and c be the left-left, right-right and mixed masses. Since the norm optimization permits a separate sign choice and state, the three product-state witnesses give G₂ ≥ max(a,b,t c), where

    t = (1-1/r)^(r/2) / sqrt(2r).

Here the mixed product state has Bloch coordinates X = sqrt(1-1/r) and Y = Z = 1/sqrt(2r). For a nonedge its mixed-pair expectation has magnitude t. For an edge it is t/X and hence at least t. Minimizing the maximum over a+b+c=1 gives

    G₂ ≥ t/(1+2t) ≥ 1/(2 sqrt(2r)+2).

The last inequality uses (1-1/r)^r ≥ 1/4 for r ≥ 2. The inequality max(a,b,t c) ≥ t/(1+2t) is checked in Lean as optimized_mixture. The state calculation and the power inequality remain written deductions. This improves the lower constant while leaving the exponent gap unchanged.
