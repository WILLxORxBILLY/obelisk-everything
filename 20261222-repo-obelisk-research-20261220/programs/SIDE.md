[All programs](README.md) · [Statistical experiments](../obelisk-reductions-20261220/join.md) · [Original ranking](../obelisk-revised-20261220/Report.md#pSIDE)

**Rank 39 · SOTA-NEW · Needs Audit Closure**

Prove the ensemble extension or join program 04 · Physical Review A / IEEE TIT

# SIDE · Minimum classical label information for binary pure-state discrimination

The hidden sidecar proof gives a sharp tradeoff for a uniform binary label, fixed pure-state memory of overlap $g$, and an external classical channel conditionally independent of the memory given the label. With $J(z)=1-h_2((1+z)/2)$, the minimum $I(S;A)$ to achieve symmetric output contrast $d$ is
$$
R_g(d)=J\!\left(\sqrt{\frac{(d^2-1+g^2)_+}{g^2}}\right)
\quad (0<g\le1),\qquad R_0(d)=0.
$$
Weighted binary discrimination gives conditional contrast $\sqrt{1-g^2+g^2z^2}$ for posterior bias $z$. This is concave as a function of $J(z)$, by $(1-z^2)\operatorname{atanh}z\le z$. Jensen supplies the converse, and a binary symmetric side channel with conditional Helstrom measurement attains equality. The point $g=31/36,\ d=4/5$ gives exact posterior squared bias $12361/24025$ and cost $0.412224242830437$ bits. The formula concerns a consumptive measurement. The same source's pure-state Gram-matrix construction is a standard PSD feasibility representation. Checks, [weighted Helstrom theorem](https://cs.uwaterloo.ca/~watrous/TQI-notes/TQI-notes.03.pdf#page=9).

No exact public match surfaced in bounded searches. The closest sources optimize mixed-state label information, quantum information combining with independent labels, or families of binary ensembles under fixed constraints. [Quantum lost property](https://doi.org/10.1103/PhysRevA.86.044301), [Hirche and Reeb](https://arxiv.org/html/1706.09752), [Sharp Discrimination Bounds and Optimizer Exchanges](https://www.preprints.org/manuscript/202611.1774).

A biased-prior or noncommuting mixed-pair extension would help prevent a short-lived isolated note



Prove the ensemble extension or join program 04 · Physical Review A / IEEE TIT

- **Novelty 6** The constrained classical-information budget distinguishes the formula from free side information
- **Hardness 5** The conditional Helstrom expression reduces the optimization to one scalar convexity argument
- **Domain 7** Quantum statistical decision theory benefits from an explicit information–contrast frontier
- **Obelisk 9** Prices the extra information needed after a specified memory is retained
- **Scoop 6** The surrounding side-information literature is active
- **Supersession 7** A general ensemble convexification could make it an immediate binary example
- **Wait 0** A biased-prior or noncommuting mixed-pair extension would help prevent a short-lived isolated note
