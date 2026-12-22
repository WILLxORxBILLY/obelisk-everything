# Does a detected error force revision?

[Lean](Revision.lean) · [Enumeration](revision.py) · [Run log](revision.log) · [Adequacy](ADEQUACY.md)

Fix one test with repeatable binary outcome a. The simulator outputs p. The evaluator can distinguish what the simulator predicted from what it endorses. It records discrepancy e=p+a (binary XOR), implemented by the earlier wire comparison. A report of disagreement refutes the equality p=a on this trial. Reasserting that equality while retaining the refutation is inconsistent. Running the same procedure again asserts no equality.

## A working counterexample

Repeat the simulation, check the outcome and leave the simulator unchanged. For p different from a, the reported pair is (p,1) for every trial (acknowledged). The flag has a causal use. On a copy of the predicted report x+p s, turn about s if e=1, yielding x+a s. The copy changes while the original source survives. This is a response after observation. When the same condition is known to recur, the retained flag can correct the next response before observation. Neither operation makes the original simulator correct. If the entire corrected pipeline is called the simulation, its effective behavior has changed. Even without the correcting copy, the monitor can continue to report the error.

If a rule g(p,e) must leave an unrefuted bit alone and never reissue a refuted bit as the endorsed answer to that same test, the unique rule is p+e. This uses the binary alphabet and excludes abstention. The obligations are additional. A changing outcome need not equal the last observation. A single observation does not specify an update on other tests.

## Which native turn can correct a report?

For U=x+p s and V=x+a s the turn about U+V exchanges U and V. When they differ, this is the only single control taking U to V. When equal the zero control does nothing. Applying the turn to both exchanges their roles and preserves disagreement. In fact any common turn preserves the comparison (common_turn). Holding the observed report fixed and changing just the forecast resolves the discrepancy. The algebra of the difference is symmetric. Direction comes from treating the observation as the reference.

By [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7), overwriting (p,a) by (a,a) on the full binary domain loses the earlier error flag. Inputs (0,0) and (1,0) merge with different flags. The minimum repair is two auxiliary symbols, attained by retaining e. Then p=a+e also recovers the old forecast. This counts any retained information including a surviving controller. On a domain restricted to errors only the flag is constant and the bound does not apply.

## Changing the underlying model

Let m be the simulation charge and q the fixed probe. For native turns,

    B(T_u(m),q) = B(m,q) + B(m,u) B(u,q).

Thus u=q never changes the answer. For a wrong binary answer a correcting control must pair positively with both m and q. When B(m,q)=1, the internal control m+q takes m to q and fixes this test. When B(m,q)=0 every control in their span fixes m. Even repeated turns using only those controls cannot correct a false negative. This concerns changing m by turns with q fixed, not arbitrary program updates.

For nonzero m,q in a nondegenerate space a common positive control exists. If m=q choose a positive partner. Otherwise their two linear functionals are independent over the binary field, so their joint map is onto the two-bit plane. This existence argument is separate from availability inside the evaluator. A zero model or zero probe cannot acquire a positive answer by turning the model alone.

Run bash check.sh in this folder. Lean covers the counterexample, binary revision rule, wire exchange and uniqueness, response laws, span obstruction and exact residual bit. Enumeration additionally tests every control for nonzero models and probes in dimensions 2, 4 and 6.
