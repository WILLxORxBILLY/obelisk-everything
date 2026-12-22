# Results: the margin, a bridge for the opposition questions (tracker #196)

Agent-written 2026-11-12 by the Claude Code session `58aa4fb9` (a worker session; not lead), which did the search, the derivation and the test. *Reviewed since, with the second pass (`review.md`); this line first said the page was not independently reviewed.* Nothing here is adopted. The opposing cast and the response to threat are agent constructions; Will's statements they are meant to serve are in the ledger row `dec-20261110-12-gemini-thread-his-statements`, as statements and not rulings.

**Read the second pass first: `RESULTS-2.md` beside this file.** It tests the limits listed at the end of this page, corrects the uses of sources below (marked in place), and overturns one thing this page argued: on the theory's own cone lattice, lasting damage comes from the cells that carry the most, not from the shakiest ones.

**On whose word.** Will, to that session, 2026-11-12: "okay you should do a breakthrough by finding the bridge for these questions in maths and physics and also behavioral and social sciences perhaps. do a breakthrough." (ledger row `dec-20261112-58aa4fb9-find-the-bridge`). "These questions" are the three the session had put to him in deliberation: what makes ground shaky; what decides whether a contest ends, persists or recurs; and why defenders show up where return is falling.

## Findings first

1. **"Shaky ground" has an exact meaning in the theory's own memory example.** In the worked example of C-049 (one hardening patch, one place that answers what comes back), with the slope of the place's answer left free, a lit patch has a single number, here called its **margin**:

       m = k (γ − 1)² / 4 − λ

   where γ is the slope of the place's answer at zero, k the patch's intake rate and λ its loss rate. Lit states exist exactly when m ≥ 0, given γ > 1 (the Lean statement assumes it; *added after the independent check*); this is C-051 item 7's threshold rearranged. The record's own example (γ = 3, k = 1, λ = 3/4) has m = 1/4.
2. **Opposition below the margin buys nothing; above it, an attack held long enough wins for good.** If an opposing cast enters as an added loss rate a on the patch, the patch has a lit state under attack exactly when a ≤ m. Tested: a sustained attack at 0.9 m, held for 50, 200 or 800 time units, is undone to within 3e-12 once it stops. The least intensity that tips the patch for good is within about 1 per cent of m at every setting tried (1.0100 at the smallest margin) (the small excess is the finite length of the attack).
3. **The same number sets how the patch behaves when nobody is attacking it.** Near m = 0 the rate at which the patch recovers from a disturbance is 0.62 √m (flat to 3 per cent across a 36-fold range of m), and the shift of its lit state per unit of small steady push is exactly (1/(2√m) + ρ)/(γ + λ) when k = 1, which grows without bound as m falls. A shaky patch is slow to recover and moves a lot for a little. This is the fold bifurcation's critical slowing down, in the theory's own variables.
4. **Wiping the structure does not tip a patch; outlasting the place does.** Not predicted. For m ≥ 0.06 no sudden drop in the patch's share, even to zero, tips it: the place is still sending and rebuilds it. Only very near the fold does a sudden drop work (least drop about 3.2 √m for m below 0.02). To tip a patch, opposition has to hold it down until the place's own sending has fallen.
5. **There is a best intensity, a few times the margin.** Not predicted. The least total effort (intensity times time) that tips for good rises with the margin (2.0, 5.1, 12.9, 22.4, 46.3, 78.1 for m = 0.06, 0.25, 0.81, 1.5, 3.25, 5.5) and is reached at two to ten times the margin. Barely above the margin wastes effort in a long stall; a hundred times the margin wastes it too (1.5 to 20 times the least, more the larger the margin), because the place's sending cannot be made to fall faster than its own rate.
6. **A place that answers a shortfall, with an expectation that adapts, defends and is then outworked** (hypothesis; not from any record). If the place adds to its answer in proportion to how far what comes back has fallen below what it has come to expect, then under an attack at 1.4 m it sends more than before the attack (1.56 to 1.63 against 1.50), where the record's rule has it sending less from the first moment. The patch then holds about 8 and 27 times longer (tipping at 156 and 560 against 20, for adaptation times 5 and 20) and comes back from timed attacks of 160, the longest tried, where under the record's rule it comes back from 20 and is lost at 40. When the expectation has adapted, the extra sending is gone and the patch tips; with adaptation time 80, or with the response three times as strong, it had not tipped by time 600. Unattacked, the lit state is still a resting state with the added term, but return to it after a small knock is much slower (off by 7e-8 to 5e-5 at t > 200, against 1e-15 without the term).

## What this bridges

Will's three statements of 2026-11-12, read through the margin:

