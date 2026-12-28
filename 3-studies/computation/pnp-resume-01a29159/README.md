# HC₄ · 12 inputs · 9 gates · Cycle 18 handoff

The exported Gemini exchange reports elimination of all 14 injective profiles. The local Lean source checks a different statement. I preserved the original and repaired a copy. Run `bash check.sh` here for the proof declarations and the isolation test under Lean 4.36.0.

[FilterOnly.lean](FilterOnly.lean) contains the original final theorem, its list, filters and sum definition alone. Its successful compilation independent of the other 14 theorems is the decisive scope test. The last filter rejects (0,[3]) and (0,[1]) explicitly. [Cycle 17](../pnp-cycle17/HC4D0Cycle17.lean#L1399) likewise rejects its last two cases by name. The list computation is correct. It cannot certify that a circuit computing the target must satisfy those filters.

The [local copy](HC4D0Cycle18.lean) preserves theorem propositions. The repairs distribute multiplication before integer arithmetic, simplify the phase cases, remove redundant unfolding and solved-goal tactics, normalize the four filters in the induction, raise a local heartbeat limit and mark an unused hypothesis. The historical comments are inherited claims. Read theorem types for scope.

Two examples of missing implications follow. The wire count bounds a finite set of masks. An application still needs the lower bound on distinct masks realized by a hypothetical circuit. The kernel contradiction accepts a linear map, witnesses of surjectivity and 32 distinct kernel elements. The proof must construct these from that circuit in the applicable case. The final theorem supplies neither application.

The [extracted JSON](gemini-reported.json) contains eight reported results. It is a transcript excerpt. Its bytes and those of the original local Lean file differ from the hashes advertised in the export. The named final Python verifier was absent from the workspace and Downloads search. Its claimed run has not been reproduced.

Priority for continuation is a statement quantifying over actual SinkTwo.Dag 12 9 objects satisfying the target and injectivity hypotheses. Derive exhaustion and each exclusion from those assumptions. Keep d=1,2 separate. A proof for this fixed gate budget would still leave the asymptotic question open.
