+# Verification and review status
+
+Written by the primary investigator, not by the independent reviewer.
+
+## Independent review: preliminary, incomplete
+
+One subagent was asked to challenge the mathematics and access assumptions, without a broad research fan-out. It read the complete manuscript and sent this interim assessment:
+
+> I have read the full manuscript and independently checked the proofs. No decisive mathematical error has emerged. The crucial access distinction is correctly stated: endpoint-product gating must occur before aggregation; post-aggregation gain adjustment cannot recover hidden pairs. I am doing one compact exact check of loop factors, finite probes, and the support-rank formula before writing REVIEW.md.
+
+The subagent then ended with a usage-limit error, before creating a final review report. Its interim assessment must not be presented as completed certification. The primary investigator did not fabricate or finish a report in the reviewer's voice.
+
+The reviewer left review_checks.py. The primary investigator inspected and ran it with Python 3; exit status 0, PASS, exact rational arithmetic:
+
+- 7 pair-distribution reconstruction cases.
+- 28 finite-probe columns, including coincident landings.
+- All 1,023 nonempty pair supports on four bins for the response rank.
+- 506 parity-family lower-moment equalities.
+- 10 falling-factorial identifications with repeated landings.
+
+These are independently authored finite checks, executed by the primary investigator. They do not replace a completed independent mathematical review.
+
+## Primary verification
+
+verify.py was run with /Users/will/Developer/obelisk/package/.venv/bin/python (NumPy 2.5.4); exit status 0. Results are in verification-results.json. Exact checks use fractions.Fraction, separately from numerical differentiation and the fixed-seed sampling simulation. All computations are synthetic.
+
+## Scope corrections made during development
+
+- The gain must act jointly on a contribution before aggregation. Separate gains on already split outputs cannot recover the hidden pair.
+- Recovering landing-pair weights at a declared resolution does not recover trace, the unknown state remainder, or unresolved azimuth.
+- J is an entrywise nonnegative joint table, not a positive-semidefinite quantum state.
+- Mutual information can include dependence imposed by geometric support. The support-aware comparison in section 9 separates that issue.
+- Relative entropy to the fitted reference is not numerically gain-invariant. The logarithmic kernel contrasts are.
+- The nullity count removes unoccupied bins and includes loops as odd cycles.
+- The higher-order result counts landing multiplicity, not many-body interaction order.
+- C-074 already contains zero log-square structure; C-075 already contains richer-observation recovery. The manuscript does not claim either as a first discovery.
+
+No empirical law, publication-level novelty, or formal proof-assistant certification is claimed.
