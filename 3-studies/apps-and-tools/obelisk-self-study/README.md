# Obelisk examines its own search

13 December 2026 · Obelisk Local 1.3.0 · [Reproduce](check.sh) · [Results](results.json) · [Tool requests and replies](evidence.json) · [Lean](Continuations.lean)

**Question.** When can Obelisk safely forget how a partial search arrived at its current position? I used its own exact probe selector as the search, its own recovery test to evaluate every state on four finite examples, and its memory and composition tools to compare continuations. The experiment leaves the installed package unchanged.

The [installed search](../obelisk-local/src/obelisk_local/recovery.py) minimizes the number of probes needed to separate every pair of rows sharing a record but requiring different answers. Its subset transform allocates 2^p entries for p candidates. The public limit is 12 probes. A proposed set can be checked directly by adding its readings to the records. Finding a smallest set can be much harder.

## A collision inside the search

Use four probes in order ¬x, x, ¬y, y. Require at least one probe per variable and at least one from each of {¬x, y} and {x, ¬y}. Each requirement becomes two rows sharing a record with different targets. Exactly the listed probes separate those two rows.

| Selected so far | Number selected | Requirements still open | Add ¬y |
|---|---:|---:|---|
| ¬x | 1 | 2 | Success |
| x | 1 | 2 | Failure |

The two counts lose information needed later. Obelisk found the continuation itself. The memory witness adds probe 2 and the composition witness takes union with mask 4. Each leads from masks 1 and 2 to 5 and 6. Two probes suffice for the task, with two optimal choices. Distinguishing future behavior is a different task. It takes ten states for these 16 possible selections. Given just the two counts, the biggest ambiguity needs two additional bits if freely encoded, or three additional readings if restricted to individual unmet-requirement flags.

For a direct replay use `../obelisk-local/obelisk run < memory.json` from this directory. For Claude use the `input` in [memory.json](memory.json) with the tool named in the file. [Other requests](evidence.json) include recovery, composition and two finite Lean checks.

## Exactly what can be forgotten

For each conflicting pair, form the set of probes distinguishing it. Remove duplicate sets and strict supersets. Call the remaining family E. A selection S succeeds precisely when it intersects every member. The update is set union. The retained record is the set of members of E still disjoint from S.

**Two selections have identical success behavior under every future addition if and only if these retained records agree.** Agreement is sufficient since adding probes only removes requirements from the record. For necessity, suppose one selection hits A in E and the other misses it. Add every probe outside A. This hits every other member because none is contained in A. The differing answer on A now decides success. The same record also determines how any two selections compose, by intersecting their lists of unresolved requirements.

[Continuations.lean](Continuations.lean) proves the equivalence for an irredundant family and an independent-pair lower bound. A finite family can be made irredundant by deleting the supersets above. The additional Lean batch checks the failed count record and successful full record on the example. The surrounding Python encoding, benchmark and SAT reduction are separate from these proofs.

| Search | Raw selections | Minimum reusable states under arbitrary additions |
|---|---:|---:|
| One equivalence | 16 | 10 |
| Two independent equivalences | 256 | 100 |
| Four independent pairs of alternatives | 256 | 16 |
| Eight individually required probes | 256 | 256 |

The last case is easy to solve. This illustrates why exponential state count for a universal memory alone implies no general time lower bound. One current state may take only a few bits to store.

## A search improvement and a negative control

[run.py](run.py) implements an experimental dynamic program outside the server. At every position it considers taking or skipping the next probe. Drop a state if an unmet requirement has no remaining probe. For each surviving record retain only the cheapest cost, sum the counts on ties and retain the lowest numerical mask on ties. Equal records allow exactly the same suffixes. A more expensive prefix can never win, and distinct tied prefixes lead to distinct full masks. With k requirements crossing a cut there are at most 2^k live records there. Requirements entirely behind the cut must be satisfied, and those wholly ahead have never been hit.

For 12 independent equivalences xᵢ ↔ yᵢ there are 24 variables, 48 probes and 4,096 optimal solutions of size 24. Processing all x variables first and then all y variables required a peak of 708,588 live states and 2,657,200 expansions. Grouping independent components reduced these to **4 and 120**. These are counts for two orders of the prototype, without any timing inference. The packaged solver was used to cross-check instances through 12 probes. The 48-probe experiment ran only in the prototype and also agrees with the product formula.

