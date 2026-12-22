# Foundational paper outline

For Paper B, which is the earliest paper that could carry the program’s empirical weight. Paper D can reuse sections 1 and 2 without the results.

1. **Question.** Which collective variables of county population change remain predictive on later census years, and does a short hydrodynamic closure hold them?
2. **Relation to prior work.** Gauge and field language from this conversation, one paragraph, marked as motivation rather than method. The method lineage is sociohydrodynamics, spatial statistics, and forecast evaluation. Cite the 2025 PNAS paper for the closure tradition and state how the cutoff differs.
3. **Data.** Sources, county harmonization, what was excluded, timestamps.
4. **Representations.** Density, flux, kernel or adjacency, the closure’s parameters. State the structural constraints that are enforced exactly.
5. **Estimators.** Training window. Confirmation that the later window is untouched. Baselines.
6. **Scores.** Proper scores and the pre-registered error. Calibration. Sensitivity to \(\ell\) and to the cutoff year.
7. **Results.** Including negative ones. If hysteresis is discussed, separate simulation from identification in the data.
8. **What was not shown.** No gauge invariance, no universal law, no claim about individual motives.
9. **Reproducibility.** Code, crosswalk, seeds, hashes of inputs. A pointer to this archive for the intellectual origin, not as evidence.

The minimal mathematical content is the continuity equation, the closure, and the definition of the score. Anything else is an appendix or a different paper.
