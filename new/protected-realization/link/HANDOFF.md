# Protected Quantum Codes and Realization · A distributed route to coherent S4

**0 of 2,048 hardware shots.** No device binding, submissions, pilot counts, or experimental verdict. I checked whether two connected labs could run S4 when a conventional cloud QPU is inaccessible. I found no qualifying anonymous self-service interface. No account for computing, outreach, payment, simulator or substituted measurements were used.

[Logical program](dispatch.json) · [Explore the correction rule](panel.html) · [Proof checks](replay.log) · [Reproducible packet](link.zip)

![Two-link implementation and terminal mask](link.png)

## What the hardware would have to do

Two programmable nodes can execute the entire active unitary of [portable Z](../laboratory/portable_Z.qasm) and [portable X](../laboratory/portable_X.qasm) **without sending a message between nodes during a shot**. The construction consumes two prior Bell pairs per use. For arbitrary input, exact implementation and local Pauli corrections after the flags are combined, two is optimal among integer Bell-pair budgets. The single-input preparation has a cheaper one-pair option. The distinction matters when deciding if a guest interface qualifies.

The [original plan](../hz256/plan.json) names ibm_marrakesh. The distributed program is an alternative compilation with no device assigned. It requires its own prospective device binding, timing validation and calibration before a trial. A successful run would test the same logical preparation and analyses on a different implementation. It would give no measurements of the original physical CX decomposition or of a protected memory. Neither the source files nor the plan changed.

## Access ledger

Public materials checked 2027-01-02 UTC. These observations concern documented routes. No jobs were sent to test them.

