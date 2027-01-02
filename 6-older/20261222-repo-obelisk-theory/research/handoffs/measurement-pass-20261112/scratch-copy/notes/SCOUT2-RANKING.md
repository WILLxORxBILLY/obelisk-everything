# Scout: a record where ordinary arrivals are often sent back (agent-written, 12 November 2026)

Authority: Will's typed words of 12 November ("Yes, scout one. Use emergent mind api as well as
every resource at your disposal ... find the a priori alpha ..."). A literature and access-route
scout. Nothing was downloaded, nothing fetched beyond papers and landing pages, nothing adopted,
nothing written to the repository, nothing sent to the lead session. Six scouts (five on the
larger model, one on the smaller) each took one family; their notes are `SCOUT2-A` to `SCOUT2-F`
in this folder, the common brief is `SCOUT2-BRIEF.md`, my expectations written beforehand are
`SCOUT2-APRIORI.md`. Read depth is marked: [FULL], [PART], [ABSTRACT], [PAGE] (a landing page
read), [MEMORY] (unchecked). An independent check of the load-bearing figures is in `SCOUT2-VERIFY.md`; its corrections are
applied below and listed at the end.

## The pick

**Rain applied to rangeland plots by a rainfall simulator (USDA, Arizona and Nevada, 2002 to 2013).**

