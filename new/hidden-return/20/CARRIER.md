# A · What a reversible carrier must preserve

## A1 · Exact continuation and return

Take reachable cuts $x$, observations $o(x)$ and issued commands $a$ with successors $T_a x$. Include status, any returning registers and the legal menu if observable. Edge outputs can be included as functions of the cut indexed by the possible next request. An attempted refusal with a successor is a real transition. An unspecified word gives no observation. Begin with total maps, or injective edges whose domains and ranges are recognizable and whose inverses are included for the return test.

**Theorem 20.1.** A deterministic code $c$ admits exact readout, update and recovery under the specified letter precisely when

$$
 c(x)=c(y)\ \Longrightarrow\ o(x)=o(y),\qquad
 c(T_a x)=c(T_a y)\ \Longleftrightarrow\ c(x)=c(y).
$$

Apply the second test on the common domain. Require specified inverse commands to reverse their actual coded edges. If a named inverse is also specified elsewhere, all prescriptions must agree on overlaps and be jointly injective per command. This test concerns classical finite addresses, with the issuer supplying the letter.

**Proof.** Equal codes must agree on every requested output and update. The reverse decoder forces cancellation. Conversely define readout on each code from any representative. The same procedure defines a partial injection for each letter. Use its actual inverse on the image. In a finite set match unused inputs with unused outputs bijectively, using the reverse matching for paired inverse letters. A self-inverse prescription closed under reversal extends by fixed points. This proves the test. [Lean](proof/Closure.lean) checks the factorization and cancellation argument on reached codes.

For arbitrary observable legal graphs include inverse tests when charging a reversible implementation. Split the cuts by observations and repeatedly split by successor classes until stable. This is exact by induction on words. An inverse test cancels every merger, so the classes themselves attain the lower bound. With total finite permutations forward tests suffice even if an inverse is never authorized. A finite positive power has the same mathematical map. This observation licenses no extra operation. With an unknown legality promise, equality on overlapping domains alone can fail transitivity. The test on a proposed code still applies, but there need not be one coarsest partition.

<!-- page -->

## A2 · The memory carried by return paths

Fix the live directed graph including any eligibility bits, with a known root. Path products act on the left, in execution order. Use invertible edge labels in a group and inverse labels on backtracking. In this paragraph a forward path and its formal reverse can be used in proofs. For attainment assume the inverse edges are legal, or that the reachable finite action is closed under those paths by other legal words. Demand the live vertex and some complete effect quotient $Q$.

**Theorem 20.2.** In one connected reversible component let $H$ be the group of products around root loops and $\pi$ the map into the demanded quotient. The sharp number of distinct effects above **every** vertex is $|\pi H|$. With $m$ vertices the integrated carrier needs $m|\pi H|$ states. Going from a signed quotient to a finer literal one costs the size of the kernel on the **reachable loops**, provided matching references exist. Multiple disconnected entrances and side signals must be counted on their own fibers.

Choose a tree path $p_v$ from the root to each vertex. For an edge $e:v\to w$ write
$$
                 k_e=p_w^{-1} e p_v.
$$
These elements generate the loops by telescoping. Every path to $v$ has product $p_v h$ with $h\in H$, and every such product occurs. A full requested effect distinguishes the resulting cosets. Store $\pi h$ at $v$ and multiply by $\pi k_e$ on the left. Reversal removes that exact factor. The construction can wire a finite table or use binary additions in B. The tree is a coding choice. Replaying its canonical path does not recover the actual path. For a directed cycle with just one forward control use repeated complete laps to generate the same finite group.

For a readable protected signal $s$ whose exact value must be retained, refine the equivalence in A1 by that value. The least **extra alphabet** is the largest number of resulting classes over any $s$. Distinct classes there cannot tie. Rank within each fiber and act on the reached pairs by conjugating the class transitions. This allows joint access and controlled decoding. An inaccessible physical register, an external reference and allocations of scratch are separate costs.

<!-- page -->

## A3 · Return defect without a measure

Work over an algebraic coefficient field of characteristic zero. The grade calculation alone has no preferred probability, metric or projection. For a **declared** comparison of two paths, cancel the first by its mathematical inverse and let $R$ be the residual left multiplication on the ambient signed word algebra. Compare the two branches $(v,Rv)$ with the common-input diagonal. Let $P$ average the two entries and repeat their mean. For $T=\operatorname{diag}(I,R)$ the exact return after dropping the difference channel is
$$
       PT^{-1}PTP\big|_{\mathrm{im}\,P}=(2I+R+R^{-1})/4.
$$
The missing part is $(2I-R-R^{-1})/4$ by subtraction. Direct multiplication proves the formula. Here $P$ is the agreed symmetric route test. It is not an empirical conditional expectation.

For $R^2=I$ the missing part is $(I-R)/2$, exactly $PT(I-P)TP$ on the retained sector. This is the Dec 21 signed compression identity. A relative plus gives zero and a minus gives identity. A nonzero monomial grade permutes the binary basis without fixed points, in pairs. If it squares to $+I$ it has equal plus and minus eigenspaces, so the missing map is a projector of rank $2^{n-1}$ at rank $n$. If it squares to $-I$, the missing map is $I/2$ of rank $2^n$. These are ranks of specified maps. For the latter use inverse return, since repeating the forward action is a different experiment.

If a compatible adjoint is additionally supplied with $T^*=T^{-1}$ and $P^*=P$, the defect factors as $L^*L$ with $L=(I-P)TP$. The algebraic calculation above requires neither choice. Coherent side selection would require common preparation, branch-preserving transport, inverse or matched calibration, recombination and a readable sector. A scalar sign has no effect under ordinary conjugation. The two-sector calculation prices the distinction **if offered**. It does not produce a legal route.
