# 23 · Does native composition entail the midpoint?

**No.** The result remains usable at its exposed ends. Reusing its actual constituents is a different test, and the ordinary composite can fail it.

The [native rule](../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs#L654-L680) joins matching active lines with distinct outer ends. Its line value retains the outer pair. The [evaluator](../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs#L1474-L1509) also takes any coordinates from the two outer ends. The separate proof evidence can mention the actual inputs.

## A smallest ambiguous binary join

In the unrestricted label-only line model take four distinct ports. Both joins are legal.

$$ E_{pq}E_{qr}=E_{pr}=E_{ps}E_{sr}. $$

Ask whether the first operand could take $E_{qr}$ on its right. It can on the first case and fails by port mismatch on the second. F16 leaves this answer free given just $E_{pr}$. Even the *operational behavior* of the first constituent has disappeared. For a legal binary join the intermediate label must differ from both outer labels, so ambiguity of its label requires four ports. This minimality concerns a known single binary join.

**Exactly what is missing?** For fixed outer ends let $J$ be the set of feasible junctions on the actual population. An accessible exterior reading $R$ restores the two original line values iff equal $R$ on this fibre implies equal junction. Necessity follows from reading the first line's second end. Sufficiency follows by forming the two lines from $p,q,r$. Hence $|J|$ distinct labels suffice and are necessary given the outer ends, with full access. This is a statement about values in the declared label model. It excludes other data of an occurrence. With a supplied actual junction and available reverse lines, even the old composition gives $E_{pr}E_{rq}=E_{pq}$ and $E_{qp}E_{pr}=E_{qr}$. Either original operand also identifies the junction. Seeing only the outer ends does not.

## The repeated-edge test without invalid joins

Fix a two-state update. At $E_{pq}$ append $E_{qr}$, and at $E_{pr}$ append $E_{rq}$. The same update rule always toggles the far end. Starting at $E_{pq}$ it gives

$$ E_{pq},\ E_{pr},\ E_{pq},\ E_{pr},\ E_{pq}. $$

Every actual left-fold join succeeds. The two- and four-step final values agree. Their midpoints $E_{pr}$ and $E_{pq}$ differ even under the single continuation appending $E_{rq}$. Thus [22](REPORT-22.md)'s midpoint does not follow from operational reuse of a line. The deterministic update is supplied for this countermodel. Its right operand depends on the exposed end. It mirrors the two-point orbit of one F18 turn. It is not an iteration of one fixed right line. Indeed attempting to form the standalone right block $E_{qr}E_{rq}$ is rejected as a collapsed line. Native line composition is partial, so a legal left fold need not supply its own regrouped halves.

The distinction here is the one in F14–F16. Substitution into a continuation that takes the composite is legitimate. A demand to return the actual interior interface is extra. It may already be satisfied by another incident expression on a restricted population. Neither a historical archive nor an obligation for that other expression to remain available follows from the binary operation alone.

[Native trials](persistence/JunctionCheck.obl) · [Value comparison](persistence/junction.py) · [Output](evidence/junction-check.txt). From the report directory with the pinned interpreter in B as in [CHECKS](CHECKS.md), run

```sh
(cd persistence && python3 ../native.py JunctionCheck.obl)
python3 persistence/junction.py
```

Both exited zero. Each of ten individually reversed judgments failed at its own index. Returned line equality was checked separately from the interpreter's full execution report. No conclusion about loss from that larger report is intended.
