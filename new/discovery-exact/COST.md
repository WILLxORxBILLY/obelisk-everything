# Resource accounting

[Job ledger](ledger) · [Totals](bill.json) · [Timing samples](compare.log) · [Exact stationary law](evidence/study.json)

## Acquisition and deployment

Per million fresh warm trials, this controller saves **10,778.55 turns** relative to the [previous six-turn witness](../discovery-budget/BREAK.md) and spends **31.59 additional readings**. The optimal movement policy with the fewest readings averages 14.3913539906 combined operations. This is not an optimization of their sum.

The packed policy uses 1,826,264 bytes, up 202,656 bytes. The [image bill](evidence/pack.log) includes the signed decoder. Live handoff state occupies 12 bytes. The one-time full expansion before compression uses 64,258,956 bytes. The simulated bank and test device are separate. [Signed replay](evidence/signed.log) covers 17,733,600 chart and state combinations. The [packed test](evidence/physical.log) covers 18,662,400 presentations including symmetries and varied incoming signed orders. Removing the sign correction breaks 17,417,732 identifications. A 200,000-object continuous stream also passed.

On the AMD EPYC 9V45 with GCC 14.2 -O3 -march=native and the historical dispatcher, 20 alternating paired runs over the same 500,000 objects yielded medians of 41.675 ns for the old controller and 42.528 ns for this one. The ranges overlap. This times the dispatcher on prerecorded responses, excluding physical work. The new result establishes no CPU speedup.

## Preparation, attempts and proof

* The ten jobs on the primary successful path, including compilation and deployment, cost 329.400 CPU seconds. The initial relaxation used the most memory at 9,172,720 KiB child peak RSS. The final GMP certification job took 66.338 CPU seconds and peaked at 4,859,184 KiB.
* The wider pre-remote ledger, including exploratory searches, secondary theorems, figure and failed jobs, totals 839.495 CPU seconds. These are sums of measured child job charges. Jobs can overlap. Peak is largest individual child RSS. Eight nonzero exits include two stopped searches, early path or producer timing mistakes, the cold-field parsing error, a native scalar versus vector error, and a Lean reserved word. Successful reruns are recorded separately.
* Remote charges include the complete GitHub certificate replay and the supplementary rigidity replay. See the recorded total in bill.json. Python 3.12, Lean 4.15, GMP and the historical engines were already installed or built. The ledger prices research jobs in this pass. It excludes earlier sessions, reusable engine builds, author time, model inference, routine inspection, Git transport and prose editing. No assumed pricing of those resources is hidden in the physical objective.

Let T and R be physical seconds per turn and per reading. With the measured median dispatch difference, a rough net saving in seconds per object is

    0.01077855262548729 T − 0.00003158820875391449 R − 0.0000000008531.

For a positive saving divide the desired preparation bill by that saving. For example, at one millisecond for either physical operation and valuing one CPU second like one second of device time, the primary route amortizes after about 30.65 million objects and the wider search after about 78.12 million. This is an illustrative assumption. Actual acquisition latency, caching and parallelism determine deployment economics.