- **What it is.** 272 experiments on 12 square-metre plots at 23 sites. Every experiment begins
  with the same dose: 45 minutes at 65 mm an hour on dry ground. After a 45-minute pause the plot
  is rained on again, starting at the same 65 mm an hour and then stepping up (100, 125, 150, 180)
  once runoff is steady. About a fifth have a third run after another pause. 53 plots at 13 sites
  were revisited in up to five years. Six sites had burned, most with unburned plots alongside.
  [PART, the data paper, Polyakov and others 2018; PAGE, the dataset's landing page]
- **The mapping.** Place: a plot. Arrival: rain at a set rate. Sent back: runoff, measured at a
  flume through each run. Taken in: what soaked in. Store: water the plot has already taken in.
- **Why it beats the others.** The arrival is identical by design. The store is set by the
  experimenters' first run, not by anything about the next arrival. Shares sent back are mid-range.
  There are many places, repeats from a dry start, and burned plots where the sign may reverse.
- **Access.** One table of about 0.9 MB (a revised version of the hydrology file), plus a 5 kB
  data dictionary. Licence on the landing page: "U.S. Public Domain". The page shows 4 citations
  of the dataset. [PAGE] I did not download either file; the dictionary cannot be previewed.
- **The decisive comparison.** The same 65 mm an hour is applied before and after the first run.
  Every plot has received the same amount; plots differ in how much they kept. If only what was
  kept matters, the change in the share sent back should grow with the depth kept. If any arrival
  hardens the ground (raindrops sealing the surface, say), the change should be much the same
  everywhere. On burned, water-repellent plots the share sent back may fall.
- **A second comparison, which I think is the sharper one.** At rest the plain law says the rate
  taken in is I/(1 + I/m): it rises with the arrival rate I and levels off at m. Ordinary soil
  physics says the rate taken in levels at a fixed capacity and does not depend on I. The stepped
  runs measure exactly this at five rates. And it has already been looked at on plots of this
  kind: on 19 runs at five soil and vegetation types, the rate taken in rose with rain rate,
  "instead of decreasing with time or infiltrated depth, as predicted by infiltration models", and
  a one-number curve m(1 - exp(-I/m)) fitted. [ABSTRACT, Stone, Paige and Hawkins 2008] So the
  plain law predicts the direction of a published anomaly that the standard account does not, and
  it differs from the published curve in shape (at I = m it gives 0.50 m against 0.63 m). That is
  a one-parameter contest on 272 experiments.
- **What it cannot do, and the strongest objections.**
  - The same abstract reports that the time to first runoff depended more on rain rate than on how
    wet the soil was, and that the rate taken in settled faster than theory expects. So on these
    plots the store may matter little. The first comparison could well come out "no dependence".
    That is what makes it a test.
  - A levelling curve at rest is also what a fixed patchwork of soil capacities gives, with no
    store at all. Only the before-and-after comparison, and how fast the plot settles after each
    step, can tell a store from a patchwork.
  - Soil wetness was not measured. What was kept is "applied minus runoff", so the ledger is not
    independently closed.
  - One pause length (45 minutes). Forgetting cannot be measured, only whether a third run differs.
  - Ground physics expects hardening. Finding it would be a recovered known answer; the open parts
    are kept-against-applied, the shape, and the burned plots.

## The other candidates, ranked

| Rank | Record | What makes it good | What stops it being first |
|---|---|---|---|
| 2 | The same mutations placed in yeast strains of differing fitness | Identical probes; how fit each strain is was set by a genetic cross. In one panel about 94 mutations in 42 strains: the share that help runs 0% to 63% and falls as the strain is fitter. A second panel (91 mutations, 163 strains; of 80 analysable, 58 more harmful in fitter strains, 6 the other way) agrees. [FULL, by the checker] | No forgetting at all. Fitness is measured against competitors, and a published critique says part of such falls is regression to the mean ("often small"). Tests the taking-in side only. Data statements could not be checked. |
| 3 | Catalogue of weed-control insect releases | 1,555 releases, 63% established; dated, with place and fate; earlier releases that took and earlier ones that failed are both on record, so kept can be set against merely tried. A 2020 edition with a table is on a public archive under CC BY 4.0. [checked] | Nothing is random: later releases are made because earlier ones failed. The one older study reporting hardening was later called inconclusive by its own authors; a 2002 study found it for insect pests, not weeds. |
| 4 | Change-review records of large open software projects | Both signs already published: recently worked code slightly more likely to be merged on one platform (odds 1.09 per unit of recent commits on the touched files; 1.30 before mid-2016, 0.99, meaning no effect, after), less likely on kernel lists where 67% are not accepted. [PART] | The share sent back for established contributors is not published anywhere. That is the number that sank the encyclopedia test. Nothing random. |
| 5 | Seed mixes added to plots of planted diversity | Identical probes, store set at random. Fewer establish as resident richness rises, in every experiment found. [ABSTRACT] | The store is planted, not a history of what was taken in; close to a capacity effect; one sign only. |
| 6 | Gas beams on crystal surfaces | The law's birthplace, and all three behaviours are on record (below). | Curves exist only as figures; it is home ground, so it informs the record rather than tests the claim. |
| 7 | Habituation in single cells and slime moulds | Identical stimuli, set histories, measured recovery; several classic features a fill-and-leak store cannot produce. [ABSTRACT] | Whether a response is "taken in" or "sent back" is a judgement. |
| n/a | Patents with randomly drawn judges or examiners | The only place fate was as good as random: cancelling a patent raised later citations about 50% in complex fields; gene patents showed no effect. [ABSTRACT] | A novelty rule makes kept work block later arrivals by definition. |
| n/a | Full houses (blocked calls, full docks, full wards) | A method check. | The law holds by construction. |
| n/a | Trained networks losing the ability to learn | Strong, reproducible hardening. | Every update is applied; nothing is ever sent back. |

## What the scout says about the theory's own record (my observations; nothing here is adopted)

1. **The plain proportional law is the exception even where it began.** On crystal surfaces most
   systems hold their clean-surface share until nearly full, some follow the plain law, and some
   take in MORE as they fill. [ABSTRACT]
2. **The sign can depend on what arrives, not only on the place.** Xenon on platinum: nearly flat
   at low beam energy; at high energy (63 kJ/mol) the share captured rises from about 0.06 to 0.42 as the layer
   fills. [confirmed by the checker in the 1991 J. Chem. Phys. paper, not the 1990 one] The encyclopedia pilot said the same thing in its own way (0.5% to 12% by who
   arrives). A record of "the place's hardness" may need the arrival's kind as a second argument.
3. **Arrivals that are sent back can still change the place.** Three unrelated families: atoms
   that bounce off a covered surface knock off what was there; microbial invaders that fail still
   shift the residents; rain that runs off still seals a bare soil surface. The derivation's
   "kept, not bounced" prediction is an empirical claim that fails in known systems.
4. **Two resting states under a steady feed are documented**: carbon monoxide and oxygen on
   platinum and palladium (a surface covered in one sends the other back), and river catchments
   after a long drought (37% had not returned seven years on [ABSTRACT]; the count of 161 catchments is from a press release). 
5. **One forgetting rate fits nowhere it has been measured closely**: order books (power-law
   decay), light-darkened fibres (a wide spread of rates), drought-struck catchments.

## My expectations, checked

Right: (1) plain law rare at home; (2) wet ground sends back more, often past a threshold, with the
opposite sign on water-repellent soil (at plot scale only; it reverses at catchment scale);
(5) evolution experiments harden cleanly with no forgetting; (6) no single forgetting rate.
Half right: (4) code review shows softening on one platform and hardening on another.
Wrong: (3) I expected both signs in living communities depending on the size of the place. Within
experiments only one sign occurs; the other is in field surveys where seed supply confounds it.

## Limits of this scout

- Most claims are from abstracts. Two web tools ran out of credits part-way, and several
  publishers refused the fetcher.
- A safety filter stopped the living-communities scout; the part on prior exposure in bodies and
  on gut colonisation was left out and not re-run.
- Data access for the yeast panels, the release catalogue and the seed plots is unverified.
- The paper-search API indexes mainly physics and computing preprints; it was of little use for
  hydrology, ecology and software studies, where other search tools did the work.

## Sources for the pick

Polyakov, Stone, Holifield Collins, Nearing, Paige, Buono, Gomez-Pond 2018, *Earth System Science
Data* 10, 19 (data paper; read in part). Dataset: doi 10.15482/USDA.ADC/1358583 (landing page
read). Stone, Paige and Hawkins 2008, *Transactions of the ASABE* (abstract). Paige 2000, doctoral
dissertation, University of Arizona (abstract: "Steady-state infiltration rates increased with
rainfall intensity on all of the plots"). Sources for the other rows are in the scouts' notes.

## Corrections from the independent check (applied above)

- Xenon on platinum: the coverage result is in the 1991 paper, not the 1990 one. Numbers confirmed.
- Pull requests: "early" and "late" are calendar periods, not project ages; 0.99 is no effect, not a reversal.
- Kernel patches: "more earlier accepted patches, lower acceptance" is the fifth factor in a decision tree, not an effect size, and the authors call the reason unclear.
- Yeast: the first panel's trend was significant in 10 of 12 tests. In the 64-founder study the founders are clones from an earlier evolution phase, not a cross, and the 46% is at 500 generations (31% at 250).
- Insect-release catalogue (6,158 introductions): no public release of the data was found.
- Water-repellent soils: the 1.5% against 53% figures are from 9 minutes of simulated rain on 0.12 square-metre microplots.
- Could not be checked: the data statements of the two yeast panels.