| His statement | In the model | Established work it meets |
|---|---|---|
| Opposition pulls on threads on shaky ground first and contests outward from the weak spots | Effort lasts only where a < m fails, so it goes to the smallest margin; a patch at the edge of built ground has the least support and the smallest margin | Fold bifurcations and critical slowing down (Kuehn 2011; Scheffer et al. 2009; Dakos et al. 2012). Switching a bistable monotone system with a pulse (Sootla, Mauroy, Goncalves 2016; *corrected 2026-11-12, SOURCES.md: that paper proves the set of switching pulses is order-convex with a monotone boundary and states no threshold. Corrected again after the full-text reading (SOURCES-2.md): the earlier paper it extends, Sootla, Oyarzún, Angeli, Stan (arXiv:1409.6150), gives, in its Proposition 2, a pulse strength below which no duration switches a monotone bistable system, at the forced system's bifurcation, where the existence of that strength is taken as given; that this arXiv version carries the Automatica 2016 paper rests on a catalogue record and was not checked. That supports finding 2 for monotone systems, given that such a threshold exists*). Weakest-link conflict (Clark, Konrad 2007). Fracture starting at flaws (Griffith 1921) |
| Defenders contest that ground; it becomes the high-temperature point | The same patch is where a unit of building effort changes the outcome most; shift per unit push and the size of fluctuations both grow as 1/√m | In a tug-of-war, equilibrium "contest effort concentrates on at most two adjacent states of the game, the 'tipping states'" (Konrad, Kovenock 2006, abstract). Variance rising before a transition (Kuehn 2011, part two) |
| No white flags: the lower-energy side is outworked and both move on | Once a patch is carried clear of its tipping point it holds itself (memory), so further effort there is worth nothing to either side; finding 4 says the contest is one of outlasting, finding 6 that the defence fades as expectation adapts | *Corrected 2026-11-12 (SOURCES.md).* In the tug-of-war both sides' effort is exactly zero away from the tipping states (Konrad, Kovenock, Proposition 1); in weakest-link conflict defenders with some probability "surrender without expending effort" (Clark, Konrad 2007, abstract). Harris and Vickers (abstract) say only that effort is highest at near-parity. Agastya and McAfee was misused here: in one of its equilibria effort on both sides rises as one nears defeat, and in the other neither side puts in effort across the middle positions, not near defeat (SOURCES-2.md, read in full). The nearest social-science statement is Meyer and Staggenborg's Proposition 7, that a side without victories over many years declines (SOURCES-2.md, from an OCR of a scan). The spiral of silence (Noelle-Neumann 1974) was not opened |

And the three endings of a contest:

| Ending | Condition | Established work it meets |
|---|---|---|
| Settles | one side can carry the patch past its tipping point, and the patch has memory on the far side | C-049, C-065 here |
| Persists | neither side can; with a limited total to spend, a front between two states stops and stays | Wave-pinning: a bistable front stalls when a conserved pool is used up (Mori, Jilkine, Edelstein-Keshet 2008 and 2010). *Narrower than used here (SOURCES.md): one chemical pool and no opposing sides; "neither side can carry it" is this record's own reading. The lasting dark stretch found in the second pass has no conserved pool and is a different mechanism (pinning on a lattice).* |
| Recurs | one side can carry it but the far side does not hold itself | The package's Part 3 cycle (`records/runs/20261112-boundary-cone-intake/RESULTS.md`): its structure has no memory |

The response to threat rather than to return:

| Claim | Established work it meets |
|---|---|
| Activity rises when what comes back falls short of what was expected | *Corrected after the full-text reading (`SOURCES-2.md`): Miller and Krosnick 2004 is weak support. Contributions came from 6, 11 and 10 people (control, threat, opportunity) out of 7,678 letters presumed delivered; the threat effect on contributions is marginal (one-tailed p < .10) and opportunity's raw rate nearly equal; postcards were 28, 23 and 39, with opportunity's effect marginal; the authors attribute the split to how effective each action seemed. Read from the author's own copy.* Losses weighing more than gains (Kahneman, Tversky 1979). Countermovements in interaction with movements (Meyer, Staggenborg 1996), who write that "both threats and opportunities can mobilize activism" (p. 1645, from an OCR of a scan) |
| The response is to the change against an adapted level, not to the level | *Corrected after the full-text reading (`SOURCES-2.md`):* the rule tested in finding 6 answers a difference from an adapting expectation, which is exact adaptation, not fold-change detection. Fold-change detection is a response to a ratio, and Shoval et al. 2010 (main text read in full; supplementary information not read) show that linear integral feedback in its usual form, which adapts exactly to a difference, lacks it. The fold-change works (Goentoro et al. 2009; Shoval et al. 2010) apply only if the rule is changed to a ratio |

## What is new here and what is not

Nothing in the mathematics is new. Folds, critical slowing down, pulse-switching of bistable monotone systems and tipping states in contests are established. *Added 2026-11-12 after the source readings (`SOURCES.md`, `SOURCES-2.md`): findings 2 and 5 are a known shape of result under other names. The margin is analogous to what the nerve literature calls the rheobase, the intensity below which no duration of stimulus works (different in kind; see `RESULTS-2.md`). For a fold crossed briefly, Ritchie, Karabacak and Sieber (arXiv:1709.02645) give an inverse-square law between how far the forcing exceeds the threshold and how long it stays above; that law is for a slow smooth rise just past a fold with small excess, not for a held attack, and it does not give the least effort found here. Finding 4 was not found in any source.* What this record adds is the identification: that the theory's existing memory example already contains a quantity with these properties, with a closed form; that Will's three statements are what effort does when it follows that quantity; and two facts about the example found by testing (findings 4 and 5). No search was made for the closed form elsewhere. *Qualified 2026-11-12 after review: for one patch, and under the session's hypothesis that effort follows what it changes most, effort that follows the margin behaves as his three statements describe. On the cone lattice with sharp casting this fails for the first of them, and it is only compatible with it under one loss encoding in a narrow band (`RESULTS-2.md`, findings 5 to 7). His statements are recorded as statements, not as what the model does.*

## What it would take to be wrong, in records

- Ground that is attacked should be ground that was already slow to recover from disturbances and swinging widely beforehand, not merely new ground and not the most prominent ground.
- When a claim comes under attack, its defenders' activity should rise at first (finding 6) and fall later without the attack having stopped. Under the record's present rule it falls from the start.
- A contest should end with both sides' activity on it falling together, with no concession, and the outcome should then hold without further effort from the winner. *Added 2026-11-12 (SOURCES.md): the political-science evidence found does not back this as stated. Riker's two principles (when one side has an advantage on an issue the other ignores it; when neither has, both seek new issues) are reported as mostly rejected by later work, which finds opposing candidates engaging on the same issues more than expected, and more so in competitive races. That is evidence for both sides meeting on contested ground, and against a clean joint exit.*
- Attacks far harder than needed should not end contests faster in proportion (finding 5).

Each of these needs a measure of a patch's state over time, which the theory does not yet have.

## What this does not establish

- One patch and one place. Nothing here is about the cone, about many patches, or about where on the surface margins are small. The session's remark that edges of built ground have small margins is an argument, not a result.
- The opposing cast as an added loss rate is one encoding. Erosion in proportion to hardness times opposing light, as here, is the package's form; others were not tried.
- Finding 6 is a hypothesis with one functional form and five settings.
- Nothing is proved in Lean. Findings 1 and 2 follow from the quadratic for the resting states and should be provable from C-051 item 7 and C-063; that was not attempted. *Overtaken 2026-11-12: the resting-state halves of findings 1 and 2 are now proved in `Obelisk/MarginFacts.lean` (`RESULTS-2.md` finding 1); the dynamics under attack are still not proved.*
- The allocation rule (effort goes where it changes the outcome most) is a law of motion. It is not put forward for choice; it is a hypothesis with the tests above.
- The mapping to the social sciences is by abstract and standing reputation, not by a reading of the works. *Overtaken 2026-11-12: most of the works were then read in full or in the parts named (`SOURCES-2.md`).*

## Sources, and how far each was checked

Checked means: found in OpenAlex or on arXiv through the Emergent Mind index on 2026-11-12, and, where an abstract is quoted or paraphrased above, the abstract was read there. No full text was opened.

*Note added 2026-11-12: this list records how far the first pass itself checked each source, and is kept as it was. How far each source has now been read, and what it establishes, is in `SOURCES.md` and, superseding it where they differ, `SOURCES-2.md`. Where an entry below says "existence checked", "abstract read" or "not checked", that is the first pass's standing, not the current one.*

- Kuehn, C. (2011). A mathematical framework for critical transitions: bifurcations, fast-slow systems and stochastic dynamics; and: normal forms, variance and applications. arXiv:1101.2899, arXiv:1101.2908. Abstract of the second read.
- Scheffer, M. et al. (2009). Early-warning signals for critical transitions. Nature. doi:10.1038/nature08227. Existence checked.
- Dakos, V. et al. (2012). Methods for detecting early warnings of critical transitions in time series. PLoS ONE. doi:10.1371/journal.pone.0041010. Existence checked.
- Sootla, A., Mauroy, A., Goncalves, J. (2016). Shaping pulses to control bistable monotone systems using Koopman operator. arXiv:1605.06252. Abstract read by this session; full text read by the source check.
- Sootla, A., Mauroy, A., Ernst, D. (2018). Optimal control formulation of pulse-based control using Koopman operator. Automatica. doi:10.1016/j.automatica.2018.01.036. Existence checked.
- Konrad, K., Kovenock, D. (2006). Equilibrium and efficiency in the tug-of-war. doi:10.5282/ubm/epub.13430 (working paper; OpenAlex match rated likely). Abstract read by this session and quoted above; the 2005 working-paper version read in full by the source check.
- Harris, C., Vickers, J. (1987). Racing with uncertainty. Review of Economic Studies. doi:10.2307/2297442. Existence checked.
- Konrad, K. (2009). Strategy and Dynamics in Contests. Oxford University Press. Existence checked.
- Clark, D., Konrad, K. (2007). Asymmetric conflict: weakest link against best shot. Journal of Conflict Resolution. doi:10.1177/0022002707300320. Existence checked.
- Agastya, M., McAfee, R. P. (2006). Continuing wars of attrition. doi:10.2139/ssrn.935970. Existence checked.
- Mori, Y., Jilkine, A., Edelstein-Keshet, L. (2008). Wave-pinning and cell polarity from a bistable reaction-diffusion system. Biophysical Journal. doi:10.1529/biophysj.107.120824; and (2010) arXiv:1012.0337. Abstract of the second read.
- Griffith, A. A. (1921). The phenomena of rupture and flow in solids. doi:10.1098/rsta.1921.0006. Existence checked.
- Miller, J., Krosnick, J. (2004). Threat as a motivator of political activism: a field experiment. Political Psychology. doi:10.1111/j.1467-9221.2004.00384.x. Abstract read; its result is mixed and is reported above as it stands.
- Kahneman, D., Tversky, A. (1979). Prospect theory. Econometrica. doi:10.2307/1914185. Existence checked.
- Meyer, D., Staggenborg, S. (1996). Movements, countermovements, and the structure of political opportunity. American Journal of Sociology. doi:10.1086/230869. Abstract read; it argues that movement and countermovement interaction "increases when states enable but do not satisfy challengers", which is narrower than "threat mobilizes".
- Goentoro, L. et al. (2009). The incoherent feedforward loop can provide fold-change detection in gene regulation. Molecular Cell. doi:10.1016/j.molcel.2009.11.018. Shoval, O. et al. (2010). Fold-change detection and scalar symmetry of sensory input fields. PNAS. doi:10.1073/pnas.1002352107. Existence checked.
- Noelle-Neumann, E. (1974). The spiral of silence. Journal of Communication. doi:10.1111/j.1460-2466.1974.tb00367.x. Existence checked.
- Hillygus, D. S., Shields, T. (2008). The Persuadable Voter: Wedge Issues in Presidential Campaigns. doi:10.2307/j.ctt7rxq8. Existence checked. That campaigns aim wedge issues at voters who are cross-pressured is this session's recollection of the book and was not checked.
- Not verified in this pass and so not relied on above: Riker's "dominance" and "dispersion" principles (The Strategy of Rhetoric, 1996), which this session recalled loosely; as quoted second-hand from p. 106 (SOURCES.md): "When one side has an advantage on an issue, the other side ignores it; but when neither side has an advantage, both seek new and advantageous issues"; only a review of the book was found, and the web search that would have checked the wording was unavailable. Also not found in OpenAlex: Baumgartner and Jones, Agendas and Instability in American Politics; Downs, the issue-attention cycle. *Settled 2026-11-12 (`SOURCES-2.md`, Google Books preview page images, transcribed by eye; the reader asks that they be checked once against the book): Riker's own wording on p. 10 uses "dominates in the volume of rhetorical appeals" and "both sides abandon it"; p. 104 defines an advantage as persuading enough voters; the p. 106 sentence is confirmed. The later work that mostly rejects the principles empirically still stands.*
- Also read by abstract and relevant, not used above: Xie et al. (2011), committed minorities, arXiv:1102.3931; Centola et al. (2018), tipping points in social convention, doi:10.1126/science.aas8827.

The arXiv index was searched with 22 sentences in general scientific terms; the queries and raw results are not kept in the repository. It is thin on political science and psychology, which is why those sources were checked in OpenAlex.

## How to reproduce

    package/.venv/bin/python -I records/runs/20261112-margin-bridge/margin_test.py

Python 3.12.16, NumPy 2.5.4, SciPy 1.18.1; about ten seconds; writes nothing. The saved output is `margin_test.out`.

STATUS: done, superseded in part by `RESULTS-2.md` (reviewed there, pass with changes); not run here: many patches or the cone (now in `RESULTS-2.md`); Lean proofs of the dynamics under attack
