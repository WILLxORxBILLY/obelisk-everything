# 42 supplement · What a controller can save at admission

[Main theorem](../REPORT-42.md) · [Exact standalone check](audit-08892ff3.py) · [Panels and counts](audit-08892ff3.log) · [Source archive](obelisk-common-08892ff3.zip)

Use the same marked pair, mandatory boundary, fixed orientation references and frozen actual residents throughout calibration. Require admission of E and U, the correct bank decision and rejection of every other unordered reduced support. The menu has 27 direct questions about the eight specified values and six cross comparisons. Charge scalar questions in the admission decision after the vector construction. The threshold and the known effective mark are separate. Grant no additional values to the decision. There is no access to later packets before this decision.

**Exact result.** The same construction minimizes both individual successful paths simultaneously. The upper bounds hold on failures too, according to the branch selected by the first response.

| Required observation | Fixed | Adaptive E | Adaptive U | Adaptive worst |
|---|---:|---:|---:|---:|
| SC must be observed | 19 | 17 | 16 | 17 |
| Any identifying panel | 18 | 17 | 15 | 17 |

All entries include the outside panel. In the second row SC remains available. The fixed native program in the archive uses the first row's 19. The adaptive result is an observation tariff with a controller able to issue the required next question. It gives no automatic reduction in native updates.

**Proof.** Consider first one target and one wrong alternative. Their difference support on this menu must be hit along the accepting path. Otherwise all of the observed replies agree and the policy issues exactly the same subsequent questions by induction. This lower bound applies to every accepting path, including an issuer using information in the order of its own prior questions. Take the union of the two target constraint lists for a fixed panel. Include the rival true target for each bank. Force SC if required by adding the singleton constraint. Conversely any panel hitting all such differences suffices. The permitted adaptive construction can stop as soon as a measured value contradicts the target on the chosen branch.

The six outside tests are individually compulsory even on a single target path. For each bit there is a transformed set with that one bit flipped and **every** internal answer unchanged. Independently enumerate the 720 maps by extending the marked pair to an ordered basis, trying every independent next image preserving its earlier pairings. Compute the six cross tests on the actual transformed sets. Exactly one map passes and all six singleton differences occur for both targets.

For the internal price take the 22,437 signatures in the complete census. Reconstruct every signature afresh from the printed representative. Reduce the difference constraints by inclusion. To get a lower bound compatible with all six compulsory outside readings, keep only constraints witnessed by a representative that can be moved through the 720 maps to agree with the correct outside answers. Such a move preserves its wrong internal answers. Every retained constraint is therefore a true indistinguishability obstruction for the joint decision. Their optima in the free E and U cases are 11 and 9 respectively. With compulsory SC they are 11 and 10. Using the joint list gives 12 free and 13 with compulsory SC. The results log lists the matching internal panels on the **full** census.

The audit branches by inclusion or exclusion of a most frequent coordinate. Including it resolves every row containing it at unit cost. Excluding it removes that coordinate from every row. An empty row is impossible. An empty family costs zero. These disjoint cases prove the recurrence by induction, independently of the row-branching procedure in the main report.

Finally the adaptive panels with SC first have the same cost as the individual compulsory lower bounds. For the free controller, LY is a common splitter, because the third digit of the two 13-bit codes differs. The audit finds an optimal panel containing LY on each branch. Thus both individual free lower bounds are attained in a single policy. This also proves that no different first question can improve the worst case within this menu. ∎

**Joint consequence with a compulsory admission barrier.** Retain the four independently switching call epochs of Report 42. Charge each inspected epoch one extra local bank reading, separate from the baseline numerical and return tests, and allow no earlier observation of future switches. The genuine E success then costs at least $17+3=20$ and the genuine U success at least $16+2=18$ in the SC service. These lower bounds hold on the same accepting histories. The calibration lower bound is forced before the first payload call and the singleton switches can occur after any correct admission prefix. SC first followed by the stated conditional inspections attains both. In the free variant the prices are 20 and 17. Without a selectable controller the stated fixed native design spends 19 plus 3 in the SC service. This is a cut-specific evidence count, excluding the already specified baseline actions, order checks, threshold hardware and the actions needed to generate each observation.

Run the checker with Python 3.11 or later, g++ and the published ZIP. It validates the archive digest and reuses its single C++ incidence enumeration. The rest of the proof, including generation of the group, signature check, alignment and include/exclude calculation, is independent of the archive's decision software.

~~~bash
python3 -B audit-08892ff3.py obelisk-common-08892ff3.zip | cmp - audit-08892ff3.log
~~~
