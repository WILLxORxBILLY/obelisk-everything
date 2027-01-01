# The 34-turn gate leaks exactly nine histories under a full hit record

A conditional obstruction and repair on the same placement used by [Correspondences 18, Feedback](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0761fbac05249d664614a5c432d8fd80f851dd0/new/correspondences/18/Feedback.md#clean-nonlinear-gate). The historical [contact plate](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0761fbac05249d664614a5c432d8fd80f851dd0/new/correspondences/18/card.py#L6-L16) counted 320 hits. Here the question is what the entire record distinguishes and what happens if a physical implementation leaves it behind. No claim of literature priority.

![Exact native hit histories and worst-case error under reuse](Gate.svg)

## Experiment and derivation

**Supplied** are five leaf profiles L₀,…,L₄, five spines S₀,…,S₄, a binary alternating form with B(Lᵢ,Sⱼ)=[i=j], B(Sᵢ,Sⱼ)=[|i−j|=1], mutually silent leaves, two addressed recipients, and the [fixed command and placements](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0761fbac05249d664614a5c432d8fd80f851dd0/new/correspondences/18/core.py#L26-L37). All 32 leaf words are admitted as in the [historical local test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0761fbac05249d664614a5c432d8fd80f851dd0/new/correspondences/18/core.py#L76-L79). Write X with leaf coefficients (u,f,v,c,d), least significant first, and Y=S₀. A call changes its target b to b+B(a,b)a with actor a, and its hit is B(a,b). The first control is u, the second is v, and f occupies the unused local slot. The full routed program may restrict these 32 possibilities. Routing, source authentication and a law causing calls to happen are separate.

**Chosen** are an audit of all 34 hits in their issued order and a request to use the same gate repeatedly, including the inverse. The state observer sees a specified subset of the hits. It covers the full audit just when no admitted pair agrees on that subset and differs anywhere else. No external source identity is inferred from the log. A missed call leaves the same grade as omission. Here all calls are issued by hypothesis.

**Native search.** [feedback_obl.py](feedback_obl.py) generates [Gate.obl](Gate.obl) by unrolling F18 on native profiles, with the actor read from the current operand at each dynamic step. It asks the interpreter for prefix collisions, the first successful cover, conditional force, equivalence under repair and the final profiles. No hit table is supplied. The four successive failing prefix tests return row pairs (1,5), (1,9), (1,9), (1,9) in little-endian row order. The first five calls suffice. Of these, four positions 1,2,3,5 suffice. The independent calculation below proves their minimal width even if arbitrary binary questions are permitted.

## Theorem

Let H be the 34-bit hit log. Its fibres on the admitted bank are exactly the fibres of

    P(u,f,v,c,d) = (u,uv,ud,uc).

In particular there are **nine** records with sizes 16,2,2,2,2,2,2,2,2. Equal counting gives entropy 5/2 bits. The minimum fixed binary width is four and the minimum shared binary product cost from the input with free affine operations is three. Every nonzero four-bit difference report occurs. Thus complete difference support, number of occupied labels, entropy and nonlinear complexity already separate on this gate. If the environment keeps a perfectly distinguishing record of H and nothing else, with no variable phase, the induced channel has **half diamond distance 8/9** from the ideal gate. Even an optimal channel acting only on the output cannot improve that worst-case error.

### Proof of the classical part

Write D=L₃+L₄. The first 16 commands U on Y are X, the fourteen fixed actors

    S₂ S₄ L₄ S₃ L₃ S₂ S₃ S₄ L₄ S₃ L₃ S₂ S₃ S₄,

and X again. Then apply Y and S₀ to X and the reversed U to Y, using the new X. After the first call Y=S₀+uX. Within the fixed window, S₀,L₀,L₁ pair trivially with every actor. By linearity all fourteen hits are linear in uv,uc,ud. The first five readings are

    h₁ = u,    h₂ = uv,    h₃ = ud,    h₄ = ud,    h₅ = uc ⊕ uv ⊕ ud.

So the panel is recoverable. For example, rows 1 and 9 have identical first four readings but disagree at call 5.

The fixed window sends L₂ to L₂+D and fixes L₃,L₄, as direct substitution or [Hit.lean](Hit.lean) verifies on these inputs. The next moving X hits with u, leaving Y=S₀+uvD. The next two hits are both u, giving X′=X+uvD. Reversing U now undoes its action for X′ because the forward U for X′ would have yielded exactly the same Y. This restores Y to S₀. The remaining hit list is the reverse of the first sixteen associated to X′. Its panel is

    (u,uv,ud ⊕ uv,uc ⊕ uv).

This is an involution on the nine labels. Consequently the panel covers all 34 answers and remains sufficient under any positive number of repeated gates or reversals in this placement. It cannot answer f, or v at u=0. For example rows 0 and 2 differ in f and have identical logs. Reusing the operands for a different command can demand more information.

The panel image consists of zero and the entire leading-one hyperplane. Pair differences between zero and the hyperplane give all eight leading-one vectors. Pair differences inside the hyperplane give all seven nonzero leading-zero vectors. There are nine occupied labels, hence at least four fixed bits. Conditional on u=0 the other coordinates are silent. Conditional on u=1 they attain the full cube. The masses after counting are 1/2 and eight copies of 1/16, giving 5/2 bits. A variable-length prefix code reading u first and the remaining three only on a hit achieves that mean, optimal by the prefix-code entropy bound.

Modulo all affine functions on the full five-cube, the three output products uv, ud, uc are independent by uniqueness of algebraic normal form. Each paid product introduces at most one dimension beyond the old linear span of wires, even under arbitrary sharing. All three lie in the linear span of the log. This gives the lower bound, and P with linear postprocessing attains it. The product bill is for generating the **audit**. On these same inputs the ideal action alone takes a single product with free XOR. Neither count is the 34-turn workload.

### Conditional coherent obstruction

**Additional supplies.** Assume orthonormal basis states for all 32 inputs, an ideal phase-free permutation U₀ with X↦X′, and an isometry

    |x⟩ ↦ U₀|x⟩ ⊗ |e_H(x)⟩,

where the environment states for different logs are orthogonal unit vectors. Tracing out the environment gives U₀ after pinching into the nine fibres. This hypothesis adds an environment, a Hilbert structure and a rule for discarding. No native Boolean verdict establishes it.

For k occupied classes let Πⱼ be the class projections. Pinching equals the average of conjugations by the k powers of Z=∑ⱼ exp(2πij/k)Πⱼ. The identity term has weight 1/k. Convexity and the bound two for the diamond norm of a difference of channels give half diamond distance at most 1−1/k. Pick a representative from each class. The k Fourier vectors on these representatives are orthonormal. Pinching sends every one of them to the same uniform mixture. Any subsequent output-only recovery therefore yields the same state for all k, with overlap at most 1/k with at least one ideal output projector. That projector gives trace distance at least 1−1/k. This proves the minimax statement, including against arbitrary ancillas in the diamond test. Set k=9. A two-row cross-fibre superposition already incurs trace distance 1/2. Exact recovery fails as soon as one distinguishing external tag survives.

This argument also gives the exact composition law. On m independent copies with separate full tags the number of joint classes is 9^m and the unavoidable worst-case distance is 1−9^(−m). On one placement repeated m≥1 times the joint history already factors through the first panel, so k stays nine. These statements presume a single terminal read and no intermediate interaction besides the declared words.

**Repair.** With access to the environment and controlled XOR on a clean audit register, compute the original panel from the output using u, uv, ud′⊕uv and uc′⊕uv, synthesize the log linearly, and XOR it away. The three-product lower bound applies in the output coordinates too. With coherent reversible Boolean gates, one simple construction prepares three products in blank ancillas, applies the linear XORs, then uncomputes the products. This costs six Toffolis plus linear gates and three clean ancillas. No optimal reversible count is claimed. Alternatively if only the four-bit panel is held, three doubly controlled XORs update its three product coordinates using u and the output v,d′,c′. Two CNOTs from the panel's uv bit to its ud and uc bits must precede those three updates, and one CNOT clears the u tag from the output control. This suffices in three Toffolis and three CNOTs with no work ancilla. Recoherence requires access to every copy and control of relative phases. An inaccessible record cannot be erased this way.

### Why the free-action hypothesis matters on the same bank

Change the service explicitly. Retain every sharp panel projection and the spectral projections of the phase-free logical permutation, now on **arbitrary density operators** over all 32 words. Repeat this one permutation as the command menu. By the [sharp observable compression argument](https://github.com/WILLxORxBILLY/obelisk-everything/blob/698b9e129806a8346010fb2fbdc15400f938306c/new/joint-acquisition-frontier/COMPOSITIONAL-QUANTUM-MEMORY-20270101.md) the exact carrier dimension is the sum of simple matrix sizes. The group of order two acts with fixed points.

The u=0 panel class is pointwise fixed, yielding a scalar block of multiplicity 16. Four more classes with u=1,v=0 are pointwise fixed, yielding four scalar blocks each of multiplicity two. The remaining four classes are interchanged in pairs, and the unchanged f coordinate supplies multiplicity two. In each pair the projections and the permutation generate the diagonal matrix units and their off-diagonal translates. Thus the algebra has five scalar and two 2×2 blocks. Its dimension is **13** and the sharp carrier costs **nine**. The [packet ratio](https://github.com/WILLxORxBILLY/obelisk-everything/blob/698b9e129806a8346010fb2fbdc15400f938306c/new/joint-acquisition-frontier/ALGEBRA-GENERATION-VERSUS-EXECUTION-20270101.md) is one. Inserting a free two-element action would incorrectly give dimension 18 for the algebra. A sharp-read compressor here must preserve coherence *within* each moving pair. A log in the inaccessible environment destroys precisely that coherence, among others, even though its count of labels agrees with the sharp carrier dimension.

### Evidence and scope

The original 320-hit plate, the [earlier two-branch leakage example](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a9267c36a5986ed997a1fc2a011e758469071bae/new/joint-acquisition-frontier/FEEDBACK-SUBSTRATE-SYNTHESIS-20270101.md) and standard pinching identities are prior ingredients. The calculations here join the actual placed gate, its minimal panel, exact product cost and conditional worst-case channel cost. The Python replay independently substitutes the binary form and deletes each call in turn. The native run unrolls the grade dynamics and refutes two false controls. The Lean check covers the fixed window and panel count. The all-copy and channel arguments are written proofs. The statement assigns no uncalibrated material, noise, routing or elapsed-time price. In the sequential issue contract one gate takes 34 opportunities and m serial gates take 34m.
