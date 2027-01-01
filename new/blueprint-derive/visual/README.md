# Blueprint 25 · Derive the controller

[Open the offline atlas](index.html) · [Eight print plates](plates.pdf) · [Two-sided composition](composition.svg) · [Generated circuit](circuit.svg) · [Replay receipt](audit.log)

Start with the proposed observation, find a concrete pair that agrees on it, and require a distinction only if an admitted continuation exposes a difference. The atlas loads this run’s [ordered bank](../contract.json), [derived installation](../evidence/installation.json), [closure rounds](../evidence/atlas.json) and [generated gates](../generated/circuit.json). The standalone file needs no network or service.

| View | Try |
|---|---|
| [Install](installation.svg) | Select E or U. Step through the positive birth, separately authorized silent write and five turns. Test the twelve layouts under fixed and adaptive calibration. Alternative tests leave the commissioned bank unchanged. |
| [Collision](collision.svg) | Compare any two prefixes sharing a grade. A breadth-first search on pairs gives a shortest distinguishing suffix. The two deepest splits are ABC versus CBA and ADC versus CDA. If no forward suffix separates them, inspect their first different pop. |
| [Repair](repair.svg) | Select legality, signed prediction or rollback. Toggle positions 0 through 8. Each probe reads the letter or its absence. The first conflicting rows and the exact remaining conflicts update together. |
| [Closure](closure.svg) | Choose an observation horizon. Follow a pair split at that horizon. **Both slots** opens the [composition experiment](composition.svg). B and D both fail when issued first. Inserting each between A and B admits ABB and denies ADB. |
| [Parity](phase.svg) | Choose a legality class with two attained parities. The same remaining legal words can give different signed answers. Of the 60 legal classes, 25 split. |
| [Inverse](inverse.svg) | Choose a grade and local code. Use **Run circuit** to inspect all 47 outputs from the ten supplied control bits. Offer E from ABCD twice, then pop. All buttons use the generated Boolean gates. Incoming intervals explain and independently check the reverse answer. |
| [Choice](choice.svg) | Compare a multi-letter menu, a compulsory E if continuing, and termination. A world that receives no new request remains compatible with the algebra. No stop letter is introduced. |
| [Memory](capacity.svg) | Choose a terminal history and initial sign. Two independent late faults can put all 88 terminal demands over the same observable bank as 15 proper prefixes. The reader shows the packed control byte used in the service. |

## What the numbers count

A denied proposal is observable. For one-step service it leaves the machine unchanged. For testing a continuation or factor, denial is absorbing until a fresh test starts. The forward closure plots omit this sink when pricing reachable prefix states. The two-sided experiment includes the transform that denies everywhere. It records the outcome or denial of an entire fragment and does not time the first rejection.

For the history-position experiment, every conflicting pair yields the set of positions on which it differs. Remove supersets, since meeting a smaller set already meets its supersets. For prediction and rollback the surviving constraints agree exactly. Position 4 is mandatory. Each of the other twenty constraints is a pair. Among the eight remaining positions there is no independent triple, so at most two positions can be dropped. Each of the eight missing edges gives an optimum. Legality alone admits three five-probe solutions. This proof prices a declared probe menu. It does not supply historical access for free.

Only the current four guard bits and six rank bits feed the gate list. Neither the visible prefix nor a prior letter enters the inverse. The separate early sign bit packed at completion serves terminal repair. The reader offers all calls. Browser execution is a finite implementation using the generated circuit, with no authority over physical contacts and no self-issuance.

## Replay

From the study directory run the following after regenerating the compiler outputs.

~~~sh
python3 -B visual/build.py
python3 -B visual/check.py --browser
~~~

Use Node, Python, Playwright for Python and Chromium. To save browser screenshots add `--snapshots /path/to/scratch` to the second command. The [numerical checks](check.js) require only Python and Node when running `check.py` without browser flags against already built assets. They verify the complete cross-product of 512 masks and three target services, every same-grade pair, the three factor quotients on all 820 factors plus denial, and every valid circuit input against the incoming intervals and direct prefix edges. [Browser checks](check.py) exercise the controls and inspect the layout at eight widths. The PDF is a Chromium rendering of the eight main SVG plates. The two supplementary views have separate SVG files. Browser versions and fonts can change PDF bytes.
