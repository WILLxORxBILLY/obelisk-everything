# Formal scope and the two references

[Signed gates](Terminal.lean) · [Feedback and loss](Service.lean) · [Rebuild](replay.sh) · [Axiom reports](lean.log)

## The same gate in two signed frames

Use the [nine-slot grade and legality definitions](../../gate/lean/Gate.lean). The signed model orders the eight E-coordinate generators by slot, including when expressing the U roster, gives each square a minus, and multiplies the target on the right. In this section of the signed algebra two representatives $(x,s),(y,t)$ have product
$$
 (x+y,\ s+t+L(x)\cdot y),\qquad L(e_i)=e_i+\sum_{j<i}B(e_i,e_j)e_j .
$$
The eight rows of $L$ are $1,3,5,14,17,50,84,232$. The calculation assumes this lift and its exact inverse for the silent addition. Associativity and inversion are proved. The input section signs are zero. Both openings retain the product of slots 0 and 1, check its grade 3, apply the authorized silent addition of 64 to this junction, and make five positive shears with the actual addresses. Reversing all six shears with inverse actors restores the signed product on the opening junction before discharge. The ordinary silent turn could not substitute for that addition.

A useful control is visible only after fixing the section. On both installations $X=(128,0)$. The phase bit on $A$ of grade 36 is one on E and zero on U. Consequently $W=XA$ is $(164,0)$ on E and $(164,1)$ on U. Substituting the other bank's grade-164 witness reverses every answer. Reversing the birth order also reverses every answer. Swapping to an equal **signed** representative from another source would pass this test. None of these scalar values authenticates an origin.

**all_routes** checks both signed products on every one of the 44 words with the fifth refusal. The 16-word sublanguage is checked against the actual four half paths. **service** proves that for any one of the 44, either bank, any final fault bit and either common section offset, both readouts give inversion parity XOR fault. The attached target corrected by this bit permits release against the original child. **drift** proves that witness inversion or section-offset drift each adds its own error. **shortest** rules out fewer than six successful stable H calls for a negative repair. The recursion explores every positive successor and the induction applies it to every candidate word. **patch_restores** checks ABCABC. **omit_refusal** proves all returned signed targets agree if the silent attempt is dropped. Checking that the attempt occurred needs evidence of actual contact.

The high grade bit defines a sign-change automorphism. It affects exactly the target on the installed nine, and would affect the retained child too. **covariance** and **invariant_blind** prove blindness of every closed expression tree made of products and inverses on the first nine. **first_sample** shows the first section bit must distinguish both initial orientations when the temporal reader receives an unrestricted final section bit. **destructive_repair** checks that exact target restoration merges the two input signs and that retaining the bit restores injectivity on this slice.

## Frequencies, conditional loss and local feedback

The build compares the literal 16 path-pair counts to independent recounts from [the phase ledger](../../gate/centre.json). Lean checks all 512 units, the two 256 sign totals, the first-leg splits $68:60$ and $60:68$, and the second-leg splits $70:58$ and $58:70$. **phase_half**, **crossing** and **best_split** verify the corresponding scalar calculations, including the two-output $59,69$ refinement with signed sums $-41,49$. The transcendental optimization is separate. **operator_cell** instantiates Report 39's compression theorem, **merge** and **no_extra_loss** handle arbitrary finite weighted subdivisions, and **maximal_iff** proves the uniform fibre criterion under the explicit finite character cancellation hypothesis.

For binary availability let $L,R$ accumulate the minimum possible increments of the two errors $e,-e$. If the selectable outputs are a nonempty subset of $\{0,1\}$ and the required share of one is $p$, these increments are $\min S-p$ and $p-\max S$. **sharp** proves existence of a convergent selection iff both ledgers have sublinear upper excess on intervals. Specifically, for every $\delta>0$ and all sufficiently large $n$,
$$
 L(n)-L(i)\le\delta n,\quad R(n)-R(i)\le\delta n\qquad(0\le i\le n).
$$
**online** and **greedy_limit** implement the least-surplus rule with either tie permitted. **excursion** gives the sharper binary bound of one plus maximum forced interval excess in either direction. This proof applies to each actual cell clock separately. General multi-output bounds are established in the paper.

**exact_feedback** gives another exact scalar path test, applicable coordinate by coordinate. Start $e_0=0$ with $|e_{t+1}-e_t|\le2$. The current error and delivered increment give the local score $e_t(e_{t+1}-e_t)$. Squaring and telescoping gives
$$
 e_n^2=2\sum_{t<n}e_t(e_{t+1}-e_t)+\sum_{t<n}(e_{t+1}-e_t)^2 .
$$
The last term is between zero and $4n$. Hence $e_n=o(n)$ iff the cumulative score is at most $\delta n^2$ eventually for every $\delta>0$. The sign of an individual score need not be prescribed. **control** proves the integer squared-comparison rule on a complete menu keeps the aligned count at distance strictly below one from $n/\sqrt2$, with the correct parity and bounds. **convergence** proves sublinear error and **finite_obstruction** rules out the exact equilibrium magnitude at finite nonempty integer counts.

## Rebuild contract

Use Lean 4.36.0 with Mathlib at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. In the service directory set `MATHLIB` to the prepared checkout and run `bash lean/replay.sh | diff -u lean/lean.log -`. The build recompiles Report 39's 39 theorems, then checks 33 signed and 24 measurement and service theorems. No physical sample, witness integrity, clock, tie-breaking permission or compulsory service is inferred.

[Orbit](Orbit.lean) adds six theorems. It uses the same sixteen literal frequencies and checks the invariant mask, equalization, 16 and 24 changes, sign totals in the disclosed plan and the inverse of a controlled swap. The final lemma formalizes the permutation step of the reverse-cycle argument from the pure-output support condition. The positive circulation and perturbation arguments are proved in Appendix J.
