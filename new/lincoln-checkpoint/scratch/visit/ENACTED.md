# F22 with F9: where it stands, and a trace made of real acts

Agent-written, Dec 26, 2026. Corrected after an audit (`audit9/AUDIT9.md`).

## Where F22's open question (O22.1) stands

- **Strong reading** ("the comparison algebra itself forces such an enactment, with no additional law"): **no.** D6; blueprint section 07, "Strong reading"; the Query Enactment Theorem: "Static necessity fails."
- **Weak reading** (some law, some trace, for each query): **yes, and the collection had this before today.** Blueprint section 07 (a stored table). `enactment-3e80/Proof.md`. The Query Enactment Theorem: "Weak realization is possible, simultaneously for all queries in an XOR-closed space, by one supplied law", for F4 and F9, with exact smallest costs. It says that it answers "the two readings of [O22.1]". Only excerpts are here (`obelisk-paper-discovery-20261220/works.csv` line 8879; `obelisk-results-20261220/passages.csv` lines 7767 to 7769). The study was at `obelisk-v6-wt/lowrank-three-reduction/query-enactment/` on the author's computer.
- **What stays open:** which law holds (A1, A2).
- **Under decisions 1 to 4** the law is "every positive pair performs". From a start with one thing of every meaning, "more than half" then answers yes for everything except nothing, from the first round on. Reason: all meanings but nothing stay equal in number and grow, and nothing never grows. [Computer: one to three pairs. Hand argument: all sizes] So the forced process does not enact a chosen query there. From random starts on two pairs, none of 150 kept its own mixed answers for 7 rounds; on one pair 18 of 150 did.

## The trace made of real acts

**Setting.** This is a formulation (F12): the acts, the stop and the view are supplied. Start: one thing of every meaning, nothing included. For each thing z whose answer should be yes, z turns once each start thing that it is other to (F18), and the results are kept (decision 2). Then everything stops. View: is y other to more than half of what is present?

**N1.** At the start every y except nothing is a tie. [Lean: `tie`]
**N2.** Such a batch by z tips the balance for z, and for no other y except nothing, which always says no. [Lean: `added_self`, `added_other`]
**N3.** So for every query of F4 and F9 without the constant there are such acts, after which the view gives the query's answer for every y. [Lean, any number of pairs: `every_query_is_enacted`]
**N4.** Whole batches add up. [Lean: `both`] Single acts do not: "a turns b" remembers a and b, "a turns c" remembers a and c, and both together remember only a.

**Limits**
- **It does not follow from the decisions.** Choosing who acts is a priority (against decision 3). "Only start things are turned", as a law, reads history (against decision 4: "Selection reads the present state only"). The first version cited decision 4 for the view. That was wrong: it is about which acts are performed.
- The acts are the query itself, worked out on every start thing.
- It must stop. If the full law runs one more round, everything says yes.
- Asking must leave nothing behind. If y's asking is a real act that is kept, a "no" becomes a "yes" next time (585 of 585 tries).
- The nonlinear step is in the view.
- Far fewer acts can do. A plain reading needs one act. [Lean, by the auditor]

**Not found in the collection:** the "more than half" view, N3 in this form.