| Interface or apparatus | What is missing |
|---|---|
| [Illinois Public Quantum Network](https://iquist.illinois.edu/outreach/pqn) · [live status](https://iquist.dev.engr.illinois.edu/outreach/pqn/live-data-stream) | A public library node offers photon activities. No documented guest control of data memories, local two-qubit gates and joint shot records. |
| [Qunnect ABQ-Net](https://www.qunnect.inc/posts/2026-11-12) | A physical fiber network. The operator describes bringing equipment and contacting the team. A network link by itself provides no programmable endpoint. |
| [Quantum Network Explorer backends](https://www.quantum-network.com/knowledge-base/all-backends/) · [platform description](https://www.quantum-network.com/qne-about-us/) | Documentation describes the hardware backend as upcoming and identifies the public application environment as simulation. |
| [Bristol Quantum in the Cloud](https://cnotmz.appspot.com/doc) | Experimental mode requires a reviewed request with identity, organization and experiment description. |
| [QREAL](https://www.qreal.cloud/) · [Qhub](https://qhub.qantlabs.com.au/) · [Quafu](https://quafu.com.cn/en/playground) | Guest functions are limited to educational demos, run-only notebooks or a fixed Bell job. A measured Bell histogram cannot be consumed as a coherent pair. |
| [Lagrange public telemetry](https://overview.quantum.linksfoundation.com/public) · [client](https://pages.linksfoundation.com/links-iqm-spark/docs/01-Usage/login-client/) | Public telemetry is available. The access client requires login. |
| [Ojanvu](https://cloud.ojanvu.com/) · [verification](https://www.ojanvu.com/cloud/) | The portal describes a classical-optical hybrid, account quotas, a public analyzer and a key requirement for job submission. Public job verification alone does not supply guest dispatch or establish this quantum channel. |
| [NQCT](https://www.nqct.org/about/software-platform/) · [Qly](https://qly.app/) · [K-Q Cloud](https://qc.kisti.re.kr/documents/2) | NQCT documents API keys and reviewed booking. Qly describes account-based paid hardware. K-Q Cloud lists required personal information for registration. I found no anonymous custom hardware route there. |
| [Qolour](https://www.qolour.com/send-to-qc) · [Academia Sinica](https://www.sinica.edu.tw/en/news_content/56/3313) | Qolour relies on connected physical controllers and its app. The Taiwan test space describes an application process. |
| Local workspace | No attached QPU or controllable quantum network endpoint was exposed. |

The [previous survey](../alternatives/HANDOFF.md) covered conventional and wallet-based brokers. Independent readback remains required. A qualifying service must commit to hardware-only dispatch or rejection, with no simulated preview or fallback. A third party must be able to bind the ordered program and hardware mapping to the actual outputs. For the link version, require provider-authenticated endpoint records with common shot and pair identifiers, local instructions and calibration, immutable raw outputs and flags, and a binding to the schedule. Verify unique pair consumption, ordering, clocks and a one-to-one join across endpoints. A common trigger may align trials. Do not pair detections by a favorable coincidence window. A public source of random bits cannot establish the coherent operation.

## Construction for arbitrary input

The primitive layer supplies the signed word JXII from the [earlier access derivation](../access/HANDOFF.md). The physical layer supplies a common phase convention, calibrated single-site axes, local interactions, quantum measurement, local memory and two pure links. Write Y=iJ in the convention J|0⟩=|1⟩, X|0⟩=|1⟩. Let A=q0, B=q1, P=Y_A X_B, θ=π/8, and U(k)=exp(−ikθP). The wrappers and CX sandwich in the source implement U(1). The next identities hold even with an external reference. Idle q2 and q3 are physical spectators and must be read.

At each shot begin with two independent |Φ⁺⟩=(|00⟩+|11⟩)/√2 links (a,b) and (a′,b′). Alice holds a,a′,A,q2 and Bob holds b,b′,B,q3. Treat X readout bit 1 as eigenvalue −1. All operations are local after distribution.

1. Bob controls X_B from b and measures b in X to obtain v. Alice applies exp(−iθ Y_A X_a) and reads a in Z to obtain u. These actions on separate nodes commute.
2. Alice controls Y_A from a′ and measures a′ in X to obtain w. Bob applies exp(−2ivθ X_B X_b′) and measures b′ in Z to obtain t. He knows v locally. Use matched waiting for v=0. The controlled Y uses the actual complex Y, with the appropriate control phase if implemented via J. A bare controlled J changes the instrument.
3. Both sites perform the original local X or Z analysis and read all four sites. Keep the raw results and all four flags. No flag controls acceptance.

For a link with controlled involution D at one site, X outcome s there, rotation exp(−iφ C X_link) at the other site and Z outcome r there, expansion of the two Bell terms gives

$$ K_{rs}=\tfrac12(-1)^{rs}D^r[\cos\phi\,I-i(-1)^s\sin\phi\,CD]. $$

The cosine term selects Bell index r and the sine term selects 1−r. This gives the relative sign. Applying the formula twice yields

$$K_{uvwt}=\tfrac14(-1)^{uv+tw}Y_A^t X_B^u U((-1)^v+2v(-1)^w).$$

The multiplier is 1−4vw. Since exp(i4θP)=iP, the branch is exactly

$$ K_{uvwt}=\tfrac14(-1)^{uv+tw}i^{vw}Y_A^{t\oplus vw}X_B^{u\oplus vw}U(1). $$

Each ideal branch has probability 1/16 for every input. The global phase is irrelevant for a measured classical flag. This does not license coherent erasure of the flags under an outer quantum control. Dropping the vw term fails whenever v=w=1. The extra factor P flips both active Z bits, preserving Z parity while changing the primary event.

For a continuing circuit, combine the records and physically undo the two Pauli factors or propagate the known frame through compatible operations. For this terminal test, no physical undo is needed. Flip c0 by t XOR vw in either basis, and flip c1 by u XOR vw only in Z. This follows from anticommutation with the measured operators. Each branch applies an invertible label permutation. This does not turn an uncorrected state waiting in a lab into the target state. Summing all branches after decoding gives exactly the target measurement instrument on retained external systems.

### Cost, with the task fixed

* The full zero-message construction with both links prepared in advance uses eight sites including two spectators. Per shot it uses two controlled Paulis, one fixed local two-qubit rotation and one conditional local two-qubit rotation, four flag measurements and four data or spectator measurements. The pilot would consume 4,096 delivered Bell pairs, 4,096 controlled Paulis, 2,048 fixed rotations, up to 2,048 conditional rotations, 2,048 single-site X-analysis rotations and 16,384 recorded bits before metadata. Each two-qubit Pauli rotation can use two local CX around Rz with local basis changes. Controlled Y can use one CX conjugated by phase gates. That gives at most 12,288 local CX before routing. Link generation, loss, storage, calibration, heralding and reset are additional physical costs. There is no assumed delivery rate.
* For this protocol and separate simultaneous messages to materialize both corrections, Alice must convey the function v ↦ u XOR vw. Its values at 0,1 distinguish all four (u,w) pairs. Bob similarly must convey w ↦ t XOR vw. Two fixed bits each suffice and are necessary for these flags with zero error. A central reader can simply join the recorded flags.
* **One classical bit before completion changes the gate cost.** With only pair 1, Bob sends v and Alice uses angle (−1)^v θ. Only X_B^u remains. Alice can send u after measurement for decoding. This still implements the full gate up to a Pauli frame.
* **Reset-only shortcut.** With no online message, rotate A by Ry(π/4) on |00⟩ then implement remote CX using one Bell pair. Alice applies CX(A,a) and reads a in Z as m. Bob applies CX(b,B) and reads b in X as n. For a computational input |j,k⟩ the retained term has Bell index m XOR j, output |j,k XOR m XOR j⟩ and phase (−1)^{n(m XOR j)}. The frame is Z_A^n X_B^m. Thus the decoded preparation is cos θ|00⟩+sin θ|11⟩, the S4 reset output, with 2,048 pairs. No shared entanglement cannot create this pure entangled state by local operations and classical communication. This cheaper preparation is a different gate on general inputs. It was not used.

## Why one Bell pair fails for the full gate without online messages

**Model.** Each party uses an independent finite local instrument on its input, its share of one prior pure resource of Schmidt rank at most two, and local ancillas. Local adaptation is allowed. No messages or other cross-site interactions occur until the quantum outputs and local flags are fixed. The joint transcript selects a product of single-qubit Paulis on those outputs. Require exact U(1) for arbitrary input after correction. The claim concerns this model only. Arbitrary delayed quantum processing, other correction groups, approximation and command-specific state preparation fall outside it.

Refine both instruments to single Kraus indices i,j, tracing local discarded systems in a fixed basis. Exact corrected channel rank one forces every nonzero corrected product branch to be proportional to U(1), even under refinement. Absorb the two nonzero Schmidt coefficients into the local factors. A joint branch is a sum of two product operators. Its operator Schmidt rank must be two because both cos θ and sin θ are nonzero. Rank one resources are excluded immediately.

Remove identically zero local indices. Every remaining local index has some nonzero partner, by its positive marginal probability on maximally mixed inputs and full support on the resource Schmidt space. Hence each local pair of operators is linearly independent. Every cross combination is then nonzero. The left operator span in row i is independent of j and equals a Pauli times span{I,Y}. The right span in column j similarly equals a Pauli times span{I,X}. Absorb a fixed representative per row and column locally. The remaining byproducts are Y to a bit αᵢⱼ and X to a bit βᵢⱼ, up to scalar phases.

In the Y and X eigenbases these local factors are diagonal. Tabulate branch diagonal entries with the two eigenvalues as row and column labels. Writing D=diag(1,−1) gives invertible 2×2 matrices

$$ M_{ij}=L_i R_j^T \propto D^{\alpha_{ij}} H D^{\beta_{ij}},\qquad H=\begin{pmatrix}e^{-i\theta}&e^{i\theta}\\e^{i\theta}&e^{-i\theta}\end{pmatrix}. $$

Here L and R collect the two local factor diagonals in their columns. Invertibility follows from independence. Non-signalling forces both α values to occur in every row. Otherwise, conditioned only on Alice's row, her Pauli is fixed. Bob choosing X eigenvalue ±1 would rotate Alice's |0⟩ by opposite Y rotations, distinguishable since sin(2θ)≠0. All branch probabilities are input-independent. This would signal to Alice before any message. The same argument with roles exchanged forces both β values in every column.

Pick j,k with different α in one row. The matrix Mᵢⱼ⁻¹Mᵢₖ is independent of i by cancellation of Lᵢ. Up to a scalar it is

$$ D^{\beta_{ij}} H^{-1} D H D^{\beta_{ik}},\qquad H^{-1} D H \propto \begin{pmatrix}\sqrt2&2\\-2&-\sqrt2\end{pmatrix}. $$

Every entry is nonzero, so α must differ in these columns in every row. Otherwise the product there would be diagonal. The lower-left to upper-left ratio now determines βᵢⱼ regardless of the scalar or right sign. Thus β is constant in column j, a contradiction. The argument fails at θ=π/4 where the diagonal entries vanish, as expected for a Clifford rotation. The two-link construction attains the lower bound in whole Bell pairs. No claim is made about rank three or minimum entanglement entropy.

## Experimental constraints and checks

Keep eight ordered batches of 256 in ZXXZXZZX and every four-bit outcome, with c0 rightmost. The [statistical contract](../hz256/HANDOFF.md) still requires a common preparation independent of analysis setting, justified drift and conditional measurement error bounds. After decoding, F counts Z site-zero ones plus X odd parity. G counts Z and X odd parity. The original screens are F ≤ 400 and G ≤ 391. No scores are reported here. Any link failures after trial admission, missing flags or ambiguous joins invalidate the run. Heralded supply attempts must be recorded separately and finish before admitting a trial. No selection by outcome or favorable flag pattern.

For a transparent conservative bound, let the two link preparation trace distances from ideal be at most δ₁ and δ₂ for independent links conditional on the prior history. For correlated links use a joint trace-distance bound instead. Let η bound the sum of half diamond distances for the remaining instrument errors and classical record corruption probabilities. By tensor telescoping and contraction, decoded outcome TV error relative to the ideal procedure is at most δ₁+δ₂+η. This is an engineering error budget. To apply the original null tests one must separately certify the **analysis** error against the actual common prepared state, including any frame and record errors. For example, the previous sufficient limits ε=.02 and contrast drift L=.026 do not follow from high Bell fidelity or a gate benchmark. A preparation guarantee alone cannot establish either limit. Sign and branch-resolved calibration on known inputs is essential. Test the v=w=1 branch separately during calibration and never discard it in science data.

[Chou et al.](https://doi.org/10.1038/s41586-018-0470-y) demonstrated logical gate teleportation. [Main et al.](https://doi.org/10.1038/s41586-024-08404-x) report 86% fidelity for a teleported CZ on two ion modules. That different gate and error metric provide no calibration for S4. [Eisert et al.](https://arxiv.org/abs/quant-ph/0005101) give the interactive controlled-unitary benchmark. [Reznik, Aharonov and Groisman](https://arxiv.org/abs/quant-ph/0107143) develop the state-operator method. [Clark et al.](https://arxiv.org/abs/1004.0865) study rotation chains for measurements and [Gonzales and Chitambar](https://arxiv.org/abs/1810.00994) study local operations with broadcast communication. The contribution here is the explicit S4 compilation, decoding and matching restricted lower bound. No general novelty or experimental performance claim is intended.

## Reproduction

[Link.lean](Link.lean) checks six component statements, including the combinatorial contradiction given its matrix and signalling premises. The operator factorization and physical assumptions are proved or stated above, outside Lean. [Frame.obl](Frame.obl) uses the historical reader for signed words, XOR and coverage counterexamples. The classical AND column is supplied explicitly and checked exhaustively. [verify.py](verify.py) reduces Laurent polynomial identities modulo ζ⁸+1 at ζ=exp(iπ/8), including all branch phases and projective matrix comparisons. These are algebraic equalities. No samples or quantum simulator enter the replay. [compile_link.py](compile_link.py) emits an abstract manifest without a device driver. It cannot submit anything.

From the ZIP root, use Python 3.12, Lean 4.36, Matplotlib 3.10.8, Playwright 1.62, /usr/bin/chromium and an absolute reader path from the repository's [reader build](../build-reader.sh). Other research links resolve in the checkout.

```sh
sha256sum -c SHA256SUMS
cd link
sh replay.sh "$scratch/out" "$reader"
python -B pack.py
```

Parent cbb4dfa0e7b3728ed30a68d02bc7625abb58d954 · [remote branches at start](heads.tsv)
