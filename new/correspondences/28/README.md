# 28 · Is the signed geometry doing work?

**Audit of [27](https://github.com/WILLxORxBILLY/obelisk-everything/tree/3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b/new/correspondences/27).** The 42-contact compiler resolves a previously open existence question inside its access model. A rerun passed its 313 source pins, native and Lean controls, exact computations, v6 and two prior PDF digests. These checks establish reproducibility. They leave global priority, optimality and the physical supply of the interface unverified. Its [Lean file](../27/Deadline.lean) proves matrix identities and finite logic. It does not formalize the whole adaptive instrument.

![Exact cut audit](Cuts.svg)

## A concrete transfer and a counterexample

Study opening reports 010. Write the unnormalized five-index amplitude tensor
$$T_{xyzoi}=(M_{14}\cdots M_1)_{oi}.$$
Here x,y,z are coherent alternative bits, o,i are hidden output and input. Read tokens in chronological order. A lowercase token selects the indicated bit h, a capital selects its complement. Use $M=U_{h,h\oplus r}$ for the corresponding report r. Consider these words and one frame mutation.

* Replay uses xXyYzZyYZzyYxX.
* Reversal uses xXyYzZyYZzYyxX. Only the last y pair is reversed.
* Frame mutation multiplies the replay tensor by $(-1)^x$ after preparation. It models a known-wire phase error outside the perfect gate assumptions.

**Proposition.** Generically on the four independent qubit unitaries, among the ten two-against-three matrix flattenings of the replay tensor, exactly one has deficient rank. Grouping x,z gives rank three with unique left null line spanned by $(1,-1,-1,1)$. All ten ranks of the reversed word are four. The phase mutation preserves every rank and changes that null line to the span of $(1,-1,1,-1)$.

**Proof.** Order the x,z rows as 00,01,10,11. The shortened determinant identity in [27](../27/Theorem.md) kills the stated signed row sum for each value of y,o,i. To witness all remaining lower bounds, set the two conditional updates in sector zero to A,B and those in sector one to A,D, where
$$\sqrt5 A=\begin{pmatrix}1+2i&0\\0&1-2i\end{pmatrix},\quad
\sqrt5 B=\begin{pmatrix}1&2\\-2&1\end{pmatrix},\quad
\sqrt5 D=\begin{pmatrix}1&2i\\2i&1\end{pmatrix}.$$
[audit.py](audit.py) independently multiplies the fourteen matrices for each history with the common denominator removed. For each flattening F, it expands the determinant of the row Gram matrix by permutations over Gaussian integers. All full-rank cases give a strictly positive determinant. Both deficient cases have zero determinant and positive leading three-row principal minor. Nonvanishing at one point makes each such minor a nontrivial real analytic function on the connected product of unitary groups. The simultaneous lower bounds hold on an open dense set of full Haar measure. The frame mutation is invertible on one index and transforms the null line by its own inverse. This proves the claims, including the fact that the 010 reversal generically lacks **any** fixed nonzero linear combination of the four rows vanishing for all middle and memory indices.

At the witness, for $v=(1,-1,-1,1)$ the normalized forbidden weight is $\|vF\|^2/(4\|F\|_F^2)$ on the xz cut. This is the sign probability conditional on 010 with equally weighted fine alternatives and maximally mixed memory. Exact values are 0, 516947968/6103515625 and 7424/15625 respectively. They concern one packet. They are not final comparator error probabilities.

**Operational consequence.** Search for a viable pair by exact rank rejection first. A single full-rank device rules out a universal signed cancellation on that cut. A deficient witness alone cannot prove a universal identity. Verify the required signed null vector symbolically and check implementability. The frame example proves that even the entire rank profile, or any invariant of local unitary equivalence, is insufficient to decide exclusion in a prescribed frame. This realizes the December 21 compression test with a tensor invariant as the proposed record. F15–F16 find both answers within its fibre. Here the orientation matters even when the rank defect has already isolated the correct pair.

**Exact product consequence.** On independent mathematical tensor powers, rank across the grouped xz cut is $3^n$ versus $4^n$ generically. Kronecker ranks multiply and separate linear maps on the two sides cannot increase rank. An exact reverse-word target of m copies from n replay copies therefore needs $2m\le n\log_2 3$ under these maps. There is no sufficiency assertion. Physically reused memory contracts indices between packets and does not by itself provide these tensor powers.

## Scope and provenance

The source of the comparison is the [OpenAI mathematics collection](https://github.com/openai/math) and the question raised by its [arithmetic tensor geometry manuscript](https://raw.githubusercontent.com/openai/math/main/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf). The collection describes varying verification stages. The test above uses ordinary exact flattening rank. It does not invoke the manuscript's arithmetic approximation bound, prove any of its major applications, or claim a new general rank inequality. A valid application of that stronger machinery would require specifying placements, allowed local maps, a cost and compatible error hypotheses. [Eto's comparison](https://arxiv.org/abs/2612.39031) is a lead for that audit. The [27 sources](../27/Sources.md) and [26 split obstruction](../26/Split.md) delimit the result. The nearby [unknown qubit inversion work](https://www.nature.com/articles/s41534-025-00979-1) has a different access model and target. No comprehensive priority review is claimed.

**Handoff.** For Algorithm and Dynamics, record the null line alongside the rank during schedule searches. For Blueprint, perturb the final x frame as well as the pulse order. For Integration, check the memory cut before using a tensor-power rate. The main open verification task is an end-to-end formal proof from the permitted operations to equality of instruments. The upstream publication is 3c73af1d with tree 05452f9c5fee222dc650fae2a8fb6dd5c719283f, matching the local baseline 243bb4d8. The isolated provider creates its own commit metadata.

## Replay

Unzip the archive to a clean directory. Use Python 3.12 with assertions enabled.

~~~sh
sha256sum -c SHA256SUMS
python -IB audit.py
"$LEAN" --trust=0 -DwarningAsError=true Frame.lean
"$OBELISK" run Frame.obl
python -IB browser.py
~~~

The first two checks are portable. The external checks use Lean 4.24.0, the pinned Rust reader from [27](../27/Replay.md), and Playwright with Chromium. Both Lean declarations are axiom-free and the four native judgments check the three-case abstraction only. The arithmetic certificate is in Python. Code-generated figures are compared byte for byte by audit.py. Open Atlas.html offline for the 36 interactive states. This supplement requires no prior source to recompute its numerical witness.
