# What was executed

[Argument](Proof.md) · [Interactive witness](index.html) · [Summary log](check.log) · [Audit script](audit.py)

## Scope of the claim

The earlier [contact calculation](../lifecycle-01a2915b/Contact.md) assumed a pure oriented crossing eigenvector. The [fusion filter](../lifecycle-01a2915b/Filter.md) specifies which pair survives in the worked example. The new question is whether the present participants can supply, use and restore a reference. The reply cycle, raw restoration, relative displacement and signed correlation use the finite comparison theory. The channel adds coherent real operations and an environment. The prohibition on a fixed imaginary orientation applies even to that stronger real model.

[Author register](../../../ArkenOS/qntm-oblsk/obelisk/STATUS.md) · [D7](../../../ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md) · [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) · [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) · [Language crosswalk](../language-crosswalk-29078/Language.md) · [v8 return contracts](../../obelisk-v8/SPEC.md#L100)

Execution and selection are open author questions. Ordered slots, access to the specified comparisons, ability to reuse generated profiles, and permission to reapply the local update are explicit assumptions. There is no controller providing the next move. The term language alone does not force a first contact or an infinite sequence of contacts. A silent positive-free comparison system provides no seed for the construction.

## From terms to checks

The executable used here is the [fundamental dictionary implementation](../fundamental-9d56c052/DICTIONARY.md) with the existing parser and cache specified by [env.sh](env.sh). The files are finite evaluations and verification unrollings in that dialect. The v8 bootstrap and the author register have different scope. No new syntax, scheduler or quantum runtime is being attributed to them.

| Program | Inputs | Check | Evidence |
|---|---|---|---|
| [Fusion](Fusion.obl) | Mixed ports 14,15,16,24 | Rank four, seed, blind pair, selector | [Values](Fusion.json) · [Lean](Fusion.lean) · [Certificate](Fusion.cert.json) |
| [Reference](Reference.obl) | Two anchored ports and one positive comparison | Derive the third profile, four updates, reply coverage and return | [Values](Reference.json) · [Lean](Reference.lean) · [Certificate](Reference.cert.json) |
| [Changes](Changes.obl) | Six coordinate bits and three comparisons on 24 cases | Four shared scalar products implement C | [Values](Changes.json) · [Lean](Changes.lean) · [Certificate](Changes.cert.json) |
| [Coupled](Coupled.obl) | Current encoded data label, witnessed edge and six coordinates on 48 cases | Same gate twice, including both possible routes | [Values](Coupled.json) · [Lean](Coupled.lean) · [Certificate](Coupled.cert.json) |
| [Relative](Relative.obl) | Four reply bits on all 16 pairs of reply classes | One scalar change, reversible re-encoding, two refutations | [Values](Relative.json) · [Lean](Relative.lean) · [Certificate](Relative.cert.json) |

The [boundary calculation](Boundary.md) also tests every permutation of the six labels, the six usable probes and both native minimizers. [Fusion log](native/fusion.log)

The compiler proves or refutes judgments on evaluated finite tables. In particular covers from a constant establishes constancy, which could also mean constant one. [Independent checks](audit.py) test the bits including exact zero mismatches, the generated profile coordinates, relative displacement, source hashes and certificate hashes. The expected columns are used only in comparisons. [Probe.lean](proof/Probe.lean) separately uses [actual dictionary operations](../fundamental-9d56c052/lean/ForceDictionary.lean#L218) and [frozen Bq](../../obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean#L123). [Axiom output](proof/probe.log). It checks the finite recurrence and bridge and an abstract symmetry obstruction. Channel uniqueness, the general cost arguments and the physical interpretation remain mathematical arguments in the text.

## Obelisk computation

- [Canon and closed-route queries](canon.sh) include [phase reference](proof/canon-phase_reference.log) and [fusion boundary](proof/canon-fusion_boundary.log). A missing string is not a proof of absence.
- [Pinned predecessor replays](proof/replays) compare expected digest and result values in [replay.py](replay.py). [Native launcher](native/launch.py) stores each new request, result, digest-checked request and replay receipt. The [audit](proof/audit.log) compares them. All execution is from the study directory except read-only guide queries.
- [Selector](native/attack.py) generates the global clauses directly from the crossings. The full SAT computation returns one assignment. A [combined force request](proof/diagnostic/unique.request.json) exceeded the work budget. The two unit clauses fix I and III. The remaining requirements involve disjoint pairs I–IV and III–II. For each, one implication from the fixed value suffices, since the reverse implication into that fixed value is redundant. Each component and its contrary were run through force_compile, force_graph and phase_fold. [Results](native/attack.log)
- [Comparison and finite memory](native/control.py) and [relative memory](native/relative.py) use Core plus Local core_compile. The relative check compares partitions, independent of class numbering. [Cost search](native/costs.py) and [orbit exhaustion](native/exhaust.py) are separate enumerations. [Scalar rank](proof/rank.log) is binary elimination over the specified 24 rows.
- [Channel tests](native/channel.py) · [Covariance and autonomous preparation](native/covariance.py) · [Exact results](native/covariance.log) · [Quadrature discriminator](native/orientation.py). Native quantum calculations use supplied rational matrices derived in the argument. The 1,024 matrix-unit checks run in Python with exact fractions. The detector that supplies an independent imaginary orientation appears only in the discriminator.
- [Interactive test](test.cjs) exercises the actual embedded script under Node using a small document stub. This verifies the data and controls, without a browser rendering test.

## Reproduce on this workspace

Run the following from this study with the existing binaries and cached Lean modules. The script regenerates study-local outputs. It needs no build of any frozen repository.

```sh
bash verify.sh >check.log
```

[Reproduction script](verify.sh) · [Local tool schema](proof/local.schema) · [Side study protocol](../SIDE_STUDY_PROTOCOL.md)
