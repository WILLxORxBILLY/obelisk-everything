@@ -497,3 +497,7 @@
 
-The proofs are by hand. Accompanying verification and review files record exact finite checks, numerical probes, counterexamples to weaker access assumptions, and a focused independent review. They are not Lean proofs or empirical validation. Their scope is recorded separately.
+The proofs are by hand. The primary verification passed 100 exact reconstruction and finite-probe cases; all 1,023 nonempty supports on four bins for the rank formula; 60 exact gain-invariance cases; 126 partition identities; 54 coarsening cases; and 1,199 lower-moment equalities in the parity examples. Numerical derivatives agreed within 1.38 × 10⁻¹¹.
+
+A fixed-seed simulation used 80,000 independent batches of 32 paired events. From aggregate batch totals, the true shares (0.4, 0.1, 0.1, 0.4) were estimated as (0.39993, 0.10006, 0.09977, 0.40024). This is a check of the stated sampling model, not empirical evidence about a natural system or an optimal sample-cost result.
+
+One independent reviewer read the full manuscript and reported no decisive mathematical error in an interim message. It correctly singled out pre-aggregation access as essential. The reviewer produced a separate exact-check script, but its session ended at a usage limit before a final review report. The primary investigator ran that script separately; see REVIEW-STATUS.md for the final execution status. This is a preliminary independent review, not completed certification. No Lean proof or empirical validation is claimed.
