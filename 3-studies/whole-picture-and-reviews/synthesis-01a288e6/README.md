# Obelisk | From two exchanges to a wave

[Read the 18-page paper](output/pdf/Obelisk.pdf) · [Read the conversation in order](Conversation.md) · [Inspect the exact checks](verification.txt) · [Open the TeX source](Obelisk.tex)

> Two fields meet at a boundary. The dualities emerge.

The session began with a question about the wave function and ended with a question about the origin of a third. They meet at the same test. **Can the future tell apart two preparations that the chosen record identifies?** A record is sufficient exactly when each permitted future answer is constant on each set of preparations sharing that record. The answer changes as we move from a single probability to a signed vector and then to a pooled state.

At the first exchange, forward, reverse and their equal mixture each return probability $2/3$. After a common forward step their probabilities are $1/9$, $1$ and $5/9$. The common first reading loses information required for prediction. The vector distinguishes the three. If a detector can inspect the preparation history before pooling, even the vector can lose information. The paper determines exactly which equalities exclude that possibility on the chosen orbit.

## How the six turns fit together

Numbers in the second column give session source lines for the request and completed answer. All intervening conversational progress messages appear in the transcript.

| Turn | Lines | Question and result | Paper |
|---|---|---|---|
| [1](Conversation.md#turn-1) | 13 / 362 | What would prove the wave function? A probability collision requires one orientation bit on the calibrated pure orbit. The half angle produces a two-component state. | 2, 8, 14–15 |
| [2](Conversation.md#turn-2) | 369 / 812 | Can static admissibility force agreement? A shared bounded history forces multiplication. Independent decisions and preserved rankings leave counterexamples. | 2, 9 |
| [3](Conversation.md#turn-3) | 819 / 1102 | Can threshold information replace that history? Endpoint and one-step conditions plus iterated odd-prime sign tests select one frequency. Each prime matters within that menu. | 10–11 |
| [4](Conversation.md#turn-4) | 1113 / 1817 | Can equality replace order? Equality records can hide reversals. One recurring third with a weak ordering of the half-turn fixes a dense orbit and the continuum. A positive contrast kernel permits a shorter exact test. | 11–13 |
| [5](Conversation.md#turn-5) | 1824 / 2328 | Can the dualities generate the third and its persistence? The stronger port rule gives the abstract third. A chosen lift and exchange pair give a vector recurrence. Equality of pooled readings is an additional condition. | 3–6, 12, 16 |
| [6](Conversation.md#turn-6) | 2336 | How do the objects compose? One polynomial controls all finite signed equalities. A two-cycle explains both the prediction-rank exception and the threshold without reversed preparations. | 1–2, 7–8, 16–18 |

These are alternative sufficient routes with different inputs. In particular the continuum order assumption is absent from the discrete pooling proof. The discrete proof by itself supplies no clock.

## The algebra in one place

Write $v_k=U^k(1,0)^T$, with $U=\frac13\left(\begin{smallmatrix}1&-4\\2&1\end{smallmatrix}\right)$. It preserves $x^2+2y^2$ and satisfies $U+U^{-1}=2I/3$. With $T$ denoting one shift, let $P(T)=3T^2-2T+3$. Then

$$
F(U)v_0=0\quad\Longleftrightarrow\quad F\in(P)\subset\mathbb Z[T,T^{-1}].
$$

A Laurent polynomial records the net signed count of visits at each integer step. Shift the lowest index to zero. The first coordinate of $v_m$ has reduced denominator $3^m$, so the highest coefficient in any relation is divisible by three. Subtract an integer multiple of a shift of $P$ and repeat. Independence of $v_0,v_1$ kills the remainder. This proves the converse to $P(U)=0$.

| Available comparison | Exact result and assumptions |
|---|---|
| Signed visits, including $-v_k$ | Four per side force $f_k=x_k$ for a bounded odd detector with $f_0=1$. Three cannot. Oddness also follows from the two-entry ties $v+(-v)=v_0+(-v_0)$ if both opposite reference readings are calibrated to $1,-1$. |
| Ordinary visits $v_k$ only | Eight per side force $f_k=x_k$ for a bounded detector with $f_0=1$, $f_1=1/3$. Oddness is unnecessary. Equal lengths multiply the generator by $T-1$. At $T=-1$ the new generator is $-16$, so every comparison through seven leaves the alternating detector untouched. |
| Scalar balance after hidden shifts | Two per side suffice at **all depths** with the order assumptions on page 12. It compares scalar outcomes after averaging, a different experiment from pooling vectors. |

Each batch theorem permits repetition and every translated comparison, with $|f_k|\le1$. The counts are entries per side. They do not bound the number of translations or the number of physical trials. In the ordinary case, $f_1$ fixes a residual affine freedom. If full negative range $\inf_k f_k=-1$ is known instead, the form $1-b+b x_k$ on page 17 forces $b=1$ by density, so that calibration also suffices.

## Distinctions to preserve when reusing the results

- The abstract equation is $R_r\bar r=e$. In the stated projective chart, $\bar r=-r$, so $2r=1+\bar r$ yields $r=1/3$. The signed first state has slope 2, contrast $1/3$, return probability $2/3$ and phase increment $\arccos(1/3)$. Their roles differ.
- Transport of a whole marked relation, contraction of an equally weighted mean, and persistence of a measured equality are three separate claims. Order erased with unequal weights leaves a directional term. The lift sign is invisible to a projective observation.
- One orientation bit supplements an already known probability on the calibrated pure orbit. Two real coordinates describe the signed dynamics. The complex two-dimensional span requires the pure-state transition rule. A mixture can lie inside the ellipse. A wave function for the individual pure histories alone does not specify which mixture occurred.
- The $+i$ convention on page 15 gives $H=-\hbar\omega X/2$. Complex conjugation changes both signs. Discrete observations admit frequency aliases. Neither a universal Hamiltonian nor the physical Born rule follows from the boundary.
- Unbounded cumulative expansion forces the scalar defect to vanish along a bounded shared history. The reverse implication needs coverage. Above factor two the two endpoint branches can leave gaps.
- The transcript preserves original claims as made. Read the paper for their hypotheses, changes of viewpoint and limits.

## Original evidence and interactive models

| Study | Formal source and saved reports | Computation |
|---|---|---|
| [Wave function](../wave-function-01a288e6/README.md) | [Probe](../wave-function-01a288e6/Probe.lean) · [31 reports](../wave-function-01a288e6/lean.log) | [Receipt](../wave-function-01a288e6/receipt.json) · [Wave demonstration](../wave-function-01a288e6/Wave.html) |
| [Agreement](../wave-function-01a288e6/agreement/README.md) | [Probe](../wave-function-01a288e6/agreement/Probe.lean) · [50 reports](../wave-function-01a288e6/agreement/lean.log) | [Ranking receipt](../wave-function-01a288e6/agreement/rank-receipt.json) |
| [Signs](../wave-function-01a288e6/sign/README.md) | [Probe](../wave-function-01a288e6/sign/Probe.lean) · [79 reports](../wave-function-01a288e6/sign/lean.log) | [Powers receipt](../wave-function-01a288e6/sign/power-receipt.json) |
| [Orientation](../orientation-01a288e6/README.md) | [Probe](../orientation-01a288e6/Probe.lean) · [95 reports](../orientation-01a288e6/lean.log) | [Pair receipt](../orientation-01a288e6/pair-receipt.json) · [Orbit demonstration](../orientation-01a288e6/Orbit.html) |
| [Third](../third-01a288e6/README.md) | [Probe](../third-01a288e6/Probe.lean) · [28 reports](../third-01a288e6/lean.log) | [Products](../third-01a288e6/products-receipt.json) · [Full calculation log](../third-01a288e6/attack.log) |

## Scope and verification

Session 01a288e6-8421-7fd0-8c44-fc10ebb4b332 on December 18, 2026. [Messages.json](Messages.json) contains the original conversational text with hashes and record locations. [Extraction](extract.py) stops with the sixth request. [Verification](verify.py) compares the two saved message streams through its completion record on line 2337. The 46 messages comprise six requests, five completed answers and 35 progress updates. The record excludes machine context, memory metadata, tool traffic and the subsequent production of this synthesis.

The five prior manifests matched in all 115 entries. The saved axiom reports overlap and contain 133 distinct names. This pass read the prior evidence without rerunning Lean or the native algorithm. The new mathematical arguments on pages 7–8 and 16–17 are written proofs. The rational examples and finite searches in [verification.txt](verification.txt) check their consequences. For steps from −4 through 4 the signed search reconstructs 154 differences in 130 nontrivial classes. Ordinary visits give 1,636 equal pairs at size eight, of which 22 separate parity. The infinite statements rest on the proofs.

Run **python3 verify.py** here for the local transcript, manifest and mathematical checks. [build.sh](build.sh) compiles the paper using the local TeX cache, system fonts and vector diagrams. [render.sh](render.sh) renders every page and checks text extraction. [SHA256SUMS](SHA256SUMS) covers the synthesis deliverables and scripts.
