# First experiment · 2,048 shots

**Aim.** Falsify or support access to the intermediate nonstabilizer state in the first original turn. This pilot tests one actor and one angle. It cannot establish the eight-actor service, joint K or fault tolerance.

Use four reset ions and the two compiled S4 circuits. Sites 0 and 1 are active. Helios-style RZZ(π/4) in the YX frame should prepare cos(π/8)|00⟩ + sin(π/8)|11⟩. The figures are predictions. The circuits here have no device results.

1. Validate the chosen hardware target, read order and analysis rotations independently. Require no compiler cancellation across the actor boundary. Capture standard binary outputs for all four sites. Do not discard shots on spectator or parity results.
2. Interleave eight 128-shot batches for S4_Z and eight for S4_X. Take exactly 1,024 shots in each basis. In the Z data count the shots with site 0 equal to one. In the X data count the shots with sites 0 and 1 unequal. Sum these two counts to get F.
3. **Pass if F ≤ 400** with valid controls. The theoretical ideal mean is 299.92 total failures, complete dephasing predicts 661.96 and every stabilizer mixture gives at least 512 with ideal analysis. The observed statistic is 2−F/512. Subtract 0.137334 (one-sided Hoeffding, α=.008). Require the result to exceed 1.08. This allows up to 0.02 total variation error per measurement setting if independently justified. Independent shots and a stationary source across settings are required. Perform no adaptive stopping.
4. If F ≥ 401 the implementation misses the pilot target. A poor independent calibration or drift makes the interpretation inconclusive. A successful pilot warrants testing the other probes in the packet. The same shots can count toward the full protocol only if its randomized order and predeclared conditions were followed.

The two matching files in the full archive under device/qir ending in .bc are QIR in the pytket profile. The .qasm alternatives use hqslib1. Select one format per circuit. Never submit both as additional trials for this rule.