A greedy rule that picked the next probe to minimize the number of crossing requirements also did well here. [Before scoring](plan.md) I specified a second test with 128 seeded six-variable formulas. Peak states improved on 55, tied on 5 and worsened on 68. Average peak grew from 59.34 to 63.23. Mean expansions grew from 266.02 to 293.07. The baseline won on this sample.

**A narrower safe rule.** Group probes connected through shared minimal requirements, keeping their relative order within each component. At any cut the set of reachable live records is a Cartesian product of the component records at their respective local cuts. Each factor has at least one live record when there is no empty requirement. While processing a component consecutively, all other factors have size one. Thus its peak and the sum of input states expanded at each step can only decrease or stay equal. An empty requirement terminates immediately. This argument excludes preprocessing and wall time. In a follow-up on all 1,024 simple graphs on five named probes, grouping reduced peak on 40 and expansions on 192, with no regressions. It tied on all 128 prior formulas.

## Where even the best fixed order meets a barrier

Take 2m primary probes and introduce one auxiliary probe for every unordered primary pair. Connect each auxiliary to its two endpoints. Each edge requires selecting at least one endpoint. Consider any fixed probe order just after half the primaries have appeared. Match past primaries bijectively to future primaries. On each matched two-edge path, choose the unique edge crossing the cut. Its past endpoint is Lᵢ and its future endpoint is Rᵢ.

These disjoint paths have no cross edges between their selected vertices. Past endpoints are independent. Select all other past probes and any subset of the Lᵢ. Each such prefix has a successful completion. Selecting every future probe except Rⱼ reads exactly whether Lⱼ was chosen. Hence any exact fixed-order representation retaining the result of every suffix needs at least 2^m distinct live records at that cut. The construction uses m(2m+1) probes. This is superpolynomial in probe count, with exponent proportional to its square root. The [Lean read_bit lemma](Continuations.lean) formalizes the separating test given these crossing edges. The graph construction and counting argument are given here. Enumerating all 384 balanced cuts for m=2 gave a minimum of four distinct nonzero suffix rows and a maximum of twelve.

This barrier concerns one fixed-order approach preserving all suffix decisions. It leaves adaptive algorithms, algebraic methods, and searches needing only one optimum open.

## The P versus NP connection

For a CNF formula on n variables create two probes per variable, one per literal. Require one from each variable pair and one from each clause. A separating selection of at most n probes chooses exactly one literal per variable and satisfies every clause. Conversely a satisfying assignment gives exactly such a selection. This is a polynomial construction for the unbounded problem. A proposed selection can be verified in polynomial time. A general polynomial-time exact minimum selector would therefore decide SAT in polynomial time. The fixed input caps mean the installed endpoint cannot establish that asymptotic result. [Clay Mathematics Institute](https://www.claymath.org/millennium/p-vs-np/) lists the general question as open.

I checked the shipped selector and prototype against truth-table counts on 256 subsets of the eight nonempty, non-tautological canonical clauses on two variables, 64 seeded six-variable formulas, and the 128 new six-variable formulas. The respective SAT counts were 95, 53 and 105. All 448 agreed. The prototype was also compared on 250 random relations and the graph suite for minimum, optimal multiplicity and first mask. Timing samples in [results.json](results.json) include extra outputs from the installed implementation and are not a matched end-to-end speed claim. The prototype still has exponential worst-case behavior.

## The package as data

Feeding the [184-job ledger](../obelisk-local/docs/studies.tsv) into recovery showed that 30 of 102 method names are ambiguous about source job identity. The largest group needs 16 extra symbols, or four fixed-width bits. Seven names also contain both zero and nonzero process exits on the tested examples. These observations concern a frozen sample. They do not predict the outcome on new data.

## Reproduction

Keep this folder beside the installed `obelisk-local` directory. Run `./check.sh` with the local Lean 4.36.0 toolchain. It checks the standalone Lean lemmas and runs the finite experiments. The script uses the local isolated launcher for the primary requests and trusted, in-process calls to the installed library for bulk synthetic inputs. The generated fixtures are local, no hosted model is called, and the prototype is outside MCP. The [results](results.json) include exact counts, seeds in the [script](run.py), timing samples and the input ledger digest. Timing varies by machine.
